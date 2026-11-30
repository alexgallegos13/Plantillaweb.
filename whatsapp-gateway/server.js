const express = require('express');
const cors = require('cors');
const qrcode = require('qrcode');
const qrcodeTerminal = require('qrcode-terminal');
const pino = require('pino');
const path = require('path');
const fs = require('fs');
const {
    default: makeWASocket,
    useMultiFileAuthState,
    DisconnectReason,
    fetchLatestBaileysVersion
} = require('@whiskeysockets/baileys');

const app = express();
const PORT = process.env.PORT || 2785;
const AUTH_KEY = process.env.AUTH_KEY || "fastorder_secret_otp_key_2026";

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

let sock = null;
let currentQrDataUrl = null;
let connectionStatus = 'DISCONNECTED';
let userPhone = null;

const AUTH_FOLDER = path.join(__dirname, 'auth_info_baileys');
if (!fs.existsSync(AUTH_FOLDER)) {
    fs.mkdirSync(AUTH_FOLDER, { recursive: true });
}

async function startWhatsAppGateway() {
    const { state, saveCreds } = await useMultiFileAuthState(AUTH_FOLDER);
    const { version } = await fetchLatestBaileysVersion();

    sock = makeWASocket({
        version,
        auth: state,
        logger: pino({ level: 'silent' }),
        printQRInTerminal: false,
        browser: ['Fastorder Admin', 'Chrome', '1.0.0']
    });

    sock.ev.on('creds.update', saveCreds);

    sock.ev.on('connection.update', async (update) => {
        const { connection, lastDisconnect, qr } = update;

        if (qr) {
            connectionStatus = 'WAITING_QR_SCAN';
            qrcodeTerminal.generate(qr, { small: true });
            currentQrDataUrl = await qrcode.toDataURL(qr);
            console.log('\n[WhatsApp Gateway] Nuevo código QR generado. Escanéalo en http://localhost:' + PORT + '/\n');
        }

        if (connection === 'close') {
            const statusCode = lastDisconnect?.error?.output?.statusCode;
            const shouldReconnect = statusCode !== DisconnectReason.loggedOut;
            connectionStatus = 'DISCONNECTED';
            currentQrDataUrl = null;
            userPhone = null;
            console.log('[WhatsApp Gateway] Conexión cerrada. Reconectando:', shouldReconnect);
            if (shouldReconnect) {
                setTimeout(startWhatsAppGateway, 3000);
            }
        } else if (connection === 'open') {
            connectionStatus = 'CONNECTED';
            currentQrDataUrl = null;
            userPhone = sock.user?.id ? sock.user.id.split(':')[0] : 'Conectado';
            console.log('====================================================');
            console.log('✓ [WhatsApp Gateway] ¡Conectado con éxito a WhatsApp!');
            console.log('  Número emisor:', userPhone);
            console.log('  Listo para despachar códigos OTP.');
            console.log('====================================================');
        }
    });
}

// -----------------------------------------------------------------------------
// PÁGINA WEB PARA ESCANEAR EL CÓDIGO QR
// -----------------------------------------------------------------------------
app.get('/', (req, res) => {
    res.setHeader('Content-Type', 'text/html; charset=utf-8');
    res.send(`
    <!DOCTYPE html>
    <html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Fastorder WhatsApp Gateway (OpenWA)</title>
        <style>
            * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
            body { background: #0b141a; color: #e9edef; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
            .card { background: #111b21; border-radius: 20px; padding: 32px; max-width: 440px; width: 100%; text-align: center; box-shadow: 0 10px 40px rgba(0,0,0,0.5); border: 1px solid #222e35; }
            .badge { display: inline-flex; align-items: center; gap: 8px; padding: 6px 14px; border-radius: 20px; font-size: 13px; font-weight: 700; margin-bottom: 20px; }
            .badge.waiting { background: #374151; color: #f59e0b; }
            .badge.connected { background: #064e3b; color: #10b981; }
            h1 { font-size: 22px; font-weight: 800; margin-bottom: 8px; color: #00a884; }
            p { font-size: 14px; color: #8696a0; margin-bottom: 24px; line-height: 1.5; }
            .qr-box { background: #ffffff; padding: 18px; border-radius: 16px; display: inline-block; box-shadow: 0 4px 15px rgba(0,0,0,0.3); margin-bottom: 20px; }
            .qr-box img { display: block; width: 250px; height: 250px; }
            .steps { text-align: left; background: #202c33; padding: 16px; border-radius: 12px; font-size: 13px; color: #d1d7db; line-height: 1.6; }
            .steps ol { padding-left: 20px; }
            .btn-refresh { margin-top: 18px; background: #00a884; color: #fff; border: none; padding: 10px 20px; border-radius: 8px; font-weight: 700; cursor: pointer; }
        </style>
        <script>
            setInterval(() => {
                fetch('/api/status').then(r => r.json()).then(data => {
                    if (data.status === 'CONNECTED' && !window.isConnected) {
                        location.reload();
                    }
                }).catch(()=>{});
            }, 2500);
        </script>
    </head>
    <body>
        <div class="card">
            <h1>Fastorder WhatsApp Gateway</h1>
            <p>Vincular tu WhatsApp para el envío automático de códigos OTP en tiempo real.</p>
            
            ${connectionStatus === 'CONNECTED' ? `
                <div class="badge connected">
                    <span style="font-size: 18px;">●</span> Conectado a WhatsApp
                </div>
                <div style="background: #202c33; padding: 20px; border-radius: 12px; margin-bottom: 15px;">
                    <strong style="color: #10b981; font-size: 16px; display: block; margin-bottom: 4px;">¡Sesión Activa y Lista!</strong>
                    <span style="color: #8696a0; font-size: 13px;">Número vinculado: +${userPhone}</span>
                </div>
                <p style="font-size: 13px; color: #8696a0;">Tu backend Java ya puede despachar códigos de verificación directamente al WhatsApp de cualquier cliente.</p>
            ` : `
                <div class="badge waiting">
                    <span style="font-size: 18px;">●</span> Esperando escaneo de QR
                </div>
                
                <div class="qr-box">
                    ${currentQrDataUrl ? `<img src="${currentQrDataUrl}" alt="Código QR WhatsApp">` : `<div style="width:250px;height:250px;display:flex;align-items:center;justify-content:center;color:#000;">Generando QR...</div>`}
                </div>

                <div class="steps">
                    <strong>Pasos para vincular:</strong>
                    <ol>
                        <li>Abre WhatsApp en tu teléfono celular.</li>
                        <li>Toca <b>Ajustes</b> o los 3 puntos y selecciona <b>Dispositivos vinculados</b>.</li>
                        <li>Toca <b>Vincular un dispositivo</b> y apunta la cámara a este código QR.</li>
                    </ol>
                </div>
                <button class="btn-refresh" onclick="location.reload();">Actualizar QR</button>
            `}
        </div>
    </body>
    </html>
    `);
});

// Endpoint de estado
app.get('/api/status', (req, res) => {
    res.json({
        status: connectionStatus,
        phone: userPhone,
        hasQr: !!currentQrDataUrl
    });
});

// -----------------------------------------------------------------------------
// ENDPOINTS COMPATIBLES CON OPENWA PARA ENVIAR MENSAJES Y OTP
// -----------------------------------------------------------------------------
app.post(['/api/sessions/:session/messages/send-text', '/api/sessions/default/messages/send-text', '/api/send-otp'], async (req, res) => {
    // Validar Auth Key si fue provista
    const apiKey = req.headers['x-api-key'] || req.query.key;
    if (AUTH_KEY && apiKey && apiKey !== AUTH_KEY) {
        return res.status(401).json({ ok: false, error: 'Unauthorized: Invalid API Key' });
    }

    if (connectionStatus !== 'CONNECTED' || !sock) {
        return res.status(503).json({
            ok: false,
            error: 'WhatsApp no está vinculado. Abre http://localhost:2785/ para escanear el código QR.'
        });
    }

    try {
        let { chatId, text, telefono, codigo } = req.body;

        if (!chatId && telefono) {
            const cleanTel = telefono.toString().replace(/\D/g, '');
            chatId = (cleanTel.startsWith('51') ? cleanTel : '51' + cleanTel) + '@s.whatsapp.net';
        }

        if (chatId && !chatId.includes('@')) {
            chatId = chatId + '@s.whatsapp.net';
        }

        if (chatId && chatId.endsWith('@c.us')) {
            chatId = chatId.replace('@c.us', '@s.whatsapp.net');
        }

        if (!text && codigo) {
            text = `Tu código de verificación de Fastorder es: ${codigo}. Por tu seguridad, no lo compartas.`;
        }

        if (!chatId || !text) {
            return res.status(400).json({ ok: false, error: 'chatId (o telefono) y text (o codigo) son requeridos.' });
        }

        console.log(`[WhatsApp Gateway] Enviando mensaje a ${chatId}...`);
        const sent = await sock.sendMessage(chatId, { text: text });

        console.log(`[WhatsApp Gateway] ✓ Mensaje entregado con éxito a ${chatId}`);
        return res.json({
            ok: true,
            status: 'SENT',
            chatId: chatId,
            messageId: sent.key.id
        });

    } catch (err) {
        console.error('[WhatsApp Gateway] Error enviando mensaje:', err);
        return res.status(500).json({ ok: false, error: err.message });
    }
});

app.listen(PORT, '0.0.0.0', () => {
    console.log(`\n====================================================`);
    console.log(`🚀 Fastorder WhatsApp Gateway escuchando en puerto ${PORT}`);
    console.log(`👉 Abre en tu navegador: http://localhost:${PORT}/ para escanear el QR`);
    console.log(`====================================================\n`);
    startWhatsAppGateway();
});
