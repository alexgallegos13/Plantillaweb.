<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <c:set var="ctx" value="${pageContext.request.contextPath}" />

        <!-- =======================================================================
     MÓDULO COMPLETO: FASTORDER BUSINESS ADMIN (PORTAL DE AFILIACIÓN Y PUBLICACIÓN)
     ======================================================================= -->
        <style>
            .fo-biz-screen {
                display: none !important;
            }

            .fo-biz-screen.active {
                display: block !important;
            }

            #foBizScreenLanding.fo-biz-screen.active {
                display: flex !important;
            }

            /* Modo Oscuro para Dashboard y Mi Cuenta */
            .fo-biz-dark-theme {
                background: #0f172a !important;
                color: #f1f5f9 !important;
            }

            .fo-biz-dark-theme h1,
            .fo-biz-dark-theme h2,
            .fo-biz-dark-theme strong,
            .fo-biz-dark-theme .fo-biz-profile-card-title,
            .fo-biz-dark-theme th,
            .fo-biz-dark-theme #foBizDashAccIcon,
            .fo-biz-dark-theme #foBizDashPanelTiendas span {
                color: #f8fafc !important;
            }

            .fo-biz-dark-theme .fo-biz-profile-card,
            .fo-biz-dark-theme .fo-biz-dash-card,
            .fo-biz-dark-theme .fo-biz-dash-surface {
                background: #1e293b !important;
                border-color: #334155 !important;
                color: #e2e8f0 !important;
            }

            .fo-biz-dark-theme .fo-biz-dash-btn-outline {
                background: #1e293b !important;
                border-color: #334155 !important;
                color: #e2e8f0 !important;
            }

            .fo-biz-dark-theme #foBizThemeToggleBtn,
            .fo-biz-dark-theme .fo-biz-user-dropdown-wrap>button {
                color: #e2e8f0 !important;
            }

            .fo-biz-dark-theme input,
            .fo-biz-dark-theme select {
                background: #0f172a !important;
                border-color: #334155 !important;
                color: #f8fafc !important;
            }

            .fo-biz-dark-theme tbody tr {
                background: #0f172a !important;
            }

            .fo-biz-dark-theme tbody tr:hover {
                background: #273449 !important;
            }

            .fo-biz-dark-theme .fo-biz-dash-banner {
                background: #172554 !important;
                border-color: #1e3a8a !important;
            }

            .fo-biz-dark-theme .fo-biz-dash-banner div {
                color: #e2e8f0 !important;
            }

            .fo-biz-screen.active {
                display: block !important;
            }

            #foBizScreenLanding.fo-biz-screen.active {
                display: flex !important;
            }

            /* Filas de Tiendas con efecto hover y selección color plomo (#f3f4f6) */
            #foBizStoresTableBody tr {
                transition: background-color 0.15s ease;
                cursor: pointer;
            }

            #foBizStoresTableBody tr:hover {
                background-color: #f3f4f6 !important;
            }

            #foBizStoresTableBody tr.selected,
            #foBizStoresTableBody tr.active {
                background-color: #f3f4f6 !important;
            }

            .fo-biz-dark-theme #foBizStoresTableBody tr:hover,
            .fo-biz-dark-theme #foBizStoresTableBody tr.selected {
                background-color: #1e293b !important;
            }

            @keyframes foSpin {
                0% { transform: rotate(0deg); }
                100% { transform: rotate(360deg); }
            }
            .fo-spin {
                animation: foSpin 0.75s linear infinite;
                transform-origin: center;
            }

            /* Estilos del Clon de Sucursal / Gestor de Tienda (Llamafood Clone 10/10 EXACTO DEVTOOLS) */
            .fo-branch-module-list {
                display: flex !important;
                flex-direction: column !important;
                gap: 6px !important; /* Separación exacta de módulos como en Imagen 2 */
            }

            .fo-branch-nav-item {
                display: flex;
                align-items: center;
                width: 272px !important;
                height: 40px !important;
                min-height: 40px !important;
                gap: 12px;
                padding: 8px 12px !important; /* Padding exacto de DevTools (p-2) */
                font-family: 'Inter', "Inter Fallback", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif !important;
                font-size: 15px !important; /* 15-16px Inter exacto */
                font-weight: 500 !important;
                line-height: 24px !important;
                color: #374151 !important; /* text-gray-700 */
                border-radius: 8px !important; /* rounded-lg */
                text-decoration: none;
                transition: all 0.15s ease;
                margin-bottom: 6px !important; /* Separación clara y espaciada entre módulos */
                cursor: pointer;
                box-sizing: border-box !important;
            }

            .fo-branch-nav-item svg {
                width: 20px !important;
                height: 20px !important;
                flex-shrink: 0;
            }

            .fo-branch-nav-item:hover {
                background-color: #f3f4f6 !important; /* bg-gray-100 */
                color: #111827 !important;
            }

            .fo-branch-nav-item.active {
                background-color: #f3f4f6 !important; /* #F3F4F6 bg-gray-100 exacto de DevTools */
                color: #2563eb !important; /* #2563EB text-blue-600 exacto de DevTools */
                font-weight: 600 !important;
            }

            .fo-branch-subnav-item {
                display: flex;
                align-items: center;
                width: 240px;
                height: 36px;
                gap: 10px;
                padding: 6px 10px !important;
                font-family: 'Inter', "Inter Fallback", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif !important;
                font-size: 14.5px !important;
                font-weight: 500;
                color: #4b5563;
                border-radius: 6px;
                text-decoration: none;
                transition: all 0.15s ease;
                margin-bottom: 2px;
                cursor: pointer;
                box-sizing: border-box;
            }

            .fo-branch-subnav-item svg {
                width: 17px !important;
                height: 17px !important;
                flex-shrink: 0;
            }

            .fo-branch-subnav-item:hover {
                background-color: #f3f4f6 !important;
                color: #111827;
            }

            .fo-branch-subnav-item.active {
                background-color: #f3f4f6 !important;
                color: #2563eb !important;
                font-weight: 600;
            }

            .fo-branch-tab-content {
                display: none !important;
            }

            .fo-branch-tab-content.active {
                display: flex !important;
                flex-direction: column;
                gap: 24px; /* space-y-6 exacto de DevTools */
                padding: 16px !important; /* p-4 exacto de DevTools (16px) */
                width: 100%;
                box-sizing: border-box;
            }
        </style>

        <div id="modalInfoNegocio" class="fo-biz-portal-wrapper" style="display: none;">

                <!-- ===================================================================
         VISTA 1: LANDING FASTORDER BUSINESS ADMIN (business.fastorder.pe)
         =================================================================== -->
                <div id="foBizScreenLanding" class="fo-biz-screen active fo-biz-landing-fullscreen"
                    style="background-image: linear-gradient(90deg, rgba(8, 12, 26, 0.88) 0%, rgba(10, 16, 36, 0.65) 45%, rgba(0, 0, 0, 0.20) 100%), url('${ctx}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_yv8pb0yv8pb0yv8p.jpeg');">

                    <!-- Header Superior Business -->
                    <header class="fo-biz-header fo-biz-header-transparent">
                        <div class="fo-biz-header-left">
                            <div class="fo-biz-brand" onclick="foBizClose();" title="Volver a Fastorder">
                                <img src="${ctx}/assets/images/fastorder_logo.svg" alt="Fastorder"
                                    class="fo-biz-brand-logo-img">
                                <div class="fo-biz-brand-text">
                                    <span class="fo-biz-brand-name">FASTORDER</span>
                                    <span class="fo-biz-brand-sub">ADMIN</span>
                                </div>
                            </div>
                        </div>

                        <div class="fo-biz-header-right" style="display: flex; align-items: center; gap: 14px;">
                            <!-- Botón Iniciar Sesión con Dropdown (Administrador / Driver) -->
                            <div class="fo-biz-dropdown-wrapper" id="foBizLoginDropdownWrap">
                                <button type="button" class="fo-biz-btn-signin-orange"
                                    onclick="foBizToggleLoginMenu(event);">
                                    <span>Iniciar Sesión</span>
                                    <i class="fa-solid fa-chevron-down" style="font-size: 11px;"></i>
                                </button>
                                <div class="fo-biz-dropdown-menu" id="foBizLoginDropdown">
                                    <a href="javascript:void(0);" onclick="foBizSelectLogin('admin');">
                                        <i class="fa-solid fa-user-tie"></i>
                                        <span>Administrador</span>
                                    </a>
                                </div>
                            </div>

                            <!-- Botón Cerrar Portal -->
                            <button type="button" class="fo-biz-btn-close fo-biz-btn-close-light"
                                onclick="foBizClose();" title="Cerrar y volver a Fastorder">
                                <i class="fa-solid fa-xmark"></i>
                            </button>
                        </div>
                    </header>

                    <!-- Contenido Central: Ocupa toda la pantalla -->
                    <main class="fo-biz-main-landing-full">
                        <div class="fo-biz-container-full">
                            <div class="fo-biz-hero-content-full">
                                <h1 class="fo-biz-hero-title">
                                    ¡Llega a más clientes, llega más lejos!
                                </h1>
                                <p class="fo-biz-hero-subtitle">
                                    Los tiempos cambian, y la forma de atraer clientes, también.
                                </p>
                                <button type="button" class="fo-biz-btn-register-cta blue"
                                    onclick="foBizShowScreen('register');">
                                    <span>Registrarse</span>
                                </button>
                            </div>
                        </div>
                    </main>

                </div>

                <!-- ===================================================================
         VISTA 1.5: INICIAR SESIÓN (ADMINISTRADOR DE NEGOCIO / DELIVERY)
         =================================================================== -->
                <div id="foBizScreenLogin" class="fo-biz-screen">
                    <div class="fo-biz-auth-container">

                        <div class="fo-biz-auth-header-bar">
                            <a href="javascript:void(0);" onclick="foBizShowScreen('landing');"
                                class="fo-biz-back-link">
                                <i class="fa-solid fa-arrow-left"></i>
                                <span>Volver</span>
                            </a>
                            <button type="button" class="fo-biz-btn-close" onclick="foBizClose();" title="Cerrar">
                                <i class="fa-solid fa-xmark"></i>
                            </button>
                        </div>

                        <div class="fo-biz-auth-card"
                            style="max-width: 430px; padding: 34px 32px; border-radius: 18px; box-shadow: 0 14px 40px rgba(15, 23, 42, 0.08); border: 1px solid #e2e8f0;">
                            <div style="margin-bottom: 22px;">
                                <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 8px;">
                                    <img src="${ctx}/assets/images/fastorder_logo.svg" alt="Fastorder"
                                        style="width: 30px; height: 30px; object-fit: contain;">
                                    <h2 id="foBizLoginTitle"
                                        style="margin: 0; font-size: 21px; font-weight: 800; color: #0f172a; letter-spacing: -0.3px;">
                                        Iniciar Sesión - Administrador</h2>
                                </div>
                                <p id="foBizLoginSubtitle"
                                    style="margin: 0; font-size: 13.5px; color: #64748b; line-height: 1.5;">Ingresa con
                                    el
                                    correo electrónico y contraseña de tu negocio registrado.</p>
                            </div>

                            <form id="foBizLoginForm" onsubmit="foBizHandlePortalLogin(event);">
                                <input type="hidden" id="foBizLoginTipo" value="admin">

                                <div class="fo-biz-input-group" style="margin-bottom: 16px;">
                                    <label
                                        style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 6px;">Correo
                                        electrónico *</label>
                                    <input type="email" id="foBizLoginEmail" placeholder="tu@correo.com" required
                                        autocomplete="email"
                                        style="width: 100%; padding: 11px 14px; border: 1.5px solid #cbd5e1; border-radius: 10px; font-size: 14px; outline: none; transition: border-color 0.2s;">
                                </div>

                                <div class="fo-biz-input-group" style="margin-bottom: 18px;">
                                    <label
                                        style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 6px;">Contraseña
                                        *</label>
                                    <div style="position: relative;">
                                        <input type="password" id="foBizLoginPass" placeholder="••••••••" required
                                            autocomplete="current-password"
                                            style="width: 100%; padding: 11px 42px 11px 14px; border: 1.5px solid #cbd5e1; border-radius: 10px; font-size: 14px; outline: none; transition: border-color 0.2s;">
                                        <button type="button" onclick="foBizTogglePass('foBizLoginPass');"
                                            style="position: absolute; right: 12px; top: 50%; transform: translateY(-50%); background: none; border: none; color: #64748b; cursor: pointer; padding: 4px;">
                                            <i class="fa-regular fa-eye"></i>
                                        </button>
                                    </div>
                                </div>

                                <div id="foBizLoginError"
                                    style="display: none; margin-bottom: 14px; padding: 10px 12px; background: #fef2f2; border: 1px solid #fecaca; border-radius: 10px; color: #b91c1c; font-size: 13px; font-weight: 600; align-items: center; gap: 8px;">
                                    <i class="fa-solid fa-circle-xmark" style="color: #dc2626;"></i>
                                    <span id="foBizLoginErrorText">Credenciales incorrectas.</span>
                                </div>

                                <button type="submit" id="foBizLoginSubmitBtn"
                                    style="width: 100%; background: #0050FF; color: #ffffff; padding: 13px; border-radius: 10px; font-weight: 750; font-size: 15px; border: none; cursor: pointer; box-shadow: 0 4px 14px rgba(0, 80, 255, 0.25); transition: background 0.2s;">
                                    <span>Ingresar</span>
                                </button>
                            </form>
                        </div>

                    </div>
                </div>

                <!-- ===================================================================
         VISTA 2: FORMULARIO DE REGISTRO (CREAR CUENTA NEGOCIO - IMAGEN 3)
         =================================================================== -->
                <div id="foBizScreenRegister" class="fo-biz-screen">
                    <div class="fo-biz-auth-container">

                        <div class="fo-biz-auth-header-bar">
                            <a href="javascript:void(0);" onclick="foBizShowScreen('landing');"
                                class="fo-biz-back-link">
                                <i class="fa-solid fa-arrow-left"></i>
                                <span>Volver al inicio de sesión</span>
                            </a>
                            <button type="button" class="fo-biz-btn-close-sm" onclick="foBizClose();">
                                <i class="fa-solid fa-xmark"></i>
                            </button>
                        </div>

                        <div class="fo-biz-auth-card"
                            style="max-width: 520px; margin: 20px auto 40px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 32px; box-shadow: 0 10px 30px rgba(15, 23, 42, 0.06);">
                            <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 8px;">
                                <div style="width: 38px; height: 38px; border-radius: 10px; background: #0050FF; display: flex; align-items: center; justify-content: center; color: #fff; font-size: 18px;">
                                    <i class="fa-solid fa-fire-flame-curved"></i>
                                </div>
                                <h2 style="font-size: 24px; font-weight: 850; color: #0f172a; margin: 0;">Crear cuenta</h2>
                            </div>
                            <p style="font-size: 14px; color: #64748b; margin: 0 0 22px 0;">
                                Regístrate para administrar tu negocio en Fastorder.
                            </p>

                            <form id="foBizRegisterForm" onsubmit="foBizHandleRegister(event);">
                                <div class="fo-biz-form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px;">
                                    <div class="fo-biz-input-group">
                                        <label>Nombre *</label>
                                        <input type="text" id="foBizRegNombre" placeholder="Alex" value="Alex" required>
                                    </div>
                                    <div class="fo-biz-input-group">
                                        <label>Apellido *</label>
                                        <input type="text" id="foBizRegApellido" placeholder="Inga" value="Inga" required>
                                    </div>
                                </div>

                                <div class="fo-biz-input-group">
                                    <label>Correo electrónico *</label>
                                    <input type="email" id="foBizRegEmail" placeholder="correo@ejemplo.com"
                                        value="gallegosingaa@gmail.com" oninput="foBizValidateGoogleEmail();" required>
                                </div>

                                <div class="fo-biz-input-group">
                                    <label>Número de teléfono *</label>
                                    <div class="fo-biz-phone-input" style="display: flex; gap: 8px;">
                                        <span class="fo-biz-flag-prefix"
                                            style="padding: 9px 12px; background: #f1f5f9; border: 1px solid #cbd5e1; border-radius: 8px; font-weight: 700; font-size: 14px; display: inline-flex; align-items: center; gap: 8px; user-select: none;">
                                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 480"
                                                style="width: 22px; height: 16px; border-radius: 2px; box-shadow: 0 0 1px rgba(0,0,0,0.3); display: inline-block;">
                                                <path fill="#D91023" d="M0 0h640v480H0z" />
                                                <path fill="#fff" d="M213.3 0h213.4v480H213.3z" />
                                            </svg>
                                            <span>+51</span>
                                        </span>
                                        <input type="tel" id="foBizRegTelefono" placeholder="9XXXXXXXX" inputmode="numeric"
                                            maxlength="9" oninput="foBizPhoneChanged();" style="flex: 1;" required>
                                    </div>
                                </div>

                                <div class="fo-biz-wa-notice"
                                    style="background: #f0fdf4; border: 1px solid #bbf7d0; color: #166534; padding: 12px 14px; border-radius: 8px; font-size: 13px; display: flex; align-items: flex-start; gap: 10px; margin: 12px 0;">
                                    <i class="fa-brands fa-whatsapp" style="font-size: 18px; color: #16a34a; margin-top: 2px;"></i>
                                    <span>Verificaremos tu número con un código por WhatsApp. El email sigue siendo tu identificador de cuenta.</span>
                                </div>

                                <div class="fo-biz-wa-actions" style="margin-bottom: 12px;">
                                    <button type="button" id="foBizBtnSendWa" class="fo-biz-btn-wa-code"
                                        onclick="foBizSendWaCode();"
                                        style="width: 100%; padding: 12px; background: #e2e8f0; color: #1e293b; border: 1px solid #cbd5e1; border-radius: 8px; font-weight: 750; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 8px; transition: all 0.2s ease;">
                                        <i class="fa-brands fa-whatsapp" style="color: #16a34a; font-size: 18px;"></i>
                                        <span id="foBizWaBtnText">Enviar código (WhatsApp)</span>
                                    </button>
                                </div>

                                <div class="fo-biz-input-group" id="foBizWaCodeGroup">
                                    <label>Código de verificación (WhatsApp) *</label>
                                    <div style="position: relative;">
                                        <input type="text" id="foBizRegCode" placeholder="Ingresa el código de 6 dígitos"
                                            value="" maxlength="6" inputmode="numeric" autocomplete="one-time-code"
                                            oninput="foBizValidateCodeInput();" disabled
                                            style="font-weight: 700; letter-spacing: 3px; font-size: 16px; padding-right: 42px;"
                                            required>
                                        <div id="foBizCodeStatusIcon"
                                            style="position: absolute; right: 14px; top: 12px; font-size: 18px; display: none;">
                                        </div>
                                    </div>
                                    <div id="foBizLockoutAlert"
                                        style="display: none; margin-top: 8px; padding: 8px 12px; background: #fef2f2; border: 1px solid #fecaca; border-radius: 8px; color: #b91c1c; font-size: 13px; font-weight: 600; align-items: center; gap: 8px;">
                                        <i class="fa-solid fa-clock" style="font-size: 16px; color: #dc2626;"></i>
                                        <span>Superaste los 3 intentos. Por seguridad, espera <strong id="foBizLockCountdown"
                                                style="color: #991b1b; font-size: 14px;">04:00</strong> para reintentar.</span>
                                    </div>
                                </div>

                                <div class="fo-biz-form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px;">
                                    <div class="fo-biz-input-group" style="position: relative;">
                                        <label>Contraseña *</label>
                                        <input type="password" id="foBizRegPass" placeholder="••••••••" value="12345678" required>
                                        <button type="button" onclick="foBizTogglePass('foBizRegPass');"
                                            style="position: absolute; right: 12px; top: 35px; background: none; border: none; color: #64748b; cursor: pointer;">
                                            <i class="fa-regular fa-eye"></i>
                                        </button>
                                    </div>
                                    <div class="fo-biz-input-group">
                                        <label>Confirmar contraseña *</label>
                                        <input type="password" id="foBizRegPass2" placeholder="••••••••" value="12345678" required>
                                    </div>
                                </div>

                                <button type="submit" class="fo-biz-btn-submit-main"
                                    style="width: 100%; margin-top: 14px; background: #0050FF; color: #ffffff; padding: 12px; border-radius: 8px; font-weight: 800; border: none; cursor: pointer;">
                                    <span>Crear cuenta</span>
                                </button>
                            </form>

                            <div class="fo-biz-auth-footer"
                                style="text-align: center; margin-top: 16px; font-size: 13.5px; color: #64748b;">
                                <span>¿Ya tienes cuenta?</span>
                                <a href="${ctx}/login"
                                    style="color: #0050FF; font-weight: 750; text-decoration: none; margin-left: 6px;">Ir al
                                    inicio de sesión</a>
                            </div>
                        </div>

                    </div>
                </div>

                <!-- ===================================================================
         VISTA 3: DASHBOARD PRINCIPAL
         =================================================================== -->
                <div id="foBizScreenMisNegocios" class="fo-biz-screen" style="display: none !important;"
                    style="background: #ffffff; min-height: 100vh; font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;">
                    <div style="max-width: 1380px; margin: 0 auto; padding: 36px 40px 70px 40px;">

                        <!-- Fila 1: Saludo y Botones Superiores -->
                        <div style="display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 18px; margin-bottom: 24px;">
                            <h1 id="foBizDashGreeting"
                                style="font-size: 34px; font-weight: 850; color: #0f172a; margin: 0; letter-spacing: -0.6px;">
                                ¡Hola, Alex!</h1>

                            <div style="display: flex; align-items: center; gap: 12px;">
                                <button type="button" onclick="foBizOpenPaymentReport();" class="fo-biz-dash-btn-outline"
                                    style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 8px; padding: 10px 18px; font-size: 14.5px; font-weight: 600; color: #334155; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                    <i class="fa-regular fa-credit-card" style="color: #475569; font-size: 15px;"></i>
                                    <span>Metodos de Pago</span>
                                </button>

                                <button type="button" onclick="foBizOpenEvents();" class="fo-biz-dash-btn-outline"
                                    style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 8px; padding: 10px 18px; font-size: 14.5px; font-weight: 600; color: #334155; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                    <i class="fa-regular fa-calendar" style="color: #475569; font-size: 15px;"></i>
                                    <span>FastorderEventos</span>
                                </button>

                                <button type="button" id="foBizThemeToggleBtn" onclick="foBizToggleTheme();"
                                    title="Cambiar tema claro / oscuro"
                                    style="background: none; border: none; color: #475569; cursor: pointer; padding: 8px 10px; font-size: 17px;">
                                    <i id="foBizThemeToggleIcon" class="fa-regular fa-sun"></i>
                                </button>

                                <div class="fo-biz-user-dropdown-wrap" style="position: relative;">
                                    <button type="button" onclick="foBizToggleUserMenu(event);"
                                        style="background: none; border: none; color: #334155; font-size: 15px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; padding: 8px 10px;">
                                        <i class="fa-regular fa-user" style="font-size: 16px; color: #475569;"></i>
                                        <span class="fo-biz-user-name">Mi Cuenta</span>
                                        <i class="fa-solid fa-chevron-down" style="font-size: 11px; color: #64748b;"></i>
                                    </button>
                                    <div class="fo-biz-user-dropdown-menu" id="foBizUserDropdown1">
                                        <a href="javascript:void(0);" onclick="foBizShowScreen('profile');"><i class="fa-regular fa-user"></i> Mi Cuenta</a>
                                        <div class="fo-biz-dropdown-divider"></div>
                                        <a href="javascript:void(0);" onclick="foBizClose();" style="color: #ef4444;"><i class="fa-solid fa-arrow-right-from-bracket"></i> Salir a Fastorder</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Fila 2: Banner Azul Claro Entrar a FastorderEventos -->
                        <div onclick="foBizOpenEvents();" class="fo-biz-dash-banner"
                            style="background: #eff6ff; border: 1px solid #dbeafe; border-radius: 12px; padding: 18px 24px; display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; cursor: pointer; transition: background 0.15s;">
                            <div style="display: flex; align-items: center; gap: 16px;">
                                <div style="width: 46px; height: 46px; border-radius: 10px; background: #1d4ed8; color: #ffffff; display: flex; align-items: center; justify-content: center; font-size: 19px;">
                                    <i class="fa-regular fa-calendar"></i>
                                </div>
                                <div>
                                    <div style="font-size: 16px; font-weight: 700; color: #0f172a; margin-bottom: 3px;">Entrar a FastorderEventos</div>
                                    <div style="font-size: 14px; color: #2563eb;">Eventos, tickets vendidos y validación de entradas</div>
                                </div>
                            </div>
                            <i class="fa-solid fa-chevron-right" style="font-size: 14px; color: #2563eb;"></i>
                        </div>

                        <!-- Barra de búsqueda y acciones (Exacto a Imagen 2) -->
                        <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 14px; margin-bottom: 24px;">
                            <div style="flex: 1; max-width: 520px; position: relative;">
                                <i class="fa-solid fa-magnifying-glass" style="position: absolute; left: 14px; top: 13px; color: #94a3b8;"></i>
                                <input type="text" id="foBizSearchInput" placeholder="Buscar negocios y proyectos" oninput="foBizFilterStores();"
                                    style="width: 100%; padding: 10px 14px 10px 38px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; background: #ffffff;">
                            </div>
                            <div style="display: flex; align-items: center; gap: 10px;">
                                <button type="button" class="fo-biz-dash-btn-outline"
                                    style="background: #ffffff; border: 1px solid #cbd5e1; border-radius: 8px; padding: 8px 12px; font-size: 13.5px; font-weight: 600; color: #0f172a; cursor: pointer; display: flex; align-items: center; gap: 8px;">
                                    <span>Sort by: <strong>Default</strong></span>
                                    <i class="fa-solid fa-chevron-down" style="font-size: 11px; color: #64748b;"></i>
                                </button>
                                <button type="button" class="fo-biz-dash-btn-outline"
                                    style="background: #ffffff; border: 1px solid #cbd5e1; border-radius: 8px; padding: 10px 16px; font-size: 13.5px; font-weight: 600; color: #0f172a; cursor: pointer;">
                                    Reordenar
                                </button>
                                <button type="button" onclick="foBizOpenNewStoreModal();"
                                    style="padding: 10px 22px; background: #0050FF; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 750; cursor: pointer; box-shadow: 0 4px 12px rgba(0, 80, 255, 0.25);">
                                    Nueva Tienda
                                </button>
                            </div>
                        </div>

                        <!-- Tabs de Secciones (Exacto a Imagen 2) -->
                        <div style="display: flex; gap: 32px; border-bottom: 1px solid #e2e8f0; margin-bottom: 24px; position: relative;">
                            <button type="button" class="fo-biz-tab-btn active" id="tabMisTiendas" onclick="foBizSetTab('tiendas');"
                                style="padding: 10px 4px 14px; font-size: 15px; font-weight: 800; color: #0050FF; border: none; border-bottom: 2px solid #0050FF; border-radius: 0 !important; background: none; cursor: pointer; margin-bottom: -1px; transition: all 0.15s ease;">
                                Mis Tiendas
                            </button>
                            <button type="button" class="fo-biz-tab-btn" id="tabMisOrgs" onclick="foBizSetTab('orgs');"
                                style="padding: 10px 4px 14px; font-size: 15px; font-weight: 700; color: #64748b; border: none; border-bottom: 2px solid transparent; border-radius: 0 !important; background: none; cursor: pointer; margin-bottom: -1px; transition: all 0.15s ease;">
                                Mis Organizaciones
                            </button>
                        </div>

                        <!-- Contenedor: Mis Tiendas (Diseño exacto Imagen 2) -->
                        <div id="foBizStoresTableContainer" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; overflow: hidden; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                            <div style="padding: 18px 24px; border-bottom: 1px solid #f1f5f9; display: flex; align-items: center; gap: 10px;">
                                <i class="fa-solid fa-chevron-down" style="font-size: 12px; color: #0f172a;"></i>
                                <strong style="font-size: 16px; color: #0f172a; font-weight: 800;">Mis Tiendas</strong>
                            </div>
                            <table style="width: 100%; border-collapse: collapse; text-align: left; font-size: 13.5px;">
                                <thead>
                                    <tr style="border-bottom: 1px solid #e2e8f0; color: #0f172a; font-weight: 700; background: #ffffff;">
                                        <th style="padding: 14px 24px; font-weight: 700;">Tienda</th>
                                        <th style="padding: 14px 16px; font-weight: 700;">Venta Mes</th>
                                        <th style="padding: 14px 16px; font-weight: 700;">Calificacion</th>
                                        <th style="padding: 14px 16px; font-weight: 700;">Aceptación</th>
                                        <th style="padding: 14px 16px; font-weight: 700;">Tiempo Prep</th>
                                        <th style="padding: 14px 16px; font-weight: 700;">No Driver</th>
                                        <th style="padding: 14px 24px; font-weight: 700;">Despacho</th>
                                    </tr>
                                </thead>
                                <tbody id="foBizStoresTableBody">
                                    <tr class="fo-biz-store-row" style="border-bottom: 1px solid #f1f5f9; cursor: pointer; transition: background-color 0.15s ease;" onclick="foBizSelectStoreRow(this, 'chifa', 'Chifa', 'Jr. Sucre 183, Huancayo');">
                                        <td style="padding: 16px 24px;">
                                            <div style="display: flex; align-items: center; gap: 10px;">
                                                <span style="display: inline-block; width: 8px; height: 8px; border-radius: 50%; background: #9ca3af;"></span>
                                                <div>
                                                    <strong style="color: #0f172a; display: block; font-size: 14px; font-weight: 700;">chifa</strong>
                                                    <span style="color: #64748b; font-size: 12px;">Jr. Sucre 183, Huancayo</span>
                                                </div>
                                            </div>
                                        </td>
                                        <td style="padding: 16px 16px; color: #0f172a; font-weight: 600;">0.00</td>
                                        <td style="padding: 16px 16px; color: #64748b;"></td>
                                        <td style="padding: 16px 16px; color: #64748b;"></td>
                                        <td style="padding: 16px 16px; color: #16a34a; font-weight: 600;">0m</td>
                                        <td style="padding: 16px 16px; color: #16a34a; font-weight: 600;">N/As</td>
                                        <td style="padding: 16px 24px; color: #16a34a; font-weight: 600;">N/Am</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>

                        <!-- Vista: Mis Organizaciones (Exacto a Imagen 2) -->
                        <div id="foBizOrgsViewContainer" style="display: none;">
                            <div style="display: flex; align-items: center; gap: 8px; color: #0050FF; font-weight: 800; font-size: 16px; margin-bottom: 18px;">
                                <i class="fa-solid fa-building" style="font-size: 16px;"></i>
                                <span>Mis Organizaciones</span>
                            </div>

                            <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 24px 28px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                <h3 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 20px;">Organizations</h3>
                                <table style="width: 100%; border-collapse: collapse; text-align: left; font-size: 13.5px;">
                                    <thead>
                                        <tr style="border-bottom: 1px solid #e2e8f0; color: #0f172a; font-weight: 700;">
                                            <th style="padding: 12px 16px; font-weight: 700; width: 15%;">ID</th>
                                            <th style="padding: 12px 16px; font-weight: 700; width: 35%;">Organization</th>
                                            <th style="padding: 12px 16px; font-weight: 700; width: 30%;">Razon Social</th>
                                            <th style="padding: 12px 16px; font-weight: 700; width: 20%;">RUC</th>
                                        </tr>
                                    </thead>
                                    <tbody id="foBizOrgsTableBody">
                                    </tbody>
                                </table>
                            </div>
                        </div>

                    </div>
                </div>

                <div id="foBizScreenProfile" class="fo-biz-screen">

                                        <main class="fo-biz-dash-body" style="background: #ffffff;">
                                            <div class="fo-biz-profile-container">

                                                <div class="fo-biz-profile-breadcrumb" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                                                    <a href="javascript:void(0);" onclick="foBizShowScreen('dashboard');" style="color: #475569; font-size: 14px; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center; gap: 6px;">
                                                        <i class="fa-solid fa-arrow-left"></i>
                                                        <span>Volver a Mis Negocios</span>
                                                    </a>
                                                    <button type="button" onclick="foBizClose();" title="Cerrar" style="background: #f1f5f9; border: 1px solid #e2e8f0; width: 34px; height: 34px; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: #64748b; cursor: pointer; transition: all 0.2s;">
                                                        <i class="fa-solid fa-xmark"></i>
                                                    </button>
                                                </div>

                                                <div class="fo-biz-profile-header">
                                                    <h1>Mi Cuenta</h1>
                                                    <p>Gestiona tu información de perfil y configuración de cuenta.</p>
                                                </div>

                                                <!-- Tarjeta 1: Información del Perfil -->
                                                <div class="fo-biz-profile-card">
                                                    <div class="fo-biz-profile-card-title">
                                                        <i class="fa-regular fa-user" style="color: #64748b;"></i>
                                                        <span>Información del Perfil</span>
                                                    </div>
                                                    <div class="fo-biz-profile-card-sub">
                                                        Tu información personal y detalles de la cuenta.
                                                    </div>

                                                    <div
                                                        style="display: flex; align-items: center; gap: 18px; margin-bottom: 24px;">
                                                        <div class="fo-biz-avatar-circle-lg">AI</div>
                                                        <div>
                                                            <div style="display: flex; align-items: center; gap: 10px;">
                                                                <strong style="font-size: 18px; color: #0f172a;">Alex
                                                                    Inga</strong>
                                                                <span class="fo-biz-badge-active-green">Activo</span>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div
                                                        style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 16px;">
                                                        <div>
                                                            <span
                                                                style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">✉
                                                                Correo Electrónico</span>
                                                            <strong
                                                                style="font-size: 14px; color: #0f172a;">gallegosingaa@gmail.com</strong>
                                                        </div>
                                                        <div>
                                                            <span
                                                                style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">🪪
                                                                DNI</span>
                                                            <span style="font-size: 14px; color: #475569;">No
                                                                especificado</span>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <span
                                                            style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">📅
                                                            Fecha de registro</span>
                                                        <span style="font-size: 13.5px; color: #475569;">22 de noviembre
                                                            de 2026 a las 9:59 p.
                                                            m.</span>
                                                    </div>
                                                </div>

                                                <!-- Tarjeta 2: Teléfono -->
                                                <div class="fo-biz-profile-card">
                                                    <div class="fo-biz-profile-card-title">
                                                        <i class="fa-solid fa-phone" style="color: #64748b;"></i>
                                                        <span>Teléfono</span>
                                                    </div>
                                                    <div class="fo-biz-profile-card-sub">
                                                        Número vinculado a tu cuenta (WhatsApp). Enviamos un código para
                                                        confirmar cambios.
                                                    </div>

                                                    <div style="margin-bottom: 12px;">
                                                        <span style="font-size: 12.5px; color: #64748b;">Número
                                                            actual</span>
                                                        <strong
                                                            style="display: block; font-size: 15px; color: #0f172a; margin-top: 2px;">+51
                                                            925540169</strong>
                                                    </div>

                                                    <div
                                                        style="display: grid; grid-template-columns: 160px 1fr; gap: 12px; margin-bottom: 16px;">
                                                        <div>
                                                            <label
                                                                style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">País
                                                                / código</label>
                                                            <select
                                                                style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px;">
                                                                <option>🇵🇪 +51 Peru</option>
                                                            </select>
                                                        </div>
                                                        <div>
                                                            <label
                                                                style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">Número
                                                                (sin prefijo)</label>
                                                            <input type="text" value="925540169"
                                                                style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px;">
                                                        </div>
                                                    </div>

                                                    <button type="button" onclick="foBizSendWaCode();"
                                                        style="padding: 10px 18px; background: #ffffff; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px; font-weight: 700; color: #334155; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                        <i class="fa-brands fa-whatsapp" style="color: #16a34a;"></i>
                                                        <span>Enviar código por WhatsApp</span>
                                                    </button>
                                                </div>

                                                <!-- Tarjeta 3: Cambiar Contraseña -->
                                                <div class="fo-biz-profile-card">
                                                    <div class="fo-biz-profile-card-title">
                                                        <i class="fa-solid fa-lock" style="color: #64748b;"></i>
                                                        <span>Cambiar Contraseña</span>
                                                    </div>
                                                    <div class="fo-biz-profile-card-sub">
                                                        Actualiza tu contraseña para mantener tu cuenta segura.
                                                    </div>

                                                    <div style="margin-bottom: 14px;">
                                                        <label
                                                            style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">Contraseña
                                                            Actual</label>
                                                        <input type="password"
                                                            placeholder="Ingresa tu contraseña actual"
                                                            style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px;">
                                                    </div>

                                                    <div style="margin-bottom: 14px;">
                                                        <label
                                                            style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">Nueva
                                                            Contraseña</label>
                                                        <input type="password" placeholder="Ingresa tu nueva contraseña"
                                                            style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px;">
                                                    </div>

                                                    <div style="margin-bottom: 20px;">
                                                        <label
                                                            style="font-size: 12.5px; color: #64748b; display: block; margin-bottom: 4px;">Confirmar
                                                            Nueva Contraseña</label>
                                                        <input type="password"
                                                            placeholder="Confirma tu nueva contraseña"
                                                            style="width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px;">
                                                    </div>

                                                    <button type="button"
                                                        onclick="if(typeof mostrarToast==='function') mostrarToast('Contraseña actualizada correctamente', 'fa-solid fa-lock');"
                                                        style="padding: 12px 24px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 750; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                        <i class="fa-solid fa-lock"></i>
                                                        <span>Cambiar Contraseña</span>
                                                    </button>
                                                </div>

                                            </div>
                                        </main>

                                    </div>

                                    <!-- ===================================================================
         VISTA 6: EDITOR DE TIENDA Y PUBLICACIÓN DE MENÚ (IMÁGENES 11, 12, 13)
         =================================================================== -->
                                                                                                                                                <div id="foBizScreenStoreEditor" class="fo-biz-screen" style="background: #f8fafc; min-height: 100vh;">
                                        <div style="display: flex; min-height: 100vh; width: 100%; position: relative;">

                                            <!-- BARRA LATERAL IZQUIERDA (SIDEBAR AUMENTADO A 270px) -->
                                            <aside id="foBizBranchSidebar" style="width: 304px; min-width: 304px; background: #ffffff; border-right: 1px solid #e2e8f0; display: flex; flex-direction: column; justify-content: space-between; padding: 16px; position: sticky; top: 0; height: 100vh; overflow-y: auto; z-index: 20; box-sizing: border-box;">
                                                <div>
                                                    <!-- Mis Negocios -->
                                                    <a href="javascript:void(0);" onclick="foBizShowScreen('dashboard');" style="display: inline-flex; align-items: center; gap: 9px; font-size: 14px; font-weight: 500; color: #64748b; text-decoration: none; margin-bottom: 16px; padding: 4px 2px; border-radius: 6px; transition: color 0.15s;" onmouseover="this.style.color='#0f172a'" onmouseout="this.style.color='#64748b'">
                                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="m3 9 9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
                                                        <span>Mis Negocios</span>
                                                    </a>

                                                    <!-- Tarjeta de Tienda Seleccionada (Badge 34px) -->
                                                    <div style="display: flex; align-items: center; gap: 12px; padding: 8px 12px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 10px; margin-bottom: 16px;">
                                                        <div id="foBizBranchSidebarBadge" style="width: 32px; height: 32px; border-radius: 50%; background: #2563eb; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 15px; flex-shrink: 0;">
                                                            C
                                                        </div>
                                                        <div style="overflow: hidden;">
                                                            <span id="foBizBranchSidebarName" style="display: block; font-size: 14.5px; font-weight: 700; color: #0f172a; white-space: nowrap; text-overflow: ellipsis; overflow: hidden;">chifa</span>
                                                        </div>
                                                    </div>

                                                    <!-- Buscador de Menú -->
                                                    <div style="position: relative; margin-bottom: 18px;">
                                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="position: absolute; left: 12px; top: 50%; transform: translateY(-50%);"><circle cx="11" cy="11" r="8"/><line x1="21" x2="16.65" y1="21" y2="16.65"/></svg>
                                                        <input type="text" id="foBizBranchMenuSearch" placeholder="Buscar en el menú..." oninput="foBizFilterBranchMenu(this.value);" style="width: 100%; padding: 8px 12px 8px 36px; font-size: 13.5px; border: 1px solid #e2e8f0; border-radius: 8px; outline: none; background: #ffffff; color: #0f172a; box-sizing: border-box;">
                                                    </div>

                                                    <!-- Lista de Navegación Aumentada -->
                                                    <nav id="foBizBranchNavList" style="width: 272px; box-sizing: border-box;"><ul class="fo-branch-module-list" style="list-style: none; padding: 0; margin: 0 0 8px 0; width: 272px; display: flex; flex-direction: column; gap: 6px;">
                                                        <!-- Home -->
                                                        <div class="fo-branch-nav-item active" data-tab="home" onclick="foBizSetBranchTab('home');" style="padding: 8px 12px; font-size: 14px; gap: 12px; margin-bottom: 6px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="m3 9 9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
                                                            <span>Home</span>
                                                        </div>

                                                        <!-- Productos (desplegable) -->
                                                        <div style="margin-bottom: 6px;">
                                                            <div class="fo-branch-nav-item" data-tab="productos" onclick="foBizToggleBranchSubmenu('productos');" style="padding: 8px 12px; font-size: 14px; margin-bottom: 4px; display: flex; align-items: center; justify-content: space-between; cursor: pointer;">
                                                                <div style="display: flex; align-items: center; gap: 12px;">
                                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"/><path d="m3.3 7 8.7 5 8.7-5"/><path d="M12 22V12"/></svg>
                                                                    <span>Productos</span>
                                                                </div>
                                                                <svg id="foBizSubmenuArrowProductos" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="transition: transform 0.2s ease; margin-left: auto;"><polyline points="6 9 12 15 18 9"/></svg>
                                                            </div>
                                                            <div id="foBizSubmenuProductos" style="margin-left: 16px; padding-left: 12px; border-left: 2px solid #e2e8f0; display: block;">
                                                                <div class="fo-branch-subnav-item" data-tab="items" onclick="foBizSetBranchTab('items');" style="padding: 8px 12px; font-size: 13.5px; gap: 10px;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="8" height="4" x="8" y="2" rx="1" ry="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/></svg>
                                                                    <span>Items</span>
                                                                </div>
                                                                <div class="fo-branch-subnav-item" data-tab="categories" onclick="foBizSetBranchTab('categories');" style="padding: 8px 12px; font-size: 13.5px; gap: 10px;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="7" height="7" x="3" y="3" rx="1"/><rect width="7" height="7" x="14" y="3" rx="1"/><rect width="7" height="7" x="14" y="14" rx="1"/><rect width="7" height="7" x="3" y="14" rx="1"/></svg>
                                                                    <span>Categorías</span>
                                                                </div>
                                                                <div class="fo-branch-subnav-item" data-tab="areas" onclick="foBizSetBranchTab('areas');" style="padding: 8px 12px; font-size: 13.5px; gap: 10px;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M2 20a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V8l-7 5V8l-7 5V4a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2Z"/></svg>
                                                                    <span>Áreas de producción</span>
                                                                </div>
                                                                <div class="fo-branch-subnav-item" data-tab="section-options" onclick="foBizSetBranchTab('section-options');" style="padding: 8px 12px; font-size: 13.5px; gap: 10px;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="3" rx="2"/><path d="M3 9h18"/><path d="M9 21V9"/></svg>
                                                                    <span>Sección de opciones</span>
                                                                </div>
                                                                <div class="fo-branch-subnav-item" data-tab="options" onclick="foBizSetBranchTab('options');" style="padding: 8px 12px; font-size: 13.5px; gap: 10px;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
                                                                    <span>Opciones</span>
                                                                </div>
                                                                <div class="fo-branch-subnav-item" data-tab="stock" onclick="foBizSetBranchTab('stock');" style="padding: 8px 12px; font-size: 13.5px; gap: 10px;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M16.5 9.4 7.55 4.24a1.78 1.78 0 0 0-2.5 1.55v12.42a1.78 1.78 0 0 0 2.5 1.55L16.5 14.6a1.78 1.78 0 0 0 0-3.2z"/><path d="M21 16V8"/></svg>
                                                                    <span>Stock</span>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <!-- Reportes -->
                                                        <div class="fo-branch-nav-item" data-tab="reportes" onclick="foBizSetBranchTab('reportes');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><line x1="18" x2="18" y1="20" y2="10"/><line x1="12" x2="12" y1="20" y2="4"/><line x1="6" x2="6" y1="20" y2="14"/></svg>
                                                            <span>Reportes</span>
                                                        </div>

                                                        <!-- Facturación y Pagos -->
                                                        <div class="fo-branch-nav-item" data-tab="facturacion" onclick="foBizSetBranchTab('facturacion');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><line x1="12" x2="12" y1="2" y2="22"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                                                            <span>Facturación y Pagos</span>
                                                        </div>

                                                        <!-- Usuarios -->
                                                        <div class="fo-branch-nav-item" data-tab="usuarios" onclick="foBizSetBranchTab('usuarios');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                                                            <span>Usuarios</span>
                                                        </div>

                                                        <!-- Horarios -->
                                                        <div class="fo-branch-nav-item" data-tab="horarios" onclick="foBizSetBranchTab('horarios');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                                                            <span>Horarios</span>
                                                        </div>

                                                        <!-- Horarios de Entrega -->
                                                        <div class="fo-branch-nav-item" data-tab="horarios-entrega" onclick="foBizSetBranchTab('horarios-entrega');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="4" rx="2" ry="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/></svg>
                                                            <span>Horarios de Entrega</span>
                                                        </div>

                                                        <!-- Ad Posicionamiento -->
                                                        <div class="fo-branch-nav-item" data-tab="ad-pos" onclick="foBizSetBranchTab('ad-pos');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="6"/><circle cx="12" cy="12" r="2"/></svg>
                                                            <span>Ad Posicionamiento</span>
                                                        </div>

                                                        <!-- Actividad -->
                                                        <div class="fo-branch-nav-item" data-tab="actividad" onclick="foBizSetBranchTab('actividad');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
                                                            <span>Actividad</span>
                                                        </div>

                                                        <!-- Retos -->
                                                        <div class="fo-branch-nav-item" data-tab="retos" onclick="foBizSetBranchTab('retos');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M6 9H4.5a2.5 2.5 0 0 1 0-5H6"/><path d="M18 9h1.5a2.5 2.5 0 0 0 0-5H18"/><path d="M4 22h16"/><path d="M10 14.66V17c0 .55-.47.98-.97 1.21C7.85 18.75 7 20.24 7 22"/><path d="M14 14.66V17c0 .55.47.98.97 1.21C16.15 18.75 17 20.24 17 22"/><path d="M18 2H6v7a6 6 0 0 0 12 0V2Z"/></svg>
                                                            <span>Retos</span>
                                                        </div>

                                                        <!-- Reels -->
                                                        <div class="fo-branch-nav-item" data-tab="reels" onclick="foBizSetBranchTab('reels');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><polygon points="6 3 20 12 6 21 6 3"/></svg>
                                                            <span>Reels</span>
                                                        </div>

                                                        <!-- Marketplace -->
                                                        <div class="fo-branch-nav-item" data-tab="marketplace" onclick="foBizSetBranchTab('marketplace');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="m2 7 4.41-4.41A2 2 0 0 1 7.83 2h8.34a2 2 0 0 1 1.42.59L22 7"/><path d="M4 12v8a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-8"/><path d="M15 22v-4a2 2 0 0 0-2-2h-2a2 2 0 0 0-2 2v4"/><path d="M2 7h20"/></svg>
                                                            <span>Marketplace</span>
                                                        </div>

                                                        <!-- Financiamiento -->
                                                        <div class="fo-branch-nav-item" data-tab="financiamiento" onclick="foBizSetBranchTab('financiamiento');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="12" x="2" y="6" rx="2"/><circle cx="12" cy="12" r="2"/><path d="M6 12h.01M18 12h.01"/></svg>
                                                            <span>Financiamiento</span>
                                                        </div>

                                                        <!-- Seguidores -->
                                                        <div class="fo-branch-nav-item" data-tab="seguidores" onclick="foBizSetBranchTab('seguidores');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="19" x2="19" y1="8" y2="14"/><line x1="22" x2="16" y1="11" y2="11"/></svg>
                                                            <span>Seguidores</span>
                                                        </div>

                                                        <!-- Notificaciones -->
                                                        <div class="fo-branch-nav-item" data-tab="notificaciones" onclick="foBizSetBranchTab('notificaciones');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"/><path d="M10.3 21a1.94 1.94 0 0 0 3.4 0"/></svg>
                                                            <span>Notificaciones</span>
                                                        </div>

                                                        <!-- Promociones -->
                                                        <div class="fo-branch-nav-item" data-tab="promociones" onclick="foBizSetBranchTab('promociones');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M12.586 2.586A2 2 0 0 0 11.172 2H4a2 2 0 0 0-2 2v7.172a2 2 0 0 0 .586 1.414l8.704 8.704a2.426 2.426 0 0 0 3.42 0l6.58-6.58a2.426 2.426 0 0 0 0-3.42z"/><circle cx="7.5" cy="7.5" r=".5" fill="currentColor"/></svg>
                                                            <span>Promociones</span>
                                                        </div>

                                                        <!-- Config -->
                                                        <div class="fo-branch-nav-item" data-tab="config" onclick="foBizSetBranchTab('config');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M12.22 2h-.44a2 2 0 0 0-2 2v.18a2 2 0 0 1-1 1.73l-.43.25a2 2 0 0 1-2 0l-.15-.08a2 2 0 0 0-2.73.73l-.22.38a2 2 0 0 0 .73 2.73l.15.1a2 2 0 0 1 1 1.72v.51a2 2 0 0 1-1 1.74l-.15.09a2 2 0 0 0-.73 2.73l.22.38a2 2 0 0 0 2.73.73l.15-.08a2 2 0 0 1 2 0l.43.25a2 2 0 0 1 1 1.73V20a2 2 0 0 0 2 2h.44a2 2 0 0 0 2-2v-.18a2 2 0 0 1 1-1.73l.43-.25a2 2 0 0 1 2 0l.15.08a2 2 0 0 0 2.73-.73l.22-.39a2 2 0 0 0-.73-2.73l-.15-.08a2 2 0 0 1-1-1.74v-.5a2 2 0 0 1 1-1.74l.15-.09a2 2 0 0 0 .73-2.73l-.22-.38a2 2 0 0 0-2.73-.73l-.15.08a2 2 0 0 1-2 0l-.43-.25a2 2 0 0 1-1-1.73V4a2 2 0 0 0-2-2z"/><circle cx="12" cy="12" r="3"/></svg>
                                                            <span>Config</span>
                                                        </div>

                                                        <!-- Gestor de restaurante -->
                                                        <div class="fo-branch-nav-item" data-tab="gestor" onclick="foBizSetBranchTab('gestor');" style="padding: 8px 12px; font-size: 14px; gap: 12px;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M3 2v7c0 1.1.9 2 2 2h4a2 2 0 0 0 2-2V2"/><path d="M7 2v20"/><path d="M21 15V2a5 5 0 0 0-5 5v6c0 1.1.9 2 2 2h3Zm0 0v7"/></svg>
                                                            <span>Gestor de restaurante</span>
                                                        </div>
                                                    </ul></nav>
                                                </div>

                                                <!-- Footer del Sidebar -->
                                                <div style="border-top: 1px solid #f1f5f9; padding-top: 16px; margin-top: 18px; display: flex; align-items: center; justify-content: space-between;">
                                                    <div style="display: flex; align-items: center; gap: 10px;">
                                                        <div style="width: 32px; height: 32px; border-radius: 50%; background: #eff6ff; color: #2563eb; display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 700; border: 1px solid #dbeafe;">
                                                            AI
                                                        </div>
                                                        <span style="font-size: 13.5px; font-weight: 600; color: #0f172a;">Alex Inga</span>
                                                    </div>
                                                    <button type="button" onclick="foBizToggleTheme();" title="Cambiar tema" style="background: none; border: none; cursor: pointer; color: #94a3b8; font-size: 16px; padding: 4px;">
                                                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="5"/><line x1="12" x2="12" y1="1" y2="3"/><line x1="12" x2="12" y1="21" y2="23"/><line x1="4.22" x2="5.64" y1="4.22" y2="5.64"/><line x1="18.36" x2="19.78" y1="18.36" y2="19.78"/><line x1="1" x2="3" y1="12" y2="12"/><line x1="21" x2="23" y1="12" y2="12"/><line x1="4.22" x2="5.64" y1="19.78" y2="18.36"/><line x1="18.36" x2="19.78" y1="5.64" y2="4.22"/></svg>
                                                    </button>
                                                </div>
                                            </aside>

                                            <!-- BOTÓN FLOTANTE PARA COLAPSAR/EXPANDIR SIDEBAR (Alineado a 258px) -->
                                            <div id="foBizSidebarToggleBtn" onclick="foBizToggleSidebarCollapse();" style="position: absolute; left: 292px; top: 22px; width: 24px; height: 24px; border-radius: 50%; background: #ffffff; border: 1px solid #cbd5e1; display: flex; align-items: center; justify-content: center; cursor: pointer; z-index: 30; box-shadow: 0 1px 4px rgba(0,0,0,0.08); transition: all 0.2s;">
                                                <svg id="foBizSidebarToggleIcon" width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 18 9 12 15 6"/></svg>
                                            </div>

                                            <!-- CONTENIDO PRINCIPAL (ESPACIOSO Y DE TAMAÑO COMPLETO) -->
                                            <main id="foBizBranchMainContent" style="flex: 1; overflow-y: auto; background: #f8fafc; height: 100vh; padding: 0; box-sizing: border-box; width: calc(100% - 304px);">

                                                <!-- 1. VIEW: HOME (CLON LLAMAFOOD HOME 10/10) -->
                                                <div id="foBizBranchTab_home" class="fo-branch-tab-content active">
                                                    <!-- Cabecera de la Sucursal Visible y Grande -->
                                                    <div>
                                                        <h1 id="foBizBranchMainTitle" style="font-size: 32px; font-weight: 800; color: #1e293b; margin: 0 0 6px 0; text-transform: lowercase; letter-spacing: -0.5px; line-height: 1.2;">chifa</h1>
                                                        <div style="display: flex; align-items: center; gap: 8px; font-size: 15.5px; color: #475569; font-weight: 500; margin-bottom: 4px;">
                                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
                                                            <span id="foBizBranchMainCity">Huancayo</span>
                                                        </div>
                                                        <span style="font-size: 14.5px; color: #64748b; font-weight: 600; display: block; margin-bottom: 22px;">123234</span>

                                                        <h3 style="font-size: 20px; font-weight: 800; color: #1e293b; margin: 0 0 4px 0;">Fastorder Delivery</h3>
                                                        <span style="font-size: 16px; color: #475569; font-weight: 500;">Fastorder delivery not active.</span>
                                                    </div>

                                                    <!-- Yellow Checklist Box: Activación Fastorder Aumentada -->
                                                    <div style="background: #fffdf5; border: 1px solid #fef08a; border-radius: 14px; padding: 24px 28px;">
                                                        <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 16px;">
                                                            <span style="background: #ea580c; color: #ffffff; font-size: 13px; font-weight: 800; padding: 5px 12px; border-radius: 6px; letter-spacing: 0.3px;">Activación Fastorder</span>
                                                            <span id="foChecklist_badge" style="font-size: 15.5px; font-weight: 700; color: #78350f;">1 de 6 requisitos obligatorios — pendiente</span>
                                                        </div>
                                                        <h4 style="margin: 0 0 6px 0; font-size: 18px; font-weight: 800; color: #1e293b;">Checklist para poder vender por Fastorder</h4>
                                                        <p style="margin: 0 0 18px 0; font-size: 15px; color: #475569; font-weight: 500;">Completa los requisitos.</p>

                                                        <div style="display: flex; flex-direction: column; gap: 14px; font-size: 15.5px; margin-bottom: 20px;">
                                                            <!-- Requisito 1: Redes sociales -->
                                                            <div id="foChecklist_item_redes" style="display: flex; align-items: center; justify-content: space-between;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                    <span id="foChecklist_redes_icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg></span>
                                                                    <span>Redes sociales (Facebook e Instagram)</span>
                                                                </div>
                                                                <div id="foChecklist_redes_action">
                                                                    <a href="javascript:void(0);" onclick="foBizOpenStoreDataTab('basic', 'onboarding-redes');" style="color: #2563eb; font-weight: 700; font-size: 15px; text-decoration: none;">Completar →</a>
                                                                </div>
                                                            </div>

                                                            <!-- Requisito 2: Logo y Portada -->
                                                            <div id="foChecklist_item_logo" style="display: flex; align-items: center; justify-content: space-between;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                    <span id="foChecklist_logo_icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg></span>
                                                                    <span>Logo de tienda (imagen cuadrada) y portada (1440 × 656)</span>
                                                                </div>
                                                                <div id="foChecklist_logo_action">
                                                                    <a href="javascript:void(0);" onclick="foBizOpenStoreDataTab('images', 'onboarding-logo');" style="color: #2563eb; font-weight: 700; font-size: 15px; text-decoration: none;">Completar →</a>
                                                                </div>
                                                            </div>

                                                            <!-- Requisito 3: Fachada -->
                                                            <div id="foChecklist_item_fachada" style="display: flex; align-items: center; justify-content: space-between;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                    <span id="foChecklist_fachada_icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg></span>
                                                                    <span>Foto de fachada de local (vertical)</span>
                                                                </div>
                                                                <div id="foChecklist_fachada_action">
                                                                    <a href="javascript:void(0);" onclick="foBizOpenStoreDataTab('images', 'onboarding-fachada');" style="color: #2563eb; font-weight: 700; font-size: 15px; text-decoration: none;">Completar →</a>
                                                                </div>
                                                            </div>

                                                            <!-- Requisito 4: Facturación -->
                                                            <div id="foChecklist_item_billing" style="display: flex; align-items: center; justify-content: space-between;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #1e293b; font-weight: 600;">
                                                                    <span id="foChecklist_billing_icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg></span>
                                                                    <span>Datos de facturación (RUC, razón social, dirección)</span>
                                                                </div>
                                                                <div id="foChecklist_billing_action">
                                                                    <span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>
                                                                </div>
                                                            </div>

                                                            <!-- Requisito 5: DNI -->
                                                            <div id="foChecklist_item_dni" style="display: flex; align-items: center; justify-content: space-between;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                    <span id="foChecklist_dni_icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg></span>
                                                                    <span>DNI ambas caras — requerido</span>
                                                                </div>
                                                                <div id="foChecklist_dni_action">
                                                                    <a href="javascript:void(0);" onclick="foBizOpenDniModal();" style="color: #2563eb; font-weight: 700; font-size: 15px; text-decoration: none;">Completar →</a>
                                                                </div>
                                                            </div>

                                                            <!-- Requisito 6: Contrato -->
                                                            <div id="foChecklist_item_contrato" style="display: flex; align-items: center; justify-content: space-between;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                    <span id="foChecklist_contrato_icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg></span>
                                                                    <span>Contrato de delivery (PDF) — requerido</span>
                                                                </div>
                                                                <div id="foChecklist_contrato_action">
                                                                    <a href="javascript:void(0);" onclick="foBizOpenContractModal();" style="color: #2563eb; font-weight: 700; font-size: 15px; text-decoration: none;">Completar →</a>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <!-- Sección Revisión Fastorder -->
                                                        <div style="border-top: 1px solid #fef08a; padding-top: 14px; margin-bottom: 16px;">
                                                            <span style="font-size: 13.5px; font-weight: 800; color: #78350f; text-transform: uppercase; letter-spacing: 0.4px; display: block; margin-bottom: 10px;">Revisión Fastorder</span>
                                                            <div style="display: flex; align-items: center; justify-content: space-between; font-size: 14px;">
                                                                <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg>
                                                                    <span>Ser aprobado por Fastorder Central</span>
                                                                </div>
                                                                <span style="color: #d97706; font-weight: 700; font-size: 15px;">Pendiente de aprobación</span>
                                                            </div>
                                                        </div>

                                                        <!-- Sección También configura -->
                                                        <div style="border-top: 1px solid #fef08a; padding-top: 14px; margin-bottom: 18px;">
                                                            <span style="font-size: 13.5px; font-weight: 800; color: #78350f; text-transform: uppercase; letter-spacing: 0.4px; display: block; margin-bottom: 10px;">También configura</span>
                                                            <div style="display: flex; flex-direction: column; gap: 14px; font-size: 15.5px;">
                                                                <div style="display: flex; align-items: center; justify-content: space-between;">
                                                                    <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg>
                                                                        <div>
                                                                            <span>Configurar tu carta (0 Items, 0 categorías)</span>
                                                                            <span style="display: block; font-size: 13.5px; color: #64748b; font-weight: 500;">Mínimo 5 items y 2 categorías.</span>
                                                                        </div>
                                                                    </div>
                                                                    <a href="javascript:void(0);" onclick="foBizSetBranchTab('items');" style="color: #2563eb; font-weight: 600; font-size: 15px; text-decoration: none; font-weight: 700;">Completar →</a>
                                                                </div>
                                                                <div style="display: flex; align-items: center; justify-content: space-between;">
                                                                    <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg>
                                                                        <span>Establecer horario de atención</span>
                                                                    </div>
                                                                    <a href="javascript:void(0);" onclick="foBizSetBranchTab('horarios');" style="color: #2563eb; font-weight: 600; font-size: 15px; text-decoration: none; font-weight: 700;">Completar →</a>
                                                                </div>
                                                                <div style="display: flex; align-items: center; justify-content: space-between;">
                                                                    <div style="display: flex; align-items: center; gap: 12px; color: #475569;">
                                                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2"><circle cx="12" cy="12" r="10"/></svg>
                                                                        <span>Crear un usuario operador (para aceptar pedidos)</span>
                                                                    </div>
                                                                    <a href="javascript:void(0);" onclick="foBizSetBranchTab('usuarios');" style="color: #2563eb; font-weight: 600; font-size: 15px; text-decoration: none; font-weight: 700;">Completar →</a>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <a href="javascript:void(0);" onclick="foBizOpenStoreDataTab('basic');" style="font-size: 15.5px; font-weight: 700; color: #2563eb; text-decoration: none; display: inline-flex; align-items: center; gap: 8px;">
                                                            Abrir datos de tienda (checklist completo) →
                                                        </a>
                                                    </div>

                                                    <!-- 8 Tarjetas KPI Grid (Aumentadas en tamaño) -->
                                                    <div style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px;">
                                                        <!-- Card 1: Fastorder Venta -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <span style="color: #2563eb; font-weight: 800; font-size: 17px;">$</span> Fastorder Venta
                                                            </div>
                                                            <div style="font-size: 28px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">S/ 0.00</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 30 días</div>
                                                        </div>
                                                        <!-- Card 2: Calificación -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
                                                                <span>Calificación</span>
                                                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="16" y2="12"/><line x1="12" x2="12.01" y1="8" y2="8"/></svg>
                                                            </div>
                                                            <div style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">Sin datos</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">12 meses</div>
                                                        </div>
                                                        <!-- Card 3: Tiempo de Aceptación -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                                                                <span>Tiempo de Aceptación</span>
                                                            </div>
                                                            <div style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">Sin datos</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 7 días</div>
                                                        </div>
                                                        <!-- Card 4: Aceptación -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
                                                                <span>Aceptación</span>
                                                            </div>
                                                            <div style="font-size: 28px; font-weight: 800; color: #ef4444; margin-bottom: 6px;">0%</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 7 días</div>
                                                        </div>

                                                        <!-- Card 5: Tiempo de Despacho -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"/><path d="m3.3 7 8.7 5 8.7-5"/><path d="M12 22V12"/></svg>
                                                                <span>Tiempo de Despacho</span>
                                                            </div>
                                                            <div style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">Sin datos</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 7 días</div>
                                                        </div>
                                                        <!-- Card 6: Llegada del repartidor -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="18.5" cy="17.5" r="3.5"/><circle cx="5.5" cy="17.5" r="3.5"/><circle cx="15" cy="5" r="1"/><path d="M12 17.5V14l-3-3 4-3 2 3h2"/></svg>
                                                                <span>Llegada del repartidor</span>
                                                            </div>
                                                            <div style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">Sin datos</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 30 días</div>
                                                        </div>
                                                        <!-- Card 7: Tiempo de Entrega -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="16" height="13" x="1" y="6" rx="2"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>
                                                                <span>Tiempo de Entrega</span>
                                                            </div>
                                                            <div style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">Sin datos</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 30 días</div>
                                                        </div>
                                                        <!-- Card 8: Tiempo sin Driver -->
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 15.5px; font-weight: 700; color: #1e293b; margin-bottom: 10px; display: flex; align-items: center; gap: 8px;">
                                                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                                                                <span>Tiempo sin Driver</span>
                                                            </div>
                                                            <div style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 6px;">Sin datos</div>
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 500;">Últimos 30 días</div>
                                                        </div>
                                                    </div>

                                                    <!-- Conoce la plataforma Fastorder Admin -->
                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px 24px;">
                                                        <h4 style="margin: 0 0 8px 0; font-size: 17.5px; font-weight: 700; color: #1e293b;">Conoce la plataforma Fastorder Admin</h4>
                                                        <a href="javascript:void(0);" style="font-size: 15.5px; font-weight: 600; color: #2563eb; text-decoration: none;">Ir a la sección de aprendizaje →</a>
                                                    </div>

                                                    <!-- Información de Contacto -->
                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px 24px;">
                                                        <h4 style="margin: 0 0 18px 0; font-size: 17.5px; font-weight: 700; color: #1e293b;">Información de Contacto</h4>
                                                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 24px;">
                                                            <div>
                                                                <span style="font-size: 15.5px; font-weight: 700; color: #1e293b; display: block; margin-bottom: 10px;">Administrador de la Tienda</span>
                                                                <div style="display: flex; gap: 12px; color: #94a3b8;">
                                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
                                                                </div>
                                                            </div>
                                                            <div>
                                                                <span style="font-size: 15.5px; font-weight: 700; color: #1e293b; display: block; margin-bottom: 10px;">Ejecutivo Fastorder</span>
                                                                <div style="display: flex; gap: 12px; color: #94a3b8;">
                                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
                                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#22c55e" stroke-width="1.85"><path d="m3 21 1.9-5.7a8.5 8.5 0 1 1 3.8 3.8z"/></svg>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Ubicación -->
                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px 24px;">
                                                        <h4 style="margin: 0 0 14px 0; font-size: 17.5px; font-weight: 700; color: #1e293b;">Ubicación</h4>
                                                        <div style="display: flex; align-items: center; gap: 10px; font-size: 15.5px; color: #334155; font-weight: 500;">
                                                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
                                                            <span id="foBizBranchMainAddress">Jr. Sucre 183, Huancayo 12004, Peru</span>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- VIEW: DATOS DE LA TIENDA (CLON EXACTO IMÁGENES 3, 4, 5, 6, 7) -->
                                                <div id="foBizBranchTab_store_data" class="fo-branch-tab-content" style="display: none; flex-direction: column; width: 100%;">
                                                    <!-- Estado de carga: Cargando datos de la tienda... (Centrado en pantalla) -->
                                                    <div id="foStoreDataLoader" style="display: none; flex-direction: column; align-items: center; justify-content: center; min-height: 60vh; width: 100%; gap: 14px; font-family: 'Inter', -apple-system, sans-serif;">
                                                        <svg class="fo-spin" width="32" height="32" viewBox="0 0 24 24" fill="none">
                                                            <circle cx="12" cy="12" r="9.5" stroke="#0f172a" stroke-width="2.6" stroke-linecap="round" stroke-dasharray="46 16"/>
                                                        </svg>
                                                        <span style="font-size: 15px; font-weight: 500; color: #334155; letter-spacing: -0.2px;">Cargando datos de la tienda...</span>
                                                    </div>

                                                    <!-- Contenedor Principal de Datos de la Tienda -->
                                                    <div id="foStoreDataMainBody" style="display: flex; flex-direction: column; width: 100%;">
                                                        <!-- Cabecera Datos de la Tienda -->
                                                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px;">
                                                        <h1 style="font-size: 28px; font-weight: 800; color: #0f172a; margin: 0; letter-spacing: -0.5px;">Datos de la Tienda</h1>
                                                        <div style="display: flex; align-items: center; gap: 10px;">
                                                            <!-- Badge de Tienda -->
                                                            <div style="padding: 6px 14px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 9999px; font-size: 14px; font-weight: 600; color: #0f172a;">
                                                                <span id="foStoreDataHeaderBadge">chifa</span>
                                                            </div>
                                                            <!-- Botón Circular/Cuadrado Actualizar con Icono de Repetir (Sincronización en vivo) -->
                                                            <button type="button" id="foStoreDataRefreshBtn" onclick="foBizRefreshStoreData();" title="Recargar y sincronizar actualizaciones" style="width: 38px; height: 38px; border-radius: 8px; background: #ffffff; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; cursor: pointer; color: #334155; transition: all 0.2s; box-shadow: 0 1px 2px rgba(0,0,0,0.05);" onmouseover="this.style.background='#f8fafc'; this.style.borderColor='#cbd5e1';" onmouseout="this.style.background='#ffffff'; this.style.borderColor='#e2e8f0';">
                                                                <i id="foStoreDataRefreshIcon" class="fa-solid fa-arrows-rotate" style="font-size: 15px; color: #334155; transition: transform 0.6s ease;"></i>
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <!-- Barra de Navegación de 5 Pestañas Horizontales con Checkmarks -->
                                                    <div style="background: #f1f5f9; padding: 4px; border-radius: 10px; display: inline-flex; gap: 4px; margin-bottom: 24px; align-self: flex-start; flex-wrap: wrap;">
                                                        <button type="button" class="fo-storedata-tab-btn active" data-subtab="basic" onclick="foBizSwitchStoreSubTab('basic');" style="padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 600; border: none; cursor: pointer; display: flex; align-items: center; gap: 8px; background: #ffffff; color: #0f172a; box-shadow: 0 1px 3px rgba(0,0,0,0.06); transition: all 0.15s;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect width="18" height="18" x="3" y="3" rx="2"/><path d="M3 9h18"/><path d="M9 21V9"/></svg>
                                                            <span>Básico</span>
                                                            <svg id="foStoreDataBasicTabCheck" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="display: none;"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
                                                        </button>
                                                        <button type="button" class="fo-storedata-tab-btn" data-subtab="ubicacion" onclick="foBizSwitchStoreSubTab('ubicacion');" style="padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 600; border: none; cursor: pointer; display: flex; align-items: center; gap: 8px; background: transparent; color: #64748b; transition: all 0.15s;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
                                                            <span>Ubicación</span>
                                                            <svg id="foStoreDataUbicacionTabCheck" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="display: none;"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
                                                        </button>
                                                        <button type="button" class="fo-storedata-tab-btn" data-subtab="images" onclick="foBizSwitchStoreSubTab('images');" style="padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 600; border: none; cursor: pointer; display: flex; align-items: center; gap: 8px; background: transparent; color: #64748b; transition: all 0.15s;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect width="18" height="18" x="3" y="3" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m21 15-3.086-3.086a2 2 0 0 0-2.828 0L6 21"/></svg>
                                                            <span>Imágenes</span>
                                                            <svg id="foStoreDataImagesTabCheck" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="display: none;"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
                                                        </button>
                                                        <button type="button" class="fo-storedata-tab-btn" data-subtab="billing" onclick="foBizSwitchStoreSubTab('billing');" style="padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 600; border: none; cursor: pointer; display: flex; align-items: center; gap: 8px; background: transparent; color: #64748b; transition: all 0.15s;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" x2="8" y1="13" y2="13"/><line x1="16" x2="8" y1="17" y2="17"/><polyline points="10 9 9 9 8 9"/></svg>
                                                            <span>Facturación</span>
                                                            <svg id="foStoreDataBillingTabCheck" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="display: inline-block;"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
                                                        </button>
                                                        <button type="button" class="fo-storedata-tab-btn" data-subtab="config" onclick="foBizSwitchStoreSubTab('config');" style="padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 600; border: none; cursor: pointer; display: flex; align-items: center; gap: 8px; background: transparent; color: #64748b; transition: all 0.15s;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12.22 2h-.44a2 2 0 0 0-2 2v.18a2 2 0 0 1-1 1.73l-.43.25a2 2 0 0 1-2 0l-.15-.08a2 2 0 0 0-2.73.73l-.22.38a2 2 0 0 0 .73 2.73l.15.1a2 2 0 0 1 1 1.72v.51a2 2 0 0 1-1 1.74l-.15.09a2 2 0 0 0-.73 2.73l.22.38a2 2 0 0 0 2.73.73l.15-.08a2 2 0 0 1 2 0l.43.25a2 2 0 0 1 1 1.73V20a2 2 0 0 0 2 2h.44a2 2 0 0 0 2-2v-.18a2 2 0 0 1 1-1.73l.43-.25a2 2 0 0 1 2 0l.15.08a2 2 0 0 0 2.73-.73l.22-.39a2 2 0 0 0-.73-2.73l-.15-.08a2 2 0 0 1-1-1.74v-.5a2 2 0 0 1 1-1.74l.15-.09a2 2 0 0 0 .73-2.73l-.22-.38a2 2 0 0 0-2.73-.73l-.15.08a2 2 0 0 1-2 0l-.43-.25a2 2 0 0 1-1-1.73V4a2 2 0 0 0-2-2z"/><circle cx="12" cy="12" r="3"/></svg>
                                                            <span>Config</span>
                                                            <svg id="foStoreDataConfigTabCheck" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="display: none;"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
                                                        </button>
                                                    </div>

                                                    <!-- Loader interno centrado para subpestañas (Imágenes, Ubicación, etc.) -->
                                                    <div id="foStoreDataSubtabLoader" style="display: none; flex-direction: column; align-items: center; justify-content: center; min-height: 48vh; width: 100%; gap: 14px; font-family: 'Inter', -apple-system, sans-serif; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 40px 20px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                                        <svg class="fo-spin" width="32" height="32" viewBox="0 0 24 24" fill="none">
                                                            <circle cx="12" cy="12" r="9.5" stroke="#0f172a" stroke-width="2.6" stroke-linecap="round" stroke-dasharray="46 16"/>
                                                        </svg>
                                                        <span style="font-size: 15px; font-weight: 500; color: #334155; letter-spacing: -0.2px;">Cargando datos de la tienda...</span>
                                                    </div>

                                                    <!-- 1. SUBTAB: BÁSICO (Imagen 3) -->
                                                    <div id="foStoreDataSub_basic" class="fo-storedata-pane" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 28px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                                        <!-- Título de sección -->
                                                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 24px;">
                                                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#0f172a" stroke-width="2"><rect width="18" height="18" x="3" y="3" rx="2"/><path d="M3 9h18"/><path d="M9 21V9"/></svg>
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Información Básica</h3>
                                                        </div>

                                                        <!-- Inputs 2 Columnas -->
                                                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px;">
                                                            <div>
                                                                <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">Nombre de la Tienda</label>
                                                                <input type="text" id="foStoreData_nombre" value="chifa" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                            </div>
                                                            <div>
                                                                <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">Nombre de Página</label>
                                                                <input type="text" id="foStoreData_slug" value="123234" oninput="document.getElementById('foStoreData_urlPreview').innerText = 'URL: https://fastorder.pe/b/' + this.value;" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                                <span id="foStoreData_urlPreview" style="display: block; font-size: 13px; color: #64748b; margin-top: 6px;">URL: https://fastorder.pe/b/123234</span>
                                                            </div>
                                                        </div>

                                                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 28px;">
                                                            <div>
                                                                <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">Slogan</label>
                                                                <input type="text" id="foStoreData_slogan" value="Especialidad en chaufas y tallarines" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                            </div>
                                                            <div>
                                                                <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">RUC</label>
                                                                <input type="text" id="foStoreData_ruc_basic" value="20608945123" maxlength="11" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                            </div>
                                                        </div>

                                                        <!-- Sección Redes Sociales (Target anchor onboarding-redes) -->
                                                        <div id="onboarding-redes" style="border: 1px solid #e2e8f0; border-radius: 10px; padding: 22px; margin-bottom: 28px; background: #fafafa;">
                                                            <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 6px;">
                                                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#0f172a" stroke-width="2"><circle cx="18" cy="5" r="3"/><circle cx="6" cy="12" r="3"/><circle cx="18" cy="19" r="3"/><line x1="8.59" x2="15.42" y1="13.51" y2="17.49"/><line x1="15.41" x2="8.59" y1="6.51" y2="10.49"/></svg>
                                                                <strong style="font-size: 15px; color: #0f172a;">Redes sociales</strong>
                                                            </div>
                                                            <p style="font-size: 13.5px; color: #64748b; margin: 0 0 16px 0;">Enlaces públicos de Facebook e Instagram de la tienda (requeridos para activar entrega Fastorder).</p>

                                                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 18px;">
                                                                <div>
                                                                    <label style="display: block; font-size: 13.5px; font-weight: 600; color: #334155; margin-bottom: 6px;">Facebook</label>
                                                                    <input type="text" id="foStoreData_facebook" placeholder="https://facebook.com/..." value="https://facebook.com/chifalex" style="width: 100%; padding: 9px 13px; border: 1px solid #cbd5e1; border-radius: 7px; font-size: 14px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                                </div>
                                                                <div>
                                                                    <label style="display: block; font-size: 13.5px; font-weight: 600; color: #334155; margin-bottom: 6px;">Instagram</label>
                                                                    <input type="text" id="foStoreData_instagram" placeholder="https://instagram.com/..." value="https://instagram.com/chifalex" style="width: 100%; padding: 9px 13px; border: 1px solid #cbd5e1; border-radius: 7px; font-size: 14px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                                </div>
                                                            </div>

                                                            <div style="display: flex; justify-content: flex-end;">
                                                                <button type="button" onclick="foBizSaveStoreData('redes');" style="padding: 9px 20px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: background 0.15s;">
                                                                    Guardar redes
                                                                </button>
                                                            </div>
                                                        </div>

                                                        <!-- Botón Principal Guardar -->
                                                        <div style="display: flex; justify-content: flex-end;">
                                                            <button type="button" onclick="foBizSaveStoreData('basic');" style="padding: 10px 24px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14.5px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; transition: background 0.15s;">
                                                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
                                                                <span>Guardar</span>
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <!-- 2. SUBTAB: UBICACIÓN (Imagen 4) -->
                                                    <div id="foStoreDataSub_ubicacion" class="fo-storedata-pane" style="display: none; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 28px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 6px;">
                                                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#0f172a" stroke-width="2"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Ubicación</h3>
                                                        </div>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0 0 20px 0;">Dirección de la sucursal visible para clientes y conductores en Fastorder. Ajusta el pin en el mapa si hace falta.</p>

                                                        <div style="margin-bottom: 18px;">
                                                            <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">Dirección</label>
                                                            <input type="text" id="foStoreData_direccion" value="Jr. Sucre 183, Huancayo 12004, Peru" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                        </div>

                                                        <!-- Mapa Interactivo Leaflet con Satélite / Map Estilo Google Maps -->
                                                        <div id="foStoreDataMapContainer" style="width: 100%; height: 420px; border-radius: 10px; border: 1px solid #cbd5e1; position: relative; margin-bottom: 12px; overflow: hidden; background: #e5e3df; box-shadow: 0 1px 4px rgba(0,0,0,0.06);">
                                                            <!-- Control Map | Satellite -->
                                                            <div class="fo-gmap-type-bar" style="position: absolute; top: 12px; left: 12px; z-index: 500; display: flex; background: #ffffff; border-radius: 2px; box-shadow: 0 2px 6px rgba(0,0,0,0.3); overflow: hidden; font-family: Roboto, Arial, sans-serif; height: 40px;">
                                                                <button type="button" id="foMapBtnRoad" onclick="foBizSetMapLayer('roadmap')" style="background: #ffffff; color: #000000; font-weight: 700; border: none; padding: 0 17px; font-size: 14px; cursor: pointer; border-right: 1px solid #e6e6e6; outline: none; transition: background 0.15s;">Map</button>
                                                                <button type="button" id="foMapBtnSat" onclick="foBizSetMapLayer('satellite')" style="background: #ffffff; color: #565656; font-weight: 500; border: none; padding: 0 17px; font-size: 14px; cursor: pointer; outline: none; transition: background 0.15s;">Satellite</button>
                                                            </div>

                                                            <!-- Botón Pantalla Completa (Top Right) -->
                                                            <button type="button" onclick="foBizToggleMapFullscreen()" style="position: absolute; top: 12px; right: 12px; z-index: 500; width: 40px; height: 40px; background: #ffffff; border: none; border-radius: 2px; box-shadow: 0 2px 6px rgba(0,0,0,0.3); cursor: pointer; display: flex; align-items: center; justify-content: center; color: #565656;" title="Pantalla completa">
                                                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M8 3H5a2 2 0 0 0-2 2v3m18 0V5a2 2 0 0 0-2-2h-3m0 18h3a2 2 0 0 0 2-2v-3M3 16v3a2 2 0 0 0 2 2h3"/></svg>
                                                            </button>

                                                            <!-- Controles Inferiores Derechos: Centrar Ubicación y Zoom -->
                                                            <div style="position: absolute; bottom: 32px; right: 12px; z-index: 500; display: flex; flex-direction: column; gap: 8px; align-items: center;">
                                                                <button type="button" onclick="foBizCenterMapOnPin()" style="width: 40px; height: 40px; background: #ffffff; border: none; border-radius: 2px; box-shadow: 0 2px 6px rgba(0,0,0,0.3); cursor: pointer; display: flex; align-items: center; justify-content: center; color: #565656;" title="Centrar en el pin">
                                                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><circle cx="12" cy="12" r="7"/><line x1="12" y1="2" x2="12" y2="5"/><line x1="12" y1="19" x2="12" y2="22"/><line x1="2" y1="12" x2="5" y2="12"/><line x1="19" y1="12" x2="22" y2="12"/><circle cx="12" cy="12" r="2" fill="currentColor"/></svg>
                                                                </button>
                                                                <div style="background: #ffffff; border-radius: 2px; box-shadow: 0 2px 6px rgba(0,0,0,0.3); overflow: hidden; display: flex; flex-direction: column;">
                                                                    <button type="button" onclick="foBizMapZoom(1)" style="width: 40px; height: 40px; background: #ffffff; border: none; font-size: 20px; font-weight: 400; color: #565656; cursor: pointer; border-bottom: 1px solid #e6e6e6; display: flex; align-items: center; justify-content: center;" title="Acercar">+</button>
                                                                    <button type="button" onclick="foBizMapZoom(-1)" style="width: 40px; height: 40px; background: #ffffff; border: none; font-size: 22px; font-weight: 400; color: #565656; cursor: pointer; display: flex; align-items: center; justify-content: center;" title="Alejar">−</button>
                                                                </div>
                                                            </div>

                                                            <!-- Marca de Agua Google (Bottom Left) -->
                                                            <div style="position: absolute; bottom: 8px; left: 10px; z-index: 450; pointer-events: none; opacity: 0.95;">
                                                                <span style="font-family: Roboto, Arial, sans-serif; font-size: 19px; font-weight: 700; letter-spacing: -0.4px; text-shadow: 0 0 2px #fff, 0 0 4px #fff;">
                                                                    <span style="color:#4285F4">G</span><span style="color:#EA4335">o</span><span style="color:#FBBC05">o</span><span style="color:#4285F4">g</span><span style="color:#34A853">l</span><span style="color:#EA4335">e</span>
                                                                </span>
                                                            </div>

                                                            <!-- Barra de Términos (Bottom Right) -->
                                                            <div style="position: absolute; bottom: 0; right: 0; z-index: 450; background: rgba(255,255,255,0.7); padding: 2px 8px; font-size: 10px; color: #444; font-family: Roboto, Arial, sans-serif; pointer-events: none;">
                                                                Keyboard shortcuts &nbsp;|&nbsp; Map data ©2026 Google &nbsp;|&nbsp; Terms &nbsp;|&nbsp; Report a map error
                                                            </div>

                                                            <div id="foStoreDataMap" style="width: 100%; height: 100%;"></div>
                                                        </div>
                                                        <p style="font-size: 13px; color: #64748b; margin: 0 0 4px 0;">Arrastra el pin o haz clic en el mapa para ajustar la ubicación exacta.</p>
                                                        <div style="font-size: 13px; color: #334155; margin-bottom: 20px; font-family: monospace;">
                                                            Coordenadas guardadas: <span id="foStoreData_coordsDisplay">-12.06513, -75.20486</span>
                                                            <input type="hidden" id="foStoreData_lat" value="-12.06513">
                                                            <input type="hidden" id="foStoreData_lng" value="-75.20486">
                                                        </div>

                                                        <div style="display: flex; justify-content: flex-start;">
                                                            <button type="button" onclick="foBizSaveStoreData('ubicacion');" style="padding: 10px 24px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14.5px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; transition: background 0.15s;">
                                                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
                                                                <span>Guardar ubicación</span>
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <!-- 3. SUBTAB: IMÁGENES (Imagen 5) -->
                                                    <div id="foStoreDataSub_images" class="fo-storedata-pane" style="display: none; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 28px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 20px;">
                                                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#0f172a" stroke-width="2"><rect width="18" height="18" x="3" y="3" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m21 15-3.086-3.086a2 2 0 0 0-2.828 0L6 21"/></svg>
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Imágenes del Negocio</h3>
                                                        </div>

                                                        <!-- Subpíldoras: Logo | Portada | Fachada -->
                                                        <div style="background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 4px; display: flex; gap: 6px; margin-bottom: 24px;">
                                                            <button type="button" class="fo-img-pill-btn active" data-imgsec="logo" onclick="foBizSelectImageSection('logo');" style="flex: 1; padding: 8px 16px; border-radius: 7px; border: none; font-size: 14px; font-weight: 600; cursor: pointer; background: #ffffff; color: #0f172a; box-shadow: 0 1px 2px rgba(0,0,0,0.05);">Logo</button>
                                                            <button type="button" class="fo-img-pill-btn" data-imgsec="portada" onclick="foBizSelectImageSection('portada');" style="flex: 1; padding: 8px 16px; border-radius: 7px; border: none; font-size: 14px; font-weight: 600; cursor: pointer; background: transparent; color: #64748b;">Portada</button>
                                                            <button type="button" class="fo-img-pill-btn" data-imgsec="fachada" onclick="foBizSelectImageSection('fachada');" style="flex: 1; padding: 8px 16px; border-radius: 7px; border: none; font-size: 14px; font-weight: 600; cursor: pointer; background: transparent; color: #64748b;">Fachada</button>
                                                        </div>

                                                        <!-- Sección Logo (onboarding-logo) -->
                                                        <div id="onboarding-logo" class="fo-img-panel" style="display: flex; flex-direction: column; align-items: center; text-align: center;">
                                                            <span style="font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 4px;">Tamaño: 500 × 500 píxeles (mínimo)</span>
                                                            <span style="font-size: 13.5px; color: #64748b; margin-bottom: 2px;">Políticas de Imagen en plataforma Fastorder:</span>
                                                            <span style="font-size: 13px; color: #64748b; margin-bottom: 2px;">Usado para pedidos para llevar.</span>
                                                            <span style="font-size: 13px; color: #64748b; margin-bottom: 20px;">Logos no deben contener número de teléfono o direcciones</span>

                                                            <!-- Dashed Box Preview -->
                                                            <div id="foStoreData_logoBox" onclick="document.getElementById('foStoreData_logoFile').click();" style="width: 200px; height: 200px; border: 2px dashed #cbd5e1; border-radius: 14px; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 16px; cursor: pointer; margin-bottom: 18px; background: #fafafa; transition: border-color 0.2s;">
                                                                <div id="foStoreData_logoEmpty">
                                                                    <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.8" style="margin-bottom: 10px;"><rect width="18" height="18" x="3" y="3" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m21 15-3.086-3.086a2 2 0 0 0-2.828 0L6 21"/></svg>
                                                                    <span style="font-size: 12.5px; color: #64748b; line-height: 1.4; display: block;">Sin logo — sube una imagen cuadrada (mín. 500×500 px)</span>
                                                                </div>
                                                                <img id="foStoreData_logoImg" src="" style="display: none; max-width: 100%; max-height: 100%; object-fit: contain; border-radius: 8px;">
                                                            </div>
                                                            <input type="file" id="foStoreData_logoFile" accept="image/*" style="display: none;" onchange="foBizHandleFileSelect(this, 'logo');">
                                                            <button type="button" onclick="document.getElementById('foStoreData_logoFile').click();" style="padding: 9px 22px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" x2="12" y1="3" y2="15"/></svg>
                                                                <span>Subir logo</span>
                                                            </button>
                                                        </div>

                                                        <!-- Sección Portada -->
                                                        <div id="onboarding-portada" class="fo-img-panel" style="display: none; flex-direction: column; align-items: center; text-align: center;">
                                                            <span style="font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 4px;">Tamaño: 1440 × 656 píxeles (relación 2.2:1)</span>
                                                            <span style="font-size: 13px; color: #64748b; margin-bottom: 20px;">Esta imagen se muestra en la cabecera del perfil de tu tienda en la app móvil.</span>

                                                            <!-- Dashed Box Preview -->
                                                            <div id="foStoreData_portadaBox" onclick="document.getElementById('foStoreData_portadaFile').click();" style="width: 380px; height: 175px; border: 2px dashed #cbd5e1; border-radius: 14px; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 16px; cursor: pointer; margin-bottom: 18px; background: #fafafa; transition: border-color 0.2s;">
                                                                <div id="foStoreData_portadaEmpty">
                                                                    <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.8" style="margin-bottom: 10px;"><rect width="18" height="18" x="3" y="3" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m21 15-3.086-3.086a2 2 0 0 0-2.828 0L6 21"/></svg>
                                                                    <span style="font-size: 12.5px; color: #64748b; line-height: 1.4; display: block;">Sin portada — sube una imagen panorámica (1440×656 px)</span>
                                                                </div>
                                                                <img id="foStoreData_portadaImg" src="" style="display: none; max-width: 100%; max-height: 100%; object-fit: cover; border-radius: 8px;">
                                                            </div>
                                                            <input type="file" id="foStoreData_portadaFile" accept="image/*" style="display: none;" onchange="foBizHandleFileSelect(this, 'portada');">
                                                            <button type="button" onclick="document.getElementById('foStoreData_portadaFile').click();" style="padding: 9px 22px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" x2="12" y1="3" y2="15"/></svg>
                                                                <span>Subir portada</span>
                                                            </button>
                                                        </div>

                                                        <!-- Sección Fachada (onboarding-fachada) -->
                                                        <div id="onboarding-fachada" class="fo-img-panel" style="display: none; flex-direction: column; align-items: center; text-align: center;">
                                                            <span style="font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 4px;">Tamaño: Foto vertical de la fachada exterior</span>
                                                            <span style="font-size: 13px; color: #64748b; margin-bottom: 20px;">Permite a los repartidores de Fastorder ubicar con facilidad la entrada de tu local.</span>

                                                            <!-- Dashed Box Preview -->
                                                            <div id="foStoreData_fachadaBox" onclick="document.getElementById('foStoreData_fachadaFile').click();" style="width: 200px; height: 260px; border: 2px dashed #cbd5e1; border-radius: 14px; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 16px; cursor: pointer; margin-bottom: 18px; background: #fafafa; transition: border-color 0.2s;">
                                                                <div id="foStoreData_fachadaEmpty">
                                                                    <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.8" style="margin-bottom: 10px;"><rect width="18" height="18" x="3" y="3" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m21 15-3.086-3.086a2 2 0 0 0-2.828 0L6 21"/></svg>
                                                                    <span style="font-size: 12.5px; color: #64748b; line-height: 1.4; display: block;">Sin fachada — sube una foto vertical del local</span>
                                                                </div>
                                                                <img id="foStoreData_fachadaImg" src="" style="display: none; max-width: 100%; max-height: 100%; object-fit: cover; border-radius: 8px;">
                                                            </div>
                                                            <input type="file" id="foStoreData_fachadaFile" accept="image/*" style="display: none;" onchange="foBizHandleFileSelect(this, 'fachada');">
                                                            <button type="button" onclick="document.getElementById('foStoreData_fachadaFile').click();" style="padding: 9px 22px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" x2="12" y1="3" y2="15"/></svg>
                                                                <span>Subir fachada</span>
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <!-- 4. SUBTAB: FACTURACIÓN (Imagen 6) -->
                                                    <div id="foStoreDataSub_billing" class="fo-storedata-pane" style="display: none; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 28px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 24px;">
                                                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#0f172a" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" x2="8" y1="13" y2="13"/><line x1="16" x2="8" y1="17" y2="17"/></svg>
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Información de Facturación</h3>
                                                        </div>

                                                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px;">
                                                            <div>
                                                                <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">RUC de Facturación</label>
                                                                <input type="text" id="foStoreData_ruc_fact" value="20608945123" maxlength="11" onblur="foBizAutoLookupSunat(this.value);" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                                <span style="display: block; font-size: 12.5px; color: #64748b; margin-top: 6px;">Con 11 dígitos, al salir del campo consultamos el RUC y completamos razón social y dirección (mismo servicio que «Extraer»).</span>
                                                            </div>
                                                            <div>
                                                                <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">Razón Social</label>
                                                                <input type="text" id="foStoreData_razon_social" value="CHIFA ALEX S.A.C." style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                            </div>
                                                        </div>

                                                        <div style="margin-bottom: 24px;">
                                                            <label style="display: block; font-size: 14px; font-weight: 600; color: #0f172a; margin-bottom: 8px;">Dirección de Facturación</label>
                                                            <input type="text" id="foStoreData_direccion_fiscal" value="AV. MARISCAL CASTILLA NRO 2964, HUANCAYO" style="width: 100%; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14.5px; color: #0f172a; outline: none; box-sizing: border-box;">
                                                        </div>

                                                        <div style="display: flex; align-items: center; gap: 12px;">
                                                            <button type="button" onclick="foBizAutoLookupSunat(document.getElementById('foStoreData_ruc_fact').value);" style="padding: 10px 20px; background: #ffffff; border: 1px solid #cbd5e1; color: #0f172a; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.15s;">
                                                                Extraer
                                                            </button>
                                                            <button type="button" onclick="foBizSaveStoreData('facturacion');" style="padding: 10px 24px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; transition: background 0.15s;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
                                                                <span>Guardar</span>
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <!-- 5. SUBTAB: CONFIG (Imagen 7) -->
                                                    <div id="foStoreDataSub_config" class="fo-storedata-pane" style="display: none; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 28px; box-shadow: 0 1px 3px rgba(0,0,0,0.04);">
                                                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 24px;">
                                                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#0f172a" stroke-width="2"><path d="M12.22 2h-.44a2 2 0 0 0-2 2v.18a2 2 0 0 1-1 1.73l-.43.25a2 2 0 0 1-2 0l-.15-.08a2 2 0 0 0-2.73.73l-.22.38a2 2 0 0 0 .73 2.73l.15.1a2 2 0 0 1 1 1.72v.51a2 2 0 0 1-1 1.74l-.15.09a2 2 0 0 0-.73 2.73l.22.38a2 2 0 0 0 2.73.73l.15-.08a2 2 0 0 1 2 0l.43.25a2 2 0 0 1 1 1.73V20a2 2 0 0 0 2 2h.44a2 2 0 0 0 2-2v-.18a2 2 0 0 1 1-1.73l.43-.25a2 2 0 0 1 2 0l.15.08a2 2 0 0 0 2.73-.73l.22-.39a2 2 0 0 0-.73-2.73l-.15-.08a2 2 0 0 1-1-1.74v-.5a2 2 0 0 1 1-1.74l.15-.09a2 2 0 0 0 .73-2.73l-.22-.38a2 2 0 0 0-2.73-.73l-.15.08a2 2 0 0 1-2 0l-.43-.25a2 2 0 0 1-1-1.73V4a2 2 0 0 0-2-2z"/><circle cx="12" cy="12" r="3"/></svg>
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Configuración de Sucursal</h3>
                                                        </div>
                                                        <div style="display: flex; flex-direction: column; gap: 16px;">
                                                            <div style="display: flex; align-items: center; justify-content: space-between; padding: 14px 18px; border: 1px solid #e2e8f0; border-radius: 8px;">
                                                                <div>
                                                                    <strong style="display: block; font-size: 14px; color: #0f172a;">Apertura para pedidos</strong>
                                                                    <span style="font-size: 13px; color: #64748b;">Habilita la tienda para recibir pedidos de clientes automáticamente.</span>
                                                                </div>
                                                                <input type="checkbox" id="foStoreData_configApertura" onchange="foBizEvalTabChecks();" style="width: 20px; height: 20px; accent-color: #2563eb; cursor: pointer;">
                                                            </div>
                                                            <div style="display: flex; align-items: center; justify-content: space-between; padding: 14px 18px; border: 1px solid #e2e8f0; border-radius: 8px;">
                                                                <div>
                                                                    <strong style="display: block; font-size: 14px; color: #0f172a;">Sonidos de alerta de pedidos</strong>
                                                                    <span style="font-size: 13px; color: #64748b;">Emitir timbre al ingresar un nuevo pedido por Fastorder.</span>
                                                                </div>
                                                                <input type="checkbox" id="foStoreData_configSonidos" onchange="foBizEvalTabChecks();" style="width: 20px; height: 20px; accent-color: #2563eb; cursor: pointer;">
                                                            </div>
                                                        </div>
                                                    </div>
                                                    </div> <!-- Fin foStoreDataMainBody -->
                                                </div>

                                                <!-- MODAL EMERGENTE: CONFIRMACIÓN DE GUARDADO EN BASE DE DATOS -->
                                                <div id="foBizSaveSuccessModal" style="display: none; position: fixed; inset: 0; z-index: 1000000; background: rgba(15, 23, 42, 0.6); backdrop-filter: blur(4px); -webkit-backdrop-filter: blur(4px); align-items: center; justify-content: center;">
                                                    <div style="background: #ffffff; border-radius: 20px; width: 90%; max-width: 430px; padding: 34px 28px; text-align: center; box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.3); border: 1px solid #e2e8f0; position: relative;">
                                                        <!-- Icono Check Verde Vibrante -->
                                                        <div style="width: 72px; height: 72px; background: #dcfce7; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 20px; color: #16a34a; box-shadow: 0 4px 14px rgba(22, 163, 74, 0.25);">
                                                            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
                                                                <polyline points="20 6 9 17 4 12"></polyline>
                                                            </svg>
                                                        </div>
                                                        <h3 id="foBizSaveModalTitle" style="font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 10px 0; letter-spacing: -0.4px;">¡Guardado con Éxito!</h3>
                                                        <p id="foBizSaveModalMsg" style="font-size: 14.5px; color: #64748b; line-height: 1.5; margin: 0 0 26px 0;">Los datos se han registrado y sincronizado correctamente en la base de datos.</p>
                                                        <button type="button" onclick="foBizCloseSaveModal();" style="width: 100%; padding: 12px 20px; background: #0f172a; color: #ffffff; border: none; border-radius: 10px; font-size: 15px; font-weight: 700; cursor: pointer; transition: background 0.15s; box-shadow: 0 4px 10px rgba(15, 23, 42, 0.15);" onmouseover="this.style.background='#1e293b';" onmouseout="this.style.background='#0f172a';">
                                                            Entendido
                                                        </button>
                                                    </div>
                                                </div>

                                                <!-- MODAL: DNI AMBAS CARAS -->
                                                <div id="foBizModalDni" style="display: none; position: fixed; inset: 0; background: rgba(15,23,42,0.65); z-index: 100000; align-items: center; justify-content: center; backdrop-filter: blur(4px);">
                                                    <div style="background: #ffffff; width: 90%; max-width: 520px; border-radius: 16px; padding: 26px 28px; box-shadow: 0 20px 40px rgba(0,0,0,0.2);">
                                                        <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px;">
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Subir DNI (Ambas Caras)</h3>
                                                            <button type="button" onclick="foBizCloseDniModal();" style="background: transparent; border: none; font-size: 20px; color: #94a3b8; cursor: pointer;">&times;</button>
                                                        </div>
                                                        <p style="font-size: 13.5px; color: #64748b; margin: 0 0 20px 0;">Sube una foto clara del anverso y reverso de tu documento de identidad para verificación.</p>
                                                        
                                                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 22px;">
                                                            <!-- Anverso -->
                                                            <div onclick="document.getElementById('foStoreData_dniAnversoFile').click();" style="border: 2px dashed #cbd5e1; border-radius: 10px; padding: 14px; text-align: center; cursor: pointer; background: #fafafa;">
                                                                <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="1.8" style="margin-bottom: 6px;"><rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" x2="22" y1="10" y2="10"/></svg>
                                                                <span id="foStoreData_dniAnversoStatus" style="font-size: 12.5px; font-weight: 600; color: #334155; display: block;">Anverso (Frente)</span>
                                                                <input type="file" id="foStoreData_dniAnversoFile" accept="image/*" style="display: none;" onchange="foBizHandleDniFile(this, 'anverso');">
                                                            </div>
                                                            <!-- Reverso -->
                                                            <div onclick="document.getElementById('foStoreData_dniReversoFile').click();" style="border: 2px dashed #cbd5e1; border-radius: 10px; padding: 14px; text-align: center; cursor: pointer; background: #fafafa;">
                                                                <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="1.8" style="margin-bottom: 6px;"><rect width="20" height="14" x="2" y="5" rx="2"/><line x1="6" x2="10" y1="12" y2="12"/><line x1="6" x2="14" y1="15" y2="15"/></svg>
                                                                <span id="foStoreData_dniReversoStatus" style="font-size: 12.5px; font-weight: 600; color: #334155; display: block;">Reverso (Atrás)</span>
                                                                <input type="file" id="foStoreData_dniReversoFile" accept="image/*" style="display: none;" onchange="foBizHandleDniFile(this, 'reverso');">
                                                            </div>
                                                        </div>

                                                        <div style="display: flex; justify-content: flex-end; gap: 10px;">
                                                            <button type="button" onclick="foBizCloseDniModal();" style="padding: 9px 18px; border: 1px solid #cbd5e1; background: #ffffff; border-radius: 8px; font-size: 14px; font-weight: 600; color: #475569; cursor: pointer;">Cancelar</button>
                                                            <button type="button" onclick="foBizSaveDni();" style="padding: 9px 22px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer;">Guardar DNI</button>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- MODAL: CONTRATO DE DELIVERY (PDF) -->
                                                <div id="foBizModalContract" style="display: none; position: fixed; inset: 0; background: rgba(15,23,42,0.65); z-index: 100000; align-items: center; justify-content: center; backdrop-filter: blur(4px);">
                                                    <div style="background: #ffffff; width: 90%; max-width: 500px; border-radius: 16px; padding: 26px 28px; box-shadow: 0 20px 40px rgba(0,0,0,0.2);">
                                                        <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px;">
                                                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0;">Contrato de Delivery (PDF)</h3>
                                                            <button type="button" onclick="foBizCloseContractModal();" style="background: transparent; border: none; font-size: 20px; color: #94a3b8; cursor: pointer;">&times;</button>
                                                        </div>
                                                        <p style="font-size: 13.5px; color: #64748b; margin: 0 0 20px 0;">Sube el contrato de afiliación firmado en formato PDF para culminar los requisitos.</p>
                                                        
                                                        <div onclick="document.getElementById('foStoreData_contractFile').click();" style="border: 2px dashed #cbd5e1; border-radius: 10px; padding: 28px; text-align: center; cursor: pointer; background: #fafafa; margin-bottom: 22px;">
                                                            <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="1.8" style="margin-bottom: 8px;"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" x2="8" y1="13" y2="13"/><line x1="16" x2="8" y1="17" y2="17"/></svg>
                                                            <span id="foStoreData_contractStatus" style="font-size: 14px; font-weight: 600; color: #334155; display: block;">Haz clic para seleccionar tu contrato PDF</span>
                                                            <input type="file" id="foStoreData_contractFile" accept="application/pdf,image/*" style="display: none;" onchange="foBizHandleContractFile(this);">
                                                        </div>

                                                        <div style="display: flex; justify-content: flex-end; gap: 10px;">
                                                            <button type="button" onclick="foBizCloseContractModal();" style="padding: 9px 18px; border: 1px solid #cbd5e1; background: #ffffff; border-radius: 8px; font-size: 14px; font-weight: 600; color: #475569; cursor: pointer;">Cancelar</button>
                                                            <button type="button" onclick="foBizSaveContract();" style="padding: 9px 22px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer;">Guardar Contrato</button>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- 2. VIEW: PRODUCTOS -> ITEMS -->
                                                <div id="foBizBranchTab_items" class="fo-branch-tab-content">
                                                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px;">
                                                        <h2 style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0;">Tus productos</h2>
                                                        <div style="display: flex; align-items: center; gap: 12px;">
                                                            <button type="button" style="padding: 9px 18px; background: #ffffff; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #334155; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <span style="font-weight: 800;">$</span> Editar precios
                                                            </button>
                                                            <button type="button" onclick="foBizOpenNewProductModal();" style="padding: 9px 20px; background: #2563eb; border: none; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #ffffff; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                                                                Nuevo producto
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 18px; overflow-x: auto;">
                                                        <span style="display: inline-flex; align-items: center; gap: 8px; padding: 6px 14px; background: #eff6ff; color: #2563eb; border-radius: 20px; font-size: 13.5px; font-weight: 600; border: 1px solid #bfdbfe; cursor: pointer;">
                                                            Todos <span style="background: #dbeafe; padding: 2px 8px; border-radius: 10px; font-size: 12px;">0</span>
                                                        </span>
                                                    </div>

                                                    <div style="display: flex; align-items: center; gap: 16px; font-size: 15px; color: #475569; font-weight: 500; margin-bottom: 20px; padding-bottom: 14px; border-bottom: 1px solid #e2e8f0;">
                                                        <span>0 productos</span>
                                                        <span style="color: #cbd5e1;">•</span>
                                                        <span>0 Delivery</span>
                                                        <span style="color: #cbd5e1;">•</span>
                                                        <span>0 Llevar</span>
                                                        <span style="color: #cbd5e1;">•</span>
                                                        <span>0 Salón</span>
                                                    </div>

                                                    <div style="display: flex; gap: 14px; align-items: center; margin-bottom: 24px;">
                                                        <div style="position: relative; flex: 1;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="2" style="position: absolute; left: 14px; top: 50%; transform: translateY(-50%);"><circle cx="11" cy="11" r="8"/><line x1="21" x2="16.65" y1="21" y2="16.65"/></svg>
                                                            <input type="text" placeholder="Buscar por nombre, código..." style="width: 100%; padding: 10px 14px 10px 40px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px; outline: none; background: #ffffff; box-sizing: border-box;">
                                                        </div>
                                                        <select style="padding: 10px 16px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px; background: #ffffff; color: #334155; font-weight: 500;">
                                                            <option>Categoría: Todas</option>
                                                        </select>
                                                        <select style="padding: 10px 16px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px; background: #ffffff; color: #334155; font-weight: 500;">
                                                            <option>Estado: Todos</option>
                                                        </select>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 70px 30px; text-align: center;">
                                                        <div style="width: 58px; height: 58px; border-radius: 50%; background: #fef2f2; color: #ef4444; display: inline-flex; align-items: center; justify-content: center; font-size: 26px; margin-bottom: 16px; border: 1px solid #fee2e2;">
                                                            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/></svg>
                                                        </div>
                                                        <h3 style="font-size: 18px; font-weight: 800; color: #1e293b; margin: 0 0 8px 0;">No hay productos</h3>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0 0 22px 0;">No se encontraron productos registrados en esta tienda.</p>
                                                        <button type="button" onclick="foBizOpenNewProductModal();" style="padding: 11px 24px; background: #2563eb; color: #ffffff; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                                                            Nuevo producto
                                                        </button>
                                                    </div>
                                                </div>

                                                <!-- 3. VIEW: PRODUCTOS -> CATEGORÍAS -->
                                                <div id="foBizBranchTab_categories" class="fo-branch-tab-content">
                                                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px;">
                                                        <h2 style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0;">Categorías</h2>
                                                        <div style="display: flex; align-items: center; gap: 16px;">
                                                            <label style="display: flex; align-items: center; gap: 8px; font-size: 13.5px; color: #475569; cursor: pointer;">
                                                                <input type="checkbox"> Ordenar categorías manualmente
                                                            </label>
                                                            <button type="button" onclick="if(typeof mostrarToast==='function') mostrarToast('Nueva Categoría', 'fa-solid fa-plus');" style="padding: 9px 20px; background: #2563eb; border: none; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #ffffff; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                                                                Nueva Categoría
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 20px;">
                                                        <span style="padding: 6px 14px; background: #eff6ff; color: #2563eb; border-radius: 20px; font-size: 13px; font-weight: 600; border: 1px solid #bfdbfe; cursor: pointer;">Todos (0)</span>
                                                        <span style="padding: 6px 14px; background: #ffffff; color: #64748b; border-radius: 20px; font-size: 13px; font-weight: 500; border: 1px solid #e2e8f0; cursor: pointer;">Delivery (0)</span>
                                                        <span style="padding: 6px 14px; background: #ffffff; color: #64748b; border-radius: 20px; font-size: 13px; font-weight: 500; border: 1px solid #e2e8f0; cursor: pointer;">Llevar (0)</span>
                                                        <span style="padding: 6px 14px; background: #ffffff; color: #64748b; border-radius: 20px; font-size: 13px; font-weight: 500; border: 1px solid #e2e8f0; cursor: pointer;">Salón (0)</span>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; overflow: hidden;">
                                                        <table style="width: 100%; border-collapse: collapse; text-align: left; font-size: 13.5px;">
                                                            <thead>
                                                                <tr style="background: #f8fafc; border-bottom: 1px solid #e2e8f0; color: #475569; font-size: 13.5px; font-weight: 700; text-transform: uppercase;">
                                                                    <th style="padding: 14px 20px;">Orden</th>
                                                                    <th style="padding: 14px 20px;">Nombre</th>
                                                                    <th style="padding: 14px 20px;">Descripción</th>
                                                                    <th style="padding: 14px 20px;">Imagen</th>
                                                                    <th style="padding: 14px 20px;">Productos</th>
                                                                    <th style="padding: 14px 20px;">Visible</th>
                                                                    <th style="padding: 14px 20px; text-align: right;">Acciones</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td colspan="7" style="padding: 48px; text-align: center; color: #94a3b8;">
                                                                        <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="#cbd5e1" stroke-width="1.85" style="margin-bottom: 10px; display: inline-block;"><path d="M12.586 2.586A2 2 0 0 0 11.172 2H4a2 2 0 0 0-2 2v7.172a2 2 0 0 0 .586 1.414l8.704 8.704a2.426 2.426 0 0 0 3.42 0l6.58-6.58a2.426 2.426 0 0 0 0-3.42z"/><circle cx="7.5" cy="7.5" r=".5" fill="currentColor"/></svg>
                                                                        <span style="display: block; font-size: 14px;">No se encontraron categorías registradas</span>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>

                                                <!-- 4. VIEW: PRODUCTOS -> ÁREAS DE PRODUCCIÓN -->
                                                <div id="foBizBranchTab_areas" class="fo-branch-tab-content">
                                                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px;">
                                                        <div>
                                                            <h2 style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0 0 6px 0;">Áreas de Producción</h2>
                                                            <span style="font-size: 14px; color: #64748b;">Administra las áreas de preparación de tu negocio como cocina, barra, parrilla, etc.</span>
                                                        </div>
                                                        <button type="button" onclick="if(typeof mostrarToast==='function') mostrarToast('Nueva Área', 'fa-solid fa-industry');" style="padding: 9px 20px; background: #2563eb; border: none; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #ffffff; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                                                            Nueva Área
                                                        </button>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 70px 30px; text-align: center;">
                                                        <div style="width: 58px; height: 58px; border-radius: 50%; background: #eff6ff; color: #2563eb; display: inline-flex; align-items: center; justify-content: center; font-size: 26px; margin-bottom: 16px; border: 1px solid #dbeafe;">
                                                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M2 20a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V8l-7 5V8l-7 5V4a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2Z"/></svg>
                                                        </div>
                                                        <h3 style="font-size: 18px; font-weight: 800; color: #1e293b; margin: 0 0 8px 0;">No tienes áreas de producción creadas</h3>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0 0 22px 0;">Las áreas de producción te permiten organizar la comanda a cocina, barra, etc.</p>
                                                    </div>
                                                </div>

                                                <!-- 5. VIEW: PRODUCTOS -> SECCIÓN DE OPCIONES -->
                                                <div id="foBizBranchTab_section-options" class="fo-branch-tab-content">
                                                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px;">
                                                        <div>
                                                            <h2 style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0 0 6px 0;">Secciones de Opciones</h2>
                                                            <span style="font-size: 14px; color: #64748b;">Grupos de modificadores como "Elige tu salsa", "Tamaño de bebida", etc.</span>
                                                        </div>
                                                        <div style="display: flex; align-items: center; gap: 12px;">
                                                            <button type="button" style="padding: 9px 18px; background: #ffffff; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #334155; cursor: pointer;">
                                                                Limpiar Filtros
                                                            </button>
                                                            <button type="button" onclick="if(typeof mostrarToast==='function') mostrarToast('Nueva Sección', 'fa-solid fa-plus');" style="padding: 9px 20px; background: #2563eb; border: none; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #ffffff; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                                                                Nueva Sección
                                                            </button>
                                                        </div>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 70px 30px; text-align: center;">
                                                        <div style="width: 58px; height: 58px; border-radius: 50%; background: #eff6ff; color: #2563eb; display: inline-flex; align-items: center; justify-content: center; font-size: 26px; margin-bottom: 16px; border: 1px solid #dbeafe;">
                                                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="18" x="3" y="3" rx="2"/><path d="M3 9h18"/><path d="M9 21V9"/></svg>
                                                        </div>
                                                        <h3 style="font-size: 18px; font-weight: 800; color: #1e293b; margin: 0 0 8px 0;">No hay secciones de opciones</h3>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0;">Crea grupos de opciones para personalizar tus productos.</p>
                                                    </div>
                                                </div>

                                                <!-- 6. VIEW: PRODUCTOS -> OPCIONES -->
                                                <div id="foBizBranchTab_options" class="fo-branch-tab-content">
                                                    <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px;">
                                                        <div>
                                                            <h2 style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0 0 6px 0;">Opciones de Productos</h2>
                                                            <span style="font-size: 14px; color: #64748b;">Modificadores individuales como Salsa tártara, Mayonesa, Gaseosa personal, etc.</span>
                                                        </div>
                                                        <button type="button" onclick="if(typeof mostrarToast==='function') mostrarToast('Nueva Opción', 'fa-solid fa-plus');" style="padding: 9px 20px; background: #2563eb; border: none; border-radius: 8px; font-size: 13.5px; font-weight: 600; color: #ffffff; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                                                            Nueva Opción
                                                        </button>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 70px 30px; text-align: center;">
                                                        <div style="width: 58px; height: 58px; border-radius: 50%; background: #eff6ff; color: #2563eb; display: inline-flex; align-items: center; justify-content: center; font-size: 26px; margin-bottom: 16px; border: 1px solid #dbeafe;">
                                                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
                                                        </div>
                                                        <h3 style="font-size: 18px; font-weight: 800; color: #1e293b; margin: 0 0 8px 0;">No se encontraron opciones</h3>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0;">Agrega opciones para asociar a tus secciones de modificadores.</p>
                                                    </div>
                                                </div>

                                                <!-- 7. VIEW: PRODUCTOS -> STOCK -->
                                                <div id="foBizBranchTab_stock" class="fo-branch-tab-content">
                                                    <div style="margin-bottom: 24px;">
                                                        <h2 style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0 0 6px 0;">Inventario y Stock de Productos</h2>
                                                        <span style="font-size: 14px; color: #64748b;">Control de existencias y disponibilidad en tiempo real</span>
                                                    </div>

                                                    <!-- 3 KPI Cards Stock -->
                                                    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px; margin-bottom: 24px;">
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 14px; color: #64748b; font-weight: 600; margin-bottom: 8px;">Total Productos</div>
                                                            <div style="font-size: 26px; font-weight: 800; color: #0f172a;">0</div>
                                                        </div>
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 14px; color: #16a34a; font-weight: 600; margin-bottom: 8px;">En Stock</div>
                                                            <div style="font-size: 26px; font-weight: 800; color: #16a34a;">0</div>
                                                        </div>
                                                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 24px;">
                                                            <div style="font-size: 14px; color: #ea580c; font-weight: 600; margin-bottom: 8px;">Bajo Stock</div>
                                                            <div style="font-size: 26px; font-weight: 800; color: #ea580c;">0</div>
                                                        </div>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 70px 30px; text-align: center;">
                                                        <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#cbd5e1" stroke-width="1.85" style="margin-bottom: 14px; display: inline-block;"><path d="M16.5 9.4 7.55 4.24a1.78 1.78 0 0 0-2.5 1.55v12.42a1.78 1.78 0 0 0 2.5 1.55L16.5 14.6a1.78 1.78 0 0 0 0-3.2z"/><path d="M21 16V8"/></svg>
                                                        <h3 style="font-size: 18px; font-weight: 800; color: #1e293b; margin: 0 0 8px 0;">No hay items en inventario</h3>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0;">Los productos creados aparecerán aquí para control de stock.</p>
                                                    </div>
                                                </div>

                                                <!-- 8. VIEW GENÉRICA PARA OTRAS PESTAÑAS (Reportes, Facturación, Usuarios, Horarios, etc.) -->
                                                <div id="foBizBranchTab_generic" class="fo-branch-tab-content">
                                                    <div style="margin-bottom: 24px;">
                                                        <h2 id="foBizBranchGenericTitle" style="font-size: 24px; font-weight: 800; color: #1e293b; margin: 0 0 6px 0;">Módulo</h2>
                                                        <span style="font-size: 14px; color: #64748b;">Administración y configuración para esta sucursal</span>
                                                    </div>

                                                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 14px; padding: 70px 30px; text-align: center;">
                                                        <div style="width: 58px; height: 58px; border-radius: 50%; background: #eff6ff; color: #2563eb; display: inline-flex; align-items: center; justify-content: center; font-size: 26px; margin-bottom: 16px; border: 1px solid #dbeafe;">
                                                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round"><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"/><path d="m3.3 7 8.7 5 8.7-5"/><path d="M12 22V12"/></svg>
                                                        </div>
                                                        <h3 style="font-size: 18px; font-weight: 800; color: #1e293b; margin: 0 0 8px 0;">Módulo en preparación</h3>
                                                        <p style="font-size: 14px; color: #64748b; margin: 0;">Esta sección está lista y configurada para sincronizar con la sucursal seleccionada.</p>
                                                    </div>
                                                </div>

                                            </main>

                                        </div>
                                    </div>

                                    <!-- ===================================================================
         MODAL: CREAR NUEVA TIENDA (DISEÑO MEJORADO Y SUAVE A LA VISTA)
         =================================================================== -->
                                    <div id="foBizModalNewStore" class="fo-biz-modal-overlay" style="display: none; background: rgba(15, 23, 42, 0.65); backdrop-filter: blur(6px); position: fixed; inset: 0; z-index: 999999; align-items: center; justify-content: center; padding: 24px 16px;">
                                        <div class="fo-biz-modal-dialog" style="max-width: 900px; width: 100%; border-radius: 20px; overflow: hidden; box-shadow: 0 25px 65px -12px rgba(15, 23, 42, 0.28), 0 0 0 1px rgba(0,0,0,0.04); background: #ffffff; border: none;">

                                            <!-- Cabecera Blanca Limpia (Sin azul oscuro ni gris apagado) -->
                                            <div class="fo-biz-modal-header" style="background: #ffffff; padding: 22px 32px; display: flex; align-items: center; justify-content: space-between; border-bottom: 1px solid #f1f5f9;">
                                                <div class="fo-biz-modal-title" style="display: flex; align-items: center; gap: 15px;">
                                                    <div class="fo-biz-modal-icon-badge" style="width: 44px; height: 44px; border-radius: 12px; background: #eff6ff; color: #0050FF; display: flex; align-items: center; justify-content: center; font-size: 20px; border: 1px solid #dbeafe;">
                                                        <i class="fa-solid fa-store"></i>
                                                    </div>
                                                    <div>
                                                        <h3 style="margin: 0; font-size: 20px; font-weight: 850; color: #0f172a; letter-spacing: -0.3px;">Crear Nueva Tienda</h3>
                                                        <p style="margin: 3px 0 0 0; font-size: 13.5px; color: #64748b; font-weight: 500;">Complete la información para registrar su tienda en Fastorder</p>
                                                    </div>
                                                </div>
                                                <button type="button" class="fo-biz-modal-close" onclick="foBizCloseNewStoreModal();" title="Cerrar" style="background: #f1f5f9; border: 1px solid #e2e8f0; color: #64748b; width: 36px; height: 36px; border-radius: 50%; cursor: pointer; display: flex; align-items: center; justify-content: center; font-size: 15px; transition: all 0.2s;">
                                                    <i class="fa-solid fa-xmark"></i>
                                                </button>
                                            </div>

                                            <!-- Cuerpo del Modal (Fondo Blanco Limpio #ffffff) -->
                                            <div class="fo-biz-modal-body" style="padding: 26px 32px 32px; max-height: 80vh; overflow-y: auto; background: #ffffff;">
                                                <form id="foBizNewStoreForm" onsubmit="foBizSaveStore(event);">

                                                    <!-- 1. Tipo de Negocio -->
                                                    <div style="background: #ffffff; border: 1.5px solid #edf2f7; border-radius: 16px; padding: 22px 26px; margin-bottom: 20px; box-shadow: 0 1px 4px rgba(15,23,42,0.03);">
                                                        <div style="display: flex; align-items: center; gap: 12px; padding-bottom: 14px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9;">
                                                            <div style="width: 38px; height: 38px; border-radius: 10px; background: #f8fafc; color: #475569; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; font-size: 16px;">
                                                                <i class="fa-solid fa-layer-group"></i>
                                                            </div>
                                                            <div>
                                                                <h4 style="margin: 0; font-size: 15px; font-weight: 800; color: #0f172a;">Tipo de Negocio</h4>
                                                                <p style="margin: 2px 0 0 0; font-size: 12.5px; color: #64748b;">Seleccione la categoría que mejor describe su negocio</p>
                                                            </div>
                                                        </div>

                                                        <div class="fo-biz-input-group" style="margin: 0;">
                                                            <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Tipo de Negocio *</label>
                                                            <select id="foBizStoreCategory" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; background: #ffffff; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                                <option value="" disabled selected>Seleccione un tipo de negocio</option>
                                                                <option value="Restaurante">Restaurante</option>
                                                                <option value="Licorería">Licorería</option>
                                                                <option value="Supermercado">Supermercado</option>
                                                                <option value="Pollería">Pollería</option>
                                                                <option value="Chifa">Chifa</option>
                                                                <option value="Cafetería">Cafetería</option>
                                                                <option value="Farmacia">Farmacia</option>
                                                                <option value="Panadería">Panadería</option>
                                                                <option value="Hamburguesería">Hamburguesería</option>
                                                                <option value="Pizzería">Pizzería</option>
                                                                <option value="Mascotas">Mascotas</option>
                                                                <option value="Otro">Otro Comercio</option>
                                                            </select>
                                                        </div>
                                                    </div>

                                                    <!-- 2. Información de la Tienda -->
                                                    <div style="background: #ffffff; border: 1.5px solid #edf2f7; border-radius: 16px; padding: 22px 26px; margin-bottom: 20px; box-shadow: 0 1px 4px rgba(15,23,42,0.03);">
                                                        <div style="display: flex; align-items: center; gap: 12px; padding-bottom: 14px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9;">
                                                            <div style="width: 38px; height: 38px; border-radius: 10px; background: #f8fafc; color: #475569; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; font-size: 16px;">
                                                                <i class="fa-solid fa-store"></i>
                                                            </div>
                                                            <div>
                                                                <h4 style="margin: 0; font-size: 15px; font-weight: 800; color: #0f172a;">Información de la Tienda</h4>
                                                                <p style="margin: 2px 0 0 0; font-size: 12.5px; color: #64748b;">Datos principales del establecimiento</p>
                                                            </div>
                                                        </div>

                                                        <div style="display: grid; gap: 16px;">
                                                            <div class="fo-biz-input-group" style="margin: 0;">
                                                                <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Nombre de la Tienda *</label>
                                                                <input type="text" id="foBizStoreName" placeholder="Ingrese el nombre del negocio" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                            </div>

                                                            <div class="fo-biz-input-group" style="margin: 0;">
                                                                <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Descripción *</label>
                                                                <input type="text" id="foBizStoreDesc" placeholder="Ingrese una descripción de la tienda" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                            </div>

                                                            <div class="fo-biz-input-group" style="margin: 0;">
                                                                <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Código de la tienda *</label>
                                                                <input type="text" id="foBizStoreCode" placeholder="Ingrese el código del negocio (ej. TIENDA-01)" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- 3. Datos de facturación -->
                                                    <div style="background: #ffffff; border: 1.5px solid #edf2f7; border-radius: 16px; padding: 22px 26px; margin-bottom: 20px; box-shadow: 0 1px 4px rgba(15,23,42,0.03);">
                                                        <div style="display: flex; align-items: center; justify-content: space-between; padding-bottom: 14px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9;">
                                                            <div style="display: flex; align-items: center; gap: 12px;">
                                                                <div style="width: 38px; height: 38px; border-radius: 10px; background: #f8fafc; color: #475569; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; font-size: 16px;">
                                                                    <i class="fa-solid fa-file-invoice"></i>
                                                                </div>
                                                                <div>
                                                                    <h4 style="margin: 0; font-size: 15px; font-weight: 800; color: #0f172a;">Datos de facturación</h4>
                                                                    <p style="margin: 2px 0 0 0; font-size: 12.5px; color: #64748b;">RUC, razón social y dirección fiscal para comprobantes electrónicos</p>
                                                                </div>
                                                            </div>
                                                            <div id="foBizRucHeaderBadge" style="display: none;">
                                                                <span style="display: inline-flex; align-items: center; gap: 6px; font-size: 11.5px; font-weight: 700; padding: 4px 10px; border-radius: 20px; background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0;">
                                                                    <i class="fa-solid fa-circle-check"></i> Verificado SUNAT
                                                                </span>
                                                            </div>
                                                        </div>

                                                        <div style="display: grid; gap: 16px;">
                                                            <div class="fo-biz-input-group" style="margin: 0;">
                                                                <label style="display: flex; align-items: center; justify-content: space-between; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">
                                                                    <span>RUC de facturación <span style="color: #ef4444;">*</span></span>
                                                                    <span style="font-size: 12px; font-weight: 500; color: #64748b;">11 dígitos</span>
                                                                </label>
                                                                <div style="position: relative; display: flex; align-items: center;">
                                                                    <input type="text" id="foBizStoreRuc" placeholder="11 dígitos (SUNAT)" maxlength="11" required
                                                                        style="width: 100%; padding: 13px 44px 13px 16px; border: 1.5px solid #cbd5e1; border-radius: 10px; font-size: 14.5px; color: #0f172a; outline: none; font-family: monospace; letter-spacing: 1.2px; font-weight: 600; transition: all 0.2s; box-sizing: border-box; background: #ffffff;">
                                                                    <div id="foBizRucStatusIcon" style="position: absolute; right: 14px; display: flex; align-items: center; justify-content: center; width: 24px; height: 24px; pointer-events: none;">
                                                                    </div>
                                                                </div>
                                                                <div id="foBizRucFeedback" style="display: none; font-size: 12px; margin-top: 6px; min-height: 18px; transition: all 0.2s;"></div>
                                                            </div>

                                                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                                                                <div class="fo-biz-input-group" style="margin: 0;">
                                                                    <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Razón social <span style="color: #ef4444;">*</span></label>
                                                                    <input type="text" id="foBizStoreRazonSocial" placeholder="Razón social según SUNAT" required
                                                                        style="width: 100%; padding: 12px 16px; border: 1.5px solid #cbd5e1; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box; background: #ffffff;">
                                                                </div>
                                                                <div class="fo-biz-input-group" style="margin: 0;">
                                                                    <label style="display: flex; align-items: center; justify-content: space-between; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">
                                                                        <span>Dirección fiscal</span>
                                                                        <span style="font-weight: 500; color: #64748b; font-size: 12px;">(Opcional)</span>
                                                                    </label>
                                                                    <input type="text" id="foBizStoreDirFiscal" placeholder="Dirección fiscal según SUNAT o local"
                                                                        style="width: 100%; padding: 12px 16px; border: 1.5px solid #cbd5e1; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box; background: #ffffff;">
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- 4. Ubicación y Mapa -->
                                                    <div style="background: #ffffff; border: 1.5px solid #edf2f7; border-radius: 16px; padding: 22px 26px; margin-bottom: 20px; box-shadow: 0 1px 4px rgba(15,23,42,0.03);">
                                                        <div style="display: flex; align-items: center; gap: 12px; padding-bottom: 14px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9;">
                                                            <div style="width: 38px; height: 38px; border-radius: 10px; background: #f8fafc; color: #475569; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; font-size: 16px;">
                                                                <i class="fa-solid fa-location-dot"></i>
                                                            </div>
                                                            <div>
                                                                <h4 style="margin: 0; font-size: 15px; font-weight: 800; color: #0f172a;">Ubicación</h4>
                                                                <p style="margin: 2px 0 0 0; font-size: 12.5px; color: #64748b;">Defina la dirección y posición exacta de su negocio</p>
                                                            </div>
                                                        </div>

                                                        <div style="display: grid; gap: 16px;">
                                                            <div class="fo-biz-input-group" style="margin: 0;">
                                                                <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Dirección *</label>
                                                                <input type="text" id="foBizStoreDireccion" placeholder="Ej. Av. Balta 450, Chiclayo / Jr. Puno 123, Huancayo" value="Av. San Carlos 450, Huancayo" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                            </div>

                                                            <!-- Mapa Interactivo Leaflet -->
                                                            <div style="border: 1.5px solid #e2e8f0; border-radius: 12px; overflow: hidden; height: 220px; position: relative;">
                                                                <div id="foBizStoreLeafletMap" style="width: 100%; height: 100%;"></div>
                                                            </div>
                                                            <input type="hidden" id="foBizStoreLat" value="-12.0651">
                                                            <input type="hidden" id="foBizStoreLng" value="-75.2049">
                                                        </div>
                                                    </div>

                                                    <!-- 5. Redes Sociales -->
                                                    <div style="background: #ffffff; border: 1.5px solid #edf2f7; border-radius: 16px; padding: 22px 26px; margin-bottom: 24px; box-shadow: 0 1px 4px rgba(15,23,42,0.03);">
                                                        <div style="display: flex; align-items: center; gap: 12px; padding-bottom: 14px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9;">
                                                            <div style="width: 38px; height: 38px; border-radius: 10px; background: #f8fafc; color: #475569; border: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: center; font-size: 16px;">
                                                                <i class="fa-solid fa-share-nodes"></i>
                                                            </div>
                                                            <div>
                                                                <h4 style="margin: 0; font-size: 15px; font-weight: 800; color: #0f172a;">Redes Sociales</h4>
                                                                <p style="margin: 2px 0 0 0; font-size: 12.5px; color: #64748b;">Enlaces y cantidad aproximada de seguidores en cada red</p>
                                                            </div>
                                                        </div>

                                                        <div style="display: grid; gap: 16px;">
                                                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                                                                <div class="fo-biz-input-group" style="margin: 0;">
                                                                    <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Facebook URL</label>
                                                                    <div style="position: relative;">
                                                                        <i class="fa-brands fa-facebook-f" style="position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #1877F2; font-size: 15px;"></i>
                                                                        <input type="url" id="foBizStoreFb" placeholder="https://facebook.com/..." style="width: 100%; padding: 12px 16px 12px 38px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                                    </div>
                                                                </div>
                                                                <div class="fo-biz-input-group" style="margin: 0;">
                                                                    <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Instagram URL</label>
                                                                    <div style="position: relative;">
                                                                        <i class="fa-brands fa-instagram" style="position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #E1306C; font-size: 16px;"></i>
                                                                        <input type="url" id="foBizStoreIg" placeholder="https://instagram.com/..." style="width: 100%; padding: 12px 16px 12px 38px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                                                                <div class="fo-biz-input-group" style="margin: 0;">
                                                                    <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Seguidores en Facebook *</label>
                                                                    <input type="number" id="foBizStoreFbFollowers" value="0" min="0" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                                </div>
                                                                <div class="fo-biz-input-group" style="margin: 0;">
                                                                    <label style="display: block; font-size: 13px; font-weight: 700; color: #334155; margin-bottom: 8px;">Seguidores en Instagram *</label>
                                                                    <input type="number" id="foBizStoreIgFollowers" value="0" min="0" required style="width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; outline: none; transition: all 0.2s; box-sizing: border-box;">
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Botones de Acción (Limpio y Elegante) -->
                                                    <div style="display: flex; align-items: center; justify-content: flex-end; gap: 14px; padding-top: 14px; border-top: 1px solid #f1f5f9;">
                                                        <button type="button" onclick="foBizCloseNewStoreModal();" style="background: #f1f5f9; border: 1.5px solid #e2e8f0; color: #475569; padding: 12px 24px; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; transition: all 0.2s;">
                                                            Cancelar
                                                        </button>
                                                        <button type="submit" id="foBizBtnSubmitNewStore" style="background: #0050FF; color: #ffffff; border: none; padding: 12px 28px; border-radius: 10px; font-size: 14.5px; font-weight: 800; cursor: pointer; display: inline-flex; align-items: center; gap: 10px; box-shadow: 0 4px 14px rgba(0, 80, 255, 0.28); transition: all 0.2s;">
                                                            <i class="fa-solid fa-plus" style="font-size: 13px;"></i>
                                                            <span>Crear Sucursal</span>
                                                        </button>
                                                    </div>

                                                </form>
                                            </div>

                                        </div>
                                    </div>

                                    <!-- ===================================================================
         MODAL: REPORTE MÉTODOS DE PAGO
         =================================================================== -->
                                    <div id="foBizModalPayments" class="fo-biz-modal-overlay" style="display: none;">
                                        <div class="fo-biz-modal-dialog wide">
                                            <div class="fo-biz-modal-header payments-header">
                                                <div style="display: flex; align-items: center; gap: 14px;">
                                                    <button type="button" class="fo-biz-icon-btn"
                                                        onclick="foBizClosePaymentReport();" title="Volver">
                                                        <i class="fa-solid fa-arrow-left"></i>
                                                    </button>
                                                    <div>
                                                        <h3
                                                            style="font-size: 24px; font-weight: 850; color: #0f172a; margin: 0;">
                                                            Reporte:
                                                            Métodos de Pago</h3>
                                                        <p style="font-size: 13.5px; color: #64748b; margin: 3px 0 0;">
                                                            Distribución de
                                                            PagoEfectivo, Yape y Depósito Manual por local</p>
                                                    </div>
                                                </div>
                                                <button type="button" class="fo-biz-modal-close"
                                                    onclick="foBizClosePaymentReport();">
                                                    <i class="fa-solid fa-xmark"></i>
                                                </button>
                                            </div>

                                            <div class="fo-biz-modal-body" style="padding: 24px 30px;">
                                                <div
                                                    style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; flex-wrap: wrap; gap: 16px;">
                                                    <div class="fo-biz-search-box" style="max-width: 380px;">
                                                        <i class="fa-solid fa-magnifying-glass"></i>
                                                        <input type="text" placeholder="Buscar local o grupo...">
                                                    </div>
                                                    <div class="fo-biz-pill-toggle">
                                                        <button type="button" class="fo-biz-pill-btn active"
                                                            id="payTabActivos" onclick="foBizSetPayTab('activos');">Solo
                                                            activos</button>
                                                        <button type="button" class="fo-biz-pill-btn" id="payTabTodos"
                                                            onclick="foBizSetPayTab('todos');">Todos</button>
                                                    </div>
                                                </div>

                                                <div class="fo-biz-pay-cards-grid">
                                                    <div class="fo-biz-pay-stat-card">
                                                        <span class="fo-biz-pay-stat-label">Localidades</span>
                                                        <strong class="fo-biz-pay-stat-num"
                                                            id="payStatLocales">4417</strong>
                                                    </div>
                                                    <div class="fo-biz-pay-stat-card blue">
                                                        <div class="fo-biz-pay-stat-top"><i
                                                                class="fa-regular fa-credit-card"></i>
                                                            <span>PagoEfectivo</span>
                                                        </div>
                                                        <strong class="fo-biz-pay-stat-num" id="payStatPE">4417</strong>
                                                        <span class="fo-biz-pay-stat-sub">100 % del total</span>
                                                    </div>
                                                    <div class="fo-biz-pay-stat-card green">
                                                        <div class="fo-biz-pay-stat-top"><i
                                                                class="fa-solid fa-mobile-screen"></i>
                                                            <span>Yape</span>
                                                        </div>
                                                        <strong class="fo-biz-pay-stat-num"
                                                            id="payStatYape">1728</strong>
                                                        <span class="fo-biz-pay-stat-sub">39 % del total</span>
                                                    </div>
                                                    <div class="fo-biz-pay-stat-card orange">
                                                        <div class="fo-biz-pay-stat-top"><i
                                                                class="fa-solid fa-wallet"></i> <span>Dep.
                                                                Manual</span></div>
                                                        <strong class="fo-biz-pay-stat-num" id="payStatDM">1776</strong>
                                                        <span class="fo-biz-pay-stat-sub">40 % del total</span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- ===================================================================
         MODAL: FASTORDER EVENTOS
         =================================================================== -->
                                    <div id="foBizModalEvents" class="fo-biz-modal-overlay" style="display: none;">
                                        <div class="fo-biz-modal-dialog wide">
                                            <div class="fo-biz-modal-header events-header">
                                                <div>
                                                    <h3
                                                        style="font-size: 24px; font-weight: 850; color: #0f172a; margin: 0;">
                                                        FastorderEventos
                                                    </h3>
                                                    <p style="font-size: 13.5px; color: #64748b; margin: 3px 0 0;">
                                                        Gestión de tickets, ferias
                                                        gastronómicas y festivales de comida</p>
                                                </div>
                                                <button type="button" class="fo-biz-modal-close"
                                                    onclick="foBizCloseEvents();">
                                                    <i class="fa-solid fa-xmark"></i>
                                                </button>
                                            </div>
                                            <div class="fo-biz-modal-body" style="padding: 24px 30px;">
                                                <p style="color: #475569;">Crea tus eventos culinarios y vende entradas
                                                    con comisión reducida.
                                                </p>
                                            </div>
                                        </div>
                                    </div>

                                </div>

                                <!-- =======================================================================
     LÓGICA JAVASCRIPT DEL PORTAL DE NEGOCIO Y PUBLICACIÓN
     ======================================================================= -->
                                <script>
// Estado de tiendas registradas
window.foBizTiendas = [
    {
        nombre: "Chifa Alex",
        tipo: "Chifa",
        ruc: "20608945123",
        direccion: "Jr. Sucre 183, Huancayo 12004, Perú",
        logo: "${ctx}/assets/images/fastorder_logo.svg",
        logoType: "img",
        activo: true
    }
];

// Apertura y Cierre del Portal Principal
function abrirModalInfoNegocio(targetScreen) {
    var p = document.getElementById("modalInfoNegocio");
    if (p) {
        p.style.display = "block";
        document.body.style.overflow = "hidden";
        var screen = targetScreen || 'landing';
        foBizShowScreen(screen);
    }
}

function foBizClose() {
    var p = document.getElementById("modalInfoNegocio");
    if (p) {
        p.style.display = "none";
        document.body.style.overflow = "";
        try {
            sessionStorage.removeItem("fo_active_biz_portal");
            sessionStorage.removeItem("fo_active_biz_screen");
            window.location.hash = '#afilia';
        } catch(e) {}
    }
}
window.abrirModalInfoNegocio = abrirModalInfoNegocio;
window.cerrarModalInfoNegocio = foBizClose;

// Navegación fluida entre pantallas
function foBizShowScreen(screenName) {
    var screens = document.querySelectorAll(".fo-biz-screen");
    screens.forEach(function(s) {
        s.classList.remove("active");
        s.style.setProperty("display", "none", "important");
    });

    var targetId = "foBizScreenLanding";
    if (screenName === 'login') targetId = "foBizScreenLogin";
    else if (screenName === 'register') targetId = "foBizScreenRegister";
    else if (screenName === 'mis-negocios' || screenName === 'dashboard') targetId = "foBizScreenMisNegocios";
    else if (screenName === 'profile') targetId = "foBizScreenProfile";
    else if (screenName === 'editor') targetId = "foBizScreenStoreEditor";

    var target = document.getElementById(targetId);
    if (target) {
        target.classList.add("active");
        if (targetId === "foBizScreenLanding") {
            target.style.setProperty("display", "flex", "important");
        } else {
            target.style.setProperty("display", "block", "important");
        }

    }

    try {
        sessionStorage.setItem("fo_active_biz_portal", "open");
        sessionStorage.setItem("fo_active_biz_screen", screenName);
        if (screenName === 'dashboard' || screenName === 'mis-negocios') {
            window.location.hash = '#business-negocios';
            if (typeof foBizLoadStores === 'function') foBizLoadStores();
        } else if (screenName === 'register') {
            window.location.hash = '#business-register';
            setTimeout(foBizValidateGoogleEmail, 50);
        } else if (screenName === 'profile') {
            window.location.hash = '#business-profile';
        } else if (screenName === 'editor') {
            window.location.hash = '#business-editor';
            var sTab = 'store_data';
            var sSub = 'basic';
            try {
                sTab = sessionStorage.getItem("fo_active_branch_tab") || 'store_data';
                sSub = sessionStorage.getItem("fo_active_store_subtab") || 'basic';
            } catch(e) {}
            if (sTab === 'store_data') {
                if (typeof foBizOpenStoreDataTab === 'function') foBizOpenStoreDataTab(sSub);
            } else {
                if (typeof foBizSetBranchTab === 'function') foBizSetBranchTab(sTab);
            }
        } else if (screenName === 'landing') {
            window.location.hash = '#business';
        }
    } catch(e) {}
}

// Dropdown Iniciar Sesión en la Landing
function foBizToggleLoginMenu(e) {
    if (e) e.stopPropagation();
    var dd = document.getElementById("foBizLoginDropdown");
    if (dd) dd.classList.toggle("open");
}

function foBizSelectLogin(tipo) {
    var dd = document.getElementById("foBizLoginDropdown");
    if (dd) dd.classList.remove("open");

    var tipoInput = document.getElementById("foBizLoginTipo");
    var titleEl = document.getElementById("foBizLoginTitle");
    var subEl = document.getElementById("foBizLoginSubtitle");
    var adminFooter = document.getElementById("foBizLoginAdminFooter");
    var driverFooter = document.getElementById("foBizLoginDriverFooter");
    var errBox = document.getElementById("foBizLoginError");
    var emailIn = document.getElementById("foBizLoginEmail");
    var passIn = document.getElementById("foBizLoginPass");

    if (errBox) errBox.style.display = "none";
    if (emailIn) emailIn.value = "";
    if (passIn) passIn.value = "";

    if (tipo === 'driver') {
        if (tipoInput) tipoInput.value = "driver";
        if (titleEl) titleEl.innerText = "Iniciar Sesión - Delivery";
        if (subEl) subEl.innerText = "Ingresa con tu correo y contraseña de repartidor registrado.";
        if (adminFooter) adminFooter.style.display = "none";
        if (driverFooter) driverFooter.style.display = "block";
    } else {
        if (tipoInput) tipoInput.value = "admin";
        if (titleEl) titleEl.innerText = "Iniciar Sesión - Administrador";
        if (subEl) subEl.innerText = "Ingresa con el correo electrónico y contraseña de tu negocio registrado.";
        if (adminFooter) adminFooter.style.display = "block";
        if (driverFooter) driverFooter.style.display = "none";
    }

    foBizShowScreen('login');
    setTimeout(function() { if (emailIn) emailIn.focus(); }, 60);
}

function foBizHandlePortalLogin(e) {
    if (e) e.preventDefault();
    var tipo = document.getElementById("foBizLoginTipo") ? document.getElementById("foBizLoginTipo").value : "admin";
    var email = document.getElementById("foBizLoginEmail") ? document.getElementById("foBizLoginEmail").value.trim() : "";
    var password = document.getElementById("foBizLoginPass") ? document.getElementById("foBizLoginPass").value : "";
    var errBox = document.getElementById("foBizLoginError");
    var errText = document.getElementById("foBizLoginErrorText");
    var btn = document.getElementById("foBizLoginSubmitBtn");

    if (errBox) errBox.style.display = "none";
    if (btn) {
        btn.disabled = true;
        btn.innerHTML = '<span>Verificando...</span>';
    }

    var endpoint = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/portal-login';
    var formData = new URLSearchParams();
    formData.append('tipo', tipo);
    formData.append('email', email);
    formData.append('password', password);

    fetch(endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
        body: formData.toString()
    })
    .then(function(res) { return res.json(); })
    .then(function(data) {
        if (btn) {
            btn.disabled = false;
            btn.innerHTML = '<span>Ingresar</span>';
        }
        if (data && data.ok) {
            if (typeof mostrarToast === 'function') {
                mostrarToast("¡Bienvenido " + (data.nombre || email) + "!", "fa-solid fa-circle-check");
            }
            if (tipo === 'driver') {
                foBizClose();
                if (typeof abrirModalRepartidor === 'function') {
                    abrirModalRepartidor();
                } else {
                    window.location.hash = '#driver';
                }
            } else {
                var nameEls = document.querySelectorAll(".fo-biz-user-name");
                nameEls.forEach(function(el) { el.innerText = (data.nombre || "Administrador") + " (" + (data.email || email) + ")"; });
                var emailEls = document.querySelectorAll(".fo-biz-user-email-tag");
                emailEls.forEach(function(el) { el.innerText = data.email || email; });
                foBizShowScreen('mis-negocios');
            }
        } else {
            if (errText) errText.innerText = (data && data.mensaje) ? data.mensaje : "No estás registrado o credenciales incorrectas.";
            if (errBox) errBox.style.display = "flex";
        }
    })
    .catch(function() {
        if (btn) {
            btn.disabled = false;
            btn.innerHTML = '<span>Ingresar</span>';
        }
        if (errText) errText.innerText = "Error de conexión al verificar tus credenciales.";
        if (errBox) errBox.style.display = "flex";
    });
}

function foBizToggleUserMenu(e) {
    if (e) e.stopPropagation();
    var dd = document.getElementById("foBizUserDropdown");
    if (dd) dd.classList.toggle("open");
    var dd1 = document.getElementById("foBizUserDropdown1");
    if (dd1) dd1.classList.toggle("open");
    var ddP = document.getElementById("foBizUserDropdownProfile");
    if (ddP) ddP.classList.toggle("open");
}

function foBizToggleTheme() {
    var dash = document.getElementById("foBizScreenMisNegocios");
    var prof = document.getElementById("foBizScreenProfile");
    var icon = document.getElementById("foBizThemeToggleIcon");
    var isDark = dash && dash.classList.toggle("fo-biz-dark-theme");
    if (prof) {
        if (isDark) prof.classList.add("fo-biz-dark-theme");
        else prof.classList.remove("fo-biz-dark-theme");
    }
    if (icon) {
        icon.className = isDark ? "fa-regular fa-moon" : "fa-regular fa-sun";
    }
    try { localStorage.setItem("fo_biz_theme", isDark ? "dark" : "light"); } catch(e) {}
}

document.addEventListener("click", function() {
    var dd1 = document.getElementById("foBizLoginDropdown");
    if (dd1) dd1.classList.remove("open");
    var dd2 = document.getElementById("foBizUserDropdown");
    if (dd2) dd2.classList.remove("open");
    var dd3 = document.getElementById("foBizUserDropdown1");
    if (dd3) dd3.classList.remove("open");
    var dd4 = document.getElementById("foBizUserDropdownProfile");
    if (dd4) dd4.classList.remove("open");
});

// =========================================================================
// VERIFICACIÓN WHATSAPP, SONIDO CORPORATIVO Y BLOQUEO 4 MINUTOS
// =========================================================================
window.foBizWaTimer = null;
window.foBizPhoneIsVerified = false;
window.foBizVerifiedPhone = null;
window.foBizCodeRequestedForPhone = null;
window.foBizCodeCheckId = 0;
window.foBizOtpFailedAttempts = 0;
window.foBizOtpLockoutSeconds = 0;
window.foBizOtpLockTimer = null;

function foBizValidateGoogleEmail() {
    var emailInput = document.getElementById("foBizRegEmail");
    if (!emailInput) return true;
    var val = emailInput.value.trim().toLowerCase();
    var valid = /^[^\s@]+@gmail\.com$/.test(val);
    emailInput.style.borderColor = (val.length === 0 || valid) ? "#cbd5e1" : "#ef4444";
    return valid;
}

function foBizPlayNotificationSound() {
    try {
        var AudioCtx = window.AudioContext || window.webkitAudioContext;
        if (!AudioCtx) return;
        var audioCtx = new AudioCtx();
        if (audioCtx.state === 'suspended') audioCtx.resume();
        var now = audioCtx.currentTime;

        var osc1 = audioCtx.createOscillator();
        var gain1 = audioCtx.createGain();
        osc1.type = 'sine';
        osc1.frequency.setValueAtTime(587.33, now);
        osc1.frequency.exponentialRampToValueAtTime(880, now + 0.08);
        gain1.gain.setValueAtTime(0, now);
        gain1.gain.linearRampToValueAtTime(0.35, now + 0.02);
        gain1.gain.exponentialRampToValueAtTime(0.001, now + 0.38);
        osc1.connect(gain1);
        gain1.connect(audioCtx.destination);
        osc1.start(now);
        osc1.stop(now + 0.38);

        var osc2 = audioCtx.createOscillator();
        var gain2 = audioCtx.createGain();
        osc2.type = 'sine';
        osc2.frequency.setValueAtTime(1174.66, now + 0.09);
        gain2.gain.setValueAtTime(0, now + 0.09);
        gain2.gain.linearRampToValueAtTime(0.38, now + 0.11);
        gain2.gain.exponentialRampToValueAtTime(0.001, now + 0.55);
        osc2.connect(gain2);
        gain2.connect(audioCtx.destination);
        osc2.start(now + 0.09);
        osc2.stop(now + 0.55);
    } catch(e) {}
}

function foBizStartLockout(seconds) {
    window.foBizOtpLockoutSeconds = seconds || 240;
    var codeInput = document.getElementById("foBizRegCode");
    var btn = document.getElementById("foBizBtnSendWa");
    var lockAlert = document.getElementById("foBizLockoutAlert");
    var lockTimerSpan = document.getElementById("foBizLockCountdown");
    var statusIcon = document.getElementById("foBizCodeStatusIcon");

    if (codeInput) {
        codeInput.disabled = true;
        codeInput.style.borderColor = "#ef4444";
    }
    if (btn) btn.disabled = true;
    if (statusIcon) {
        statusIcon.style.display = "block";
        statusIcon.innerHTML = '<i class="fa-solid fa-lock" style="color: #ef4444; font-size: 18px;"></i>';
    }
    if (lockAlert) lockAlert.style.display = "flex";

    if (window.foBizOtpLockTimer) clearInterval(window.foBizOtpLockTimer);

    function updateLockDisplay() {
        var m = Math.floor(window.foBizOtpLockoutSeconds / 60);
        var s = window.foBizOtpLockoutSeconds % 60;
        if (lockTimerSpan) lockTimerSpan.innerText = (m < 10 ? "0" + m : m) + ":" + (s < 10 ? "0" + s : s);
    }
    updateLockDisplay();

    window.foBizOtpLockTimer = setInterval(function() {
        window.foBizOtpLockoutSeconds--;
        if (window.foBizOtpLockoutSeconds <= 0) {
            clearInterval(window.foBizOtpLockTimer);
            window.foBizOtpFailedAttempts = 0;
            if (codeInput) {
                codeInput.disabled = false;
                codeInput.value = "";
                codeInput.style.borderColor = "#cbd5e1";
            }
            if (btn) btn.disabled = false;
            if (statusIcon) statusIcon.style.display = "none";
            if (lockAlert) lockAlert.style.display = "none";
            if (typeof mostrarToast === 'function') {
                mostrarToast("Tiempo de espera completado. Puedes volver a intentar.", "fa-solid fa-circle-check");
            }
        } else {
            updateLockDisplay();
        }
    }, 1000);
}

function foBizPhoneChanged() {
    var codeInput = document.getElementById("foBizRegCode");
    var statusIcon = document.getElementById("foBizCodeStatusIcon");
    window.foBizPhoneIsVerified = false;
    window.foBizVerifiedPhone = null;
    window.foBizCodeRequestedForPhone = null;
    window.foBizCodeCheckId++;
    if (codeInput) {
        codeInput.value = "";
        codeInput.disabled = true;
        codeInput.style.borderColor = "#cbd5e1";
    }
    if (statusIcon) statusIcon.style.display = "none";
}

function foBizSendWaCode() {
    if (window.foBizOtpLockoutSeconds > 0) {
        if (typeof mostrarToast === 'function') mostrarToast("Debes esperar a que termine el tiempo de bloqueo", "fa-solid fa-clock");
        return;
    }

    var phoneInput = document.getElementById("foBizRegTelefono");
    var tel = phoneInput ? phoneInput.value.trim().replace(/\D/g, "") : "";
    if (!/^\d{9}$/.test(tel)) {
        if (typeof mostrarToast === 'function') mostrarToast("Ingresa un celular peruano válido de 9 dígitos", "fa-solid fa-triangle-exclamation");
        if (phoneInput) phoneInput.focus();
        return;
    }

    var btn = document.getElementById("foBizBtnSendWa");
    var btnText = document.getElementById("foBizWaBtnText");
    var codeInput = document.getElementById("foBizRegCode");
    window.foBizPhoneIsVerified = false;
    window.foBizVerifiedPhone = null;
    window.foBizCodeRequestedForPhone = null;
    window.foBizCodeCheckId++;
    if (btn) btn.disabled = true;
    if (btnText) btnText.innerText = "Enviando por WhatsApp...";

    var endpoint = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/enviar-codigo-whatsapp?telefono=' + encodeURIComponent(tel);
    fetch(endpoint, { method: 'POST', headers: { 'Accept': 'application/json' } })
    .then(function(res) {
        return res.json().then(function(data) {
            if (!res.ok || !data.ok || data.enviado_openwa !== true) {
                if (data.bloqueado) foBizStartLockout(data.segundos_restantes || 240);
                throw new Error(data.mensaje || "No se pudo enviar el código por WhatsApp.");
            }
            return data;
        });
    })
    .then(function(data) {
        var currentPhone = phoneInput ? phoneInput.value.trim().replace(/\D/g, "") : "";
        if (currentPhone !== tel) {
            throw new Error("El número cambió. Solicita un nuevo código para ese celular.");
        }

        window.foBizCodeRequestedForPhone = tel;
        foBizPlayNotificationSound();
        var countdown = 30;
        if (window.foBizWaTimer) clearInterval(window.foBizWaTimer);
        if (btnText) btnText.innerText = "Reenviar en " + countdown + "s";
        window.foBizWaTimer = setInterval(function() {
            countdown--;
            if (countdown > 0) {
                if (btnText) btnText.innerText = "Reenviar en " + countdown + "s";
            } else {
                clearInterval(window.foBizWaTimer);
                if (btn && window.foBizOtpLockoutSeconds <= 0) btn.disabled = false;
                if (btnText) btnText.innerText = "Reenviar código (WhatsApp)";
            }
        }, 1000);

        if (typeof mostrarToast === 'function') mostrarToast(data.mensaje || "Código enviado por WhatsApp.", "fa-brands fa-whatsapp");
        if (codeInput) {
            codeInput.value = "";
            codeInput.disabled = false;
            codeInput.focus();
        }
    })
    .catch(function(error) {
        if (btn && window.foBizOtpLockoutSeconds <= 0) btn.disabled = false;
        if (btnText) btnText.innerText = "Enviar código (WhatsApp)";
        if (codeInput) {
            codeInput.value = "";
            codeInput.disabled = true;
        }
        if (typeof mostrarToast === 'function') {
            mostrarToast(error.message || "No se pudo conectar con WhatsApp. Inténtalo nuevamente.", "fa-solid fa-triangle-exclamation");
        }
    });
}

function foBizValidateCodeInput() {
    if (window.foBizOtpLockoutSeconds > 0) return;
    var codeInput = document.getElementById("foBizRegCode");
    var statusIcon = document.getElementById("foBizCodeStatusIcon");
    if (!codeInput) return;

    var val = codeInput.value.trim();
    var phoneInput = document.getElementById("foBizRegTelefono");
    var tel = phoneInput ? phoneInput.value.trim().replace(/\D/g, "") : "";
    var checkId = ++window.foBizCodeCheckId;
    window.foBizPhoneIsVerified = false;
    window.foBizVerifiedPhone = null;

    if (window.foBizCodeRequestedForPhone !== tel || val.length !== 6) {
        codeInput.style.borderColor = "#cbd5e1";
        if (statusIcon) statusIcon.style.display = "none";
        return;
    }

    var endpoint = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/validar-codigo-whatsapp?telefono=' + encodeURIComponent(tel) + '&codigo=' + encodeURIComponent(val);
    fetch(endpoint, { method: 'POST', headers: { 'Accept': 'application/json' } })
    .then(function(res) { return res.json().then(function(data) { return { status: res.status, data: data }; }); })
    .then(function(resp) {
        if (checkId !== window.foBizCodeCheckId) return;
        var data = resp.data;
        if (resp.status === 429 || data.bloqueado) {
            codeInput.style.borderColor = "#ef4444";
            window.foBizPhoneIsVerified = false;
            window.foBizVerifiedPhone = null;
            foBizStartLockout(data.segundos_restantes || data.segundosRestantes || 240);
            return;
        }
        if (data.ok && checkId === window.foBizCodeCheckId
                && codeInput.value.trim() === val
                && window.foBizCodeRequestedForPhone === tel) {
            codeInput.style.borderColor = "#16a34a";
            if (statusIcon) {
                statusIcon.style.display = "block";
                statusIcon.innerHTML = '<i class="fa-solid fa-circle-check" style="color: #16a34a; font-size: 18px;"></i>';
            }
            window.foBizPhoneIsVerified = true;
            window.foBizVerifiedPhone = tel;
            window.foBizOtpFailedAttempts = 0;
        } else {
            codeInput.style.borderColor = "#ef4444";
            if (statusIcon) {
                statusIcon.style.display = "block";
                statusIcon.innerHTML = '<i class="fa-solid fa-circle-xmark" style="color: #ef4444; font-size: 18px;"></i>';
            }
            window.foBizPhoneIsVerified = false;
            window.foBizVerifiedPhone = null;
            window.foBizOtpFailedAttempts++;
            if (window.foBizOtpFailedAttempts >= 3) foBizStartLockout(240);
        }
    })
    .catch(function() {
        if (checkId !== window.foBizCodeCheckId) return;
        window.foBizPhoneIsVerified = false;
        window.foBizVerifiedPhone = null;
        codeInput.style.borderColor = "#ef4444";
        if (statusIcon) {
            statusIcon.style.display = "block";
            statusIcon.innerHTML = '<i class="fa-solid fa-circle-xmark" style="color: #ef4444; font-size: 18px;"></i>';
        }
        if (typeof mostrarToast === 'function') mostrarToast("No se pudo validar el código. Inténtalo nuevamente.", "fa-solid fa-triangle-exclamation");
    });
}

function foBizTogglePass(id) {
    var input = document.getElementById(id);
    if (input) input.type = input.type === 'password' ? 'text' : 'password';
}

function foBizHandleRegister(e) {
    if (e) e.preventDefault();
    if (window.foBizOtpLockoutSeconds > 0) return;

    var codeInput = document.getElementById("foBizRegCode");
    var codeVal = codeInput ? codeInput.value.trim() : "";
    var phoneInput = document.getElementById("foBizRegTelefono");
    var tel = phoneInput ? phoneInput.value.trim().replace(/\D/g, "") : "";

    if (!window.foBizPhoneIsVerified || window.foBizVerifiedPhone !== tel) {
        if (typeof mostrarToast === 'function') mostrarToast("Ingresa y valida el código de WhatsApp primero", "fa-brands fa-whatsapp");
        if (codeInput) codeInput.focus();
        return;
    }

    var nombre = document.getElementById("foBizRegNombre") ? document.getElementById("foBizRegNombre").value.trim() : "Alex";
    var apellido = document.getElementById("foBizRegApellido") ? document.getElementById("foBizRegApellido").value.trim() : "Inga";
    var email = document.getElementById("foBizRegEmail") ? document.getElementById("foBizRegEmail").value.trim() : "gallegosingaa@gmail.com";
    var pass = document.getElementById("foBizRegPass") ? document.getElementById("foBizRegPass").value : "";
    var pass2 = document.getElementById("foBizRegPass2") ? document.getElementById("foBizRegPass2").value : "";

    if (!pass || pass !== pass2) {
        if (typeof mostrarToast === 'function') mostrarToast("Las contraseñas no coinciden", "fa-solid fa-triangle-exclamation");
        return;
    }

    var storeName = "Tienda de " + nombre + " " + apellido;

    var endpoint = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/afiliar-negocio';
    fetch(endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
        body: JSON.stringify({
            nombre: nombre, apellido: apellido, email: email, telefono: tel,
            password: pass,
            nombre_tienda: storeName, categoria: "Restaurante", direccion: "Huancayo, Perú",
            ruc: "10" + (tel.length >= 8 ? tel : "99999999") + "1"
        })
    })
    .then(function(res) { return res.json(); })
    .then(function() {
        if (typeof mostrarToast === 'function') mostrarToast("✓ Cuenta registrada. Inicia sesión para continuar.", "fa-solid fa-circle-check");
        window.location.href = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/login';
    })
    .catch(function() {
        window.location.href = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/login';
    });
}

// TABS DEL DASHBOARD (Exacto a Imagen 2)
function foBizSetTab(tabName) {
    var tabTiendas = document.getElementById("tabMisTiendas");
    var tabOrgs = document.getElementById("tabMisOrgs");
    var contTiendas = document.getElementById("foBizStoresTableContainer");
    var contOrgs = document.getElementById("foBizOrgsViewContainer");

    if (tabName === 'orgs') {
        if (tabTiendas) {
            tabTiendas.classList.remove("active");
            tabTiendas.style.color = "#64748b";
            tabTiendas.style.borderBottom = "2px solid transparent";
            tabTiendas.style.borderRadius = "0";
            tabTiendas.style.fontWeight = "700";
        }
        if (tabOrgs) {
            tabOrgs.classList.add("active");
            tabOrgs.style.color = "#0050FF";
            tabOrgs.style.borderBottom = "2px solid #0050FF";
            tabOrgs.style.borderRadius = "0";
            tabOrgs.style.fontWeight = "800";
        }
        if (contTiendas) contTiendas.style.display = "none";
        if (contOrgs) contOrgs.style.display = "block";
    } else {
        if (tabTiendas) {
            tabTiendas.classList.add("active");
            tabTiendas.style.color = "#0050FF";
            tabTiendas.style.borderBottom = "2px solid #0050FF";
            tabTiendas.style.borderRadius = "0";
            tabTiendas.style.fontWeight = "800";
        }
        if (tabOrgs) {
            tabOrgs.classList.remove("active");
            tabOrgs.style.color = "#64748b";
            tabOrgs.style.borderBottom = "2px solid transparent";
            tabOrgs.style.borderRadius = "0";
            tabOrgs.style.fontWeight = "700";
        }
        if (contTiendas) contTiendas.style.display = "block";
        if (contOrgs) contOrgs.style.display = "none";
    }
}

function foBizLoadStores() {
    var endpoint = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/afiliar-negocio';
    fetch(endpoint, { method: 'GET', headers: { 'Accept': 'application/json' } })
    .then(function(res) { return res.json(); })
    .then(function(list) {
        var items = Array.isArray(list) ? list : (list && list.afiliaciones ? list.afiliaciones : []);
        
        // 1. Llenar tabla Mis Tiendas (foBizStoresTableBody)
        var tbStores = document.getElementById("foBizStoresTableBody");
        if (tbStores) {
            var htmlStores = "";
            if (items.length === 0) {
                htmlStores = '<tr class="fo-biz-store-row" style="border-bottom: 1px solid #f1f5f9; cursor: pointer; transition: background-color 0.15s ease;" onclick="foBizSelectStoreRow(this, \'Chifa Alex\', \'Chifa\');">' +
                    '<td style="padding: 16px 24px;">' +
                        '<div style="display: flex; align-items: center; gap: 10px;">' +
                            '<span style="display: inline-block; width: 8px; height: 8px; border-radius: 50%; background: #9ca3af;"></span>' +
                            '<div>' +
                                '<strong style="color: #0f172a; display: block; font-size: 14px; font-weight: 700;">chifa</strong>' +
                                '<span style="color: #64748b; font-size: 12px;">Jr. Sucre 183, Huancayo</span>' +
                            '</div>' +
                        '</div>' +
                    '</td>' +
                    '<td style="padding: 16px 16px; color: #0f172a; font-weight: 600;">0.00</td>' +
                    '<td style="padding: 16px 16px; color: #64748b;"></td>' +
                    '<td style="padding: 16px 16px; color: #64748b;"></td>' +
                    '<td style="padding: 16px 16px; color: #16a34a; font-weight: 600;">0m</td>' +
                    '<td style="padding: 16px 16px; color: #16a34a; font-weight: 600;">N/As</td>' +
                    '<td style="padding: 16px 24px; color: #16a34a; font-weight: 600;">N/Am</td>' +
                '</tr>';
            } else {
                items.forEach(function(item) {
                    var sCat = item.categoria || 'Chifa';
                    var sTipoDisplay = (item.categoria ? item.categoria.toLowerCase() : (item.nombre_tienda ? item.nombre_tienda.toLowerCase() : 'chifa'));
                    var sName = item.nombre_tienda || sCat;
                    var sDir = item.direccion || 'Huancayo';
                    htmlStores += '<tr class="fo-biz-store-row" style="border-bottom: 1px solid #f1f5f9; cursor: pointer; transition: background-color 0.15s ease;" onclick="foBizSelectStoreRow(this, \'' + sName.replace(/'/g, "\\'") + '\', \'' + sCat + '\');">' +
                        '<td style="padding: 16px 24px;">' +
                            '<div style="display: flex; align-items: center; gap: 10px;">' +
                                '<span style="display: inline-block; width: 8px; height: 8px; border-radius: 50%; background: #9ca3af;"></span>' +
                                '<div>' +
                                    '<strong style="color: #0f172a; display: block; font-size: 14px; font-weight: 700;">' + sTipoDisplay + '</strong>' +
                                    '<span style="color: #64748b; font-size: 12px;">' + sDir + '</span>' +
                                '</div>' +
                            '</div>' +
                        '</td>' +
                        '<td style="padding: 16px 16px; color: #0f172a; font-weight: 600;">0.00</td>' +
                        '<td style="padding: 16px 16px; color: #64748b;"></td>' +
                        '<td style="padding: 16px 16px; color: #64748b;"></td>' +
                        '<td style="padding: 16px 16px; color: #16a34a; font-weight: 600;">0m</td>' +
                        '<td style="padding: 16px 16px; color: #16a34a; font-weight: 600;">N/As</td>' +
                        '<td style="padding: 16px 24px; color: #16a34a; font-weight: 600;">N/Am</td>' +
                    '</tr>';
                });
            }
            tbStores.innerHTML = htmlStores;
        }

        // 2. Llenar tabla Mis Organizaciones (foBizOrgsTableBody)
        var tbOrgs = document.getElementById("foBizOrgsTableBody");
        if (tbOrgs) {
            var htmlOrgs = "";
            if (items.length === 0) {
                htmlOrgs = '<tr style="border-bottom: 1px solid #f1f5f9;">' +
                    '<td style="padding: 14px 16px; font-weight: 700; color: #64748b;">#1</td>' +
                    '<td style="padding: 14px 16px; font-weight: 700; color: #0f172a;">Chifa Alex</td>' +
                    '<td style="padding: 14px 16px; color: #334155;">Chifa Alex S.A.C.</td>' +
                    '<td style="padding: 14px 16px; color: #64748b; font-family: monospace;">20608945123</td>' +
                '</tr>';
            } else {
                items.forEach(function(item) {
                    var sName = item.nombre_tienda || 'Mi Tienda';
                    var sRazon = item.razon_social || (sName + ' S.A.C.');
                    var sRuc = item.ruc || '20608945123';
                    htmlOrgs += '<tr style="border-bottom: 1px solid #f1f5f9;">' +
                        '<td style="padding: 14px 16px; font-weight: 700; color: #64748b;">#' + (item.id || item.id_afiliacion || '1') + '</td>' +
                        '<td style="padding: 14px 16px; font-weight: 700; color: #0f172a;">' + sName + '</td>' +
                        '<td style="padding: 14px 16px; color: #334155;">' + sRazon + '</td>' +
                        '<td style="padding: 14px 16px; color: #64748b; font-family: monospace;">' + sRuc + '</td>' +
                    '</tr>';
                });
            }
            tbOrgs.innerHTML = htmlOrgs;
        }
    })
    .catch(function(err) {});
}
var foBizLoadAfiliaciones = foBizLoadStores;

function foBizSaveStore(e) {
    if (e) e.preventDefault();

    var cat = document.getElementById("foBizStoreCategory") ? document.getElementById("foBizStoreCategory").value.trim() : "";
    var name = document.getElementById("foBizStoreName") ? document.getElementById("foBizStoreName").value.trim() : "";
    var desc = document.getElementById("foBizStoreDesc") ? document.getElementById("foBizStoreDesc").value.trim() : "";
    var code = document.getElementById("foBizStoreCode") ? document.getElementById("foBizStoreCode").value.trim() : "";
    var ruc = document.getElementById("foBizStoreRuc") ? document.getElementById("foBizStoreRuc").value.trim() : "";
    var razon = document.getElementById("foBizStoreRazonSocial") ? document.getElementById("foBizStoreRazonSocial").value.trim() : "";
    var dirFiscal = document.getElementById("foBizStoreDirFiscal") ? document.getElementById("foBizStoreDirFiscal").value.trim() : "";
    var direccion = document.getElementById("foBizStoreDireccion") ? document.getElementById("foBizStoreDireccion").value.trim() : "";
    var lat = document.getElementById("foBizStoreLat") ? document.getElementById("foBizStoreLat").value : "-12.0651";
    var lng = document.getElementById("foBizStoreLng") ? document.getElementById("foBizStoreLng").value : "-75.2049";
    var fb = document.getElementById("foBizStoreFb") ? document.getElementById("foBizStoreFb").value.trim() : "";
    var ig = document.getElementById("foBizStoreIg") ? document.getElementById("foBizStoreIg").value.trim() : "";
    var fbFollowers = document.getElementById("foBizStoreFbFollowers") ? document.getElementById("foBizStoreFbFollowers").value : "0";
    var igFollowers = document.getElementById("foBizStoreIgFollowers") ? document.getElementById("foBizStoreIgFollowers").value : "0";

    if (!name) {
        alert("Por favor ingrese el nombre de la tienda.");
        var nameEl = document.getElementById("foBizStoreName");
        if (nameEl) nameEl.focus();
        return;
    }

    if (!ruc || ruc.length !== 11) {
        alert("Por favor ingrese un RUC válido de 11 dígitos para la facturación.");
        var rucEl = document.getElementById("foBizStoreRuc");
        if (rucEl) rucEl.focus();
        return;
    }

    if (!razon) {
        alert("Por favor verifique la Razón Social según SUNAT.");
        var razonEl = document.getElementById("foBizStoreRazonSocial");
        if (razonEl) razonEl.focus();
        return;
    }

    var btnSubmit = document.getElementById("foBizBtnSubmitNewStore");
    if (btnSubmit) {
        btnSubmit.disabled = true;
        btnSubmit.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> <span>Guardando en Base de Datos...</span>';
    }

    var endpoint = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/afiliar-negocio';
    var payload = {
        nombre_tienda: name,
        categoria: cat || 'Restaurante',
        descripcion: desc,
        codigo_tienda: code,
        ruc: ruc,
        razon_social: razon || (name + ' S.A.C.'),
        direccion_fiscal: dirFiscal || direccion,
        direccion: direccion || 'Huancayo',
        latitud: lat,
        longitud: lng,
        facebook_url: fb,
        instagram_url: ig,
        facebook_seguidores: fbFollowers,
        instagram_seguidores: igFollowers,
        nombre: 'Alex',
        apellido: 'Inga',
        email: 'gallegosingaa@gmail.com',
        telefono: '925540169'
    };

    fetch(endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
        body: JSON.stringify(payload)
    })
    .then(function(res) { return res.json(); })
    .then(function(data) {
        if (btnSubmit) {
            btnSubmit.disabled = false;
            btnSubmit.innerHTML = '<i class="fa-solid fa-plus" style="font-size: 13px;"></i> <span>Crear Sucursal</span>';
        }
        if (data && data.ok) {
            foBizCloseNewStoreModal();
            var form = document.getElementById("foBizNewStoreForm");
            if (form) form.reset();

            // Sonido de confirmación con Web Audio API
            try {
                var audioCtx = new (window.AudioContext || window.webkitAudioContext)();
                var osc = audioCtx.createOscillator();
                var gain = audioCtx.createGain();
                osc.connect(gain);
                gain.connect(audioCtx.destination);
                osc.type = "sine";
                osc.frequency.setValueAtTime(587.33, audioCtx.currentTime); // D5
                osc.frequency.setValueAtTime(880, audioCtx.currentTime + 0.12); // A5
                gain.gain.setValueAtTime(0.25, audioCtx.currentTime);
                gain.gain.exponentialRampToValueAtTime(0.001, audioCtx.currentTime + 0.45);
                osc.start(audioCtx.currentTime);
                osc.stop(audioCtx.currentTime + 0.45);
            } catch(e) {}

            foBizShowToast("¡Tienda \"" + name + "\" creada con éxito y guardada en la base de datos!", "success");

            // Recargar lista de Mis Tiendas de inmediato
            foBizLoadStores();
        } else {
            alert("Error al guardar tienda: " + (data && data.mensaje ? data.mensaje : "Intente nuevamente"));
        }
    })
    .catch(function(err) {
        if (btnSubmit) {
            btnSubmit.disabled = false;
            btnSubmit.innerHTML = '<i class="fa-solid fa-plus" style="font-size: 13px;"></i> <span>Crear Sucursal</span>';
        }
        alert("Error de conexión al guardar la tienda en la base de datos.");
    });
}

function foBizShowToast(msg, type) {
    var toast = document.getElementById("foBizToastNotification");
    if (!toast) {
        toast = document.createElement("div");
        toast.id = "foBizToastNotification";
        toast.style.cssText = "position: fixed; bottom: 28px; right: 28px; z-index: 1000000; padding: 14px 22px; border-radius: 12px; font-size: 14.5px; font-weight: 700; color: #ffffff; display: flex; align-items: center; gap: 10px; box-shadow: 0 10px 30px rgba(0,0,0,0.18); transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1); opacity: 0; transform: translateY(20px); pointer-events: none;";
        document.body.appendChild(toast);
    }
    toast.style.background = type === 'error' ? '#ef4444' : '#16a34a';
    toast.innerHTML = '<i class="fa-solid ' + (type === 'error' ? 'fa-circle-xmark' : 'fa-circle-check') + '" style="font-size: 18px;"></i> <span>' + msg + '</span>';
    toast.style.opacity = "1";
    toast.style.transform = "translateY(0)";
    setTimeout(function() {
        toast.style.opacity = "0";
        toast.style.transform = "translateY(20px)";
    }, 4500);
}

function foBizFilterStores() {
    var q = (document.getElementById("foBizSearchInput") ? document.getElementById("foBizSearchInput").value : "").toLowerCase();
    document.querySelectorAll("#foBizStoresTableBody tr, #foBizAfiliadosTableBody tr").forEach(function(tr) {
        tr.style.display = tr.innerText.toLowerCase().indexOf(q) !== -1 ? "" : "none";
    });
}

// =========================================================================
// MOTOR DE RECONOCIMIENTO DE 2 DOCUMENTOS Y COMPARACIÓN (ORIGINAL VS FALSO)
// =========================================================================
window.foDocOrigImg = null;
window.foDocTestImg = null;
window.foDocOrigMeta = null;
window.foDocTestMeta = null;

function foDocDetectDocumentType(img, fileName) {
    var w = img.naturalWidth || img.width;
    var h = img.naturalHeight || img.height;
    var ratio = w / (h || 1);
    var nameLower = (fileName || "").toLowerCase();

    // Analizar paleta de color promedio en canvas 48x48
    var c = document.createElement("canvas");
    c.width = 48; c.height = 48;
    var ctx2d = c.getContext("2d");
    ctx2d.drawImage(img, 0, 0, 48, 48);
    var data = ctx2d.getImageData(0, 0, 48, 48).data;

    var whitePx = 0, blueCyanPx = 0, darkPx = 0;
    for (var i = 0; i < data.length; i += 4) {
        var r = data[i], g = data[i+1], b = data[i+2];
        if (r > 205 && g > 205 && b > 205) whitePx++;
        if (b > r + 12 && b > 105 && g > 95) blueCyanPx++;
        if (r < 75 && g < 75 && b < 75) darkPx++;
    }
    var total = 48 * 48;
    var whiteRatio = whitePx / total;
    var blueRatio = blueCyanPx / total;

    // Heurística de reconocimiento de los 2 tipos oficiales:
    // Tipo 1: DNI Peruano (formato horizontal ~1.4-1.8, tonos celeste/azul/blanco)
    // Tipo 2: Ficha RUC / Licencia (formato vertical/A4 < 1.15 o fondo muy blanco > 55%)
    var detected = "DESCONOCIDO";
    if (nameLower.indexOf("dni") !== -1) {
        detected = "DNI";
    } else if (nameLower.indexOf("ruc") !== -1 || nameLower.indexOf("ficha") !== -1 || nameLower.indexOf("licencia") !== -1) {
        detected = "RUC";
    } else if (ratio >= 1.25 && ratio <= 1.95 && (blueRatio > 0.08 || whiteRatio > 0.20)) {
        detected = "DNI";
    } else if (ratio < 1.15 && whiteRatio > 0.45) {
        detected = "RUC";
    } else if (ratio >= 1.2) {
        detected = "DNI";
    } else {
        detected = "RUC";
    }

    return {
        type: detected,
        width: w,
        height: h,
        ratio: ratio,
        whiteRatio: whiteRatio,
        blueRatio: blueRatio,
        fileName: fileName
    };
}

function foDocHandleUpload(slot, input) {
    if (!input || !input.files || !input.files[0]) return;
    var file = input.files[0];
    var reader = new FileReader();
    reader.onload = function(ev) {
        var img = new Image();
        img.onload = function() {
            var meta = foDocDetectDocumentType(img, file.name);
            var labelText = meta.type === "DNI" ? "Tipo 1: DNI Reconocido" : "Tipo 2: Ficha RUC Reconocida";
            var badgeBg = meta.type === "DNI" ? "#dbeafe" : "#fef3c7";
            var badgeColor = meta.type === "DNI" ? "#1d4ed8" : "#b45309";

            if (slot === 'orig') {
                window.foDocOrigImg = img;
                window.foDocOrigMeta = meta;
                var box = document.getElementById("foDocOrigPreviewBox");
                var badge = document.getElementById("foDocOrigBadge");
                if (box) box.innerHTML = '<img src="' + ev.target.result + '" style="max-height:185px;max-width:100%;object-fit:contain;border-radius:6px;">';
                if (badge) {
                    badge.innerHTML = '<span style="background:' + badgeBg + ';color:' + badgeColor + ';padding:3px 9px;border-radius:10px;">' + labelText + '</span>';
                }
            } else {
                window.foDocTestImg = img;
                window.foDocTestMeta = meta;
                var box2 = document.getElementById("foDocTestPreviewBox");
                var badge2 = document.getElementById("foDocTestBadge");
                if (box2) box2.innerHTML = '<img src="' + ev.target.result + '" style="max-height:185px;max-width:100%;object-fit:contain;border-radius:6px;">';
                if (badge2) {
                    badge2.innerHTML = '<span style="background:' + badgeBg + ';color:' + badgeColor + ';padding:3px 9px;border-radius:10px;">' + labelText + '</span>';
                }
            }

            if (window.foDocOrigImg && window.foDocTestImg) {
                foDocRunComparison();
            }
        };
        img.src = ev.target.result;
    };
    reader.readAsDataURL(file);
}

function foDocRunComparison() {
    if (!window.foDocOrigImg || !window.foDocTestImg) {
        if (typeof mostrarToast === 'function') {
            mostrarToast("Sube ambos documentos (Original y A Validar) para comparar", "fa-solid fa-triangle-exclamation");
        }
        return;
    }

    var imgA = window.foDocOrigImg;
    var imgB = window.foDocTestImg;
    var metaA = window.foDocOrigMeta;
    var metaB = window.foDocTestMeta;
    var expected = document.getElementById("foDocExpectedType") ? document.getElementById("foDocExpectedType").value : "auto";

    // 1. Comparación estructural pixel a pixel en Canvas 96x96
    var N = 96;
    var cA = document.createElement("canvas"); cA.width = N; cA.height = N;
    var cB = document.createElement("canvas"); cB.width = N; cB.height = N;
    var ctxA = cA.getContext("2d");
    var ctxB = cB.getContext("2d");
    ctxA.drawImage(imgA, 0, 0, N, N);
    ctxB.drawImage(imgB, 0, 0, N, N);

    var dA = ctxA.getImageData(0, 0, N, N).data;
    var dB = ctxB.getImageData(0, 0, N, N).data;

    // Canvas visual de diferencias (240x160)
    var diffCanvas = document.getElementById("foDocDiffCanvas");
    var diffCtx = diffCanvas ? diffCanvas.getContext("2d") : null;
    if (diffCtx) {
        diffCtx.clearRect(0, 0, diffCanvas.width, diffCanvas.height);
        diffCtx.drawImage(imgB, 0, 0, diffCanvas.width, diffCanvas.height);
    }

    var totalDiff = 0;
    var histA = new Array(48).fill(0);
    var histB = new Array(48).fill(0);
    var totalPixels = N * N;

    for (var i = 0; i < dA.length; i += 4) {
        var r1 = dA[i], g1 = dA[i+1], b1 = dA[i+2];
        var r2 = dB[i], g2 = dB[i+1], b2 = dB[i+2];
        var pxDiff = (Math.abs(r1 - r2) + Math.abs(g1 - g2) + Math.abs(b1 - b2)) / (3 * 255);
        totalDiff += pxDiff;

        histA[Math.floor(r1 / 16)]++;
        histA[16 + Math.floor(g1 / 16)]++;
        histA[32 + Math.floor(b1 / 16)]++;

        histB[Math.floor(r2 / 16)]++;
        histB[16 + Math.floor(g2 / 16)]++;
        histB[32 + Math.floor(b2 / 16)]++;
    }

    // Dibujar mapa de calor de diferencias en diffCanvas
    if (diffCtx) {
        var dw = diffCanvas.width, dh = diffCanvas.height;
        var tmpA = document.createElement("canvas"); tmpA.width = dw; tmpA.height = dh;
        tmpA.getContext("2d").drawImage(imgA, 0, 0, dw, dh);
        var tmpB = document.createElement("canvas"); tmpB.width = dw; tmpB.height = dh;
        tmpB.getContext("2d").drawImage(imgB, 0, 0, dw, dh);

        var idA = tmpA.getContext("2d").getImageData(0, 0, dw, dh).data;
        var outImg = tmpB.getContext("2d").getImageData(0, 0, dw, dh);
        var outData = outImg.data;
        for (var j = 0; j < idA.length; j += 4) {
            var d = (Math.abs(idA[j] - outData[j]) + Math.abs(idA[j+1] - outData[j+1]) + Math.abs(idA[j+2] - outData[j+2])) / 3;
            if (d > 38) {
                outData[j] = 239;
                outData[j+1] = 45;
                outData[j+2] = 45;
                outData[j+3] = 255;
            } else {
                outData[j] = Math.floor(outData[j] * 0.45);
                outData[j+1] = Math.floor(outData[j+1] * 0.45);
                outData[j+2] = Math.floor(outData[j+2] * 0.45);
            }
        }
        diffCtx.putImageData(outImg, 0, 0);
    }

    var structScore = Math.max(0, Math.min(100, Math.round((1 - (totalDiff / totalPixels) * 1.45) * 100)));

    // 2. Histogram intersection (color match)
    var histInter = 0;
    for (var k = 0; k < 48; k++) {
        histInter += Math.min(histA[k], histB[k]);
    }
    var colorScore = Math.max(0, Math.min(100, Math.round((histInter / (totalPixels * 3)) * 100)));

    // 3. Proporción y Coincidencia de Tipo (DNI / Ficha RUC)
    var ratioDiff = Math.abs(metaA.ratio - metaB.ratio) / Math.max(metaA.ratio, metaB.ratio);
    var typeMatches = (metaA.type === metaB.type);
    var expectedMatches = (expected === "auto" || (metaA.type === expected && metaB.type === expected));
    var formatScore = Math.max(0, Math.min(100, Math.round((1 - ratioDiff) * (typeMatches ? 100 : 45) * (expectedMatches ? 1 : 0.6))));

    // Score global ponderado
    var totalScore = Math.round(structScore * 0.55 + colorScore * 0.25 + formatScore * 0.20);
    if (!typeMatches && totalScore > 48) totalScore = 42;

    // Mostrar resultados en UI
    var panel = document.getElementById("foDocResultPanel");
    var banner = document.getElementById("foDocVerdictBanner");
    var vIcon = document.getElementById("foDocVerdictIcon");
    var vTitle = document.getElementById("foDocVerdictTitle");
    var vDesc = document.getElementById("foDocVerdictDesc");
    var scoreEl = document.getElementById("foDocTotalScore");

    if (panel) panel.style.display = "block";
    if (scoreEl) scoreEl.innerText = totalScore + "%";

    var colorCode = "#16a34a";
    if (totalScore >= 88) {
        colorCode = "#16a34a";
        if (banner) { banner.style.background = "#f0fdf4"; banner.style.color = "#166534"; }
        if (vIcon) { vIcon.style.background = "#dcfce7"; vIcon.style.color = "#16a34a"; vIcon.innerHTML = '<i class="fa-solid fa-circle-check"></i>'; }
        if (vTitle) vTitle.innerText = "DOCUMENTO ORIGINAL / AUTÉNTICO";
        if (vDesc) vDesc.innerText = "Coincidencia alta (" + totalScore + "%). El documento validado corresponde al original y al formato oficial (" + metaB.type + ").";
    } else if (totalScore >= 55) {
        colorCode = "#d97706";
        if (banner) { banner.style.background = "#fffbeb"; banner.style.color = "#92400e"; }
        if (vIcon) { vIcon.style.background = "#fef3c7"; vIcon.style.color = "#d97706"; vIcon.innerHTML = '<i class="fa-solid fa-triangle-exclamation"></i>'; }
        if (vTitle) vTitle.innerText = "DOCUMENTO ALTERADO O SOSPECHOSO";
        if (vDesc) vDesc.innerText = "Similitud parcial (" + totalScore + "%). Se detectaron zonas modificadas (marcadas en rojo en el mapa).";
    } else {
        colorCode = "#dc2626";
        if (banner) { banner.style.background = "#fef2f2"; banner.style.color = "#991b1b"; }
        if (vIcon) { vIcon.style.background = "#fee2e2"; vIcon.style.color = "#dc2626"; vIcon.innerHTML = '<i class="fa-solid fa-circle-xmark"></i>'; }
        if (vTitle) vTitle.innerText = "DOCUMENTO FALSO / NADA QUE VER EN TODO";
        if (vDesc) vDesc.innerText = "Coincidencia muy baja (" + totalScore + "%). La estructura, colores y contenido no corresponden al documento original.";
    }

    if (scoreEl) scoreEl.style.color = colorCode;

    document.getElementById("foDocMetricStructVal").innerText = structScore + "%";
    document.getElementById("foDocMetricStructBar").style.width = structScore + "%";
    document.getElementById("foDocMetricStructBar").style.background = structScore >= 80 ? "#16a34a" : (structScore >= 50 ? "#f59e0b" : "#ef4444");

    document.getElementById("foDocMetricColorVal").innerText = colorScore + "%";
    document.getElementById("foDocMetricColorBar").style.width = colorScore + "%";
    document.getElementById("foDocMetricColorBar").style.background = colorScore >= 80 ? "#16a34a" : (colorScore >= 50 ? "#f59e0b" : "#ef4444");

    document.getElementById("foDocMetricTypeVal").innerText = formatScore + "%";
    document.getElementById("foDocMetricTypeBar").style.width = formatScore + "%";
    document.getElementById("foDocMetricTypeBar").style.background = formatScore >= 80 ? "#16a34a" : (formatScore >= 50 ? "#f59e0b" : "#ef4444");

    var details = "<strong>Original:</strong> " + metaA.type + " (" + metaA.width + "x" + metaA.height + " px) — <em>" + metaA.fileName + "</em><br>" +
                  "<strong>A Validar:</strong> " + metaB.type + " (" + metaB.width + "x" + metaB.height + " px) — <em>" + metaB.fileName + "</em><br>" +
                  "<strong>Coincidencia de Tipo:</strong> " + (typeMatches ? "Sí (" + metaA.type + " vs " + metaB.type + ")" : "No coincide (" + metaA.type + " vs " + metaB.type + ")");
    document.getElementById("foDocDetailsTable").innerHTML = details;
}

function foDocReset() {
    window.foDocOrigImg = null;
    window.foDocTestImg = null;
    window.foDocOrigMeta = null;
    window.foDocTestMeta = null;
    var i1 = document.getElementById("foDocOrigInput"); if (i1) i1.value = "";
    var i2 = document.getElementById("foDocTestInput"); if (i2) i2.value = "";
    var b1 = document.getElementById("foDocOrigBadge"); if (b1) b1.innerText = "Sin cargar";
    var b2 = document.getElementById("foDocTestBadge"); if (b2) b2.innerText = "Sin cargar";
    var p1 = document.getElementById("foDocOrigPreviewBox");
    if (p1) p1.innerHTML = '<i class="fa-solid fa-cloud-arrow-up" style="font-size: 34px; color: #3b82f6; margin-bottom: 10px;"></i><strong style="font-size: 14px; color: #0f172a;">Subir Documento Original</strong><span style="font-size: 12px; color: #64748b; margin-top: 4px;">DNI o Ficha RUC auténtico (JPG, PNG)</span>';
    var p2 = document.getElementById("foDocTestPreviewBox");
    if (p2) p2.innerHTML = '<i class="fa-solid fa-magnifying-glass-chart" style="font-size: 34px; color: #64748b; margin-bottom: 10px;"></i><strong style="font-size: 14px; color: #0f172a;">Subir Documento a Verificar</strong><span style="font-size: 12px; color: #64748b; margin-top: 4px;">Sube el mismo original o uno falso/alterado</span>';
    var resPanel = document.getElementById("foDocResultPanel");
    if (resPanel) resPanel.style.display = "none";
}

// Modal Crear Nueva Tienda y Editor
function foBizOpenNewStoreModal() {
    var m = document.getElementById("foBizModalNewStore");
    if (m) { m.style.display = "flex"; setTimeout(foBizInitMap, 150); }
}
function foBizCloseNewStoreModal() {
    var m = document.getElementById("foBizModalNewStore");
    if (m) m.style.display = "none";
}
var foBizMapInstance = null;
var foBizMarkerInstance = null;
function foBizInitMap() {
    var container = document.getElementById("foBizStoreLeafletMap");
    if (!container || typeof L === 'undefined') return;
    if (foBizMapInstance) { 
        foBizMapInstance.invalidateSize(); 
        return; 
    }
    foBizMapInstance = L.map("foBizStoreLeafletMap").setView([-12.0651, -75.2049], 15);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { attribution: '&copy; OpenStreetMap' }).addTo(foBizMapInstance);
    foBizMarkerInstance = L.marker([-12.0651, -75.2049], { draggable: true }).addTo(foBizMapInstance)
        .bindPopup("<b>Ubicación de tu tienda</b><br><small>Puedes arrastrar el pin</small>").openPopup();

    foBizMarkerInstance.on('dragend', function() {
        var pos = foBizMarkerInstance.getLatLng();
        var latIn = document.getElementById("foBizStoreLat");
        var lngIn = document.getElementById("foBizStoreLng");
        if (latIn) latIn.value = pos.lat.toFixed(6);
        if (lngIn) lngIn.value = pos.lng.toFixed(6);
    });

    foBizMapInstance.on('click', function(e) {
        foBizMarkerInstance.setLatLng(e.latlng);
        var latIn = document.getElementById("foBizStoreLat");
        var lngIn = document.getElementById("foBizStoreLng");
        if (latIn) latIn.value = e.latlng.lat.toFixed(6);
        if (lngIn) lngIn.value = e.latlng.lng.toFixed(6);
    });

    // Validación e Identificador de RUC en tiempo real con SUNAT
    var rucIn = document.getElementById("foBizStoreRuc");
    if (rucIn && !rucIn.dataset.bound) {
        rucIn.dataset.bound = "true";
        rucIn.addEventListener("input", function() {
            var val = this.value.replace(/\D/g, "");
            this.value = val;
            foBizConsultarSunatRuc(val);
        });
        rucIn.addEventListener("paste", function() {
            setTimeout(function() {
                var val = rucIn.value.replace(/\D/g, "");
                rucIn.value = val;
                foBizConsultarSunatRuc(val);
            }, 50);
        });
    }
}

var foBizRucAbort = null;
function foBizConsultarSunatRuc(ruc) {
    var iconEl = document.getElementById("foBizRucStatusIcon");
    var feedEl = document.getElementById("foBizRucFeedback");
    var inputEl = document.getElementById("foBizStoreRuc");
    var razonEl = document.getElementById("foBizStoreRazonSocial");
    var dirFiscalEl = document.getElementById("foBizStoreDirFiscal");
    var headerBadge = document.getElementById("foBizRucHeaderBadge");

    if (!inputEl) return;

    if (!ruc || ruc.length < 11) {
        if (iconEl) iconEl.innerHTML = "";
        if (feedEl) { feedEl.innerHTML = ""; feedEl.style.display = "none"; }
        if (headerBadge) headerBadge.style.display = "none";
        inputEl.style.borderColor = "#cbd5e1";
        inputEl.style.boxShadow = "none";
        return;
    }

    // Cargando...
    if (iconEl) {
        iconEl.innerHTML = '<i class="fa-solid fa-spinner fa-spin" style="color: #64748b; font-size: 17px;"></i>';
    }
    if (feedEl) {
        feedEl.style.display = "block";
        feedEl.innerHTML = '<span style="color: #64748b; font-weight: 500;"><i class="fa-solid fa-cloud-arrow-down"></i> Consultando padrón SUNAT en tiempo real...</span>';
    }
    inputEl.style.borderColor = "#94a3b8";

    if (foBizRucAbort) {
        foBizRucAbort.abort();
    }
    foBizRucAbort = new AbortController();

    var url = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/sunat-ruc?ruc=' + encodeURIComponent(ruc);

    fetch(url, { signal: foBizRucAbort.signal })
        .then(function(res) { return res.json(); })
        .then(function(data) {
            if (data && data.ok) {
                // Correcto: Check de color verde
                if (iconEl) {
                    iconEl.innerHTML = '<i class="fa-solid fa-circle-check" style="color: #16a34a; font-size: 20px; filter: drop-shadow(0 2px 4px rgba(22, 163, 74, 0.25));"></i>';
                }
                inputEl.style.borderColor = "#16a34a";
                inputEl.style.boxShadow = "0 0 0 3px rgba(22, 163, 74, 0.15)";

                if (headerBadge) {
                    headerBadge.style.display = "block";
                    headerBadge.innerHTML = '<span style="display: inline-flex; align-items: center; gap: 6px; font-size: 11.5px; font-weight: 700; padding: 4px 10px; border-radius: 20px; background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0;"><i class="fa-solid fa-circle-check"></i> ' + (data.estado || 'ACTIVO') + ' - ' + (data.condicion || 'HABIDO') + '</span>';
                }

                if (feedEl) {
                    feedEl.style.display = "block";
                    feedEl.innerHTML = '<span style="color: #15803d; font-weight: 600; display: inline-flex; align-items: center; gap: 6px;"><i class="fa-solid fa-circle-check"></i> RUC verificado con éxito en SUNAT</span>';
                }

                // Autocompletar Razón Social
                if (razonEl && data.razon_social) {
                    razonEl.value = data.razon_social;
                    razonEl.style.borderColor = "#16a34a";
                    razonEl.style.background = "#f0fdf4";
                    setTimeout(function() { razonEl.style.background = "#ffffff"; }, 1200);
                }

                // Autocompletar Dirección Fiscal
                if (dirFiscalEl && data.direccion_fiscal) {
                    dirFiscalEl.value = data.direccion_fiscal;
                    dirFiscalEl.style.borderColor = "#16a34a";
                    dirFiscalEl.style.background = "#f0fdf4";
                    setTimeout(function() { dirFiscalEl.style.background = "#ffffff"; }, 1200);
                }
            } else {
                // Incorrecto: X de color rojo
                if (iconEl) {
                    iconEl.innerHTML = '<i class="fa-solid fa-circle-xmark" style="color: #ef4444; font-size: 20px; filter: drop-shadow(0 2px 4px rgba(239, 68, 68, 0.25));"></i>';
                }
                inputEl.style.borderColor = "#ef4444";
                inputEl.style.boxShadow = "0 0 0 3px rgba(239, 68, 68, 0.15)";

                if (headerBadge) headerBadge.style.display = "none";

                if (feedEl) {
                    feedEl.style.display = "block";
                    var msg = (data && data.mensaje) ? data.mensaje : "RUC no válido o no encontrado en SUNAT";
                    feedEl.innerHTML = '<span style="color: #ef4444; font-weight: 600; display: inline-flex; align-items: center; gap: 6px;"><i class="fa-solid fa-circle-xmark"></i> ' + msg + '</span>';
                }
            }
        })
        .catch(function(err) {
            if (err.name === 'AbortError') return;
            if (iconEl) {
                iconEl.innerHTML = '<i class="fa-solid fa-circle-xmark" style="color: #ef4444; font-size: 20px;"></i>';
            }
            inputEl.style.borderColor = "#ef4444";
            if (feedEl) {
                feedEl.style.display = "block";
                feedEl.innerHTML = '<span style="color: #ef4444; font-weight: 600;"><i class="fa-solid fa-circle-xmark"></i> RUC no encontrado o error de conexión con SUNAT</span>';
            }
        });
}

// Seleccionar fila de tienda con color plomo (#f3f4f6) y abrir editor de sucursal
function foBizSelectStoreRow(rowEl, storeName, storeType, storeDir) {
    var rows = document.querySelectorAll("#foBizStoresTableBody tr");
    rows.forEach(function(r) {
        r.classList.remove("selected");
        r.style.setProperty("background-color", "", "important");
    });
    if (rowEl) {
        rowEl.classList.add("selected");
        rowEl.style.setProperty("background-color", "#f3f4f6", "important");
    }
    // Abrir de inmediato el gestor de sucursal (Clon Llamafood)
    foBizOpenStoreEditor(storeName || 'chifa', storeType || 'Chifa', storeDir || 'Jr. Sucre 183, Huancayo');
}
window.foBizSelectStoreRow = foBizSelectStoreRow;

function foBizOpenStoreEditor(storeName, storeType, storeAddress) {
    var name = storeName || "chifa";
    var cat = storeType || "Chifa";
    var addr = storeAddress || "Jr. Sucre 183, Huancayo";

    // Actualizar sidebar
    var sideBadge = document.getElementById("foBizBranchSidebarBadge");
    if (sideBadge) sideBadge.innerText = (name.charAt(0) || "C").toUpperCase();
    var sideName = document.getElementById("foBizBranchSidebarName");
    if (sideName) sideName.innerText = name.toLowerCase();

    // Actualizar Home
    var mainTitle = document.getElementById("foBizBranchMainTitle");
    if (mainTitle) mainTitle.innerText = name.toLowerCase();
    var mainCity = document.getElementById("foBizBranchMainCity");
    if (mainCity) mainCity.innerText = addr;
    var mainAddr = document.getElementById("foBizBranchMainAddress");
    if (mainAddr) mainAddr.innerText = addr + ", Peru";

    // Determinar pestaña activa si se recargó con Command + R
    var savedTab = 'store_data';
    var savedSubTab = 'basic';
    try {
        savedTab = sessionStorage.getItem("fo_active_branch_tab") || 'store_data';
        savedSubTab = sessionStorage.getItem("fo_active_store_subtab") || 'basic';
    } catch(e) {}

    if (savedTab === 'store_data') {
        foBizOpenStoreDataTab(savedSubTab);
    } else {
        foBizSetBranchTab(savedTab);
    }

    // Navegar a la pantalla de editor
    foBizShowScreen('editor');
    window.scrollTo(0, 0);
    var mainEl = document.getElementById('foBizBranchMainContent');
    if (mainEl) mainEl.scrollTop = 0;
}
window.foBizOpenStoreEditor = foBizOpenStoreEditor;

function foBizSetBranchTab(tabName) {
    try {
        sessionStorage.setItem("fo_active_branch_tab", tabName);
    } catch(e) {}

    // 1. Quitar active de todos los nav items y subitems
    document.querySelectorAll(".fo-branch-nav-item, .fo-branch-subnav-item").forEach(function(el) {
        el.classList.remove("active");
    });

    // 2. Ocultar todas las pestañas de contenido
    document.querySelectorAll(".fo-branch-tab-content").forEach(function(el) {
        el.style.display = "none";
        el.classList.remove("active");
    });

    // 3. Activar el nav item correspondiente
    var activeNav = document.querySelector('[data-tab="' + tabName + '"]');
    if (activeNav) activeNav.classList.add("active");

    // Si es un subtab de productos, expandir el submenú y mantener productos abierto
    var subTabs = ['items', 'categories', 'areas', 'section-options', 'options', 'stock'];
    if (subTabs.indexOf(tabName) !== -1) {
        var subMenu = document.getElementById("foBizSubmenuProductos");
        if (subMenu) subMenu.style.display = "block";
        var arrow = document.getElementById("foBizSubmenuArrowProductos");
        if (arrow) arrow.style.transform = "rotate(180deg)";
    }

    // 4. Mostrar la pestaña de contenido correspondiente
    var targetTab = document.getElementById("foBizBranchTab_" + tabName);
    if (targetTab) {
        targetTab.style.display = "flex";
        targetTab.classList.add("active");
    } else {
        // Fallback genérico para pestañas adicionales
        var genericTab = document.getElementById("foBizBranchTab_generic");
        if (genericTab) {
            genericTab.style.display = "flex";
            genericTab.classList.add("active");
            var genTitle = document.getElementById("foBizBranchGenericTitle");
            if (genTitle) genTitle.innerText = tabName.charAt(0).toUpperCase() + tabName.slice(1);
        }
    }
}
window.foBizSetBranchTab = foBizSetBranchTab;

function foBizToggleBranchSubmenu(name) {
    var subMenu = document.getElementById("foBizSubmenuProductos");
    var arrow = document.getElementById("foBizSubmenuArrowProductos");
    if (subMenu) {
        if (subMenu.style.display === "none") {
            subMenu.style.display = "block";
            if (arrow) arrow.style.transform = "rotate(180deg)";
        } else {
            subMenu.style.display = "none";
            if (arrow) arrow.style.transform = "rotate(0deg)";
        }
    }
}
window.foBizToggleBranchSubmenu = foBizToggleBranchSubmenu;

function foBizFilterBranchMenu(query) {
    query = (query || "").toLowerCase();
    document.querySelectorAll("#foBizBranchNavList .fo-branch-nav-item, #foBizBranchNavList .fo-branch-subnav-item").forEach(function(el) {
        var txt = (el.innerText || "").toLowerCase();
        if (!query || txt.indexOf(query) !== -1) {
            el.style.display = "flex";
        } else {
            el.style.display = "none";
        }
    });
}
window.foBizFilterBranchMenu = foBizFilterBranchMenu;

function foBizOpenNewProductModal() {
    if (typeof mostrarToast === 'function') {
        mostrarToast('Módulo de Nuevo Producto', 'fa-solid fa-plus');
    } else {
        alert('Formulario de Nuevo Producto');
    }
}
window.foBizOpenNewProductModal = foBizOpenNewProductModal;

function foBizToggleSidebarCollapse() {
    var sidebar = document.getElementById("foBizBranchSidebar");
    var toggleBtn = document.getElementById("foBizSidebarToggleBtn");
    var toggleIcon = document.getElementById("foBizSidebarToggleIcon");
    if (!sidebar) return;

    if (sidebar.style.display === "none") {
        sidebar.style.display = "flex";
        if (toggleBtn) toggleBtn.style.left = "292px";
        if (toggleIcon) toggleIcon.innerHTML = '<polyline points="15 18 9 12 15 6"/>';
    } else {
        sidebar.style.display = "none";
        if (toggleBtn) toggleBtn.style.left = "8px";
        if (toggleIcon) toggleIcon.innerHTML = '<polyline points="9 18 15 12 9 6"/>';
    }
}
window.foBizToggleSidebarCollapse = foBizToggleSidebarCollapse;

// PUBLICAR EN FASTORDER CLIENTE
function foBizPublishStoreToClient() {
    var nombre = document.getElementById("foBizStoreNameInput").value || "Chifa Alex";
    var slug = nombre.toLowerCase().replace(/[^a-z0-9]/g, "");

    // Registrar en DATOS_KIOSKOS
    if (typeof DATOS_KIOSKOS !== 'undefined') {
        var logoSrc = window.foBizCurrentLogoData || "${ctx}/assets/images/fastorder_logo.svg";
        DATOS_KIOSKOS[slug] = {
            nombre: nombre,
            logo: logoSrc,
            logoHeight: "65px",
            primaryColor: "#0050FF",
            accentColor: "#f59e0b",
            softBg: "#eff6ff",
            textColor: "#ffffff",
            brandBadge: "🥢",
            bannerTitulo: "Especialidades de " + nombre,
            bannerSub: "Platos preparados al instante y delivery veloz",
            categorias: [
                { id: "chaufa", nombre: "Arroz Chaufa", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", default: true },
                { id: "tallarin", nombre: "Tallarines y Saltados", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png" },
                { id: "bebidas", nombre: "Bebidas", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png" }
            ],
            pildoras: [
                { id: "todos", nombre: "Todos" },
                { id: "chaufa", nombre: "Chaufas", active: true },
                { id: "tallarin", nombre: "Tallarines" },
                { id: "bebidas", nombre: "Bebidas" }
            ],
            productos: [
                { id: "chaufa_especial", nombre: "Arroz Chaufa Especial", precio: 22.00, desc: "Chaufa con pollo, chancho asado, langostinos y cebollita china fresca.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", tipo: "chaufa", cat: "chaufa", badge: "Más Vendido", badgeColor: "#0050FF" },
                { id: "aeropuerto", nombre: "Aeropuerto Salvaje", precio: 24.50, desc: "Combinación de arroz chaufa y fideo saltado en salsa de ostión.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png", tipo: "chaufa", cat: "chaufa" },
                { id: "wantan_frito", nombre: "Docena de Wantanes Fritos", precio: 12.00, desc: "Wantanes crocantes rellenos con carne molida y salsa tamarindo.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png", tipo: "tallarin", cat: "tallarin" }
            ]
        };
    }

    if (typeof mostrarToast === 'function') {
        mostrarToast("¡" + nombre + " ha sido publicado en la app de cliente!", "fa-solid fa-store");
    } else {
        console.log("¡" + nombre + " ha sido publicado exitosamente en Fastorder!");
    }

    // Regresar al dashboard con la tienda activa
    foBizShowScreen('dashboard');
}

// Reporte de Pagos Modal
function foBizOpenPaymentReport() {
    var m = document.getElementById("foBizModalPayments");
    if (m) m.style.display = "flex";
}
function foBizClosePaymentReport() {
    var m = document.getElementById("foBizModalPayments");
    if (m) m.style.display = "none";
}
function foBizSetPayTab(tab) {
    var b1 = document.getElementById("payTabActivos");
    var b2 = document.getElementById("payTabTodos");
    if (tab === 'todos') {
        if (b1) b1.classList.remove("active");
        if (b2) b2.classList.add("active");
        document.getElementById("payStatLocales").innerText = "13198";
        document.getElementById("payStatPE").innerText = "13195";
        document.getElementById("payStatYape").innerText = "4388";
        document.getElementById("payStatDM").innerText = "5894";
    } else {
        if (b2) b2.classList.remove("active");
        if (b1) b1.classList.add("active");
        document.getElementById("payStatLocales").innerText = "4417";
        document.getElementById("payStatPE").innerText = "4417";
        document.getElementById("payStatYape").innerText = "1728";
        document.getElementById("payStatDM").innerText = "1776";
    }
}

// Eventos Modal
function foBizOpenEvents() {
    var m = document.getElementById("foBizModalEvents");
    if (m) m.style.display = "flex";
}
function foBizCloseEvents() {
    var m = document.getElementById("foBizModalEvents");
    if (m) m.style.display = "none";
}

function foBizToggleFullscreen() {
    if (!document.fullscreenElement) {
        document.documentElement.requestFullscreen().catch(function(){});
    } else {
        if (document.exitFullscreen) document.exitFullscreen();
    }
}

// =========================================================================
// MÓDULO DATOS DE LA TIENDA Y CHECKLIST ACTIVACIÓN (CLON LLAMAFOOD 10/10)
// =========================================================================
window.foBizCurrentStoreData = window.foBizCurrentStoreData || {};
window.foBizTempImages = window.foBizTempImages || {};
window.foBizStoreDataMapInstance = null;
window.foBizStoreMarker = null;

// Abrir Datos de la Tienda directamente en la pestaña y anchor deseados
function foBizOpenStoreDataTab(subTab, targetAnchor) {
    var sTab = subTab;
    if (!sTab) {
        try { sTab = sessionStorage.getItem("fo_active_store_subtab") || 'basic'; } catch(e) { sTab = 'basic'; }
    }
    foBizSetBranchTab('store_data');
    foBizSwitchStoreSubTab(sTab);
    foBizRefreshStoreData();

    if (targetAnchor) {
        setTimeout(function() {
            if (targetAnchor === 'onboarding-redes') {
                var el = document.getElementById('onboarding-redes');
                if (el) {
                    el.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    el.style.outline = "2px solid #2563eb";
                    setTimeout(function() { el.style.outline = "none"; }, 2000);
                }
            } else if (targetAnchor === 'onboarding-logo') {
                foBizSelectImageSection('logo');
                var el = document.getElementById('onboarding-logo');
                if (el) el.scrollIntoView({ behavior: 'smooth', block: 'center' });
            } else if (targetAnchor === 'onboarding-fachada') {
                foBizSelectImageSection('fachada');
                var el = document.getElementById('onboarding-fachada');
                if (el) el.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        }, 150);
    }
}
window.foBizOpenStoreDataTab = foBizOpenStoreDataTab;

// Cambiar entre subpestañas: basic, ubicacion, images, billing, config
function foBizSwitchStoreSubTab(subTab) {
    try {
        sessionStorage.setItem("fo_active_store_subtab", subTab);
        sessionStorage.setItem("fo_active_branch_tab", "store_data");
    } catch(e) {}

    // 1. Botones de subpestaña
    document.querySelectorAll(".fo-storedata-tab-btn").forEach(function(btn) {
        btn.classList.remove("active");
        btn.style.background = "transparent";
        btn.style.color = "#64748b";
        btn.style.boxShadow = "none";
    });
    var activeBtn = document.querySelector('.fo-storedata-tab-btn[data-subtab="' + subTab + '"]');
    if (activeBtn) {
        activeBtn.classList.add("active");
        activeBtn.style.background = "#ffffff";
        activeBtn.style.color = "#0f172a";
        activeBtn.style.boxShadow = "0 1px 3px rgba(0,0,0,0.06)";
    }

    // 2. Paneles de contenido
    document.querySelectorAll(".fo-storedata-pane").forEach(function(p) {
        p.style.display = "none";
    });
    var targetPane = document.getElementById("foStoreDataSub_" + subTab);
    if (targetPane) targetPane.style.display = "block";

    // 3. Evaluar checks de las pestañas
    foBizEvalTabChecks();

    // 4. Inicializar mapa si es ubicación
    if (subTab === 'ubicacion') {
        setTimeout(foBizInitStoreMap, 200);
    }
}
window.foBizSwitchStoreSubTab = foBizSwitchStoreSubTab;

// Subsecciones de imágenes: Logo | Portada | Fachada
function foBizSelectImageSection(sec) {
    document.querySelectorAll(".fo-img-pill-btn").forEach(function(btn) {
        btn.classList.remove("active");
        btn.style.background = "transparent";
        btn.style.color = "#64748b";
        btn.style.boxShadow = "none";
    });
    var activeBtn = document.querySelector('.fo-img-pill-btn[data-imgsec="' + sec + '"]');
    if (activeBtn) {
        activeBtn.classList.add("active");
        activeBtn.style.background = "#ffffff";
        activeBtn.style.color = "#0f172a";
        activeBtn.style.boxShadow = "0 1px 2px rgba(0,0,0,0.05)";
    }

    document.querySelectorAll(".fo-img-panel").forEach(function(p) {
        p.style.display = "none";
    });
    var targetP = document.getElementById("onboarding-" + sec);
    if (targetP) targetP.style.display = "flex";
}
window.foBizSelectImageSection = foBizSelectImageSection;

// Inicialización de Mapa Estilo Google Maps con Satélite / Map
function foBizInitStoreMap() {
    var mapEl = document.getElementById("foStoreDataMap");
    if (!mapEl) return;
    var latInput = document.getElementById("foStoreData_lat");
    var lngInput = document.getElementById("foStoreData_lng");
    var lat = parseFloat(latInput ? latInput.value : -12.06513) || -12.06513;
    var lng = parseFloat(lngInput ? lngInput.value : -75.20486) || -75.20486;

    if (typeof L === 'undefined') {
        console.warn("Leaflet L no está disponible, usando fallback de coordenadas.");
        return;
    }

    if (!window.foBizStoreDataMapInstance) {
        var map = L.map('foStoreDataMap', {
            zoomControl: false,
            attributionControl: false
        }).setView([lat, lng], 16);

        // Capa Roadmap (Google Maps Vector)
        window.foBizMapRoadLayer = L.tileLayer('https://mt{s}.google.com/vt/lyrs=m&x={x}&y={y}&z={z}', {
            maxZoom: 21,
            subdomains: ['0', '1', '2', '3']
        });

        // Capa Satélite (Google Maps Hybrid con satélite de alta definición + etiquetas)
        window.foBizMapSatLayer = L.tileLayer('https://mt{s}.google.com/vt/lyrs=y&x={x}&y={y}&z={z}', {
            maxZoom: 21,
            subdomains: ['0', '1', '2', '3']
        });

        // Por defecto agregar Roadmap
        window.foBizMapRoadLayer.addTo(map);
        window.foBizCurrentMapType = 'roadmap';

        // Marcador Pin Rojo Oficial Google Maps con sombra
        var googleRedPinIcon = L.divIcon({
            className: 'fo-gmap-red-pin',
            html: '<div style="position: relative; width: 32px; height: 44px; filter: drop-shadow(0 3px 5px rgba(0,0,0,0.38)); cursor: pointer;">' +
                  '<svg width="32" height="44" viewBox="0 0 34 48" fill="none">' +
                  '<path d="M17 0C7.61 0 0 7.61 0 17C0 29.75 15.3 46.24 15.96 46.95C16.51 47.54 17.49 47.54 18.04 46.95C18.7 46.24 34 29.75 34 17C34 7.61 26.39 0 17 0Z" fill="#EA4335"/>' +
                  '<circle cx="17" cy="17" r="6.5" fill="#B31412"/>' +
                  '<circle cx="17" cy="17" r="4.5" fill="#FFFFFF"/>' +
                  '</svg>' +
                  '</div>',
            iconSize: [32, 44],
            iconAnchor: [16, 44],
            popupAnchor: [0, -42]
        });

        var marker = L.marker([lat, lng], { draggable: true, icon: googleRedPinIcon }).addTo(map);

        marker.on('dragend', function() {
            var pos = marker.getLatLng();
            if (latInput) latInput.value = pos.lat.toFixed(6);
            if (lngInput) lngInput.value = pos.lng.toFixed(6);
            var d = document.getElementById("foStoreData_coordsDisplay");
            if (d) d.innerText = pos.lat.toFixed(6) + ", " + pos.lng.toFixed(6);
        });

        map.on('click', function(e) {
            marker.setLatLng(e.latlng);
            if (latInput) latInput.value = e.latlng.lat.toFixed(6);
            if (lngInput) lngInput.value = e.latlng.lng.toFixed(6);
            var d = document.getElementById("foStoreData_coordsDisplay");
            if (d) d.innerText = e.latlng.lat.toFixed(6) + ", " + e.latlng.lng.toFixed(6);
        });

        window.foBizStoreDataMapInstance = map;
        window.foBizStoreMarker = marker;
    } else {
        window.foBizStoreDataMapInstance.invalidateSize();
        window.foBizStoreDataMapInstance.setView([lat, lng], 16);
        if (window.foBizStoreMarker) window.foBizStoreMarker.setLatLng([lat, lng]);
    }
}
window.foBizInitStoreMap = foBizInitStoreMap;

function foBizSetMapLayer(type) {
    var map = window.foBizStoreDataMapInstance;
    if (!map) return;

    var btnRoad = document.getElementById("foMapBtnRoad");
    var btnSat = document.getElementById("foMapBtnSat");

    if (type === 'satellite') {
        if (window.foBizMapRoadLayer && map.hasLayer(window.foBizMapRoadLayer)) {
            map.removeLayer(window.foBizMapRoadLayer);
        }
        if (window.foBizMapSatLayer && !map.hasLayer(window.foBizMapSatLayer)) {
            window.foBizMapSatLayer.addTo(map);
        }
        window.foBizCurrentMapType = 'satellite';
        if (btnSat) { btnSat.style.fontWeight = '700'; btnSat.style.color = '#000000'; }
        if (btnRoad) { btnRoad.style.fontWeight = '500'; btnRoad.style.color = '#565656'; }
    } else {
        if (window.foBizMapSatLayer && map.hasLayer(window.foBizMapSatLayer)) {
            map.removeLayer(window.foBizMapSatLayer);
        }
        if (window.foBizMapRoadLayer && !map.hasLayer(window.foBizMapRoadLayer)) {
            window.foBizMapRoadLayer.addTo(map);
        }
        window.foBizCurrentMapType = 'roadmap';
        if (btnRoad) { btnRoad.style.fontWeight = '700'; btnRoad.style.color = '#000000'; }
        if (btnSat) { btnSat.style.fontWeight = '500'; btnSat.style.color = '#565656'; }
    }
}
window.foBizSetMapLayer = foBizSetMapLayer;

function foBizMapZoom(delta) {
    if (window.foBizStoreDataMapInstance) {
        window.foBizStoreDataMapInstance.setZoom(window.foBizStoreDataMapInstance.getZoom() + delta);
    }
}
window.foBizMapZoom = foBizMapZoom;

function foBizCenterMapOnPin() {
    if (window.foBizStoreDataMapInstance && window.foBizStoreMarker) {
        var pos = window.foBizStoreMarker.getLatLng();
        window.foBizStoreDataMapInstance.setView(pos, 16);
    }
}
window.foBizCenterMapOnPin = foBizCenterMapOnPin;

function foBizToggleMapFullscreen() {
    var el = document.getElementById("foStoreDataMapContainer");
    if (!el) return;
    if (!document.fullscreenElement) {
        el.requestFullscreen().catch(function(err){});
    } else {
        document.exitFullscreen();
    }
    setTimeout(function() {
        if (window.foBizStoreDataMapInstance) window.foBizStoreDataMapInstance.invalidateSize();
    }, 200);
}
window.foBizToggleMapFullscreen = foBizToggleMapFullscreen;

// Manejo de carga de archivos de imagen (Logo, Portada, Fachada)
function foBizHandleFileSelect(input, type) {
    if (!input.files || !input.files[0]) return;
    var file = input.files[0];
    var reader = new FileReader();
    reader.onload = function(e) {
        var dataUrl = e.target.result;
        window.foBizTempImages[type] = dataUrl;

        // Actualizar preview UI
        var emptyEl = document.getElementById("foStoreData_" + type + "Empty");
        var imgEl = document.getElementById("foStoreData_" + type + "Img");
        if (emptyEl) emptyEl.style.display = "none";
        if (imgEl) {
            imgEl.src = dataUrl;
            imgEl.style.display = "block";
        }

        // Guardar inmediatamente en base de datos
        foBizSaveStoreData(type);
    };
    reader.readAsDataURL(file);
}
window.foBizHandleFileSelect = foBizHandleFileSelect;

// Consulta automática de RUC en SUNAT
function foBizAutoLookupSunat(ruc) {
    if (!ruc) return;
    ruc = ruc.replace(/\D/g, "");
    if (ruc.length !== 11) return;

    fetch('${ctx}/api/sunat-ruc?ruc=' + encodeURIComponent(ruc))
        .then(function(res) { return res.json(); })
        .then(function(data) {
            if (data && data.razon_social) {
                var rzEl = document.getElementById("foStoreData_razon_social");
                if (rzEl) rzEl.value = data.razon_social;
                var dirEl = document.getElementById("foStoreData_direccion_fiscal");
                if (dirEl && data.direccion) dirEl.value = data.direccion;
                if (typeof mostrarToast === 'function') {
                    mostrarToast("Datos SUNAT obtenidos: " + data.razon_social, "fa-solid fa-building-circle-check");
                }
                // Actualizar estado del checklist
                foBizUpdateChecklistStatus({ ruc: ruc, razon_social: data.razon_social });
            }
        })
        .catch(function(err) {
            console.warn("Consulta SUNAT automática:", err);
        });
}
window.foBizAutoLookupSunat = foBizAutoLookupSunat;

// Guardar datos de la tienda en base de datos (dbo.afiliacion_negocio)
function foBizSaveStoreData(section) {
    var nombre = document.getElementById("foStoreData_nombre") ? document.getElementById("foStoreData_nombre").value.trim() : "chifa";
    var slug = document.getElementById("foStoreData_slug") ? document.getElementById("foStoreData_slug").value.trim() : "123234";
    var slogan = document.getElementById("foStoreData_slogan") ? document.getElementById("foStoreData_slogan").value.trim() : "";
    var rucBasic = document.getElementById("foStoreData_ruc_basic") ? document.getElementById("foStoreData_ruc_basic").value.trim() : "";
    var facebook = document.getElementById("foStoreData_facebook") ? document.getElementById("foStoreData_facebook").value.trim() : "";
    var instagram = document.getElementById("foStoreData_instagram") ? document.getElementById("foStoreData_instagram").value.trim() : "";
    var direccion = document.getElementById("foStoreData_direccion") ? document.getElementById("foStoreData_direccion").value.trim() : "";
    var lat = document.getElementById("foStoreData_lat") ? document.getElementById("foStoreData_lat").value.trim() : "";
    var lng = document.getElementById("foStoreData_lng") ? document.getElementById("foStoreData_lng").value.trim() : "";
    var rucFact = document.getElementById("foStoreData_ruc_fact") ? document.getElementById("foStoreData_ruc_fact").value.trim() : rucBasic;
    var razonSocial = document.getElementById("foStoreData_razon_social") ? document.getElementById("foStoreData_razon_social").value.trim() : "";
    var direccionFiscal = document.getElementById("foStoreData_direccion_fiscal") ? document.getElementById("foStoreData_direccion_fiscal").value.trim() : direccion;

    var payload = {
        nombre_tienda: nombre,
        codigo_tienda: slug,
        descripcion: slogan,
        slogan: slogan,
        ruc: rucFact || rucBasic,
        facebook_url: facebook,
        instagram_url: instagram,
        direccion: direccion,
        latitud: lat,
        longitud: lng,
        razon_social: razonSocial,
        direccion_fiscal: direccionFiscal
    };

    if (window.foBizTempImages.logo) payload.logo_url = window.foBizTempImages.logo;
    if (window.foBizTempImages.portada) payload.portada_url = window.foBizTempImages.portada;
    if (window.foBizTempImages.fachada) payload.fachada_url = window.foBizTempImages.fachada;
    if (window.foBizTempImages.dni_anverso) payload.dni_anverso_url = window.foBizTempImages.dni_anverso;
    if (window.foBizTempImages.dni_reverso) payload.dni_reverso_url = window.foBizTempImages.dni_reverso;
    if (window.foBizTempImages.contrato) payload.contrato_url = window.foBizTempImages.contrato;

    fetch('${ctx}/api/actualizar-tienda', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
    .then(function(res) { return res.json(); })
    .then(function(resp) {
        if (resp && resp.ok) {
            // Mostrar ventana tipo emergente de confirmación
            foBizShowSaveModal("¡Cambios Guardados con Éxito!", "Los datos de tu negocio se han guardado y sincronizado correctamente en la base de datos.");
            if (typeof mostrarToast === 'function') {
                mostrarToast("Datos guardados en la base de datos con éxito", "fa-solid fa-circle-check");
            }
            // Actualizar estado dinámico del checklist y checks superiores
            foBizUpdateChecklistStatus(payload);
        } else {
            foBizShowSaveModal("Error al Guardar", resp.mensaje || "No se pudo guardar la información en la base de datos.");
        }
    })
    .catch(function(err) {
        console.error("Error guardando tienda:", err);
        foBizShowSaveModal("Error de Conexión", "No se pudo conectar con el servidor para guardar los datos.");
    });
}
window.foBizSaveStoreData = foBizSaveStoreData;

// Funciones para la Ventana Emergente de Guardado
function foBizShowSaveModal(title, msg) {
    var modal = document.getElementById("foBizSaveSuccessModal");
    if (!modal) return;
    if (title) {
        var tEl = document.getElementById("foBizSaveModalTitle");
        if (tEl) tEl.innerText = title;
    }
    if (msg) {
        var mEl = document.getElementById("foBizSaveModalMsg");
        if (mEl) mEl.innerText = msg;
    }
    modal.style.display = "flex";
}
window.foBizShowSaveModal = foBizShowSaveModal;

function foBizCloseSaveModal() {
    var modal = document.getElementById("foBizSaveSuccessModal");
    if (modal) modal.style.display = "none";
}
window.foBizCloseSaveModal = foBizCloseSaveModal;

// Evaluación dinámica de checks verdes en las 5 pestañas de Datos de la Tienda
function foBizEvalTabChecks(data) {
    var nombre = (data && data.nombre) ? data.nombre : (document.getElementById("foStoreData_nombre") ? document.getElementById("foStoreData_nombre").value.trim() : "");
    var slug = (data && data.slug) ? data.slug : (document.getElementById("foStoreData_slug") ? document.getElementById("foStoreData_slug").value.trim() : "");
    var direccion = (data && data.direccion) ? data.direccion : (document.getElementById("foStoreData_direccion") ? document.getElementById("foStoreData_direccion").value.trim() : "");
    var ruc = (data && data.ruc) ? data.ruc : (document.getElementById("foStoreData_ruc_fact") ? document.getElementById("foStoreData_ruc_fact").value.trim() : "");
    var razon = (data && data.razon_social) ? data.razon_social : (document.getElementById("foStoreData_razon_social") ? document.getElementById("foStoreData_razon_social").value.trim() : "");
    
    var hasLogo = (data && data.logo_url) || (window.foBizTempImages && window.foBizTempImages.logo) || (document.getElementById("foStoreData_logoImg") && document.getElementById("foStoreData_logoImg").style.display !== 'none' && document.getElementById("foStoreData_logoImg").src);
    var hasPortada = (data && data.portada_url) || (window.foBizTempImages && window.foBizTempImages.portada) || (document.getElementById("foStoreData_portadaImg") && document.getElementById("foStoreData_portadaImg").style.display !== 'none' && document.getElementById("foStoreData_portadaImg").src);
    var hasFachada = (data && data.fachada_url) || (window.foBizTempImages && window.foBizTempImages.fachada) || (document.getElementById("foStoreData_fachadaImg") && document.getElementById("foStoreData_fachadaImg").style.display !== 'none' && document.getElementById("foStoreData_fachadaImg").src);

    // 1. Tab Básico: nombre y slug completados
    var isBasicValid = (nombre.length > 0 && slug.length > 0);
    var elBasic = document.getElementById("foStoreDataBasicTabCheck");
    if (elBasic) elBasic.style.display = isBasicValid ? "inline-block" : "none";

    // 2. Tab Ubicación: dirección completada
    var isUbiValid = (direccion.length > 0);
    var elUbi = document.getElementById("foStoreDataUbicacionTabCheck");
    if (elUbi) elUbi.style.display = isUbiValid ? "inline-block" : "none";

    // 3. Tab Imágenes: al menos logo o fachada o portada
    var isImagesValid = !!(hasLogo || hasPortada || hasFachada);
    var elImg = document.getElementById("foStoreDataImagesTabCheck");
    if (elImg) elImg.style.display = isImagesValid ? "inline-block" : "none";

    // 4. Tab Facturación: RUC y Razón Social completados
    var isFactValid = (ruc.length >= 8 && razon.length > 0);
    var elFact = document.getElementById("foStoreDataBillingTabCheck");
    if (elFact) elFact.style.display = isFactValid ? "inline-block" : "none";

    // 5. Tab Config: solo si al menos una de las opciones está activada/marcada (si se desmarcan, se quita el check)
    var chkApertura = document.getElementById("foStoreData_configApertura");
    var chkSonidos = document.getElementById("foStoreData_configSonidos");
    var isConfigValid = !!((chkApertura && chkApertura.checked) || (chkSonidos && chkSonidos.checked));
    var elConfig = document.getElementById("foStoreDataConfigTabCheck");
    if (elConfig) elConfig.style.display = isConfigValid ? "inline-block" : "none";
}
window.foBizEvalTabChecks = foBizEvalTabChecks;

// Actualizar checklist dinámico y badge de 1 de 6 requisitos
function foBizUpdateChecklistStatus(data) {
    if (!data) data = {};
    var count = 0;

    // Actualizar checks en pestañas superiores
    foBizEvalTabChecks(data);

    // 1. Redes sociales
    var hasRedes = (data.facebook_url && data.facebook_url.trim() !== '') || (data.instagram_url && data.instagram_url.trim() !== '');
    if (hasRedes) {
        count++;
        var iconEl = document.getElementById("foChecklist_redes_icon");
        if (iconEl) iconEl.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
        var actEl = document.getElementById("foChecklist_redes_action");
        if (actEl) actEl.innerHTML = '<span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>';
    }

    // 2. Logo y Portada
    var hasLogo = data.logo_url || window.foBizTempImages.logo;
    if (hasLogo) {
        count++;
        var iconEl2 = document.getElementById("foChecklist_logo_icon");
        if (iconEl2) iconEl2.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
        var actEl2 = document.getElementById("foChecklist_logo_action");
        if (actEl2) actEl2.innerHTML = '<span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>';
    }

    // 3. Fachada
    var hasFachada = data.fachada_url || window.foBizTempImages.fachada;
    if (hasFachada) {
        count++;
        var iconEl3 = document.getElementById("foChecklist_fachada_icon");
        if (iconEl3) iconEl3.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
        var actEl3 = document.getElementById("foChecklist_fachada_action");
        if (actEl3) actEl3.innerHTML = '<span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>';
    }

    // 4. Facturación
    var hasFact = (data.ruc && data.ruc.trim() !== '') && (data.razon_social && data.razon_social.trim() !== '');
    if (hasFact) {
        count++;
        var iconEl4 = document.getElementById("foChecklist_billing_icon");
        if (iconEl4) iconEl4.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
        var actEl4 = document.getElementById("foChecklist_billing_action");
        if (actEl4) actEl4.innerHTML = '<span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>';
        var tabCheck = document.getElementById("foStoreDataBillingTabCheck");
        if (tabCheck) tabCheck.style.display = "inline-block";
    }

    // 5. DNI
    var hasDni = data.dni_anverso_url || window.foBizTempImages.dni_anverso;
    if (hasDni) {
        count++;
        var iconEl5 = document.getElementById("foChecklist_dni_icon");
        if (iconEl5) iconEl5.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
        var actEl5 = document.getElementById("foChecklist_dni_action");
        if (actEl5) actEl5.innerHTML = '<span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>';
    }

    // 6. Contrato
    var hasContrato = data.contrato_url || window.foBizTempImages.contrato;
    if (hasContrato) {
        count++;
        var iconEl6 = document.getElementById("foChecklist_contrato_icon");
        if (iconEl6) iconEl6.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>';
        var actEl6 = document.getElementById("foChecklist_contrato_action");
        if (actEl6) actEl6.innerHTML = '<span style="color: #16a34a; font-weight: 800; font-size: 15px;">Listo</span>';
    }

    // Actualizar Contador
    var badgeEl = document.getElementById("foChecklist_badge");
    if (badgeEl) {
        if (count >= 6) {
            badgeEl.innerText = "6 de 6 requisitos obligatorios — ¡Listo para vender!";
            badgeEl.style.color = "#16a34a";
        } else {
            badgeEl.innerText = count + " de 6 requisitos obligatorios — pendiente";
            badgeEl.style.color = "#78350f";
        }
    }
}
window.foBizUpdateChecklistStatus = foBizUpdateChecklistStatus;

// Control de Loader de Datos de la Tienda (Cargando datos de la tienda... Clon Llamafood)
function foBizShowStoreDataLoader(show, onlySubtab) {
    var loader = document.getElementById("foStoreDataLoader");
    var body = document.getElementById("foStoreDataMainBody");
    var subLoader = document.getElementById("foStoreDataSubtabLoader");

    if (show) {
        if (onlySubtab || (body && body.style.display !== "none")) {
            // Mostrar loader interno centrado dentro de la subpestaña (Imágenes, Ubicación, etc.)
            if (subLoader) subLoader.style.display = "flex";
            document.querySelectorAll(".fo-storedata-pane").forEach(function(p) {
                p.style.display = "none";
            });
        } else {
            // Mostrar loader centrado en el contenedor principal
            if (loader) loader.style.display = "flex";
            if (body) body.style.display = "none";
        }
    } else {
        if (loader) loader.style.display = "none";
        if (body) body.style.display = "flex";
        if (subLoader) subLoader.style.display = "none";

        // Restaurar la subpestaña activa guardada
        var activeSub = 'basic';
        try {
            activeSub = sessionStorage.getItem("fo_active_store_subtab") || 'basic';
        } catch(e) {}
        var targetPane = document.getElementById("foStoreDataSub_" + activeSub);
        if (targetPane) targetPane.style.display = "block";
    }
}
window.foBizShowStoreDataLoader = foBizShowStoreDataLoader;

// Botón Circular / Sincronización al Recargar (Command + R) Datos de Tienda desde la BD
function foBizRefreshStoreData(showFullLoader) {
    foBizShowStoreDataLoader(true, showFullLoader === false ? true : false);
    var icon = document.getElementById("foStoreDataRefreshIcon");
    if (icon) {
        icon.classList.add("fa-spin");
        icon.style.color = "#2563eb";
    }

    fetch('${ctx}/api/afiliar-negocio')
        .then(function(res) { return res.json(); })
        .then(function(items) {
            setTimeout(function() {
                if (icon) {
                    icon.classList.remove("fa-spin");
                    icon.style.color = "#334155";
                }
                foBizShowStoreDataLoader(false);
            }, 550);

            if (items && items.length > 0) {
                var st = items[0];
                window.foBizCurrentStoreData = st;

                // Repoblar campos en Datos de la Tienda
                if (document.getElementById("foStoreData_nombre")) document.getElementById("foStoreData_nombre").value = st.nombre_tienda || 'chifa';
                if (document.getElementById("foStoreData_slug")) document.getElementById("foStoreData_slug").value = st.codigo_tienda || '123234';
                if (document.getElementById("foStoreData_urlPreview")) document.getElementById("foStoreData_urlPreview").innerText = 'URL: https://fastorder.pe/b/' + (st.codigo_tienda || '123234');
                if (document.getElementById("foStoreData_slogan")) document.getElementById("foStoreData_slogan").value = st.descripcion || 'Especialidad en chaufas y tallarines';
                if (document.getElementById("foStoreData_ruc_basic")) document.getElementById("foStoreData_ruc_basic").value = st.ruc || '20608945123';
                if (document.getElementById("foStoreData_facebook")) document.getElementById("foStoreData_facebook").value = st.facebook_url || '';
                if (document.getElementById("foStoreData_instagram")) document.getElementById("foStoreData_instagram").value = st.instagram_url || '';
                if (document.getElementById("foStoreData_direccion")) document.getElementById("foStoreData_direccion").value = st.direccion || 'Jr. Sucre 183, Huancayo 12004, Peru';
                if (document.getElementById("foStoreData_lat")) document.getElementById("foStoreData_lat").value = st.latitud || '-12.06513';
                if (document.getElementById("foStoreData_lng")) document.getElementById("foStoreData_lng").value = st.longitud || '-75.20486';
                if (document.getElementById("foStoreData_coordsDisplay")) document.getElementById("foStoreData_coordsDisplay").innerText = (st.latitud || '-12.06513') + ', ' + (st.longitud || '-75.20486');
                if (document.getElementById("foStoreData_ruc_fact")) document.getElementById("foStoreData_ruc_fact").value = st.ruc || '20608945123';
                if (document.getElementById("foStoreData_razon_social")) document.getElementById("foStoreData_razon_social").value = st.razon_social || '';
                if (document.getElementById("foStoreData_direccion_fiscal")) document.getElementById("foStoreData_direccion_fiscal").value = st.direccion_fiscal || st.direccion || '';

                // Header badge y Sidebar
                var tName = (st.nombre_tienda || 'chifa').toLowerCase();
                if (document.getElementById("foStoreDataHeaderBadge")) document.getElementById("foStoreDataHeaderBadge").innerText = tName;
                if (document.getElementById("foBizBranchMainTitle")) document.getElementById("foBizBranchMainTitle").innerText = tName;
                if (document.getElementById("foBizBranchSidebarName")) document.getElementById("foBizBranchSidebarName").innerText = tName;

                // Imágenes preview
                if (st.logo_url) {
                    var elEmpty = document.getElementById("foStoreData_logoEmpty");
                    var elImg = document.getElementById("foStoreData_logoImg");
                    if (elEmpty) elEmpty.style.display = "none";
                    if (elImg) { elImg.src = st.logo_url; elImg.style.display = "block"; }
                }
                if (st.portada_url) {
                    var elEmpty2 = document.getElementById("foStoreData_portadaEmpty");
                    var elImg2 = document.getElementById("foStoreData_portadaImg");
                    if (elEmpty2) elEmpty2.style.display = "none";
                    if (elImg2) { elImg2.src = st.portada_url; elImg2.style.display = "block"; }
                }
                if (st.fachada_url) {
                    var elEmpty3 = document.getElementById("foStoreData_fachadaEmpty");
                    var elImg3 = document.getElementById("foStoreData_fachadaImg");
                    if (elEmpty3) elEmpty3.style.display = "none";
                    if (elImg3) { elImg3.src = st.fachada_url; elImg3.style.display = "block"; }
                }

                // Evaluar checklist
                foBizUpdateChecklistStatus(st);

                // Recargar tiendas en la tabla de inicio
                if (typeof foBizLoadStores === 'function') foBizLoadStores();
            }
        })
        .catch(function(err) {
            console.error("Error al refrescar tienda:", err);
            if (icon) {
                icon.classList.remove("fa-spin");
                icon.style.color = "#334155";
            }
            foBizShowStoreDataLoader(false);
        });
}
window.foBizRefreshStoreData = foBizRefreshStoreData;

// Modales de DNI y Contrato
function foBizOpenDniModal() {
    var m = document.getElementById("foBizModalDni");
    if (m) m.style.display = "flex";
}
window.foBizOpenDniModal = foBizOpenDniModal;

function foBizCloseDniModal() {
    var m = document.getElementById("foBizModalDni");
    if (m) m.style.display = "none";
}
window.foBizCloseDniModal = foBizCloseDniModal;

function foBizHandleDniFile(input, side) {
    if (!input.files || !input.files[0]) return;
    var reader = new FileReader();
    reader.onload = function(e) {
        window.foBizTempImages["dni_" + side] = e.target.result;
        var st = document.getElementById("foStoreData_dni" + (side === 'anverso' ? 'Anverso' : 'Reverso') + "Status");
        if (st) st.innerHTML = '<span style="color: #16a34a; font-weight: 700;">✓ ' + (side === 'anverso' ? 'Anverso' : 'Reverso') + ' cargado</span>';
    };
    reader.readAsDataURL(input.files[0]);
}
window.foBizHandleDniFile = foBizHandleDniFile;

function foBizSaveDni() {
    foBizCloseDniModal();
    foBizSaveStoreData('dni');
}
window.foBizSaveDni = foBizSaveDni;

function foBizOpenContractModal() {
    var m = document.getElementById("foBizModalContract");
    if (m) m.style.display = "flex";
}
window.foBizOpenContractModal = foBizOpenContractModal;

function foBizCloseContractModal() {
    var m = document.getElementById("foBizModalContract");
    if (m) m.style.display = "none";
}
window.foBizCloseContractModal = foBizCloseContractModal;

function foBizHandleContractFile(input) {
    if (!input.files || !input.files[0]) return;
    var reader = new FileReader();
    reader.onload = function(e) {
        window.foBizTempImages.contrato = e.target.result;
        var st = document.getElementById("foStoreData_contractStatus");
        if (st) st.innerHTML = '<span style="color: #16a34a; font-weight: 700;">✓ Archivo seleccionado: ' + input.files[0].name + '</span>';
    };
    reader.readAsDataURL(input.files[0]);
}
window.foBizHandleContractFile = foBizHandleContractFile;

function foBizSaveContract() {
    foBizCloseContractModal();
    foBizSaveStoreData('contrato');
}
window.foBizSaveContract = foBizSaveContract;
function foBizAttachLiveTabCheckListeners() {
    var ids = ['foStoreData_nombre', 'foStoreData_slug', 'foStoreData_direccion', 'foStoreData_ruc_fact', 'foStoreData_razon_social', 'foStoreData_facebook', 'foStoreData_instagram', 'foStoreData_slogan', 'foStoreData_configApertura', 'foStoreData_configSonidos'];
    ids.forEach(function(id) {
        var el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', function() { foBizEvalTabChecks(); });
            el.addEventListener('change', function() { foBizEvalTabChecks(); });
        }
    });
    foBizEvalTabChecks();
}

document.addEventListener("DOMContentLoaded", function() {
    if (typeof foBizLoadStores === 'function') foBizLoadStores();
    foBizAttachLiveTabCheckListeners();
    var h = window.location.hash || "";
    if (h.indexOf("business-editor") !== -1) {
        var savedSub = 'basic';
        try { savedSub = sessionStorage.getItem("fo_active_store_subtab") || 'basic'; } catch(e) {}
        if (typeof foBizOpenStoreDataTab === 'function') {
            foBizOpenStoreDataTab(savedSub);
        } else {
            foBizRefreshStoreData();
        }
    }
});
setTimeout(function() {
    if (typeof foBizLoadStores === 'function') foBizLoadStores();
    foBizAttachLiveTabCheckListeners();
    var h = window.location.hash || "";
    if (h.indexOf("business-editor") !== -1) {
        var savedSub = 'basic';
        try { savedSub = sessionStorage.getItem("fo_active_store_subtab") || 'basic'; } catch(e) {}
        if (typeof foBizOpenStoreDataTab === 'function') {
            foBizOpenStoreDataTab(savedSub);
        } else {
            foBizRefreshStoreData();
        }
    }
}, 250);
                                </script>