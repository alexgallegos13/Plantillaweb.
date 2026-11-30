<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FastOrder - Panel de Simulación GPS en Vivo</title>
    <!-- Leaflet CSS -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #0f172a; color: #f8fafc; padding: 20px; }
        .header { text-align: center; margin-bottom: 24px; }
        .header h1 { font-size: 26px; font-weight: 900; color: #ffffff; margin-bottom: 6px; }
        .header p { color: #94a3b8; font-size: 14px; }
        .container { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; max-width: 1300px; margin: 0 auto; }
        @media (max-width: 900px) { .container { grid-template-columns: 1fr; } }
        .panel { background: #1e293b; border-radius: 20px; padding: 22px; border: 1px solid rgba(255,255,255,0.08); box-shadow: 0 10px 30px rgba(0,0,0,0.3); }
        .panel-title { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; border-bottom: 1px solid rgba(255,255,255,0.08); padding-bottom: 12px; }
        .panel-title h2 { font-size: 18px; font-weight: 800; display: flex; align-items: center; gap: 10px; }
        .badge { font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 999px; text-transform: uppercase; }
        .badge-driver { background: #0284c7; color: #ffffff; }
        .badge-client { background: #10b981; color: #ffffff; }
        .status-pill { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; font-weight: 600; padding: 6px 12px; border-radius: 999px; background: rgba(255,255,255,0.05); }
        .dot { width: 8px; height: 8px; border-radius: 50%; background: #ef4444; }
        .dot.online { background: #10b981; box-shadow: 0 0 8px #10b981; }
        .controls-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-bottom: 16px; }
        .btn { padding: 12px 18px; border: none; border-radius: 12px; font-weight: 700; font-size: 13px; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 8px; transition: all 0.2s; }
        .btn-primary { background: #0000fd; color: #ffffff; }
        .btn-primary:hover { background: #0000d6; transform: translateY(-2px); }
        .btn-success { background: #10b981; color: #ffffff; }
        .btn-success:hover { background: #059669; }
        .btn-danger { background: #ef4444; color: #ffffff; }
        .btn-danger:hover { background: #dc2626; }
        #map { width: 100%; height: 380px; border-radius: 16px; border: 1px solid rgba(255,255,255,0.1); margin-top: 14px; }
        .log-box { background: #090d16; border-radius: 12px; padding: 14px; height: 160px; overflow-y: auto; font-family: monospace; font-size: 12px; color: #38bdf8; border: 1px solid rgba(255,255,255,0.05); margin-top: 14px; }
        .log-box p { margin-bottom: 4px; }
        .pulse-motorcycle { background: #0000fd; width: 40px; height: 40px; border-radius: 50%; color: #fff; display: flex; align-items: center; justify-content: center; font-size: 18px; box-shadow: 0 0 16px rgba(0,0,253,0.8); border: 2px solid #fff; }
    </style>
</head>
<body>

<div class="header">
    <h1><i class="fa-solid fa-satellite-dish" style="color: #38bdf8;"></i> FastOrder - Monitor GPS en Tiempo Real</h1>
    <p>Prueba en vivo del WebSocket <code>/tracking/pedido101</code> (Repartidor emite coordenadas &rarr; Cliente las recibe)</p>
</div>

<div class="container">
    
    <!-- PANEL 1: REPARTIDOR (EMISOR GPS) -->
    <div class="panel">
        <div class="panel-title">
            <h2><i class="fa-solid fa-motorcycle" style="color: #38bdf8;"></i> Panel del Repartidor</h2>
            <span class="badge badge-driver">Emisor GPS</span>
        </div>
        
        <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px;">
            <div class="status-pill">
                <span class="dot" id="dotDriver"></span>
                <span id="statusDriver">Desconectado</span>
            </div>
            <span style="font-size: 12px; color: #94a3b8;">Pedido: <strong>#pedido101</strong></span>
        </div>

        <div class="controls-grid">
            <button type="button" class="btn btn-primary" id="btnConnectDriver">
                <i class="fa-solid fa-plug"></i> Conectar WebSocket
            </button>
            <button type="button" class="btn btn-success" id="btnSimulateRoute" disabled>
                <i class="fa-solid fa-route"></i> Iniciar Ruta Simulada
            </button>
        </div>

        <div style="display: flex; gap: 8px;">
            <button type="button" class="btn btn-danger" style="flex: 1;" id="btnStopRoute" disabled>
                <i class="fa-solid fa-stop"></i> Detener Ruta
            </button>
            <button type="button" class="btn" style="flex: 1; background: #334155; color: #fff;" id="btnRealGps">
                <i class="fa-solid fa-location-crosshairs"></i> Usar mi GPS Real
            </button>
        </div>

        <div class="log-box" id="driverLogs">
            <p style="color: #64748b;">[Repartidor] Listo para iniciar conexión...</p>
        </div>
    </div>

    <!-- PANEL 2: CLIENTE (MAPA EN VIVO) -->
    <div class="panel">
        <div class="panel-title">
            <h2><i class="fa-solid fa-mobile-screen-button" style="color: #10b981;"></i> Panel del Cliente</h2>
            <span class="badge badge-client">Receptor en Vivo</span>
        </div>

        <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px;">
            <div class="status-pill">
                <span class="dot" id="dotClient"></span>
                <span id="statusClient">Esperando conexión</span>
            </div>
            <span style="font-size: 12px; color: #94a3b8;">Canal: <code>/tracking/pedido101</code></span>
        </div>

        <div id="map"></div>

        <div class="log-box" id="clientLogs" style="height: 100px; color: #a7f3d0;">
            <p style="color: #64748b;">[Cliente] Esperando ubicación del repartidor...</p>
        </div>
    </div>

</div>

<!-- Leaflet JS -->
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<script>
(function() {
    var pedidoId = "pedido101";
    var wsProtocol = window.location.protocol === "https:" ? "wss://" : "ws://";
    var wsUrl = wsProtocol + window.location.host + "${pageContext.request.contextPath}/tracking/" + pedidoId;

    // Elementos DOM Repartidor
    var dotDriver = document.getElementById("dotDriver");
    var statusDriver = document.getElementById("statusDriver");
    var btnConnectDriver = document.getElementById("btnConnectDriver");
    var btnSimulateRoute = document.getElementById("btnSimulateRoute");
    var btnStopRoute = document.getElementById("btnStopRoute");
    var btnRealGps = document.getElementById("btnRealGps");
    var driverLogs = document.getElementById("driverLogs");

    // Elementos DOM Cliente
    var dotClient = document.getElementById("dotClient");
    var statusClient = document.getElementById("statusClient");
    var clientLogs = document.getElementById("clientLogs");

    var driverWs = null;
    var clientWs = null;
    var simInterval = null;
    var watchGpsId = null;

    // Ruta de ejemplo: Miraflores / Lima
    var coordenadasRuta = [
        [-12.1192, -77.0298],
        [-12.1198, -77.0292],
        [-12.1205, -77.0286],
        [-12.1212, -77.0280],
        [-12.1220, -77.0275],
        [-12.1228, -77.0270],
        [-12.1235, -77.0265],
        [-12.1242, -77.0260],
        [-12.1248, -77.0255],
        [-12.1255, -77.0250]
    ];
    var rutaIndex = 0;

    // Inicializar Mapa Leaflet para el cliente
    var map = L.map("map").setView([-12.1192, -77.0298], 15);
    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
        attribution: "© OpenStreetMap"
    }).addTo(map);

    var motoIcon = L.divIcon({
        className: "custom-pin",
        html: '<div class="pulse-motorcycle"><i class="fa-solid fa-motorcycle"></i></div>',
        iconSize: [40, 40],
        iconAnchor: [20, 20]
    });

    var markerRepartidor = L.marker([-12.1192, -77.0298], { icon: motoIcon }).addTo(map);
    markerRepartidor.bindPopup("<b>Repartidor FastOrder</b><br>En camino a tu casa 🍗");

    function logDriver(msg) {
        var p = document.createElement("p");
        p.textContent = "[" + new Date().toLocaleTimeString() + "] " + msg;
        driverLogs.appendChild(p);
        driverLogs.scrollTop = driverLogs.scrollHeight;
    }

    function logClient(msg) {
        var p = document.createElement("p");
        p.textContent = "[" + new Date().toLocaleTimeString() + "] " + msg;
        clientLogs.appendChild(p);
        clientLogs.scrollTop = clientLogs.scrollHeight;
    }

    // ==========================================
    // 1. CONEXIÓN DEL CLIENTE (RECEPTOR)
    // ==========================================
    function conectarCliente() {
        clientWs = new WebSocket(wsUrl);

        clientWs.onopen = function() {
            dotClient.classList.add("online");
            statusClient.textContent = "Conectado y escuchando";
            logClient("Conexión WebSocket activa en /tracking/" + pedidoId);
        };

        clientWs.onmessage = function(event) {
            try {
                var data = JSON.parse(event.data);
                var lat = data.lat;
                var lng = data.lng;

                markerRepartidor.setLatLng([lat, lng]);
                map.panTo([lat, lng], { animate: true, duration: 0.8 });

                logClient("Posición recibida: Lat " + lat.toFixed(5) + ", Lng " + lng.toFixed(5));
            } catch(e) {
                console.error(e);
            }
        };

        clientWs.onclose = function() {
            dotClient.classList.remove("online");
            statusClient.textContent = "Desconectado";
        };
    }

    // ==========================================
    // 2. CONEXIÓN DEL REPARTIDOR (EMISOR)
    // ==========================================
    btnConnectDriver.addEventListener("click", function() {
        if (driverWs && driverWs.readyState === WebSocket.OPEN) return;

        driverWs = new WebSocket(wsUrl);

        driverWs.onopen = function() {
            dotDriver.classList.add("online");
            statusDriver.textContent = "Conectado";
            btnConnectDriver.disabled = true;
            btnSimulateRoute.disabled = false;
            logDriver("WebSocket conectado con éxito a Tomcat");
        };

        driverWs.onclose = function() {
            dotDriver.classList.remove("online");
            statusDriver.textContent = "Desconectado";
            btnConnectDriver.disabled = false;
            btnSimulateRoute.disabled = true;
            btnStopRoute.disabled = true;
        };

        driverWs.onerror = function(err) {
            logDriver("Error en WebSocket: " + err);
        };
    });

    // ==========================================
    // 3. ENVIAR COORDENADAS SIMULADAS
    // ==========================================
    btnSimulateRoute.addEventListener("click", function() {
        if (!driverWs || driverWs.readyState !== WebSocket.OPEN) return;

        btnSimulateRoute.disabled = true;
        btnStopRoute.disabled = false;
        logDriver("Iniciando ruta simulada paso a paso...");

        simInterval = setInterval(function() {
            if (rutaIndex >= coordenadasRuta.length) {
                rutaIndex = 0; // Reiniciar ruta en bucle
            }

            var punto = coordenadasRuta[rutaIndex++];
            var payload = {
                lat: punto[0],
                lng: punto[1],
                repartidor: "Carlos - Moto FastOrder",
                timestamp: Date.now()
            };

            driverWs.send(JSON.stringify(payload));
            logDriver("Emitiendo GPS: " + payload.lat + ", " + payload.lng);
        }, 1200);
    });

    btnStopRoute.addEventListener("click", function() {
        if (simInterval) clearInterval(simInterval);
        btnSimulateRoute.disabled = false;
        btnStopRoute.disabled = true;
        logDriver("Ruta simulada pausada.");
    });

    // ==========================================
    // 4. GPS REAL DEL NAVEGADOR
    // ==========================================
    btnRealGps.addEventListener("click", function() {
        if (!driverWs || driverWs.readyState !== WebSocket.OPEN) {
            alert("Primero haz clic en 'Conectar WebSocket'.");
            return;
        }

        if ("geolocation" in navigator) {
            logDriver("Activando GPS real del navegador...");
            watchGpsId = navigator.geolocation.watchPosition(function(pos) {
                var payload = {
                    lat: pos.coords.latitude,
                    lng: pos.coords.longitude,
                    repartidor: "GPS Real",
                    timestamp: Date.now()
                };
                driverWs.send(JSON.stringify(payload));
                logDriver("GPS Real enviado: " + payload.lat.toFixed(5) + ", " + payload.lng.toFixed(5));
            }, function(err) {
                logDriver("Error de GPS: " + err.message);
            }, { enableHighAccuracy: true });
        } else {
            alert("Geolocalización no soportada en este dispositivo.");
        }
    });

    // Iniciar escucha del cliente automáticamente
    conectarCliente();

})();
</script>

</body>
</html>

