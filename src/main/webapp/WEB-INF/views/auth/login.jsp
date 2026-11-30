<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar sesión · Fastorder</title>
    <!-- Fuentes Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${ctx}/assets/libs/sweetalert2/sweetalert2.min.css">
    <link rel="stylesheet" href="${ctx}/assets/css/login.css?v=20261109_static_img">
    <!-- Google Identity Services SDK -->
    <script src="https://accounts.google.com/gsi/client" async defer></script>
</head>
<body class="login-page-body">

    <!-- Toda la ventana a pantalla completa 100vw x 100vh en blanco -->
    <main class="smart-fullscreen-wrapper">

        <!-- Columna Izquierda: Imagen del restaurante con dimensiones 1149x997px -->
        <div class="smart-character-col">
            <img src="${ctx}/assets/images/platos/hero/Gemini_Generated_Image_c5pmzfc5pmzfc5pm.jpeg" 
                 alt="Restaurante Fastorder" 
                 class="smart-character-img"
                 width="1149"
                 height="997"
                 style="width: 100%; max-width: 1149px; max-height: 997px; aspect-ratio: 1149 / 997; object-fit: contain;">
        </div>

        <!-- Columna Derecha: Formulario centrado -->
        <div class="smart-form-col">
            <div class="smart-form-box">
                <h1 class="smart-title">Iniciar sesión</h1>
                <p class="smart-subtitle">¡Hola! Bienvenido a Fastorder, tu plataforma de pedidos y delivery de confianza. ¡Conectemos!</p>

                <!-- Formulario -->
                <form method="post" action="${ctx}/login" class="smart-form" id="smartLoginForm" novalidate>
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                    <!-- Correo / Usuario -->
                    <div class="smart-input-group">
                        <input type="text" name="usuario" id="usuario" class="smart-input" 
                               placeholder="Correo electrónico o usuario" required autocomplete="username" autofocus>
                    </div>

                    <!-- Contraseña -->
                    <div class="smart-input-group">
                        <input type="password" name="password" id="password" class="smart-input" 
                               placeholder="Contraseña" required autocomplete="current-password">
                        <button type="button" class="smart-pwd-toggle" id="togglePassword" aria-label="Mostrar/ocultar contraseña">
                            <i class="fa-regular fa-eye" id="toggleIcon"></i>
                        </button>
                    </div>

                    <!-- Botón azul ¡Empecemos! -->
                    <button type="submit" class="smart-btn-submit" id="btnSubmitLogin">
                        ¡Empecemos!
                    </button>
                </form>

                <!-- Contenedor del Botón de Google en 1 solo clic con el mismo estilo y tamaño -->
                <div class="smart-google-direct-wrapper" style="position: relative; width: 100%; margin-top: 14px; overflow: hidden; border-radius: 999px;">
                    <!-- Botón visual idéntico con padding y diseño exacto -->
                    <button type="button" class="smart-btn-google-full" style="pointer-events: none; margin: 0; width: 100%;" title="Continuar con Google">
                        <svg viewBox="0 0 24 24" width="22" height="22">
                            <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                            <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                            <path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z"/>
                            <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z"/>
                        </svg>
                        <span>Continuar con Google</span>
                    </button>
                    <!-- Iframe oficial de Google superpuesto transparentemente para que 1 solo clic abra directamente el selector nativo de Google -->
                    <div id="g_id_signin_direct" style="position: absolute; inset: 0; opacity: 0.0001; z-index: 10; cursor: pointer; display: flex; align-items: center; justify-content: center;"></div>
                </div>

                <!-- Botón Fastorder Pe para repartidores (mismo estilo y padding que Google) -->
                <button type="button" onclick="accederFastorderPe();" class="smart-btn-google-full" style="margin-top: 12px; width: 100%; display: flex; align-items: center; justify-content: center; gap: 10px; cursor: pointer;" title="Acceso Repartidores Fastorder Pe">
                    <img src="${ctx}/assets/images/moto-delivery.png" alt="Moto Delivery" style="width: 22px; height: 22px; object-fit: contain;">
                    <span style="font-weight: 700; color: #1e252b;">Fastorder Pe</span>
                </button>

                <!-- Google SDK Config -->
                <div id="g_id_onload"
                     data-client_id="517747768440-bks3g88ftea0vhr6is4nip13mnlph8db.apps.googleusercontent.com"
                     data-context="signin"
                     data-ux_mode="popup"
                     data-callback="onGoogleSignInCallback"
                     data-auto_prompt="false">
                </div>

            </div>
        </div>

    </main>

    <!-- Scripts de interactividad y autenticación -->
    <script src="${ctx}/assets/libs/sweetalert2/sweetalert2.all.min.js"></script>
    <script>
        // Toggle password visibility
        (function () {
            var password = document.getElementById("password");
            var toggle = document.getElementById("togglePassword");
            var toggleIcon = document.getElementById("toggleIcon");
            if (toggle && password) {
                toggle.addEventListener("click", function () {
                    var isPassword = password.type === "password";
                    password.type = isPassword ? "text" : "password";
                    if (toggleIcon) {
                        toggleIcon.className = isPassword ? "fa-regular fa-eye-slash" : "fa-regular fa-eye";
                    }
                });
            }
        })();

        // Google Sign-In Callback
        function onGoogleSignInCallback(response) {
            if (response && response.credential) {
                var form = document.createElement("form");
                form.method = "POST";
                form.action = "${ctx}/auth/google";

                var inputToken = document.createElement("input");
                inputToken.type = "hidden";
                inputToken.name = "credential";
                inputToken.value = response.credential;
                form.appendChild(inputToken);

                var csrf = document.createElement("input");
                csrf.type = "hidden";
                csrf.name = "_csrf";
                csrf.value = "${sessionScope.csrf}";
                form.appendChild(csrf);

                document.body.appendChild(form);
                form.submit();
            }
        }

        function initGoogleSDK() {
            if (window.google && window.google.accounts && window.google.accounts.id) {
                google.accounts.id.initialize({
                    client_id: "517747768440-bks3g88ftea0vhr6is4nip13mnlph8db.apps.googleusercontent.com",
                    callback: onGoogleSignInCallback
                });
                var directTarget = document.getElementById("g_id_signin_direct");
                if (directTarget) {
                    google.accounts.id.renderButton(
                        directTarget,
                        { theme: "outline", size: "large", width: 400 }
                    );
                }
            }
        }

        window.addEventListener("load", initGoogleSDK);
        setTimeout(initGoogleSDK, 800);

        /* =======================================================================
           ACCESO A FASTORDER PE (VALIDACIÓN ESTRICTA DE REPARTIDORES REGISTRADOS)
           ======================================================================= */
        function accederFastorderPe() {
            fetch('${ctx}/repartidor/verificar')
                .then(function(res) { return res.json(); })
                .then(function(data) {
                    if (data.registrado) {
                        window.location.href = '${ctx}/repartidor';
                    } else if (data.requiereAuth) {
                        solicitarIdentificacionRepartidor();
                    } else {
                        mostrarAccesoDenegado(data.email, data.mensaje);
                    }
                })
                .catch(function() {
                    solicitarIdentificacionRepartidor();
                });
        }

        function solicitarIdentificacionRepartidor() {
            Swal.fire({
                title: 'Acceso a Fastorder Pe',
                html: `
                    <div style="text-align: center; font-family: 'Plus Jakarta Sans', sans-serif;">
                        <div style="width: 60px; height: 60px; border-radius: 50%; background: #f8fafc; border: 1px solid #e2e8f0; display: inline-flex; align-items: center; justify-content: center; margin-bottom: 12px;">
                            <img src="${ctx}/assets/images/moto-delivery.png" style="width: 32px; height: 32px; object-fit: contain;">
                        </div>
                        <p style="color: #475569; font-size: 14px; margin-bottom: 16px; line-height: 1.5;">
                            Ingresa el <strong>correo electrónico de Google</strong> con el que te registraste en <em>"Reparte con nosotros"</em>:
                        </p>
                        <input type="email" id="inputCorreoRepartidor" class="swal2-input" placeholder="ejemplo@gmail.com" style="width: 85%; font-size: 14.5px; border-radius: 999px; margin: 0 auto;">
                    </div>
                `,
                showCancelButton: true,
                confirmButtonText: 'Verificar e Ingresar',
                cancelButtonText: 'Cancelar',
                confirmButtonColor: '#0000ff',
                focusConfirm: false,
                preConfirm: function() {
                    var correo = document.getElementById('inputCorreoRepartidor').value;
                    if (!correo || !correo.includes('@')) {
                        Swal.showValidationMessage('Por favor ingresa un correo electrónico válido');
                        return false;
                    }
                    return correo.trim();
                }
            }).then(function(result) {
                if (result.isConfirmed && result.value) {
                    verificarCuentaRepartidor(result.value);
                }
            });
        }

        function verificarCuentaRepartidor(correo) {
            Swal.fire({
                title: 'Verificando repartidor...',
                text: 'Consultando registro oficial de Fastorder Pe',
                allowOutsideClick: false,
                didOpen: function() {
                    Swal.showLoading();
                }
            });

            var params = new URLSearchParams();
            params.append('email', correo);

            fetch('${ctx}/repartidor/verificar', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: params.toString()
            })
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data.registrado) {
                    Swal.fire({
                        icon: 'success',
                        title: '¡Acceso Autorizado!',
                        text: 'Bienvenido a Fastorder Pe. Redirigiendo a tu panel de repartidor...',
                        timer: 1500,
                        showConfirmButton: false
                    }).then(function() {
                        window.location.href = data.redirect || '${ctx}/repartidor';
                    });
                } else {
                    mostrarAccesoDenegado(data.email || correo, data.mensaje);
                }
            })
            .catch(function(err) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error de conexión',
                    text: 'No se pudo verificar el registro: ' + err.message
                });
            });
        }

        function mostrarAccesoDenegado(correo, mensaje) {
            Swal.fire({
                icon: 'error',
                title: '⛔ Acceso Denegado a Fastorder Pe',
                html: `
                    <div style="text-align: center; font-size: 14px; color: #475569; font-family: 'Plus Jakarta Sans', sans-serif;">
                        <p style="margin-bottom: 12px; line-height: 1.5;">
                            La cuenta <strong>` + (correo || '') + `</strong> aún <strong>NO</strong> se encuentra registrada como repartidor.
                        </p>
                        <div style="background: #fef2f2; border: 1px solid #fecaca; color: #991b1b; padding: 12px; border-radius: 12px; margin-bottom: 16px; font-size: 13px; text-align: left;">
                            <i class="fa-solid fa-triangle-exclamation me-1"></i>Para participar y acceder a la plataforma Fastorder Pe, debes completar y enviar primero el formulario de requisitos en <strong>"Reparte con nosotros"</strong>.
                        </div>
                    </div>
                `,
                showCancelButton: true,
                confirmButtonText: 'Rellenar Formulario de Repartidor',
                cancelButtonText: 'Entendido',
                confirmButtonColor: '#0000ff'
            }).then(function(btn) {
                if (btn.isConfirmed) {
                    window.location.href = '${ctx}/cliente#repartidor-registro';
                }
            });
        }
    </script>

    <c:if test="${not empty sessionScope.flashMsg}">
        <script>
            document.addEventListener("DOMContentLoaded", function() {
                Swal.fire({
                    html: `
                        <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; padding-top: 10px;">
                            <div style="width: 80px; height: 80px; display: inline-flex; align-items: center; justify-content: center; margin-bottom: 18px; line-height: 0;">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" preserveAspectRatio="xMidYMid meet" fill="none" width="100%" height="100%">
                                  <rect x="0" y="0" width="24" height="24" rx="2.250" ry="2.250" fill="transparent"/>
                                  <g transform="translate(0.75, 0.75) scale(0.9375)">
                                    <g transform="translate(12, 12) rotate(0) scale(1, 1) translate(-12, -12)" stroke="#df1212" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                      <g class="icon-anim-container icon-anim-group">
                                        <path d="M15 9L9 15M9 9L15 15M22 12C22 17.5228 17.5228 22 12 22C6.47715 22 2 17.5228 2 12C2 6.47715 6.47715 2 12 2C17.5228 2 22 6.47715 22 12Z" stroke="#df1212"/>
                                      </g>
                                    </g>
                                  </g>
                                </svg>
                            </div>
                            <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 24px; font-weight: 800; color: #0f172a; margin: 0 0 10px 0; letter-spacing: -0.02em;">
                                ${sessionScope.flashTipo == 'error' ? 'Acceso denegado' : 'Aviso'}
                            </h3>
                            <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 15px; font-weight: 500; color: #64748b; margin: 0 0 26px 0; line-height: 1.5; text-align: center;">
                                ${fn:escapeXml(sessionScope.flashMsg)}
                            </p>
                        </div>
                    `,
                    confirmButtonText: "Entendido",
                    customClass: {
                        popup: 'fastorder-swal-popup',
                        confirmButton: 'fastorder-swal-btn'
                    },
                    buttonsStyling: false
                });
            });
        </script>
        <c:remove var="flashMsg" scope="session" />
        <c:remove var="flashTipo" scope="session" />
    </c:if>

</body>
</html>
