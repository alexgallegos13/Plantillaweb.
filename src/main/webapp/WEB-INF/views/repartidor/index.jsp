<%@ include file="/WEB-INF/views/layout/head.jspf" %>
    <c:set var="rolPantalla" value="Reparto Oficial" />
    <%@ include file="/WEB-INF/views/layout/rol-header.jspf" %>

        <!-- Google Maps JavaScript API oficial -->
        <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyCtAZCLh9CnnAxIwK7ZT37VoOtyiyMHT_M&libraries=places,geometry"></script>

        <!-- Leaflet CSS & JS como capa de visualización complementaria -->
        <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
        <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
        <style>
            /* Paleta oficial de colores Fastorder solicitada */
            :root {
                --color1: #0234B1; /* Azul corporativo oscuro / encabezados y primario */
                --color2: #FFFFFF; /* Blanco puro / superficies / contraste */
                --color3: #0041FF; /* Azul eléctrico / acentos y botones */
                --color4: #0000FF; /* Azul vibrante / trazados interactivos */
                --color5: #FF1200; /* Rojo vibrante / alertas, marcadores y acciones críticas */

                --fo-bg: #f8fafc;
                --fo-border: #e2e8f0;
                --fo-text-main: #0f172a;
                --fo-text-muted: #64748b;
            }

            [data-theme="dark"] {
                --color2: #1e293b;
                --fo-bg: #0f172a;
                --fo-border: #334155;
                --fo-text-main: #f1f5f9;
                --fo-text-muted: #94a3b8;
            }

            [data-theme="dark"] .op-order-card,
            [data-theme="dark"] .op-metric-card,
            [data-theme="dark"] .op-card,
            [data-theme="dark"] .btn-tab-reparto {
                background: #1e293b !important;
                border-color: #334155 !important;
                color: #f1f5f9 !important;
            }

            [data-theme="dark"] .op-head h1,
            [data-theme="dark"] .op-order-card h4,
            [data-theme="dark"] .op-empty h4 {
                color: #f8fafc !important;
            }

            html, body {
                background: var(--fo-bg) !important;
                color: var(--fo-text-main) !important;
                min-height: 100% !important;
                overflow-x: hidden !important;
                overflow-y: auto !important;
                -webkit-overflow-scrolling: touch;
            }

            .op-page {
                max-width: 1440px;
                margin: 0 auto;
                padding: 24px 20px 60px;
                min-height: calc(100vh - 80px);
            }

            /* Métricas KPI Modernas */
            .op-metrics {
                display: grid;
                grid-template-columns: repeat(5, minmax(0, 1fr));
                gap: 16px;
                margin-bottom: 26px;
            }

            .op-metric-card {
                background: var(--color2);
                border: 1px solid var(--fo-border);
                border-radius: 18px;
                padding: 20px 22px;
                box-shadow: 0 4px 18px rgba(2, 52, 177, 0.04);
                display: flex;
                align-items: center;
                justify-content: space-between;
                transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            }

            .op-metric-card:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 24px rgba(0, 65, 255, 0.1);
                border-color: #bfdbfe;
            }

            .op-metric-card.card-ganancia {
                background: linear-gradient(135deg, #0234B1 0%, #0041FF 100%);
                color: #ffffff;
                border: none;
                box-shadow: 0 6px 20px rgba(0, 65, 255, 0.25);
            }
            .op-metric-card.card-ganancia .op-metric-label {
                color: rgba(255, 255, 255, 0.85);
            }
            .op-metric-card.card-ganancia .op-metric-value {
                color: #ffffff;
            }
            .op-metric-card.card-ganancia .op-metric-hint {
                color: rgba(255, 255, 255, 0.75);
            }
            .op-metric-card.card-ganancia .metric-icon-wrap {
                background: rgba(255, 255, 255, 0.2);
                color: #ffffff;
            }

            .metric-icon-wrap {
                width: 48px;
                height: 48px;
                border-radius: 14px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.3rem;
                flex-shrink: 0;
            }

            .metric-info {
                display: flex;
                flex-direction: column;
            }

            .op-metric-label {
                font-size: 0.76rem;
                font-weight: 750;
                color: var(--fo-text-muted);
                text-transform: uppercase;
                letter-spacing: 0.05em;
                margin-bottom: 4px;
            }

            .op-metric-value {
                font-size: 2rem;
                font-weight: 850;
                color: var(--color1);
                line-height: 1.1;
                margin: 0;
            }

            .op-metric-hint {
                font-size: 0.74rem;
                color: #94a3b8;
                font-weight: 500;
                margin-top: 4px;
            }

            /* Pestañas de Vista: Activos vs Historial */
            .tabs-repartidor-wrap {
                display: flex;
                align-items: center;
                justify-content: space-between;
                flex-wrap: wrap;
                gap: 14px;
                margin-bottom: 20px;
                border-bottom: 2px solid #e2e8f0;
                padding-bottom: 12px;
            }

            .nav-tabs-reparto {
                display: flex;
                gap: 10px;
                margin: 0;
                padding: 0;
                list-style: none;
            }

            .btn-tab-reparto {
                background: transparent;
                border: none;
                padding: 10px 20px;
                font-size: 0.95rem;
                font-weight: 750;
                color: #64748b;
                border-radius: 12px;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                cursor: pointer;
                transition: all 0.2s ease;
            }

            .btn-tab-reparto:hover {
                color: var(--color1);
                background: #eff6ff;
            }

            .btn-tab-reparto.active {
                background: var(--color1);
                color: #ffffff;
                box-shadow: 0 4px 14px rgba(2, 52, 177, 0.22);
            }

            .btn-tab-reparto .tab-count-badge {
                font-size: 0.75rem;
                padding: 2px 8px;
                border-radius: 999px;
                background: rgba(0, 0, 0, 0.08);
            }

            .btn-tab-reparto.active .tab-count-badge {
                background: rgba(255, 255, 255, 0.25);
                color: #ffffff;
            }

            /* Lista de Comandas & Cards */
            .op-order-list {
                display: flex;
                flex-direction: column;
                gap: 14px;
            }

            .op-order-card {
                background: var(--color2);
                border: 1.5px solid #edf2f7;
                border-radius: 18px;
                padding: 18px 24px;
                box-shadow: 0 2px 12px rgba(2, 52, 177, 0.04);
                display: grid;
                grid-template-columns: 1.4fr 1.3fr 1fr 140px 190px;
                align-items: center;
                gap: 20px;
                transition: all 0.2s ease-in-out;
            }

            .op-order-card:hover {
                box-shadow: 0 8px 28px rgba(0, 65, 255, 0.09);
                border-color: #cbd5e1;
                transform: translateY(-1px);
            }

            .order-header-info h3 {
                font-size: 1.05rem;
                font-weight: 800;
                color: var(--color1);
                margin: 8px 0 3px 0;
                letter-spacing: -0.01em;
            }

            .order-header-info .order-items {
                font-size: 0.85rem;
                color: var(--fo-text-muted);
                font-weight: 500;
                display: block;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
                max-width: 320px;
            }

            /* Badges de Estado estilo Pill */
            .badge-estado-pill {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                padding: 5px 12px;
                border-radius: 999px;
                font-size: 0.78rem;
                font-weight: 750;
                letter-spacing: 0.02em;
            }

            .badge-listo {
                background: #fff1f0;
                color: var(--color5);
                border: 1px solid #ffccc7;
            }

            .badge-recogido {
                background: #eff6ff;
                color: var(--color1);
                border: 1px solid #bfdbfe;
            }

            .badge-camino {
                background: #eef2ff;
                color: var(--color3);
                border: 1px solid #c7d2fe;
                animation: pulseCamino 2s infinite ease-in-out;
            }

            @keyframes pulseCamino {
                0%, 100% { box-shadow: 0 0 0 0 rgba(0, 65, 255, 0.25); }
                50% { box-shadow: 0 0 0 5px rgba(0, 65, 255, 0); }
            }

            .badge-entregado {
                background: #e6f7f5;
                color: #0ab39c;
                border: 1px solid #a3e9c4;
            }

            /* Contenedor Ubicación */
            .order-ubicacion-box {
                display: flex;
                align-items: flex-start;
                gap: 10px;
                font-size: 0.88rem;
                color: #334155;
            }

            .order-ubicacion-box i {
                color: var(--color5);
                font-size: 1.1rem;
                margin-top: 2px;
                flex-shrink: 0;
            }

            .order-ubicacion-text {
                line-height: 1.35;
                font-weight: 600;
                max-width: 280px;
            }

            /* Teléfono Cliente Pill */
            .btn-tel-pill {
                background: #eff6ff;
                color: var(--color1);
                border: 1.5px solid #bfdbfe;
                border-radius: 999px;
                padding: 7px 14px;
                font-size: 0.85rem;
                font-weight: 700;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 7px;
                transition: all 0.2s ease;
            }

            .btn-tel-pill:hover {
                background: var(--color1);
                color: var(--color2);
                border-color: var(--color1);
            }

            /* Botón Ver Ruta */
            .btn-action-ruta {
                background: var(--color2);
                color: var(--color3);
                border: 1.5px solid #dbeafe;
                border-radius: 12px;
                padding: 10px 16px;
                font-weight: 750;
                font-size: 0.88rem;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                width: 100%;
                transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
            }

            .btn-action-ruta:hover {
                background: #eff6ff;
                border-color: var(--color3);
                color: var(--color1);
                transform: translateY(-1px);
            }

            /* Botón de Estado Principal */
            .btn-action-status {
                border: none;
                border-radius: 12px;
                padding: 11px 18px;
                font-weight: 750;
                font-size: 0.88rem;
                color: var(--color2);
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                width: 100%;
                box-shadow: 0 4px 12px rgba(0,0,0,0.06);
                cursor: pointer;
                transition: all 0.2s ease;
            }

            .btn-action-status:hover {
                filter: brightness(1.08);
                transform: translateY(-1px);
                box-shadow: 0 6px 16px rgba(0,0,0,0.12);
            }

            .btn-action-status:disabled {
                background: #cbd5e1 !important;
                color: #64748b !important;
                cursor: not-allowed;
                box-shadow: none !important;
                transform: none !important;
            }

            /* Tarjetas de Historial de Entregas */
            .card-historial-entrega {
                background: var(--color2);
                border: 1px solid #e2e8f0;
                border-radius: 18px;
                padding: 18px 24px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
                display: grid;
                grid-template-columns: 1.2fr 1.3fr 1.4fr 1fr 140px;
                align-items: center;
                gap: 18px;
                transition: all 0.2s ease;
            }

            .card-historial-entrega:hover {
                border-color: #cbd5e1;
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.06);
            }

            .historial-meta-col {
                display: flex;
                flex-direction: column;
                gap: 3px;
                font-size: 0.82rem;
                color: #475569;
            }

            .historial-ganancia-tag {
                background: #ecfdf5;
                color: #059669;
                border: 1px solid #a7f3d0;
                font-weight: 850;
                font-size: 0.95rem;
                padding: 6px 14px;
                border-radius: 10px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                text-align: center;
            }

            /* Responsive para Móviles y Tablets */
            @media (max-width: 1200px) {
                .op-metrics {
                    grid-template-columns: repeat(3, minmax(0, 1fr));
                }
                .op-order-card, .card-historial-entrega {
                    grid-template-columns: 1fr 1fr;
                    gap: 16px;
                }
            }

            @media (max-width: 768px) {
                .op-page {
                    padding: 16px 14px 40px !important;
                }
                .op-metrics {
                    grid-template-columns: repeat(2, minmax(0, 1fr));
                    gap: 12px;
                }
                .op-order-card, .card-historial-entrega {
                    grid-template-columns: 1fr;
                    padding: 16px;
                    gap: 14px;
                }
                .order-header-info .order-items {
                    max-width: 100%;
                }
                .order-ubicacion-text {
                    max-width: 100%;
                }
                .btn-tab-reparto {
                    padding: 8px 14px;
                    font-size: 0.88rem;
                }
            }

            @media (max-width: 480px) {
                .op-metrics {
                    grid-template-columns: 1fr;
                }
                .op-metric-value {
                    font-size: 1.7rem;
                }
            }

            /* =========================================================================
               MODAL STYLING ULTRA MODERNO (VENTANA COMPLETA / PALETA FASTORDER OFICIAL)
               ========================================================================= */
            .modal-fullscreen-window {
                width: 100vw !important;
                max-width: 100vw !important;
                height: 100vh !important;
                margin: 0 !important;
                padding: 0 !important;
            }

            .modal-content-window {
                width: 100vw !important;
                height: 100vh !important;
                border-radius: 0 !important;
                border: none !important;
                background: #f8fafc !important;
                display: flex !important;
                flex-direction: column !important;
                box-shadow: none !important;
            }

            .modal-header-window {
                background: var(--color2) !important;
                border-bottom: 2px solid #eef2f6 !important;
                padding: 14px 24px !important;
                display: flex !important;
                align-items: center !important;
                justify-content: space-between !important;
                flex-shrink: 0 !important;
            }

            .modal-avatar-box {
                width: 44px;
                height: 44px;
                border-radius: 12px;
                background: #eff6ff;
                color: var(--color3);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.25rem;
                border: 1.5px solid #dbeafe;
                flex-shrink: 0;
            }

            .badge-comanda-pill {
                background: var(--color1) !important;
                color: var(--color2) !important;
                font-weight: 850 !important;
                font-size: 0.85rem !important;
                border-radius: 8px !important;
                padding: 4px 12px !important;
                display: inline-block;
                letter-spacing: 0.04em;
            }

            .modal-title-clean {
                font-size: 1.35rem !important;
                font-weight: 850 !important;
                color: var(--color1) !important;
                letter-spacing: -0.02em !important;
                margin: 0 !important;
            }

            .modal-body-window {
                flex: 1 1 auto !important;
                padding: 20px 24px !important;
                overflow-y: auto !important;
                background: #f8fafc !important;
                -webkit-overflow-scrolling: touch;
            }

            .modal-info-card {
                background: var(--color2);
                border: 1.5px solid var(--fo-border);
                border-radius: 16px;
                padding: 18px 20px;
                box-shadow: 0 4px 16px rgba(2, 52, 177, 0.04);
                transition: all 0.2s ease;
            }

            .modal-info-card:hover {
                border-color: #cbd5e1;
                box-shadow: 0 8px 24px rgba(2, 52, 177, 0.08);
            }

            .modal-info-label {
                font-size: 0.74rem;
                font-weight: 800;
                text-transform: uppercase;
                letter-spacing: 0.08em;
                color: var(--fo-text-muted);
                display: flex;
                align-items: center;
                gap: 7px;
                margin-bottom: 8px;
            }

            .modal-info-value {
                font-size: 1.05rem;
                font-weight: 750;
                color: var(--color1);
                margin: 0;
                line-height: 1.45;
            }

            .modal-phone-display {
                font-size: 1.35rem;
                font-weight: 850;
                color: var(--color1);
                letter-spacing: 0.03em;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .btn-modal-wsp {
                background: #25d366;
                color: var(--color2) !important;
                border: none;
                border-radius: 14px;
                padding: 12px 18px;
                font-weight: 750;
                font-size: 0.95rem;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                box-shadow: 0 4px 14px rgba(37, 211, 102, 0.25);
                transition: all 0.2s ease;
                text-decoration: none;
            }

            .btn-modal-wsp:hover {
                background: #20bd5a;
                transform: translateY(-2px);
            }

            .btn-modal-call {
                background: var(--color1);
                color: var(--color2) !important;
                border: none;
                border-radius: 14px;
                padding: 12px 18px;
                font-weight: 750;
                font-size: 0.95rem;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                box-shadow: 0 4px 14px rgba(2, 52, 177, 0.25);
                transition: all 0.2s ease;
                text-decoration: none;
            }

            .btn-modal-call:hover {
                background: var(--color3);
                transform: translateY(-2px);
            }

            #mapaReparto {
                height: 100%;
                min-height: 520px;
                width: 100%;
                border-radius: 18px;
                border: 1.5px solid var(--fo-border);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.06);
                overflow: hidden;
                z-index: 1;
            }

            .btn-gmaps-turn {
                background: var(--color2);
                color: var(--color1);
                border: 2px solid #e2e8f0;
                border-radius: 16px;
                transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
                cursor: pointer;
            }

            .btn-gmaps-turn:hover {
                border-color: var(--color3);
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0, 65, 255, 0.2);
            }

            .modal-footer-window {
                background: var(--color2) !important;
                border-top: 2px solid #eef2f6 !important;
                padding: 14px 24px !important;
                display: flex !important;
                align-items: center !important;
                justify-content: space-between !important;
                flex-shrink: 0 !important;
            }

            .btn-modal-cancel {
                background: #f1f5f9;
                color: #475569;
                border: 1px solid #cbd5e1;
                border-radius: 12px;
                padding: 11px 22px;
                font-weight: 750;
                font-size: 0.92rem;
                cursor: pointer;
                transition: all 0.2s ease;
            }

            .btn-modal-cancel:hover {
                background: #e2e8f0;
                color: #1e293b;
            }

            .btn-modal-advance {
                border: none;
                border-radius: 12px;
                padding: 11px 26px;
                font-weight: 800;
                font-size: 0.95rem;
                color: var(--color2);
                box-shadow: 0 4px 14px rgba(0, 0, 0, 0.12);
                cursor: pointer;
                transition: all 0.2s ease;
            }

            @media (max-width: 991px) {
                .op-page {
                    padding: 16px 12px 40px !important;
                }
                .op-head {
                    flex-direction: column !important;
                    align-items: flex-start !important;
                    gap: 12px !important;
                    margin-bottom: 20px !important;
                }
                .op-metrics {
                    grid-template-columns: repeat(2, 1fr) !important;
                    gap: 12px !important;
                }
                .op-metrics article:last-child {
                    grid-column: span 2 !important;
                }
                .modal-header-window {
                    padding: 12px 16px !important;
                }
                .modal-title-clean {
                    font-size: 1.15rem !important;
                }
                .modal-body-window {
                    padding: 16px !important;
                }
                #mapaReparto {
                    min-height: 380px !important;
                    height: 380px !important;
                }
            }

            @media (max-width: 576px) {
                .op-metrics {
                    grid-template-columns: 1fr !important;
                }
                .op-metrics article:last-child {
                    grid-column: span 1 !important;
                }
                .op-head h1 {
                    font-size: 1.6rem !important;
                }
                .op-order-card {
                    display: flex !important;
                    flex-direction: column !important;
                    align-items: stretch !important;
                    gap: 12px !important;
                    padding: 16px !important;
                    width: 100% !important;
                    max-width: 100% !important;
                    box-sizing: border-box !important;
                    overflow: hidden !important;
                }
                .op-order-card > * {
                    width: 100% !important;
                    min-width: 0 !important;
                    max-width: 100% !important;
                    overflow-wrap: break-word !important;
                }
                .op-order-actions {
                    width: 100% !important;
                    display: grid !important;
                    grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
                    gap: 8px !important;
                }
                .op-order-actions .btn {
                    width: 100% !important;
                    min-width: 0 !important;
                    padding: 8px 10px !important;
                    font-size: 0.84rem !important;
                    display: inline-flex !important;
                    align-items: center !important;
                    justify-content: center !important;
                    gap: 6px !important;
                    white-space: nowrap !important;
                }
            }
        </style>

        <main class="op-page">
            <header class="op-head">
                <div>
                    <p class="op-kicker">Panel de reparto · Fastorder Pe</p>
                    <h1>Entregas del día</h1>
                    <p>Revisa qué está listo en cocina, visualiza la ubicación del cliente, traza tu ruta y confirma las
                        entregas.</p>
                </div>
                <div class="d-flex align-items-center gap-2 flex-wrap">
                    <!-- Perfil del Repartidor -->
                    <div class="d-inline-flex align-items-center gap-2 px-3 py-1 rounded-pill border shadow-sm" style="background: var(--color2); border-color: var(--fo-border) !important;">
                        <c:choose>
                            <c:when test="${not empty sessionScope.usuario.foto}">
                                <img src="${sessionScope.usuario.foto}" alt="Perfil" style="width: 28px; height: 28px; border-radius: 50%; object-fit: cover;">
                            </c:when>
                            <c:otherwise>
                                <span style="width: 28px; height: 28px; border-radius: 50%; background: #0041FF; color: #fff; display: inline-flex; align-items: center; justify-content: center; font-weight: 800; font-size: 12px;">
                                    ${not empty sessionScope.usuario.nombres ? sessionScope.usuario.nombres.substring(0,1) : 'R'}
                                </span>
                            </c:otherwise>
                        </c:choose>
                        <span class="fw-bold small" style="color: var(--fo-text-main);">${not empty sessionScope.usuario.nombres ? sessionScope.usuario.nombres : 'Repartidor'}</span>
                    </div>

                    <!-- Botón Notificaciones de Pagos -->
                    <button type="button" id="btnNotificacionesPagos" class="btn btn-sm border shadow-sm rounded-pill px-3 py-2 position-relative" style="background: var(--color2); color: var(--fo-text-main); border-color: var(--fo-border) !important;" data-bs-toggle="modal" data-bs-target="#modalNotificacionesPagos" title="Notificaciones de pagos">
                        <i class="fa-solid fa-bell"></i>
                        <span id="badgeNotifPagos" class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger d-none" style="font-size: 10px;">0</span>
                    </button>

                    <!-- Botón Tema Claro/Oscuro -->
                    <button type="button" id="btnToggleTemaRepartidor" class="btn btn-sm border shadow-sm rounded-pill px-3 py-2" style="background: var(--color2); color: var(--fo-text-main); border-color: var(--fo-border) !important;" title="Cambiar tema">
                        <i class="fa-solid fa-moon" id="iconTemaRepartidor"></i>
                    </button>

                    <!-- Botón Ajustes -->
                    <button type="button" id="btnAjustesRepartidor" class="btn btn-sm border shadow-sm rounded-pill px-3 py-2 fw-bold" style="background: var(--color2); color: var(--fo-text-main); border-color: var(--fo-border) !important;" data-bs-toggle="modal" data-bs-target="#modalAjustesRepartidor" title="Ajustes">
                        <i class="fa-solid fa-gear"></i>
                    </button>

                    <!-- Botón Conectado / Desconectado -->
                    <button type="button" id="btnToggleConexionRepartidor" class="btn btn-sm fw-bold shadow-sm"
                        style="background: ${repartidorConectado ? '#ecfdf5' : '#fef2f2'}; color: ${repartidorConectado ? '#059669' : '#dc2626'}; border: 1.5px solid ${repartidorConectado ? '#a7f3d0' : '#fecaca'}; border-radius: 999px; padding: 6px 14px; display: inline-flex; align-items: center; gap: 6px; cursor: pointer;">
                        <i class="fa-solid fa-circle ${repartidorConectado ? 'text-success' : 'text-danger'}" id="iconConexionRepartidor" style="font-size: 8px;"></i>
                        <span id="lblConexionEstado">${repartidorConectado ? 'Conectado' : 'Desconectado'}</span>
                    </button>
                    <span id="badgeRepartidorGpsStatus" class="badge" style="background: #f1f5f9; color: #475569; border: 1px solid #cbd5e1; font-size: 0.8rem; padding: 7px 12px; border-radius: 999px; font-weight: 750; display: inline-flex; align-items: center; gap: 6px;">
                        <i class="fa-solid fa-satellite-dish" id="iconGpsRepartidorStatus"></i> <span id="txtRepartidorGpsStatus">Modo Simulación</span>
                    </span>
                </div>
            </header>

            <!-- Notificación en vivo -->
            <div id="alertaRepartidor"
                class="alert alert-primary d-none py-2 px-3 mb-3 d-flex align-items-center justify-content-between"
                style="border-radius: 12px; font-weight: 600;">
                <span><i class="fa-solid fa-location-dot me-2"></i> <span id="alertaRepartidorTexto">Sincronizado con
                        cocina</span></span>
                <button type="button" class="btn-close btn-sm"
                    onclick="this.parentElement.classList.add('d-none')"></button>
            </div>

            <!-- Contadores en Vivo Estilo Premium + Ganancias -->
            <div class="op-grid op-metrics">
                <article class="op-metric-card">
                    <div class="metric-info">
                        <span class="op-metric-label">Por recoger</span>
                        <p class="op-metric-value" id="porRecoger">0</p>
                        <span class="op-metric-hint">Listos en cocina</span>
                    </div>
                    <div class="metric-icon-wrap" style="background: #fffbeb; color: #d97706;">
                        <i class="fa-solid fa-box-open"></i>
                    </div>
                </article>
                <article class="op-metric-card">
                    <div class="metric-info">
                        <span class="op-metric-label">En camino</span>
                        <p class="op-metric-value" id="enCamino">0</p>
                        <span class="op-metric-hint">Entregas en ruta</span>
                    </div>
                    <div class="metric-icon-wrap" style="background: #eff6ff; color: #0052ff;">
                        <i class="fa-solid fa-motorcycle"></i>
                    </div>
                </article>
                <article class="op-metric-card">
                    <div class="metric-info">
                        <span class="op-metric-label">Pago pendiente</span>
                        <p class="op-metric-value" id="pagoPendiente">0</p>
                        <span class="op-metric-hint">Cobrar al entregar</span>
                    </div>
                    <div class="metric-icon-wrap" style="background: #fdf2f8; color: #db2777;">
                        <i class="fa-solid fa-hand-holding-dollar"></i>
                    </div>
                </article>
                <article class="op-metric-card">
                    <div class="metric-info">
                        <span class="op-metric-label">Entregados</span>
                        <p class="op-metric-value" id="entregados">0</p>
                        <span class="op-metric-hint">Completados hoy</span>
                    </div>
                    <div class="metric-icon-wrap" style="background: #e6f7f5; color: #0ab39c;">
                        <i class="fa-solid fa-circle-check"></i>
                    </div>
                </article>
                <article class="op-metric-card card-ganancia">
                    <div class="metric-info">
                        <span class="op-metric-label"><i class="fa-solid fa-coins me-1"></i> Mis Ganancias</span>
                        <p class="op-metric-value" id="gananciaTotal">S/ 0.00</p>
                        <span class="op-metric-hint">S/ 5.00 por entrega exitosa</span>
                    </div>
                    <div class="metric-icon-wrap">
                        <i class="fa-solid fa-wallet"></i>
                    </div>
                </article>
            </div>

            <!-- Navegación por Pestañas: Pedidos Activos vs Historial de Entregas -->
            <div class="tabs-repartidor-wrap">
                <ul class="nav-tabs-reparto">
                    <li>
                        <button type="button" class="btn-tab-reparto active" id="tabBtnActivos">
                            <i class="fa-solid fa-motorcycle"></i>
                            <span>Pedidos Activos</span>
                            <span class="tab-count-badge" id="badgeCountActivos">0</span>
                        </button>
                    </li>
                    <li>
                        <button type="button" class="btn-tab-reparto" id="tabBtnHistorial">
                            <i class="fa-solid fa-clock-rotate-left"></i>
                            <span>Historial de Entregas</span>
                            <span class="tab-count-badge" id="badgeCountHistorial">0</span>
                        </button>
                    </li>
                </ul>
                <div class="d-flex align-items-center gap-2 flex-wrap">
                    <span class="badge bg-light text-dark border px-3 py-2 fw-bold" style="font-size: 0.82rem;">
                        <i class="fa-solid fa-award text-primary me-1"></i> Tarifa: <strong>S/ 5.00 / pedido</strong>
                    </span>
                    <button type="button" class="btn btn-sm btn-success rounded-pill px-3 py-2 fw-bold shadow-sm" data-bs-toggle="modal" data-bs-target="#modalSolicitarRetiro" onclick="prepararModalRetiro();">
                        <i class="fa-solid fa-wallet me-1"></i> Solicitar Retiro (Yape)
                    </button>
                </div>
            </div>

            <!-- Banner cuando está desconectado -->
            <div id="bannerRepartidorDesconectado" class="op-card op-empty ${repartidorConectado ? 'd-none' : ''}" style="padding: 40px; text-align: center; border-radius: 20px; background: var(--color2); border: 1px solid var(--fo-border); margin-bottom: 20px;">
                <i class="fa-solid fa-power-off" style="font-size: 44px; color: #dc2626; margin-bottom: 14px;"></i>
                <h4 style="font-weight: 800; color: var(--fo-text-main); margin-bottom: 6px;">Estás desconectado</h4>
                <p class="text-muted mb-0">Activa el botón <strong>Conectado</strong> arriba para empezar a recibir pedidos disponibles.</p>
            </div>

            <!-- Lista de Pedidos en Vivo con Tarjetas Premium -->
            <section class="op-order-list ${repartidorConectado ? '' : 'd-none'}" id="listaRepartidor" aria-label="Pedidos asignados">
                <c:choose>
                    <c:when test="${empty pedidos}">
                        <div class="op-card op-empty" style="padding: 40px; text-align: center; border-radius: 20px; background: #ffffff;">
                            <i class="fa-solid fa-motorcycle"
                                style="font-size: 48px; color: #cbd5e1; margin-bottom: 14px;"></i>
                            <h4 style="font-weight: 800; color: #1e293b; margin-bottom: 6px;">No hay pedidos listos en este momento</h4>
                            <p class="text-muted mb-0">Cuando cocina marque un pedido como LISTO aparecerá aquí automáticamente para el reparto.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${pedidos}" var="p">
                            <article class="op-order-card" data-reparto data-id="${p.id}" data-fase="${p.estado}"
                                data-pago="${p.estadoPago}" data-numero="${p.numero}"
                                data-cliente="<c:out value='${p.cliente}' />"
                                data-telefono="<c:out value='${p.telefono}' />"
                                data-ubicacion="<c:out value='${p.ubicacion}' />" data-lat="${p.latitud}"
                                data-lng="${p.longitud}" data-productos="<c:out value='${p.productosResumen}' />"
                                data-nota="<c:out value='${p.nota}' />" data-total="${p.total}"
                                data-metodo="${p.metodoPago}"
                                data-hora-listo="${p.horaListoTexto}"
                                data-hora-entrega="${p.horaEntregaTexto}">

                                <!-- 1. Info Comanda y Cliente -->
                                <div class="order-header-info">
                                    <c:choose>
                                        <c:when test="${p.estado == 'listo'}">
                                            <span class="badge-estado-pill badge-listo">
                                                <i class="fa-solid fa-box-open"></i> Listo en Cocina
                                            </span>
                                        </c:when>
                                        <c:when test="${p.estado == 'recogido'}">
                                            <span class="badge-estado-pill badge-recogido">
                                                <i class="fa-solid fa-box-check"></i> Recogido
                                            </span>
                                        </c:when>
                                        <c:when test="${p.estado == 'camino'}">
                                            <span class="badge-estado-pill badge-camino">
                                                <i class="fa-solid fa-motorcycle"></i> En camino
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-estado-pill badge-entregado">
                                                <i class="fa-solid fa-circle-check"></i> Entregado
                                            </span>
                                        </c:otherwise>
                                    </c:choose>

                                    <h3>${p.numero} · <c:out value="${p.cliente}" /></h3>
                                    <span class="order-items" title="<c:out value='${p.productosResumen}' />">
                                        <c:out value="${p.productosResumen}" /> · ${p.horaTexto}
                                    </span>
                                </div>

                                <!-- 2. Ubicación de Entrega -->
                                <div class="order-ubicacion-box">
                                    <i class="fa-solid fa-location-dot"></i>
                                    <div class="order-ubicacion-text">
                                        <c:out value="${p.ubicacion}" />
                                    </div>
                                </div>

                                <!-- 3. Teléfono de Contacto -->
                                <div>
                                    <span class="text-muted small fw-bold text-uppercase d-block mb-1" style="font-size: 0.72rem; letter-spacing: 0.05em;">
                                        <i class="fa-solid fa-phone text-success me-1"></i> Teléfono:
                                    </span>
                                    <c:choose>
                                        <c:when test="${not empty p.telefono}">
                                            <a href="tel:${p.telefono}" class="btn-tel-pill" title="Llamar al cliente">
                                                <i class="fa-solid fa-phone"></i>
                                                <span><c:out value="${p.telefono}" /></span>
                                            </a>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted small">Sin registrar</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <!-- 4. Botón Ver Ruta -->
                                <div>
                                    <button type="button" class="btn-action-ruta btn-abrir-detalle" data-id="${p.id}">
                                        <i class="fa-solid fa-map-location-dot"></i> Ver Ruta
                                    </button>
                                </div>

                                <!-- 5. Botón de Acción Principal -->
                                <div>
                                    <c:choose>
                                        <c:when test="${p.estado == 'listo'}">
                                            <button type="button" class="btn-action-status avanzar-reparto" data-accion="recogido"
                                                style="background: #0284c7;">
                                                <i class="fa-solid fa-box-open"></i> Recoger
                                            </button>
                                        </c:when>
                                        <c:when test="${p.estado == 'recogido'}">
                                            <button type="button" class="btn-action-status avanzar-reparto" data-accion="camino"
                                                style="background: #0052ff;">
                                                <i class="fa-solid fa-motorcycle"></i> Iniciar Ruta
                                            </button>
                                        </c:when>
                                        <c:when test="${p.estado == 'camino'}">
                                            <button type="button" class="btn-action-status avanzar-reparto" data-accion="entregado"
                                                style="background: #0ab39c;">
                                                <i class="fa-solid fa-check"></i> Entregar
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <button type="button" class="btn-action-status" disabled>
                                                <i class="fa-solid fa-circle-check"></i> Completado
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                            </article>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </section>

            <!-- Sección de Historial de Entregas & Ganancias (Oculto por defecto, se activa con pestaña) -->
            <section class="op-order-list d-none" id="listaHistorialRepartidor" aria-label="Historial de entregas completadas">
                <div class="p-4 text-center rounded-4 border bg-white mb-3" style="box-shadow: 0 2px 10px rgba(0,0,0,0.02);">
                    <div class="row align-items-center g-3">
                        <div class="col-md-6 text-md-start">
                            <h4 class="fw-bold mb-1" style="color: var(--color1);">
                                <i class="fa-solid fa-clock-rotate-left me-2"></i>Historial de Pedidos Entregados
                            </h4>
                            <p class="text-muted small mb-0">Registro completo de entregas finalizadas exitosamente con fecha y hora de recojo y entrega.</p>
                        </div>
                        <div class="col-md-6 text-md-end">
                            <span class="d-inline-flex align-items-center gap-2 px-3 py-2 rounded-3 bg-light border fw-bold text-success fs-5">
                                <i class="fa-solid fa-sack-dollar"></i>
                                <span id="lblResumenGananciaHistorial">S/ 0.00 acumulado</span>
                            </span>
                        </div>
                    </div>
                </div>

                <div id="contenedorTarjetasHistorial" class="d-flex flex-column gap-3">
                    <!-- Se renderizan dinámicamente las tarjetas de historial -->
                </div>

                <div id="vacioHistorial" class="p-5 text-center bg-white rounded-4 border d-none">
                    <i class="fa-solid fa-receipt text-muted mb-3" style="font-size: 44px; opacity: 0.5;"></i>
                    <h5 class="fw-bold text-dark">Aún no hay entregas en el historial</h5>
                    <p class="text-muted small mb-0">Cada pedido que completes se moverá automáticamente aquí con su cálculo de S/ 5.00 ganados.</p>
                </div>
            </section>
        </main>

        <!-- =======================================================================
             MODAL DETALLADO DE ENTREGA & TRAZAR RUTA (VENTANA COMPLETA 100% CLEAN PREMIUM)
             ======================================================================= -->
        <div class="modal fade" id="modalDetalleReparto" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-fullscreen-window">
                <div class="modal-content modal-content-window">

                    <!-- Header Minimalista Blanco/Gris Pizarra -->
                    <div class="modal-header-window">
                        <div class="d-flex align-items-center gap-3">
                            <div class="modal-avatar-box">
                                <i class="fa-solid fa-motorcycle"></i>
                            </div>
                            <div>
                                <div class="d-flex align-items-center gap-2 mb-1">
                                    <span class="badge-comanda-pill" id="modalDetalleNumero">#000</span>
                                    <span class="text-muted small fw-bold text-uppercase" style="letter-spacing: 0.08em; font-size: 0.76rem;">Panel de Ruteo & Entrega</span>
                                </div>
                                <h2 class="modal-title-clean" id="modalDetalleCliente">Cliente Fastorder</h2>
                            </div>
                        </div>
                        <button type="button" class="btn btn-light rounded-circle p-2 d-flex align-items-center justify-content-center" data-bs-dismiss="modal" aria-label="Cerrar" style="width: 40px; height: 40px; border: 1px solid #e2e8f0;">
                            <i class="fa-solid fa-xmark fs-5 text-secondary"></i>
                        </button>
                    </div>

                    <div class="modal-body modal-body-window">
                        <div class="row g-4 h-100">

                            <!-- Columna Izquierda: Información de entrega (4 de 12) -->
                            <div class="col-lg-4 d-flex flex-column gap-3 justify-content-between">

                                <div class="d-flex flex-column gap-3">
                                    <div class="modal-info-card">
                                        <span class="modal-info-label">
                                            <i class="fa-solid fa-location-dot text-danger"></i> Dirección de Entrega
                                        </span>
                                        <h5 class="modal-info-value" id="modalDetalleUbicacion">Av. Principal 123</h5>
                                        <div class="mt-2" id="modalDetalleCoordenadas">
                                            <span class="badge bg-light text-secondary border" style="font-weight: 700; font-size: 0.75rem;">
                                                <i class="fa-solid fa-crosshairs text-primary me-1"></i> Coordenadas GPS fijadas
                                            </span>
                                        </div>
                                    </div>

                                    <div class="modal-info-card">
                                        <span class="modal-info-label">
                                            <i class="fa-solid fa-utensils text-primary"></i> Platos y Acompañamientos
                                        </span>
                                        <p class="modal-info-value" id="modalDetalleProductos" style="color: #1e293b; font-size: 1.05rem;">1x Pollo Broaster Familiar</p>
                                        <div class="mt-2 p-2 rounded-2" style="background: #f1f5f9; font-size: 0.85rem; color: #475569;" id="modalDetalleNota">
                                            Sin ensalada, bastante ají
                                        </div>
                                    </div>

                                    <div class="modal-info-card">
                                        <span class="modal-info-label">
                                            <i class="fa-solid fa-phone text-success"></i> Teléfono del Cliente
                                        </span>
                                        <div class="modal-phone-display" id="modalDetalleTelefonoTexto">
                                            —
                                        </div>
                                    </div>

                                    <!-- Tarjeta Cuadrada del Plato que actúa como botón directo de Google Maps -->
                                    <button type="button" class="btn p-0 border-0 text-start w-100 position-relative overflow-hidden shadow-sm btn-gmaps-turn" id="btnTrazarRutaGoogleMaps" style="border-radius: 18px; height: 210px; width: 100%; display: block; padding: 0 !important; cursor: pointer;">
                                        <!-- Imagen Cuadrada de Fondo -->
                                        <img src="${ctx}/assets/images/platos/Gemini_Generated_Image_9ybsxc9ybsxc9ybs.jpeg" alt="Trazar Ruta en Google Maps" style="width: 100%; height: 100%; object-fit: cover; border-radius: 18px;">
                                        
                                        <!-- Capa de Degradado para texto -->
                                        <div style="position: absolute; inset: 0; background: linear-gradient(0deg, rgba(2, 52, 177, 0.95) 0%, rgba(2, 52, 177, 0.6) 45%, rgba(0, 0, 0, 0.2) 100%); border-radius: 18px; display: flex; flex-direction: column; justify-content: flex-end; padding: 16px;">
                                            <div class="d-flex align-items-center justify-content-between text-white">
                                                <div>
                                                    <span class="badge bg-white text-primary fw-bold mb-1 px-2 py-1" style="font-size: 0.72rem; letter-spacing: 0.04em;">
                                                        <i class="fa-solid fa-location-arrow me-1"></i> GOOGLE MAPS GPS
                                                    </span>
                                                    <h6 class="mb-0 fw-bold text-white" style="font-size: 1.02rem;">Trazar Ruta en Google Maps</h6>
                                                    <small class="text-white-50" style="font-size: 0.78rem;">Pulsa aquí para abrir navegación GPS directa</small>
                                                </div>
                                                <div class="bg-white text-primary rounded-circle d-flex align-items-center justify-content-center shadow" style="width: 44px; height: 44px; font-size: 1.2rem; flex-shrink: 0;">
                                                    <i class="fa-solid fa-diamond-turn-right text-primary"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </button>
                                </div>

                                <!-- Botones de Contacto Modernos -->
                                <div class="d-flex gap-3 pt-2" id="modalDetalleContactoRow">
                                    <a href="#" target="_blank" class="btn-modal-wsp flex-grow-1" id="btnWhatsappCliente">
                                        <i class="fa-brands fa-whatsapp fs-5"></i>
                                        <span>WhatsApp</span>
                                    </a>
                                    <a href="#" class="btn-modal-call flex-grow-1" id="btnLlamarCliente" title="Llamar directamente al cliente">
                                        <i class="fa-solid fa-phone"></i>
                                        <span>Llamar</span>
                                    </a>
                                </div>

                            </div>

                            <!-- Columna Derecha: Mapa Interactivo Pantalla Completa Expandido hasta abajo (8 de 12) -->
                            <div class="col-lg-8 d-flex flex-column h-100">
                                <div class="d-flex justify-content-between align-items-center mb-2 px-1">
                                    <span class="fw-bold small text-muted text-uppercase" style="font-size: 0.75rem; letter-spacing: 0.07em;">
                                        <i class="fa-solid fa-map-location-dot text-primary me-1"></i> Trazado y Ruteo Vehicular en Vivo
                                    </span>
                                    <div class="d-flex align-items-center gap-2">
                                        <span id="badgeModalGpsIndicator" class="badge bg-light text-secondary border small px-2 py-1 shadow-sm" style="border-radius: 999px; font-weight: 700; font-size: 0.78rem;">
                                            <i class="fa-solid fa-satellite-dish me-1"></i> Simulación
                                        </span>
                                        <span class="badge bg-success small px-3 py-1 shadow-sm" style="border-radius: 999px; font-weight: 750; font-size: 0.82rem;">
                                            <i class="fa-solid fa-route me-1"></i> Ruta Lista
                                        </span>
                                    </div>
                                </div>

                                <!-- Contenedor del Mapa Leaflet en Pantalla Amplia hasta abajo con Control Mapa / Satélite -->
                                <div style="position: relative; flex-grow: 1; height: 100%; min-height: 580px; display: flex;">
                                    <div id="mapaReparto" class="flex-grow-1" style="height: 100%; min-height: 580px; border-radius: 20px;"></div>
                                    <!-- Selector Mapa | Satélite flotante -->
                                    <div class="reparto-map-type-bar" style="position: absolute; top: 14px; left: 60px; z-index: 500; display: flex; background: #ffffff; border-radius: 8px; box-shadow: 0 4px 14px rgba(0,0,0,0.22); overflow: hidden; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; height: 36px; border: 1.5px solid rgba(0,0,0,0.12);">
                                        <button type="button" id="btnRepartoMapRoad" onclick="cambiarCapaMapaReparto('roadmap')" style="background: #ffffff; color: #565656; font-weight: 600; border: none; padding: 0 14px; font-size: 13px; cursor: pointer; border-right: 1px solid #e2e8f0; outline: none; transition: all 0.2s ease;">Mapa</button>
                                        <button type="button" id="btnRepartoMapSat" onclick="cambiarCapaMapaReparto('satellite')" style="background: #0234B1; color: #ffffff; font-weight: 800; border: none; padding: 0 14px; font-size: 13px; cursor: pointer; outline: none; transition: all 0.2s ease;">Satélite</button>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <div class="modal-footer-window">
                        <button type="button" class="btn-modal-cancel" data-bs-dismiss="modal">
                            Cerrar
                        </button>
                        <div id="modalDetalleBotonAccion">
                            <button type="button" class="btn-modal-advance" id="btnAccionModal" style="background: #0ab39c;">
                                Avanzar
                            </button>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <!-- =======================================================================
     MODAL CONFIRMAR ENTREGA DE PEDIDO (REPARTIDOR)
     ======================================================================= -->
        <div class="modal fade" id="modalConfirmarEntrega" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered" style="max-width: 480px;">
                <div class="modal-content"
                    style="border-radius: 20px; overflow: hidden; border: none; box-shadow: 0 25px 60px rgba(0,0,0,0.22);">
                    <div class="modal-header text-white"
                        style="background: linear-gradient(135deg, #0ab39c 0%, #066b5e 100%); padding: 18px 24px;">
                        <div class="d-flex align-items-center gap-2">
                            <i class="fa-solid fa-circle-check fs-4"></i>
                            <div>
                                <h5 class="modal-title fw-bold text-white mb-0">Confirmar Entrega de Pedido</h5>
                                <small style="opacity: 0.9;">Comanda <span id="lblEntregaNumero"
                                        class="fw-bold">#000</span></small>
                            </div>
                        </div>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                            aria-label="Cerrar"></button>
                    </div>
                    <div class="modal-body p-4 text-center">
                        <div id="boxAvisoCobroEntrega" class="mb-3 p-3 rounded-3"
                            style="background: #eafaf1; border: 1.5px solid #a3e9c4;">
                            <span class="text-muted small fw-bold text-uppercase d-block mb-1">Monto del Pedido (Pagado
                                por Yape)</span>
                            <strong class="fs-3 text-success" id="lblEntregaTotal">S/ 0.00</strong>
                            <div class="small text-success fw-bold mt-1" id="lblEntregaMetodoInfo">
                                <i class="fa-solid fa-circle-check"></i> Pago verificado por Cajero (No cobrar nada)
                            </div>

                        </div>
                        <p class="text-dark fw-bold mb-3" style="font-size: 14.5px;">
                            ¿Confirmas que el cliente recibió su pedido completo y caliente en su destino?
                        </p>
                        <div class="form-check text-start d-inline-block">
                            <input class="form-check-input" type="checkbox" id="chkConfirmarCobroFinal" checked>
                            <label class="form-check-label small fw-bold text-muted" for="chkConfirmarCobroFinal"
                                style="cursor: pointer;">
                                Entrega finalizada en manos del cliente
                            </label>
                        </div>
                    </div>
                    <div class="modal-footer p-3 bg-light d-flex justify-content-between">
                        <button type="button" class="btn btn-outline-secondary px-3 fw-bold"
                            data-bs-dismiss="modal">Volver</button>
                        <button type="button" class="btn btn-success px-4 fw-bold" id="btnEjecutarConfirmacionEntrega"
                            style="background: #0ab39c;">
                            <i class="fa-solid fa-check me-1"></i> Confirmar Entrega
                        </button>
                    </div>
                </div>
            </div>
        </div>

                <script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
                <script>
                    (function () {
                        var ctx = "${ctx}";
                        var csrfToken = "${sessionScope.csrf}";
                        var lista = document.getElementById("listaRepartidor");
                        var listaHistorial = document.getElementById("listaHistorialRepartidor");
                        var contenedorTarjetasHistorial = document.getElementById("contenedorTarjetasHistorial");
                        var vacioHistorial = document.getElementById("vacioHistorial");
                        var alertaSinc = document.getElementById("alertaRepartidor");
                        var alertaTexto = document.getElementById("alertaRepartidorTexto");

                        var tabBtnActivos = document.getElementById("tabBtnActivos");
                        var tabBtnHistorial = document.getElementById("tabBtnHistorial");
                        var badgeCountActivos = document.getElementById("badgeCountActivos");
                        var badgeCountHistorial = document.getElementById("badgeCountHistorial");
                        var gananciaTotalEl = document.getElementById("gananciaTotal");
                        var lblResumenGanancia = document.getElementById("lblResumenGananciaHistorial");

                        // Tarifa por entrega completada
                        var TARIFA_POR_ENTREGA = 5.00;

                        function mostrarAlerta(msg) {
                            alertaTexto.textContent = msg;
                            alertaSinc.classList.remove("d-none");
                            setTimeout(function () { alertaSinc.classList.add("d-none"); }, 4000);
                        }

                        // =====================================================================
                        // GESTIÓN DE HISTORIAL EN LOCALSTORAGE
                        // =====================================================================
                        var STORAGE_KEY_HISTORIAL = "fastorder_repartidor_historial_v1";

                        function obtenerHistorialGuardado() {
                            try {
                                var guardado = localStorage.getItem(STORAGE_KEY_HISTORIAL);
                                return guardado ? JSON.parse(guardado) : [];
                            } catch (e) {
                                console.warn("Error leyendo historial de repartidor:", e);
                                return [];
                            }
                        }

                        function guardarEnHistorial(item) {
                            var historial = obtenerHistorialGuardado();
                            // Evitar duplicados por id
                            var idx = historial.findIndex(function (h) { return String(h.id) === String(item.id); });
                            if (idx >= 0) {
                                historial[idx] = item;
                            } else {
                                historial.unshift(item);
                            }
                            try {
                                localStorage.setItem(STORAGE_KEY_HISTORIAL, JSON.stringify(historial));
                            } catch (e) {
                                console.warn("Error guardando en localStorage:", e);
                            }
                            renderizarHistorial();
                            actualizarMetricas();
                        }

                        function renderizarHistorial() {
                            var historial = obtenerHistorialGuardado();
                            if (!contenedorTarjetasHistorial) return;

                            contenedorTarjetasHistorial.innerHTML = "";
                            if (historial.length === 0) {
                                if (vacioHistorial) vacioHistorial.classList.remove("d-none");
                            } else {
                                if (vacioHistorial) vacioHistorial.classList.add("d-none");
                                historial.forEach(function (h) {
                                    var card = document.createElement("article");
                                    card.className = "card-historial-entrega";

                                    var fechaRecojoStr = h.horaRecojo ? ("Recojo: " + h.horaRecojo) : "Recojo confirmado";
                                    var fechaEntregaStr = h.horaEntrega ? ("Entrega: " + h.horaEntrega) : "Entregado con éxito";
                                    var fechaDia = h.fechaDia || new Date().toLocaleDateString('es-PE', { day: '2-digit', month: '2-digit', year: 'numeric' });

                                    card.innerHTML =
                                        '<div class="order-header-info">' +
                                            '<span class="badge-estado-pill badge-entregado mb-1"><i class="fa-solid fa-circle-check"></i> Entregado</span>' +
                                            '<h3 class="mb-1" style="font-size: 1.05rem; font-weight: 800; color: var(--color1);">' + h.numero + ' · ' + (h.cliente || 'Cliente') + '</h3>' +
                                            '<small class="text-muted text-truncate d-block" style="max-width: 260px;">' + (h.productos || 'Platos entregados') + '</small>' +
                                        '</div>' +
                                        '<div class="order-ubicacion-box">' +
                                            '<i class="fa-solid fa-location-dot"></i>' +
                                            '<div class="order-ubicacion-text">' + (h.ubicacion || 'Dirección de cliente') + '</div>' +
                                        '</div>' +
                                        '<div class="historial-meta-col">' +
                                            '<span class="fw-bold text-dark"><i class="fa-regular fa-calendar-check text-primary me-1"></i> ' + fechaDia + '</span>' +
                                            '<span class="text-secondary"><i class="fa-regular fa-clock text-warning me-1"></i> ' + fechaRecojoStr + '</span>' +
                                            '<span class="text-success fw-bold"><i class="fa-solid fa-box-check text-success me-1"></i> ' + fechaEntregaStr + '</span>' +
                                        '</div>' +
                                        '<div>' +
                                            '<span class="text-muted small fw-bold d-block mb-1 text-uppercase" style="font-size: 0.7rem; letter-spacing: 0.05em;">Cobro Pedido</span>' +
                                            '<span class="fw-bold text-dark fs-6">S/ ' + (parseFloat(h.total) || 0).toFixed(2) + '</span>' +
                                            '<small class="text-muted d-block" style="font-size: 0.75rem;">' + (h.metodo || 'Pagado') + '</small>' +
                                        '</div>' +
                                        '<div class="text-center">' +
                                            '<span class="historial-ganancia-tag">' +
                                                '<i class="fa-solid fa-coins"></i> +S/ 5.00' +
                                            '</span>' +
                                            '<small class="text-muted d-block mt-1" style="font-size: 0.72rem; font-weight: 600;">Ganancia Repartidor</small>' +
                                        '</div>';
                                    contenedorTarjetasHistorial.appendChild(card);
                                });
                            }
                        }

                        // =====================================================================
                        // CAMBIO DE PESTAÑAS (ACTIVOS VS HISTORIAL)
                        // =====================================================================
                        if (tabBtnActivos && tabBtnHistorial) {
                            tabBtnActivos.addEventListener("click", function () {
                                tabBtnActivos.classList.add("active");
                                tabBtnHistorial.classList.remove("active");
                                lista.classList.remove("d-none");
                                listaHistorial.classList.add("d-none");
                            });

                            tabBtnHistorial.addEventListener("click", function () {
                                tabBtnHistorial.classList.add("active");
                                tabBtnActivos.classList.remove("active");
                                lista.classList.add("d-none");
                                listaHistorial.classList.remove("d-none");
                                renderizarHistorial();
                            });
                        }

                        // =====================================================================
                        // CONTADORES DE ESTADO & CÁLCULO DE GANANCIAS
                        // =====================================================================
                        function actualizarMetricas() {
                            var porRecoger = 0, enCamino = 0, pagoPendiente = 0, activosCount = 0;
                            var pedidosCards = lista.querySelectorAll("[data-reparto]");

                            pedidosCards.forEach(function (p) {
                                var fase = p.dataset.fase;
                                var pago = p.dataset.pago;
                                if (fase === "listo") porRecoger++;
                                if (fase === "recogido" || fase === "camino") enCamino++;
                                if (fase !== "entregado") {
                                    activosCount++;
                                    if (pago === "Pendiente") pagoPendiente++;
                                }
                            });

                            var historial = obtenerHistorialGuardado();
                            var totalEntregados = historial.length;
                            var montoGanancias = totalEntregados * TARIFA_POR_ENTREGA;

                            document.getElementById("porRecoger").textContent = porRecoger;
                            document.getElementById("enCamino").textContent = enCamino;
                            document.getElementById("pagoPendiente").textContent = pagoPendiente;
                            document.getElementById("entregados").textContent = totalEntregados;

                            if (badgeCountActivos) badgeCountActivos.textContent = activosCount;
                            if (badgeCountHistorial) badgeCountHistorial.textContent = totalEntregados;
                            if (typeof window.montoComprometidoRepartidor === "undefined") {
                                window.montoComprometidoRepartidor = ${montoPagadoRepartidor != null ? montoPagadoRepartidor : 0.0};
                            }
                            var saldoReal = Math.max(0, montoGanancias - (window.montoComprometidoRepartidor || 0));
                            if (gananciaTotalEl) gananciaTotalEl.textContent = "S/ " + saldoReal.toFixed(2);
                            var saldoDispEl = document.getElementById("txtSaldoDisponibleRetiro");
                            if (saldoDispEl) saldoDispEl.textContent = "S/ " + saldoReal.toFixed(2);
                            if (lblResumenGanancia) lblResumenGanancia.textContent = "S/ " + saldoReal.toFixed(2) + " disponibles (" + totalEntregados + " entregas)";

                            // Si no hay pedidos activos visibles, mostrar aviso vacío
                            var vacioActivos = lista.querySelector(".op-empty");
                            if (activosCount === 0) {
                                if (!vacioActivos) {
                                    var divEmpty = document.createElement("div");
                                    divEmpty.className = "op-card op-empty";
                                    divEmpty.style = "padding: 40px; text-align: center; border-radius: 20px; background: #ffffff; border: 1.5px solid #edf2f7;";
                                    divEmpty.innerHTML =
                                        '<i class="fa-solid fa-motorcycle" style="font-size: 48px; color: #cbd5e1; margin-bottom: 14px;"></i>' +
                                        '<h4 style="font-weight: 800; color: #1e293b; margin-bottom: 6px;">No tienes pedidos activos pendientes</h4>' +
                                        '<p class="text-muted mb-0">¡Excelente trabajo! Cuando cocina tenga un nuevo pedido listo aparecerá aquí en tiempo real.</p>';
                                    lista.appendChild(divEmpty);
                                }
                            } else if (vacioActivos) {
                                vacioActivos.remove();
                            }
                        }

                        // Inicializar historial a partir de entregados en BD si el localStorage está vacío
                        (function migrarEntregadosIniciales() {
                            var historial = obtenerHistorialGuardado();
                            if (historial.length === 0) {
                                var entregadosEnDOM = lista.querySelectorAll("[data-reparto][data-fase='entregado']");
                                entregadosEnDOM.forEach(function (card) {
                                    var item = {
                                        id: card.dataset.id,
                                        numero: card.dataset.numero,
                                        cliente: card.dataset.cliente,
                                        telefono: card.dataset.telefono,
                                        ubicacion: card.dataset.ubicacion,
                                        productos: card.dataset.productos,
                                        total: card.dataset.total,
                                        metodo: card.dataset.metodo,
                                        horaRecojo: card.dataset.horaListo || "08:30 AM",
                                        horaEntrega: card.dataset.horaEntrega || "08:45 AM",
                                        fechaDia: new Date().toLocaleDateString('es-PE', { day: '2-digit', month: '2-digit', year: 'numeric' })
                                    };
                                    historial.push(item);
                                });
                                if (historial.length > 0) {
                                    try {
                                        localStorage.setItem(STORAGE_KEY_HISTORIAL, JSON.stringify(historial));
                                    } catch(e){}
                                }
                            }

                            // Los entregados se eliminan de la lista activa y viven exclusivamente en el historial
                            lista.querySelectorAll("[data-reparto][data-fase='entregado']").forEach(function (el) {
                                el.remove();
                            });

                            renderizarHistorial();
                            actualizarMetricas();
                        })();

                        // =====================================================================
                        // MAPA LEAFLET & TRAZAR RUTA EN GOOGLE MAPS
                        // =====================================================================
                        var mapInstance = null;
                        var markerDestino = null;
                        var markerTienda = null;
                        var rutaSombraPolyline = null;
                        var rutaPolyline = null;
                        var modalEl = document.getElementById("modalDetalleReparto");
                        var modalBS = new bootstrap.Modal(modalEl);

                        var modalEntregaEl = document.getElementById("modalConfirmarEntrega");
                        var modalEntregaBS = new bootstrap.Modal(modalEntregaEl);

                        var cardEnConfirmacion = null;

                        // Coordenadas oficiales FASTORDER Local Central (WQMV+7RQ Huancayo): -12.066871, -75.205495
                        var HUANCAYO_COCINA = [-12.066871, -75.205495];

                        var capaSateliteRepartidor = null;
                        var capaRoadmapRepartidor = null;
                        var tipoCapaMapaActual = localStorage.getItem("fastorder_repartidor_map_type") || "satellite";

                        function cambiarCapaMapaReparto(tipo) {
                            if (!mapInstance) return;
                            var btnRoad = document.getElementById("btnRepartoMapRoad");
                            var btnSat = document.getElementById("btnRepartoMapSat");

                            if (tipo === 'satellite') {
                                if (capaRoadmapRepartidor && mapInstance.hasLayer(capaRoadmapRepartidor)) {
                                    mapInstance.removeLayer(capaRoadmapRepartidor);
                                }
                                if (capaSateliteRepartidor && !mapInstance.hasLayer(capaSateliteRepartidor)) {
                                    capaSateliteRepartidor.addTo(mapInstance);
                                }
                                tipoCapaMapaActual = 'satellite';
                                localStorage.setItem("fastorder_repartidor_map_type", "satellite");
                                if (btnSat) { btnSat.style.background = '#0234B1'; btnSat.style.color = '#ffffff'; btnSat.style.fontWeight = '800'; }
                                if (btnRoad) { btnRoad.style.background = '#ffffff'; btnRoad.style.color = '#565656'; btnRoad.style.fontWeight = '600'; }
                            } else {
                                if (capaSateliteRepartidor && mapInstance.hasLayer(capaSateliteRepartidor)) {
                                    mapInstance.removeLayer(capaSateliteRepartidor);
                                }
                                if (capaRoadmapRepartidor && !mapInstance.hasLayer(capaRoadmapRepartidor)) {
                                    capaRoadmapRepartidor.addTo(mapInstance);
                                }
                                tipoCapaMapaActual = 'roadmap';
                                localStorage.setItem("fastorder_repartidor_map_type", "roadmap");
                                if (btnRoad) { btnRoad.style.background = '#0234B1'; btnRoad.style.color = '#ffffff'; btnRoad.style.fontWeight = '800'; }
                                if (btnSat) { btnSat.style.background = '#ffffff'; btnSat.style.color = '#565656'; btnSat.style.fontWeight = '600'; }
                            }
                        }
                        window.cambiarCapaMapaReparto = cambiarCapaMapaReparto;

                        function initMapa(lat, lng, label) {
                            if (!mapInstance) {
                                mapInstance = L.map('mapaReparto', {
                                    zoomControl: true,
                                    attributionControl: false
                                }).setView([lat, lng], 15);

                                // Capa Satélite Google Maps (Imágenes satelitales nítidas + nombres de calles y avenidas)
                                capaSateliteRepartidor = L.tileLayer('https://mt{s}.google.com/vt/lyrs=y&x={x}&y={y}&z={z}', {
                                    maxZoom: 21,
                                    subdomains: ['0', '1', '2', '3']
                                });

                                // Capa Vectorial Google Maps estándar
                                capaRoadmapRepartidor = L.tileLayer('https://mt{s}.google.com/vt/lyrs=m&x={x}&y={y}&z={z}', {
                                    maxZoom: 21,
                                    subdomains: ['0', '1', '2', '3']
                                });

                                if (tipoCapaMapaActual === 'satellite') {
                                    capaSateliteRepartidor.addTo(mapInstance);
                                } else {
                                    capaRoadmapRepartidor.addTo(mapInstance);
                                }
                            } else {
                                mapInstance.setView([lat, lng], 15);
                            }

                            cambiarCapaMapaReparto(tipoCapaMapaActual);

                            // Marcador Local FASTORDER Huancayo (Estilo Pin Moderno en Azul Corporativo .color1)
                            if (markerTienda) mapInstance.removeLayer(markerTienda);
                            var iconTienda = L.divIcon({
                                className: 'map-custom-marker',
                                html: '<div style="background:#0234B1; width:40px; height:40px; border-radius:50%; display:flex; align-items:center; justify-content:center; color:#FFFFFF; border:3px solid #FFFFFF; box-shadow:0 6px 18px rgba(2,52,177,0.45); font-size:16px;"><i class=\"fa-solid fa-store\"></i></div>',
                                iconSize: [40, 40],
                                iconAnchor: [20, 20]
                            });
                            markerTienda = L.marker(HUANCAYO_COCINA, { icon: iconTienda }).addTo(mapInstance)
                                .bindPopup("<div style='font-family:sans-serif; padding:4px;'><b>🏪 Local Central FASTORDER</b><br><small style='color:#64748b;'>WQMV+7RQ Huancayo · Punto de salida</small></div>").openPopup();

                            // Marcador Cliente Destino (Estilo Pin Rojo .color5)
                            if (markerDestino) mapInstance.removeLayer(markerDestino);
                            var iconDestino = L.divIcon({
                                className: 'map-custom-marker',
                                html: '<div style="background:#FF1200; width:42px; height:42px; border-radius:50%; display:flex; align-items:center; justify-content:center; color:#FFFFFF; border:3px solid #FFFFFF; box-shadow:0 8px 20px rgba(255,18,0,0.45); font-size:18px;"><i class=\"fa-solid fa-location-dot\"></i></div>',
                                iconSize: [42, 42],
                                iconAnchor: [21, 21]
                            });
                            markerDestino = L.marker([lat, lng], { icon: iconDestino }).addTo(mapInstance)
                                .bindPopup("<div style='font-family:sans-serif; padding:4px;'><b>📍 " + label + "</b><br><small style='color:#64748b;'>Destino de entrega del cliente</small></div>");

                            // Limpiar polyline anterior si existe
                            if (rutaSombraPolyline) {
                                mapInstance.removeLayer(rutaSombraPolyline);
                                rutaSombraPolyline = null;
                            }
                            if (rutaPolyline) {
                                mapInstance.removeLayer(rutaPolyline);
                                rutaPolyline = null;
                            }

                            // Trazado de ruta real calle por calle en Azul Eléctrico (.color3 #0041FF / .color4 #0000FF)
                            var urlRouting = "https://router.project-osrm.org/route/v1/driving/" + 
                                             HUANCAYO_COCINA[1] + "," + HUANCAYO_COCINA[0] + ";" + 
                                             lng + "," + lat + "?overview=full&geometries=geojson";

                            fetch(urlRouting)
                            .then(function(res) { return res.json(); })
                            .then(function(data) {
                                if (data && data.routes && data.routes.length > 0) {
                                    var coordsGeo = data.routes[0].geometry.coordinates; // [lng, lat]
                                    var latlngsRuta = coordsGeo.map(function(c) { return [c[1], c[0]]; });
                                    
                                    // Capa 1: Sombra envolvente suave en .color4 #0000FF
                                    rutaSombraPolyline = L.polyline(latlngsRuta, {
                                        color: '#0041FF',
                                        weight: 12,
                                        opacity: 0.22,
                                        lineJoin: 'round',
                                        lineCap: 'round'
                                    }).addTo(mapInstance);

                                    // Capa 2: Trazado principal nítido en .color4 #0000FF
                                    rutaPolyline = L.polyline(latlngsRuta, {
                                        color: '#0000FF',
                                        weight: 6,
                                        opacity: 0.95,
                                        lineJoin: 'round',
                                        lineCap: 'round'
                                    }).addTo(mapInstance);
                                    
                                    mapInstance.fitBounds(rutaPolyline.getBounds(), { padding: [60, 60] });

                                    var distanciaKm = (data.routes[0].distance / 1000).toFixed(1);
                                    var duracionMin = Math.round(data.routes[0].duration / 60);
                                    var badgeRuta = document.querySelector("#modalDetalleReparto .badge.bg-success");
                                    if (badgeRuta) {
                                        badgeRuta.innerHTML = '<i class="fa-solid fa-route"></i> ' + distanciaKm + ' km (~' + duracionMin + ' min de trayecto)';
                                    }
                                } else {
                                    trazarRutaFallback(lat, lng);
                                }
                            })
                            .catch(function(err) {
                                console.warn("Motor de rutas alternativo:", err);
                                trazarRutaFallback(lat, lng);
                            });

                            setTimeout(function () {
                                mapInstance.invalidateSize();
                            }, 350);
                        }

                        function trazarRutaFallback(lat, lng) {
                            var latlngs = [HUANCAYO_COCINA, [lat, lng]];
                            rutaPolyline = L.polyline(latlngs, { color: '#0052ff', weight: 6, opacity: 0.9, dashArray: '10, 10' }).addTo(mapInstance);
                            mapInstance.fitBounds(latlngs, { padding: [60, 60] });
                        }

                        var pedidoActualSeleccionado = null;

                        // Abrir Modal de Confirmación de Entrega
                        function abrirModalConfirmarEntrega(pedidoCard) {
                            cardEnConfirmacion = pedidoCard;
                            var num = pedidoCard.dataset.numero || "#000";
                            var total = parseFloat(pedidoCard.dataset.total) || 0.00;
                            var pago = pedidoCard.dataset.pago || "Pagado";
                            var metodo = pedidoCard.dataset.metodo || "Tarjeta / Yape";

                            document.getElementById("lblEntregaNumero").textContent = num;
                            document.getElementById("lblEntregaTotal").textContent = "S/ " + total.toFixed(2);
                            var infoMetodo = document.getElementById("lblEntregaMetodoInfo");
                            if (pago === "Pagado") {
                                infoMetodo.textContent = "Pagado previamente con Stripe / Yape (Verificado)";
                                infoMetodo.className = "small text-success fw-bold mt-1";
                            } else {
                                infoMetodo.textContent = "Cobro contra entrega: " + metodo;
                                infoMetodo.className = "small text-muted mt-1";
                            }
                            modalEntregaBS.show();
                        }

                        var btnEjecutarEntrega = document.getElementById("btnEjecutarConfirmacionEntrega");
                        if (btnEjecutarEntrega) {
                            btnEjecutarEntrega.addEventListener("click", function () {
                                if (!cardEnConfirmacion) return;
                                ejecutarAvance(cardEnConfirmacion, "entregado", "Pagado");
                                modalEntregaBS.hide();
                            });
                        }

                            // Abrir Modal con Detalles y Mapa
                            function abrirModalDetalle(pedidoCard) {
                                pedidoActualSeleccionado = pedidoCard;
                                var num = pedidoCard.dataset.numero || "#000";
                                var cliente = pedidoCard.dataset.cliente || "Cliente";
                                var telefono = pedidoCard.dataset.telefono || "";
                                var ubicacion = pedidoCard.dataset.ubicacion || "Dirección de entrega";
                                var lat = parseFloat(pedidoCard.dataset.lat) || -12.048374;
                                var lng = parseFloat(pedidoCard.dataset.lng) || -77.045793;
                                var productos = pedidoCard.dataset.productos || "Plato seleccionado";
                                var nota = pedidoCard.dataset.nota || "Sin notas adicionales";
                                var total = pedidoCard.dataset.total || "0.00";
                                var metodo = pedidoCard.dataset.metodo || "Yape";
                                var pago = pedidoCard.dataset.pago || "Pagado";
                                var fase = pedidoCard.dataset.fase || "listo";

                                document.getElementById("modalDetalleNumero").textContent = num;
                                document.getElementById("modalDetalleCliente").textContent = cliente;
                                document.getElementById("modalDetalleUbicacion").textContent = ubicacion;
                                document.getElementById("modalDetalleProductos").textContent = productos;
                                document.getElementById("modalDetalleNota").textContent = nota ? ("Nota: " + nota) : "Sin especificaciones especiales";
                                
                                var telTextoEl = document.getElementById("modalDetalleTelefonoTexto");
                                if (telTextoEl) {
                                    telTextoEl.textContent = telefono ? telefono : "No especificado";
                                }

                                // Botones de contacto WhatsApp y Teléfono
                                var btnWsp = document.getElementById("btnWhatsappCliente");
                                var btnTel = document.getElementById("btnLlamarCliente");
                                if (telefono && telefono.trim().length >= 7) {
                                    var nombreRep = "${sessionScope.usuario != null ? sessionScope.usuario.nombres : 'tu repartidor'}";
                                    btnWsp.href = "https://wa.me/51" + telefono.replace(/\D/g, '') + "?text=" + encodeURIComponent("¡Hola " + cliente + "! Soy " + nombreRep + ", tu repartidor oficial de Fastorder Pe. Ya tengo tu pedido " + num + " listo.");
                                    btnWsp.classList.remove("disabled");
                                    btnTel.href = "tel:" + telefono.replace(/\D/g, '');
                                    btnTel.classList.remove("disabled");
                                } else {
                                    btnWsp.classList.add("disabled");
                                    btnTel.classList.add("disabled");
                                }

                                // Botón de acción en modal
                                var btnAccion = document.getElementById("btnAccionModal");
                                if (fase === "listo") {
                                    btnAccion.className = "btn btn-primary px-4 fw-bold";
                                    btnAccion.innerHTML = '<i class="fa-solid fa-box-open me-1"></i> Confirmar Recojo';
                                    btnAccion.style.background = "#0284c7";
                                    btnAccion.disabled = false;
                                    btnAccion.onclick = function () {
                                        modalBS.hide();
                                        ejecutarAvance(pedidoCard, "recogido");
                                    };
                                } else if (fase === "recogido") {
                                    btnAccion.className = "btn btn-primary px-4 fw-bold";
                                    btnAccion.innerHTML = '<i class="fa-solid fa-motorcycle me-1"></i> Iniciar Ruta (En camino)';
                                    btnAccion.style.background = "#0052ff";
                                    btnAccion.disabled = false;
                                    btnAccion.onclick = function () {
                                        modalBS.hide();
                                        ejecutarAvance(pedidoCard, "camino");
                                    };
                                } else if (fase === "camino") {
                                    btnAccion.className = "btn btn-success px-4 fw-bold";
                                    btnAccion.innerHTML = '<i class="fa-solid fa-check me-1"></i> Marcar Entregado';
                                    btnAccion.style.background = "#0ab39c";
                                    btnAccion.disabled = false;
                                    btnAccion.onclick = function () {
                                        modalBS.hide();
                                        setTimeout(function () {
                                            abrirModalConfirmarEntrega(pedidoCard);
                                        }, 300);
                                    };
                                } else {
                                    btnAccion.className = "btn btn-secondary px-4 fw-bold";
                                    btnAccion.textContent = "Entrega Completada";
                                    btnAccion.style.background = "#94a3b8";
                                    btnAccion.disabled = true;
                                }

                                modalBS.show();
                                setTimeout(function () {
                                    initMapa(lat, lng, cliente);
                                }, 350);

                                // Configurar botón Google Maps para abrir la navegación directa al destino
                                var btnGmaps = document.getElementById("btnTrazarRutaGoogleMaps");
                                if (btnGmaps) {
                                    btnGmaps.onclick = function() {
                                        var urlGmaps = "https://www.google.com/maps/dir/?api=1&origin=" + HUANCAYO_COCINA[0] + "," + HUANCAYO_COCINA[1] + "&destination=" + lat + "," + lng + "&travelmode=driving";
                                        window.open(urlGmaps, "_blank");
                                    };
                                }
                            }

                            // =====================================================================
                            // AVANCE DE ESTADO CON PERSISTENCIA EN BD
                            // =====================================================================
                            function ejecutarAvance(pedidoCard, nuevoEstado, nuevoEstadoPago) {
                                var pedidoId = pedidoCard.dataset.id;
                                var num = pedidoCard.dataset.numero;

                                var bodyParams = "accion=cambiarEstado&id=" + encodeURIComponent(pedidoId) + "&nuevoEstado=" + encodeURIComponent(nuevoEstado) + "&_csrf=" + encodeURIComponent(csrfToken);
                                if (nuevoEstadoPago) {
                                    bodyParams += "&nuevoEstadoPago=" + encodeURIComponent(nuevoEstadoPago);
                                }

                                fetch(ctx + "/repartidor", {
                                    method: "POST",
                                    headers: {
                                        "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8",
                                        "X-CSRF-TOKEN": csrfToken
                                    },
                                    body: bodyParams
                                })
                                    .then(function (res) { return res.json(); })
                                    .then(function (data) {
                                        if (data.ok) {
                                            if (nuevoEstadoPago) {
                                                pedidoCard.dataset.pago = nuevoEstadoPago;
                                                var pagoBox = pedidoCard.querySelector("[class*='badge-']");
                                                if (pagoBox) {
                                                    pagoBox.className = "badge-yape-pagado";
                                                    pagoBox.innerHTML = '<i class="fa-solid fa-circle-check"></i> Pagado';
                                                }
                                            }

                                            if (nuevoEstado === "recogido") {
                                                pedidoCard.dataset.fase = "recogido";
                                                var ahoraRecojo = new Date();
                                                pedidoCard.dataset.horaRecojo = ahoraRecojo.toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit', hour12: true });
                                                var pill = pedidoCard.querySelector(".badge-estado-pill");
                                                if (pill) {
                                                    pill.className = "badge-estado-pill badge-recogido";
                                                    pill.innerHTML = '<i class="fa-solid fa-box-check"></i> Recogido';
                                                }
                                                var btn = pedidoCard.querySelector(".avanzar-reparto");
                                                if (btn) {
                                                    btn.dataset.accion = "camino";
                                                    btn.style.background = "#0052ff";
                                                    btn.innerHTML = '<i class="fa-solid fa-motorcycle"></i> Iniciar Ruta';
                                                }
                                                mostrarAlerta("📦 ¡Pedido " + num + " recogido del local FASTORDER! Listo para iniciar ruta.");
                                            } else if (nuevoEstado === "camino") {
                                                pedidoCard.dataset.fase = "camino";
                                                var pill = pedidoCard.querySelector(".badge-estado-pill");
                                                if (pill) {
                                                    pill.className = "badge-estado-pill badge-camino";
                                                    pill.innerHTML = '<i class="fa-solid fa-motorcycle"></i> En camino';
                                                }
                                                var btn = pedidoCard.querySelector(".avanzar-reparto");
                                                if (btn) {
                                                    btn.dataset.accion = "entregado";
                                                    btn.style.background = "#0ab39c";
                                                    btn.innerHTML = '<i class="fa-solid fa-check"></i> Entregar';
                                                }
                                                mostrarAlerta("🛵 ¡Repartidor en camino con el pedido " + num + " hacia el destino!");
                                                iniciarEmisionGpsRepartidor(pedidoId, pedidoCard.dataset.lat, pedidoCard.dataset.lng);
                                            } else if (nuevoEstado === "entregado") {
                                                pedidoCard.dataset.fase = "entregado";
                                                pedidoCard.dataset.pago = "Pagado";

                                                var ahora = new Date();
                                                var horaEntregaTexto = ahora.toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit', hour12: true });
                                                var fechaDiaTexto = ahora.toLocaleDateString('es-PE', { day: '2-digit', month: '2-digit', year: 'numeric' });
                                                var horaRecojoTexto = pedidoCard.dataset.horaRecojo || pedidoCard.dataset.horaListo || "Recogido en Cocina";

                                                // Guardar en el historial especial
                                                guardarEnHistorial({
                                                    id: pedidoId,
                                                    numero: num,
                                                    cliente: pedidoCard.dataset.cliente || "Cliente",
                                                    telefono: pedidoCard.dataset.telefono || "",
                                                    ubicacion: pedidoCard.dataset.ubicacion || "",
                                                    productos: pedidoCard.dataset.productos || "",
                                                    total: pedidoCard.dataset.total || "0.00",
                                                    metodo: pedidoCard.dataset.metodo || "Pagado",
                                                    horaRecojo: horaRecojoTexto,
                                                    horaEntrega: horaEntregaTexto,
                                                    fechaDia: fechaDiaTexto,
                                                    ganancia: 5.00
                                                });

                                                mostrarAlerta("🎉 ¡Pedido " + num + " entregado con éxito! +S/ 5.00 agregados a tus ganancias.");
                                                detenerEmisionGpsRepartidor();

                                                // Animación suave de eliminación de pedidos activos
                                                pedidoCard.style.transition = "all 0.4s ease";
                                                pedidoCard.style.opacity = "0";
                                                pedidoCard.style.transform = "translateX(50px)";
                                                setTimeout(function () {
                                                    pedidoCard.remove();
                                                    actualizarMetricas();
                                                }, 400);
                                                return;
                                            }
                                            actualizarMetricas();
                                        } else {
                                            alert("Error al actualizar estado en BD: " + (data.mensaje || "Error"));
                                        }
                                    })
                                    .catch(function (err) {
                                        console.error("Error al actualizar reparto:", err);
                                    });
                            }

                            // Event listener delegado
                            lista.addEventListener("click", function (evento) {
                                var btnDetalle = evento.target.closest(".btn-abrir-detalle");
                                if (btnDetalle) {
                                    var card = btnDetalle.closest("[data-reparto]");
                                    if (card) abrirModalDetalle(card);
                                    return;
                                }

                                var btnAvanzar = evento.target.closest(".avanzar-reparto");
                                if (btnAvanzar) {
                                    var card = btnAvanzar.closest("[data-reparto]");
                                    if (card) {
                                        var accion = btnAvanzar.dataset.accion;
                                        if (accion === "recogido") {
                                            ejecutarAvance(card, "recogido");
                                        } else if (accion === "camino") {
                                            ejecutarAvance(card, "camino");
                                        } else if (accion === "entregado") {
                                            abrirModalConfirmarEntrega(card);
                                        }
                                    }
                                }
                            });

                            // Sincronización automática periódica con Cocina (cada 10 seg)
                            setInterval(function () {
                                fetch(ctx + "/repartidor?formato=json")
                                    .then(function (res) { return res.json(); })
                                    .then(function (pedidos) {
                                        if (!Array.isArray(pedidos)) return;
                                        var idsExistentes = new Set();
                                        lista.querySelectorAll("[data-reparto]").forEach(function (f) {
                                            if (f.dataset.id) idsExistentes.add(parseInt(f.dataset.id, 10));
                                        });
                                        var nuevos = 0;
                                        pedidos.forEach(function (p) {
                                            var idsHistorial = new Set(obtenerHistorialGuardado().map(function(h) { return parseInt(h.id, 10); }));
                                            if (!idsExistentes.has(p.id) && !idsHistorial.has(p.id) && (p.estado === 'listo' || p.estado === 'camino')) {
                                                nuevos++;
                                                var emptyMsg = lista.querySelector(".op-empty");
                                                if (emptyMsg) emptyMsg.remove();

                                                var card = document.createElement("article");
                                                card.className = "op-card op-order";
                                                card.dataset.reparto = "";
                                                card.dataset.id = p.id;
                                                card.dataset.fase = p.estado;
                                                card.dataset.pago = p.estadoPago;
                                                card.dataset.numero = p.numero;
                                                card.dataset.cliente = p.cliente;
                                                card.dataset.telefono = p.telefono || "";
                                                card.dataset.ubicacion = p.ubicacion;
                                                card.dataset.lat = p.latitud || "-12.048374";
                                                card.dataset.lng = p.longitud || "-77.045793";
                                                card.dataset.productos = p.productosResumen;
                                                card.dataset.nota = p.nota || "";
                                                card.dataset.total = p.total;
                                                card.dataset.metodo = p.metodoPago;

                                                card.innerHTML =
                                                    '<div>' +
                                                    '<span class="op-pill op-pill-ready"><i class="fa-solid fa-box-archive"></i> Listo para llevar</span>' +
                                                    '<h3 style="margin-top:10px">' + p.numero + ' · ' + p.cliente + '</h3>' +
                                                    '<small class="op-muted">' + p.productosResumen + ' · ' + p.horaTexto + '</small>' +
                                                    '</div>' +
                                                    '<div class="op-step">' +
                                                    '<i class="fa-solid fa-location-dot" aria-hidden="true"></i> ' +
                                                    '<span>' + p.ubicacion + '</span>' +
                                                    '</div>' +
                                                    '<div>' +
                                                    '<span class="text-muted small fw-bold text-uppercase d-block mb-1"><i class="fa-solid fa-phone text-success me-1"></i> Teléfono:</span>' +
                                                    (p.telefono ? '<a href="tel:' + p.telefono + '" class="btn btn-sm btn-outline-success fw-bold px-3 py-1" style="border-radius: 8px; text-decoration: none;"><i class="fa-solid fa-phone me-1"></i> ' + p.telefono + '</a>' : '<span class="text-muted small">Sin teléfono</span>') +
                                                    '</div>' +
                                                    '<div>' +
                                                    '<button type="button" class="btn-detalle-mapa btn-abrir-detalle" data-id="' + p.id + '">' +
                                                    '<i class="fa-solid fa-map-location-dot"></i> Ver Ruta' +
                                                    '</button>' +
                                                    '</div>' +
                                                    '<div>' +
                                                    '<button type="button" class="op-btn avanzar-reparto" data-accion="camino">' +
                                                    '<i class="fa-solid fa-motorcycle"></i> Confirmar recojo' +
                                                    '</button>' +
                                                    '</div>';
                                                lista.prepend(card);
                                            }
                                        });
                                        if (nuevos > 0) {
                                            actualizarMetricas();
                                            mostrarAlerta("🔔 ¡" + nuevos + " pedido(s) listos salieron de cocina para reparto!");
                                        }
                                    })
                                    .catch(function (err) { });
                            }, 10000);

                            // =====================================================================
                            // EMISIÓN GPS EN TIEMPO REAL HACIA EL CLIENTE & BACKEND (LEAFLET + OSRM)
                            // =====================================================================
                            var repartidorConectado = ${repartidorConectado == true};
                            var repartidorSocket = null;
                            var watchGpsRepartidorId = null;
                            var simIntervalId = null;
                            var ultimoEnvioGpsTimestamp = 0;
                            var ultimaPosicionRutaOSRM = null;
                            var markerRepartidorReal = null;

                            // Cálculo de distancia entre dos coordenadas en metros (Haversine)
                            function calcularDistanciaMetros(lat1, lon1, lat2, lon2) {
                                var R = 6371000;
                                var dLat = (lat2 - lat1) * Math.PI / 180;
                                var dLon = (lon2 - lon1) * Math.PI / 180;
                                var a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                                        Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
                                        Math.sin(dLon / 2) * Math.sin(dLon / 2);
                                var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
                                return R * c;
                            }

                            // Actualizador del indicador visual de estado GPS
                            function actualizarIndicadorGpsRepartidor(esReal) {
                                var badgeHeader = document.getElementById("badgeRepartidorGpsStatus");
                                var txtHeader = document.getElementById("txtRepartidorGpsStatus");
                                var iconHeader = document.getElementById("iconGpsRepartidorStatus");
                                var badgeModal = document.getElementById("badgeModalGpsIndicator");

                                if (esReal) {
                                    if (badgeHeader) {
                                        badgeHeader.style.background = "#ecfdf5";
                                        badgeHeader.style.color = "#059669";
                                        badgeHeader.style.borderColor = "#a7f3d0";
                                    }
                                    if (txtHeader) txtHeader.textContent = "GPS Real Activo";
                                    if (iconHeader) iconHeader.className = "fa-solid fa-satellite-dish text-success fa-fade";
                                    if (badgeModal) {
                                        badgeModal.className = "badge bg-success-subtle text-success border border-success-subtle small px-2 py-1 shadow-sm";
                                        badgeModal.innerHTML = '<i class="fa-solid fa-satellite-dish fa-fade me-1"></i> GPS Real';
                                    }
                                } else {
                                    if (badgeHeader) {
                                        badgeHeader.style.background = "#f1f5f9";
                                        badgeHeader.style.color = "#475569";
                                        badgeHeader.style.borderColor = "#cbd5e1";
                                    }
                                    if (txtHeader) txtHeader.textContent = "Modo Simulación";
                                    if (iconHeader) iconHeader.className = "fa-solid fa-satellite-dish";
                                    if (badgeModal) {
                                        badgeModal.className = "badge bg-light text-secondary border small px-2 py-1 shadow-sm";
                                        badgeModal.innerHTML = '<i class="fa-solid fa-satellite-dish me-1"></i> Simulación';
                                    }
                                }
                            }

                            // Tema Claro / Oscuro
                            (function() {
                                var savedTheme = localStorage.getItem('fo_repartidor_theme') || 'light';
                                var btnTema = document.getElementById('btnToggleTemaRepartidor');
                                var iconTema = document.getElementById('iconTemaRepartidor');
                                function aplicarTema(t) {
                                    document.documentElement.setAttribute('data-theme', t);
                                    localStorage.setItem('fo_repartidor_theme', t);
                                    if (iconTema) iconTema.className = t === 'dark' ? 'fa-solid fa-sun text-warning' : 'fa-solid fa-moon';
                                }
                                aplicarTema(savedTheme);
                                if (btnTema) {
                                    btnTema.addEventListener('click', function() {
                                        var next = document.documentElement.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
                                        aplicarTema(next);
                                    });
                                }
                            })();

                            // Manejo de conexión activa del repartidor
                            var btnToggleConexion = document.getElementById("btnToggleConexionRepartidor");
                            var lblConexion = document.getElementById("lblConexionEstado");
                            var listaRepartidorEl = document.getElementById("listaRepartidor");
                            var bannerDesconectadoEl = document.getElementById("bannerRepartidorDesconectado");
                            if (btnToggleConexion) {
                                btnToggleConexion.addEventListener("click", function () {
                                    repartidorConectado = !repartidorConectado;
                                    var icon = btnToggleConexion.querySelector("i");
                                    if (repartidorConectado) {
                                        btnToggleConexion.style.background = "#ecfdf5";
                                        btnToggleConexion.style.color = "#059669";
                                        btnToggleConexion.style.borderColor = "#a7f3d0";
                                        if (lblConexion) lblConexion.textContent = "Conectado";
                                        if (icon) icon.className = "fa-solid fa-circle text-success";
                                        if (listaRepartidorEl) listaRepartidorEl.classList.remove("d-none");
                                        if (bannerDesconectadoEl) bannerDesconectadoEl.classList.add("d-none");
                                        mostrarAlerta("Estado: Conectado. Ya puedes recibir pedidos.");
                                        verificarYActivarGps();
                                    } else {
                                        btnToggleConexion.style.background = "#fef2f2";
                                        btnToggleConexion.style.color = "#dc2626";
                                        btnToggleConexion.style.borderColor = "#fecaca";
                                        if (lblConexion) lblConexion.textContent = "Desconectado";
                                        if (icon) icon.className = "fa-solid fa-circle text-danger";
                                        if (listaRepartidorEl) listaRepartidorEl.classList.add("d-none");
                                        if (bannerDesconectadoEl) bannerDesconectadoEl.classList.remove("d-none");
                                        mostrarAlerta("Estado: Desconectado. No recibirás nuevos pedidos.");
                                        detenerEmisionGpsRepartidor();
                                        actualizarIndicadorGpsRepartidor(false);
                                    }
                                    var tokenCsrf = "${sessionScope.csrf}";
                                    fetch("${pageContext.request.contextPath}/repartidor", {
                                        method: "POST",
                                        headers: {
                                            "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8",
                                            "X-CSRF-TOKEN": tokenCsrf
                                        },
                                        body: "accion=toggleConexion&conectado=" + repartidorConectado + "&_csrf=" + encodeURIComponent(tokenCsrf)
                                    }).catch(function() {});
                                });
                            }

                            // Recalcular ruta OSRM y actualizar polilínea y ETA
                            function recalcularRutaOSRMRepartidor(origenLat, origenLng, destLat, destLng) {
                                if (!mapInstance) return;
                                var urlRouting = "https://router.project-osrm.org/route/v1/driving/" +
                                                 origenLng + "," + origenLat + ";" +
                                                 destLng + "," + destLat + "?overview=full&geometries=geojson";

                                fetch(urlRouting)
                                    .then(function (res) { return res.json(); })
                                    .then(function (data) {
                                        if (data && data.routes && data.routes.length > 0) {
                                            var coordsGeo = data.routes[0].geometry.coordinates;
                                            var latlngsRuta = coordsGeo.map(function (c) { return [c[1], c[0]]; });

                                            if (rutaSombraPolyline) mapInstance.removeLayer(rutaSombraPolyline);
                                            if (rutaPolyline) mapInstance.removeLayer(rutaPolyline);

                                            rutaSombraPolyline = L.polyline(latlngsRuta, {
                                                color: '#0041FF',
                                                weight: 12,
                                                opacity: 0.22,
                                                lineJoin: 'round',
                                                lineCap: 'round'
                                            }).addTo(mapInstance);

                                            rutaPolyline = L.polyline(latlngsRuta, {
                                                color: '#0000FF',
                                                weight: 6,
                                                opacity: 0.95,
                                                lineJoin: 'round',
                                                lineCap: 'round'
                                            }).addTo(mapInstance);

                                            var distanciaKm = (data.routes[0].distance / 1000).toFixed(1);
                                            var duracionMin = Math.round(data.routes[0].duration / 60);
                                            var badgeRuta = document.querySelector("#modalDetalleReparto .badge.bg-success");
                                            if (badgeRuta) {
                                                badgeRuta.innerHTML = '<i class="fa-solid fa-route"></i> ' + distanciaKm + ' km (~' + duracionMin + ' min de trayecto)';
                                            }
                                        }
                                    })
                                    .catch(function (err) {
                                        console.warn("Fallo temporal OSRM repartidor:", err);
                                    });
                            }

                            // Envío con throttle de 4 segundos hacia el Servlet Java
                            function enviarCoordenadasBackend(pedidoId, lat, lng) {
                                var ahora = Date.now();
                                if (ahora - ultimoEnvioGpsTimestamp < 4000) return;
                                ultimoEnvioGpsTimestamp = ahora;

                                fetch(ctx + "/api/repartidor/ubicacion", {
                                    method: "POST",
                                    headers: {
                                        "Content-Type": "application/json; charset=UTF-8"
                                    },
                                    body: JSON.stringify({
                                        id_pedido: parseInt(pedidoId, 10),
                                        lat: lat,
                                        lng: lng
                                    })
                                }).catch(function (e) {
                                    console.warn("Error enviando coordenadas a /api/repartidor/ubicacion:", e);
                                });
                            }

                            function iniciarEmisionGpsRepartidor(pedidoId, destinoLat, destinoLng) {
                                detenerEmisionGpsRepartidor();
                                if (!repartidorConectado) return;

                                var latDestino = destinoLat ? parseFloat(destinoLat) : -11.997688;
                                var lngDestino = destinoLng ? parseFloat(destinoLng) : -75.251938;

                                var wsProtocol = window.location.protocol === "https:" ? "wss://" : "ws://";
                                var wsUrl = wsProtocol + window.location.host + ctx + "/tracking/pedido" + pedidoId;

                                try {
                                    repartidorSocket = new WebSocket(wsUrl);
                                    repartidorSocket.onopen = function () {
                                        mostrarAlerta("📡 Telemetría GPS conectada para el pedido #" + pedidoId);
                                    };
                                } catch (e) {
                                    console.warn("WebSocket opcional no disponible:", e);
                                }

                                var usandoGpsReal = false;

                                if ("geolocation" in navigator) {
                                    watchGpsRepartidorId = navigator.geolocation.watchPosition(
                                        function (pos) {
                                            usandoGpsReal = true;
                                            actualizarIndicadorGpsRepartidor(true);

                                            if (simIntervalId) {
                                                clearInterval(simIntervalId);
                                                simIntervalId = null;
                                            }

                                            var curLat = pos.coords.latitude;
                                            var curLng = pos.coords.longitude;

                                            // 1. Enviar al backend Java con throttle de cada 4s
                                            enviarCoordenadasBackend(pedidoId, curLat, curLng);

                                            // 2. Retransmitir por WebSocket
                                            if (repartidorSocket && repartidorSocket.readyState === WebSocket.OPEN) {
                                                repartidorSocket.send(JSON.stringify({
                                                    type: "gps",
                                                    lat: curLat,
                                                    lng: curLng,
                                                    precision: pos.coords.accuracy,
                                                    timestamp: Date.now()
                                                }));
                                            }

                                            // 3. Actualizar marcador del repartidor en el mapa de reparto
                                            if (mapInstance) {
                                                if (!markerRepartidorReal) {
                                                    var iconRep = L.divIcon({
                                                        className: 'map-custom-marker',
                                                        html: '<div style="background:#0041FF; width:38px; height:38px; border-radius:50%; display:flex; align-items:center; justify-content:center; color:#FFFFFF; border:3px solid #FFFFFF; box-shadow:0 6px 18px rgba(0,65,255,0.5); font-size:16px;"><i class=\"fa-solid fa-motorcycle\"></i></div>',
                                                        iconSize: [38, 38],
                                                        iconAnchor: [19, 19]
                                                    });
                                                    markerRepartidorReal = L.marker([curLat, curLng], { icon: iconRep, zIndexOffset: 1000 }).addTo(mapInstance)
                                                        .bindPopup("<b>🛵 Tu Ubicación GPS Real</b><br><small>Transmitiendo en tiempo real</small>");
                                                } else {
                                                    markerRepartidorReal.setLatLng([curLat, curLng]);
                                                }

                                                // 4. Recalcular ruta con OSRM si se movió > 30 metros
                                                var debeRecalcular = false;
                                                if (!ultimaPosicionRutaOSRM) {
                                                    debeRecalcular = true;
                                                } else {
                                                    var distMetros = calcularDistanciaMetros(ultimaPosicionRutaOSRM[0], ultimaPosicionRutaOSRM[1], curLat, curLng);
                                                    if (distMetros >= 30) {
                                                        debeRecalcular = true;
                                                    }
                                                }

                                                if (debeRecalcular) {
                                                    ultimaPosicionRutaOSRM = [curLat, curLng];
                                                    recalcularRutaOSRMRepartidor(curLat, curLng, latDestino, lngDestino);
                                                }
                                            }
                                        },
                                        function (err) {
                                            console.warn("GPS dispositivo no disponible o denegado, activando Modo Simulación:", err.message);
                                            actualizarIndicadorGpsRepartidor(false);
                                            activarSimulacionRespaldo(pedidoId, latDestino, lngDestino);
                                        },
                                        { enableHighAccuracy: true, timeout: 10000, maximumAge: 2000 }
                                    );
                                } else {
                                    actualizarIndicadorGpsRepartidor(false);
                                    activarSimulacionRespaldo(pedidoId, latDestino, lngDestino);
                                }
                            }

                            // Modo Simulación Asistida como respaldo automático
                            function activarSimulacionRespaldo(pedidoId, latDestino, lngDestino) {
                                if (simIntervalId) return;
                                var paso = 0;
                                var totalPasos = 50;

                                simIntervalId = setInterval(function () {
                                    if (!repartidorConectado) return;
                                    paso++;
                                    var ratio = Math.min(1.0, paso / totalPasos);
                                    var latActual = HUANCAYO_COCINA[0] + (latDestino - HUANCAYO_COCINA[0]) * ratio;
                                    var lngActual = HUANCAYO_COCINA[1] + (lngDestino - HUANCAYO_COCINA[1]) * ratio;

                                    enviarCoordenadasBackend(pedidoId, latActual, lngActual);

                                    if (repartidorSocket && repartidorSocket.readyState === WebSocket.OPEN) {
                                        repartidorSocket.send(JSON.stringify({
                                            type: "gps",
                                            lat: latActual,
                                            lng: lngActual,
                                            simulado: true,
                                            timestamp: Date.now()
                                        }));
                                    }

                                    if (ratio >= 1.0) {
                                        clearInterval(simIntervalId);
                                        simIntervalId = null;
                                    }
                                }, 4000);
                            }

                            function detenerEmisionGpsRepartidor() {
                                if (watchGpsRepartidorId !== null) {
                                    navigator.geolocation.clearWatch(watchGpsRepartidorId);
                                    watchGpsRepartidorId = null;
                                }
                                if (simIntervalId !== null) {
                                    clearInterval(simIntervalId);
                                    simIntervalId = null;
                                }
                                if (repartidorSocket) {
                                    repartidorSocket.close();
                                    repartidorSocket = null;
                                }
                                if (markerRepartidorReal && mapInstance) {
                                    mapInstance.removeLayer(markerRepartidorReal);
                                    markerRepartidorReal = null;
                                }
                                ultimaPosicionRutaOSRM = null;
                            }

                            function verificarYActivarGps() {
                                if (!repartidorConectado) return;
                                var pedidoActivo = lista.querySelector("[data-fase='camino'], [data-fase='recogido']");
                                if (pedidoActivo && pedidoActivo.dataset.id) {
                                    iniciarEmisionGpsRepartidor(pedidoActivo.dataset.id, pedidoActivo.dataset.lat, pedidoActivo.dataset.lng);
                                }
                            }

                            // Si ya hay un pedido en camino al cargar la página, iniciar emisión GPS
                            verificarYActivarGps();

                        }) ();
                </script>

                <!-- Modal Ajustes Repartidor -->
                <div class="modal fade" id="modalAjustesRepartidor" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content" style="border-radius: 18px; border: 1px solid var(--fo-border); background: var(--color2); color: var(--fo-text-main);">
                            <div class="modal-header border-bottom" style="border-color: var(--fo-border) !important;">
                                <h5 class="modal-title fw-bold"><i class="fa-solid fa-gear me-2 text-primary"></i>Ajustes del Repartidor</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                            </div>
                            <div class="modal-body d-flex flex-column gap-3">
                                <div class="d-flex align-items-center justify-content-between p-2 rounded-3 border" style="border-color: var(--fo-border) !important;">
                                    <div>
                                        <div class="fw-bold small">Tema de la interfaz</div>
                                        <div class="text-muted" style="font-size: 12px;">Alterna entre modo claro y oscuro</div>
                                    </div>
                                    <button type="button" class="btn btn-sm btn-outline-primary rounded-pill px-3 fw-bold" onclick="document.getElementById('btnToggleTemaRepartidor').click();">
                                        Cambiar tema
                                    </button>
                                </div>
                                <div class="d-flex align-items-center justify-content-between p-2 rounded-3 border" style="border-color: var(--fo-border) !important;">
                                    <div>
                                        <div class="fw-bold small">Cuenta activa</div>
                                        <div class="text-muted" style="font-size: 12px;">${not empty sessionScope.usuario.email ? sessionScope.usuario.email : 'Repartidor Fastorder'}</div>
                                    </div>
                                    <span class="badge bg-primary-subtle text-primary rounded-pill px-2 py-1">Verificado</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Modal Solicitar Retiro (Yape) -->
                <div class="modal fade" id="modalSolicitarRetiro" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content" style="border-radius: 18px; border: 1px solid var(--fo-border); background: var(--color2); color: var(--fo-text-main);">
                            <div class="modal-header border-bottom" style="border-color: var(--fo-border) !important;">
                                <h5 class="modal-title fw-bold"><i class="fa-solid fa-wallet me-2 text-success"></i>Solicitar Retiro por Yape</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                            </div>
                            <div class="modal-body">
                                <div class="p-3 rounded-3 mb-3 text-center" style="background: rgba(16, 185, 129, 0.1); border: 1px solid rgba(16, 185, 129, 0.25);">
                                    <div class="small text-muted fw-bold">SALDO DISPONIBLE PARA RETIRO</div>
                                    <div class="fs-2 fw-bold text-success" id="txtSaldoDisponibleRetiro">S/ 0.00</div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-bold small">Tu número de Yape / Celular *</label>
                                    <input type="tel" class="form-control" id="inputTelefonoYapeRetiro" placeholder="Ej. 987654321" maxlength="12">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-bold small">Monto a retirar (S/) *</label>
                                    <input type="number" step="0.50" min="5" class="form-control" id="inputMontoRetiro" placeholder="Ej. 35.00">
                                </div>
                                <div id="msgResultadoRetiro" class="small fw-bold mb-2 d-none"></div>
                                <button type="button" id="btnEnviarSolicitudRetiro" class="btn btn-success w-100 fw-bold rounded-pill py-2" onclick="window.enviarSolicitudRetiro && window.enviarSolicitudRetiro();">
                                    <i class="fa-solid fa-paper-plane me-1"></i> Enviar Solicitud de Retiro
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Ventana Flotante de Confirmación de Retiro Yape -->
                <div class="modal fade" id="modalConfirmacionRetiroYape" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered modal-sm">
                        <div class="modal-content text-center p-4" style="border-radius: 22px; border: none; box-shadow: 0 20px 50px rgba(0,0,0,0.2); background: var(--color2); color: var(--fo-text-main);">
                            <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 64px; height: 64px; border-radius: 50%; background: #ecfdf5; color: #059669; font-size: 28px;">
                                <i class="fa-solid fa-circle-check"></i>
                            </div>
                            <h5 class="fw-bold mb-2">¡Solicitud Enviada!</h5>
                            <p class="text-muted small mb-3" id="txtConfirmacionRetiroDetalle">
                                Ya se envió tu solicitud. Luego se te enviará el dinero a tu número de Yape.
                            </p>
                            <button type="button" class="btn btn-success rounded-pill w-100 fw-bold" data-bs-dismiss="modal">Entendido</button>
                        </div>
                    </div>
                </div>

                <script>
                function prepararModalRetiro() {
                    var elGanancias = document.getElementById('gananciaTotal');
                    var totalTxt = elGanancias ? elGanancias.textContent.replace(/[^\d.]/g, '') : '0';
                    var disponible = Math.max(0, parseFloat(totalTxt) || 0);
                    document.getElementById('txtSaldoDisponibleRetiro').textContent = 'S/ ' + disponible.toFixed(2);
                    document.getElementById('inputMontoRetiro').value = disponible.toFixed(2);
                    document.getElementById('inputMontoRetiro').max = disponible.toFixed(2);
                    document.getElementById('msgResultadoRetiro').classList.add('d-none');
                }
                var modalRetiroEl = document.getElementById('modalSolicitarRetiro');
                if (modalRetiroEl) {
                    modalRetiroEl.addEventListener('show.bs.modal', prepararModalRetiro);
                }
                function enviarSolicitudRetiro() {
                    var tel = document.getElementById('inputTelefonoYapeRetiro').value.trim();
                    var montoVal = parseFloat(document.getElementById('inputMontoRetiro').value.trim()) || 0;
                    var elGanancias = document.getElementById('gananciaTotal');
                    var msgEl = document.getElementById('msgResultadoRetiro');

                    if (tel.length < 9) {
                        msgEl.classList.remove('d-none', 'text-success');
                        msgEl.classList.add('text-danger');
                        msgEl.textContent = 'Ingresa un número de Yape válido de 9 dígitos.';
                        return;
                    }
                    if (montoVal <= 0) {
                        msgEl.classList.remove('d-none', 'text-success');
                        msgEl.classList.add('text-danger');
                        msgEl.textContent = 'El monto debe ser mayor a S/ 0.00.';
                        return;
                    }

                    var token = '${sessionScope.csrf}';
                    fetch('${pageContext.request.contextPath}/repartidor', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8',
                            'X-CSRF-TOKEN': token
                        },
                        body: 'accion=solicitarRetiro&telefonoYape=' + encodeURIComponent(tel) + '&monto=' + encodeURIComponent(montoVal.toFixed(2)) + '&_csrf=' + encodeURIComponent(token)
                    })
                    .then(function(r) { return r.json(); })
                    .then(function(data) {
                        if (data.ok) {
                            window.montoComprometidoRepartidor = data.montoComprometido;
                            if (elGanancias) elGanancias.textContent = 'S/ ' + Number(data.nuevoDisponible).toFixed(2);
                            var modalRetiro = bootstrap.Modal.getInstance(document.getElementById('modalSolicitarRetiro'));
                            if (modalRetiro) modalRetiro.hide();
                            document.getElementById('txtConfirmacionRetiroDetalle').textContent = data.mensaje;
                            var modalConf = new bootstrap.Modal(document.getElementById('modalConfirmacionRetiroYape'));
                            modalConf.show();
                        } else {
                            msgEl.classList.remove('d-none', 'text-success');
                            msgEl.classList.add('text-danger');
                            msgEl.textContent = data.mensaje;
                        }
                    })
                    .catch(function() {
                        msgEl.classList.remove('d-none', 'text-success');
                        msgEl.classList.add('text-danger');
                        msgEl.textContent = 'Error de conexión al enviar solicitud.';
                    });
                }

                <!-- Modal Notificaciones de Pagos Yape (Persistentes hasta que el repartidor las borre) -->
                <div class="modal fade" id="modalNotificacionesPagos" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                        <div class="modal-content" style="border-radius: 18px; border: 1px solid var(--fo-border); background: var(--color2); color: var(--fo-text-main);">
                            <div class="modal-header border-bottom d-flex justify-content-between align-items-center" style="border-color: var(--fo-border) !important;">
                                <h5 class="modal-title fw-bold"><i class="fa-solid fa-bell text-primary me-2"></i>Pagos Recibidos</h5>
                                <div class="d-flex align-items-center gap-2">
                                    <button type="button" id="btnBorrarTodasNotif" class="btn btn-sm btn-outline-danger rounded-pill px-3 fw-bold d-none" onclick="borrarTodasNotificacionesPago();">
                                        <i class="fa-solid fa-trash me-1"></i> Borrar todo
                                    </button>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                                </div>
                            </div>
                            <div class="modal-body" id="listaNotificacionesPagoBody">
                                <div class="text-center text-muted py-4 small">No tienes notificaciones de pago nuevas.</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Polling en tiempo real para notificaciones de pago persistentes -->
                <script>
                function cargarNotificacionesPago() {
                    fetch('${pageContext.request.contextPath}/repartidor?formato=notificacionesPago')
                    .then(function(r) { return r.json(); })
                    .then(function(list) {
                        var badge = document.getElementById('badgeNotifPagos');
                        var body = document.getElementById('listaNotificacionesPagoBody');
                        var btnAll = document.getElementById('btnBorrarTodasNotif');
                        if (!list || list.length === 0) {
                            if (badge) badge.classList.add('d-none');
                            if (btnAll) btnAll.classList.add('d-none');
                            if (body) body.innerHTML = '<div class="text-center text-muted py-4 small">No tienes notificaciones de pago nuevas.</div>';
                            return;
                        }
                        if (badge) {
                            badge.textContent = list.length;
                            badge.classList.remove('d-none');
                        }
                        if (btnAll) btnAll.classList.remove('d-none');
                        if (body) {
                            body.innerHTML = list.map(function(p) {
                                var opTxt = p.codigoOperacion ? ' · Op: ' + p.codigoOperacion : '';
                                return '<div class="d-flex align-items-center justify-content-between p-3 mb-2 rounded-3 border" style="border-color: var(--fo-border) !important; background: rgba(16,185,129,0.06);">'
                                    + '<div class="pe-2">'
                                    + '<div class="fw-bold text-success small"><i class="fa-solid fa-circle-check me-1"></i>Pago Yape de S/ ' + Number(p.monto).toFixed(2) + '</div>'
                                    + '<div class="text-muted" style="font-size: 12px;">Cel: ' + p.telefonoYape + opTxt + '</div>'
                                    + '<div class="text-muted" style="font-size: 11px;"><i class="fa-regular fa-clock me-1"></i>' + p.fechaPago + '</div>'
                                    + '</div>'
                                    + '<button type="button" class="btn btn-sm btn-outline-secondary rounded-pill px-3 fw-bold flex-shrink-0" onclick="marcarNotifVista(' + p.id + ');">Borrar</button>'
                                    + '</div>';
                            }).join('');
                        }
                    })
                    .catch(function() {});
                }
                function marcarNotifVista(id) {
                    var token = '${sessionScope.csrf}';
                    fetch('${pageContext.request.contextPath}/repartidor', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8', 'X-CSRF-TOKEN': token },
                        body: 'accion=marcarNotificacionVista&id=' + id + '&_csrf=' + encodeURIComponent(token)
                    }).then(function() { cargarNotificacionesPago(); });
                }
                function borrarTodasNotificacionesPago() {
                    var token = '${sessionScope.csrf}';
                    fetch('${pageContext.request.contextPath}/repartidor', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8', 'X-CSRF-TOKEN': token },
                        body: 'accion=borrarTodasNotificaciones&_csrf=' + encodeURIComponent(token)
                    }).then(function() { cargarNotificacionesPago(); });
                }
                cargarNotificacionesPago();
                setInterval(cargarNotificacionesPago, 8000);
                </script>
                </body>

                </html>