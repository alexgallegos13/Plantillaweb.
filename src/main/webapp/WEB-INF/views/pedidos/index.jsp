<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="rolUsuarioActivo" value="${empty sessionScope.usuario ? 'Mozo' : (sessionScope.usuario.cajero ? 'Cajero' : (sessionScope.usuario.mozo ? 'Mozo' : (sessionScope.usuario.cocina ? 'Cocina' : (sessionScope.usuario.administrador ? 'Admin' : (not empty sessionScope.usuario.nombreRol ? sessionScope.usuario.nombreRol : 'Mozo')))))}" />
<c:set var="nombreUsuarioActivo" value="${empty sessionScope.usuario ? 'Mozo' : sessionScope.usuario.nombres}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, viewport-fit=cover">
    <title>Sistema Gastronómico Unificado · Cocina, Salón, Caja y Admin</title>
    <!-- Bootstrap & FontAwesome -->
    <link rel="stylesheet" href="${ctx}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="${ctx}/assets/libs/fontawesome/css/all.min.css">
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <!-- Supabase JS Client v2 via CDN -->
    <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>

    <style>
        :root {
            --color-kds-bg: #f8fafc;
            --color-verde: #58cc02;
            --color-verde-dark: #46a302;
            --color-verde-glow: rgba(88, 204, 2, 0.25);
            --color-naranja: #f97316;
            --color-naranja-dark: #ea580c;
            --color-rojo: #ff4b4b;
            --color-rojo-dark: #d33131;
            --color-celeste: #0284c7;
            --color-amarillo: #eab308;
            --color-morado: #8b5cf6;
            --color-azul: #0052ff;
        }

        .color-swatch-circle {
            width: 34px;
            height: 34px;
            min-width: 34px;
            border-radius: 50%;
            border: 2.5px solid #ffffff;
            box-shadow: 0 3px 8px rgba(0,0,0,0.12);
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease, outline 0.2s ease;
            padding: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 13px;
            outline: 2px solid transparent;
        }
        .color-swatch-circle:hover {
            transform: translateY(-2px) scale(1.15);
            box-shadow: 0 6px 14px rgba(0,0,0,0.2);
        }
        .color-swatch-circle.active {
            outline: 2.5px solid #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.25), 0 4px 10px rgba(0,0,0,0.15);
        }

        * {
            box-sizing: border-box;
            -webkit-tap-highlight-color: transparent;
        }

        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background-color: var(--color-kds-bg);
            color: #0f172a;
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            user-select: none;
            -webkit-user-select: none;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* CABECERA MAESTRA UNIFICADA */
        .master-header {
            background: #ffffff;
            border-bottom: 3px solid #e2e8f0;
            padding: 10px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
            z-index: 1000;
        }

        .master-brand-box {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .master-brand-logo {
            font-size: 1.25rem;
            font-weight: 900;
            letter-spacing: -0.5px;
            color: var(--color-azul);
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            line-height: 1.1;
        }
        .master-brand-logo span {
            color: #0f172a;
        }

        /* NAVEGADOR DE MÓDULOS PRINCIPAL (COCINA / SALÓN / CONFIGURAR) */
        .master-nav-tabs {
            display: inline-flex;
            background: #f1f5f9;
            border-radius: 16px;
            padding: 4px;
            gap: 4px;
        }

        .btn-nav-tab {
            border: none;
            background: transparent;
            padding: 9px 18px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 800;
            color: #64748b;
            cursor: pointer;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            display: inline-flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
        }

        .btn-nav-tab.active-cocina {
            background: #ffffff;
            color: var(--color-naranja-dark);
            box-shadow: 0 4px 12px rgba(234, 88, 12, 0.15);
        }

        .btn-nav-tab.active-salon {
            background: #ffffff;
            color: var(--color-verde-dark);
            box-shadow: 0 4px 12px rgba(88, 204, 2, 0.2);
        }

        .btn-nav-tab.active-config {
            background: #ffffff;
            color: var(--color-azul);
            box-shadow: 0 4px 12px rgba(0, 82, 255, 0.15);
        }

        .master-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .kds-pulse-dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            background-color: var(--color-verde);
            display: inline-block;
            box-shadow: 0 0 0 0 rgba(88, 204, 2, 0.7);
            animation: pulse-green 1.8s infinite;
        }

        @keyframes pulse-green {
            0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(88, 204, 2, 0.7); }
            70% { transform: scale(1); box-shadow: 0 0 0 8px rgba(88, 204, 2, 0); }
            100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(88, 204, 2, 0); }
        }

        /* CONTENEDOR DE VISTAS */
        .content-viewport {
            flex: 1;
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }

        .vista-modulo {
            flex: 1;
            display: none;
            overflow: hidden;
            height: 100%;
        }
        .vista-modulo.visible {
            display: flex;
        }

        /* ====================================================================
           1. ESTILOS VISTA COCINA (KDS 3 COLUMNAS + BUMP-BAR)
           ==================================================================== */
        .kds-board {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            padding: 16px;
            height: calc(100vh - 72px - 64px);
            min-height: 460px;
            overflow: hidden;
            width: 100%;
        }

        @media (max-width: 991px) {
            .kds-board {
                display: block;
                height: auto;
                overflow-y: auto;
                padding: 12px;
            }
            .kds-column {
                display: none !important;
                height: auto !important;
                margin-bottom: 24px;
            }
            .kds-column.tab-visible {
                display: flex !important;
            }
        }

        .kds-mobile-tabs {
            display: none;
            background: #ffffff;
            border-bottom: 2px solid #e5e7eb;
            padding: 8px 12px;
            gap: 8px;
            overflow-x: auto;
            position: sticky;
            top: 0;
            z-index: 999;
        }
        @media (max-width: 991px) {
            .kds-mobile-tabs {
                display: flex;
            }
        }

        .kds-column {
            background: #f8fafc;
            border-radius: 24px;
            border: 2px solid #e2e8f0;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            height: 100%;
        }

        .kds-col-header {
            padding: 14px 20px;
            background: #ffffff;
            border-bottom: 2px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-weight: 900;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            font-size: 13px;
        }

        .kds-col-items {
            flex: 1;
            overflow-y: auto;
            padding: 16px;
            display: flex;
            flex-direction: column;
            gap: 16px;
            -webkit-overflow-scrolling: touch;
        }

        .kds-card {
            background: #ffffff;
            border-radius: 28px;
            border: 2px solid #e2e8f0;
            border-bottom: 8px solid #cbd5e1;
            padding: 18px;
            position: relative;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05);
            transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
        }
        .kds-card:active {
            transform: scale(0.985);
        }
        .kds-card.estado-en_proceso {
            background: #fffaf0;
            border-color: #fed7aa;
            border-bottom-color: #fdba74;
        }
        .kds-card.es-urgente {
            background: var(--color-rojo) !important;
            border-color: var(--color-rojo-dark) !important;
            border-bottom-color: #991b1b !important;
            color: #ffffff !important;
        }
        .kds-card.es-urgente * {
            color: #ffffff !important;
        }
        .kds-card.es-urgente .kds-item-box {
            background: rgba(0, 0, 0, 0.2) !important;
        }
        .kds-card.es-urgente .kds-avatar-circle {
            background: #ffffff !important;
            color: var(--color-rojo) !important;
        }

        .kds-card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 14px;
        }
        .kds-avatar-circle {
            width: 48px;
            height: 48px;
            min-width: 48px;
            border-radius: 50%;
            background: var(--color-verde);
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            font-weight: 900;
        }

        .kds-item-box {
            background: #f1f5f9;
            border-radius: 20px;
            padding: 14px 16px;
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 14px;
        }
        .kds-cant-number {
            font-size: 2.2rem;
            font-weight: 900;
            color: #0f172a;
            line-height: 1;
            min-width: 38px;
            text-align: center;
        }
        .kds-item-title {
            font-size: 1.1rem;
            font-weight: 900;
            margin: 0;
            line-height: 1.25;
            color: #1e293b;
        }

        .kds-btn-back {
            background: #e2e8f0;
            color: #334155;
            border: none;
            border-radius: 16px;
            padding: 14px 18px;
            font-size: 16px;
            font-weight: 900;
            cursor: pointer;
            box-shadow: 0 4px 0 #cbd5e1;
            min-height: 48px;
        }
        .kds-btn-action {
            flex: 1;
            border: none;
            border-radius: 16px;
            padding: 14px 20px;
            font-size: 13px;
            font-weight: 900;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            cursor: pointer;
            min-height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .kds-btn-action.btn-next {
            background: #e2e8f0;
            color: #1e293b;
            box-shadow: 0 4px 0 #cbd5e1;
        }
        .kds-btn-action.btn-deliver {
            background: var(--color-verde);
            color: #ffffff;
            box-shadow: 0 4px 0 var(--color-verde-dark);
        }

        .kds-bumpbar {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            height: 64px;
            background: #111827;
            border-top: 3px solid #1f2937;
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 8px 20px;
            z-index: 1050;
        }
        .kds-bumpbar-pill {
            background: #1f2937;
            border-left: 4px solid var(--color-verde);
            border-radius: 12px;
            padding: 6px 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            white-space: nowrap;
            color: #f3f4f6;
        }

        /* ====================================================================
           2. ESTILOS VISTA SALÓN & MESAS (MOZO / CAJERO / ADMIN)
           ==================================================================== */
        .salon-wrapper {
            flex: 1;
            display: flex;
            height: 100%;
            overflow: hidden;
        }

        .salon-sidebar {
            width: 260px;
            min-width: 260px;
            background: #ffffff;
            border-right: 2px solid #e2e8f0;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 20px 16px;
            overflow-y: auto;
        }

        .salon-role-switch {
            display: inline-flex;
            background: #f1f5f9;
            border-radius: 12px;
            padding: 3px;
            gap: 3px;
            width: 100%;
            margin-bottom: 16px;
        }
        .btn-role-tab {
            flex: 1;
            border: none;
            background: transparent;
            padding: 7px 0;
            border-radius: 9px;
            font-size: 12px;
            font-weight: 800;
            color: #64748b;
            cursor: pointer;
            text-align: center;
        }
        .btn-role-tab.active-mozo {
            background: var(--color-verde);
            color: #ffffff;
        }
        .btn-role-tab.active-cajero {
            background: var(--color-celeste);
            color: #ffffff;
        }
        .btn-role-tab.active-cocina {
            background: var(--color-morado);
            color: #ffffff;
        }
        .btn-role-tab.active-admin {
            background: var(--color-amarillo);
            color: #000000;
        }

        .salon-canvas {
            flex: 1;
            background-color: #ffffff;
            background-image: radial-gradient(#cbd5e1 2px, transparent 2px);
            background-size: 28px 28px;
            padding: 24px;
            position: relative;
            overflow: auto;
            border-radius: 24px;
            margin: 16px;
            border: 2px solid #e2e8f0;
        }

        .mesa-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(130px, 1fr));
            gap: 20px;
            max-width: 900px;
        }

        .mesa-btn {
            border: none;
            border-radius: 24px;
            padding: 16px 12px;
            height: 110px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.15s ease;
        }
        .mesa-btn:active {
            transform: translateY(3px);
        }
        .mesa-btn.libre {
            background: var(--color-verde);
            color: #ffffff;
            box-shadow: 0 8px 0 var(--color-verde-dark);
        }
        .mesa-btn.ocupada {
            background: var(--color-rojo);
            color: #ffffff;
            box-shadow: 0 8px 0 var(--color-rojo-dark);
        }
        .mesa-numero {
            font-size: 2rem;
            font-weight: 900;
            line-height: 1;
            margin-bottom: 4px;
        }
        .mesa-estado-text {
            font-size: 10px;
            font-weight: 900;
            letter-spacing: 0.8px;
            text-transform: uppercase;
        }

        .btn-3d {
            border: none;
            border-radius: 16px;
            padding: 12px 16px;
            font-size: 13px;
            font-weight: 900;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            color: #ffffff;
            margin-bottom: 8px;
        }

        .salon-buttons-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 8px;
            margin-bottom: 8px;
        }
        .salon-buttons-grid .btn-3d {
            margin-bottom: 0;
            padding: 11px 6px;
            font-size: 12px;
            font-weight: 800;
            border-radius: 14px;
            gap: 6px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            transition: all 0.15s ease;
        }
        .salon-buttons-grid .btn-3d:hover,
        .btn-salir-sidebar:hover {
            filter: brightness(1.08);
            transform: translateY(-1px);
        }
        .salon-buttons-grid .btn-3d:active,
        .btn-salir-sidebar:active {
            transform: translateY(2px);
            box-shadow: 0 1px 0 rgba(0, 0, 0, 0.2) !important;
        }
        .btn-salir-sidebar {
            margin-bottom: 0;
            padding: 11px 16px;
            font-size: 12px;
            font-weight: 800;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            color: #ffffff !important;
            transition: all 0.15s ease;
        }

        /* PALETA DE COLORES RGB DISTINTOS PARA CADA BOTÓN */
        .btn-rgb-salon {
            background: rgb(16, 185, 129) !important;
            box-shadow: 0 4px 0 rgb(5, 150, 105) !important;
        }
        .btn-rgb-cocina {
            background: rgb(168, 85, 247) !important;
            box-shadow: 0 4px 0 rgb(126, 34, 206) !important;
        }
        .btn-rgb-delivery {
            background: rgb(249, 115, 22) !important;
            box-shadow: 0 4px 0 rgb(194, 65, 12) !important;
        }
        .btn-rgb-llevar {
            background: rgb(6, 182, 212) !important;
            box-shadow: 0 4px 0 rgb(8, 145, 178) !important;
        }
        .btn-rgb-caja {
            background: rgb(217, 119, 6) !important;
            box-shadow: 0 4px 0 rgb(180, 83, 9) !important;
        }
        .btn-rgb-config {
            background: rgb(37, 99, 235) !important;
            box-shadow: 0 4px 0 rgb(29, 78, 216) !important;
        }
        .btn-rgb-salir {
            background: rgb(240, 0, 0) !important;
            box-shadow: 0 4px 0 rgb(180, 0, 0) !important;
        }

        /* ====================================================================
           3. ESTILOS VISTA CONFIGURACIONES (12 MÓDULOS)
           ==================================================================== */
        .config-wrapper {
            flex: 1;
            overflow-y: auto;
            padding: 30px 20px;
        }
        .config-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            max-width: 1050px;
            margin: 0 auto;
        }
        @media (max-width: 991px) {
            .config-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        @media (max-width: 600px) {
            .config-grid {
                grid-template-columns: 1fr;
            }
        }
        .config-card {
            background: #ffffff;
            border: 2px solid #e2e8f0;
            border-radius: 28px;
            padding: 24px 20px;
            text-align: center;
            text-decoration: none;
            color: inherit;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            min-height: 170px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.03);
            cursor: pointer;
        }
        .config-card:hover {
            transform: translateY(-4px);
            border-color: var(--color-azul);
            color: var(--color-azul);
            box-shadow: 0 10px 25px rgba(0, 82, 255, 0.12);
        }
        .config-card-icon {
            background: #f1f5f9;
            color: #334155;
            width: 64px;
            height: 48px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.15rem;
            font-weight: 900;
            margin-bottom: 14px;
        }
        .config-card:hover .config-card-icon {
            background: #eff6ff;
            color: var(--color-azul);
        }

        /* Tarjetas de Selección de Rol (Alta Visibilidad y Sin Emojis) */
        .rol-card {
            background: #ffffff;
            border: 3px solid #e2e8f0;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            cursor: pointer;
        }
        .rol-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 24px rgba(0,0,0,0.08);
        }
        .rol-card.active-mozo {
            border-color: #10b981 !important;
            background: #ecfdf5 !important;
            box-shadow: 0 8px 24px rgba(16, 185, 129, 0.25) !important;
        }
        .rol-card.active-cajero {
            border-color: #0052ff !important;
            background: #eff6ff !important;
            box-shadow: 0 8px 24px rgba(0, 82, 255, 0.25) !important;
        }
        .rol-card.active-admin {
            border-color: #f59e0b !important;
            background: #fffbeb !important;
            box-shadow: 0 8px 24px rgba(245, 158, 11, 0.25) !important;
        }
        /* DREWHUB SAAS MODAL STYLING (Registrar Nuevo Personal Style) */
        .drewhub-modal-content {
            border-radius: 28px !important;
            border: 1px solid rgba(226, 232, 240, 0.8) !important;
            box-shadow: 0 25px 70px rgba(15, 23, 42, 0.18) !important;
            background: #ffffff !important;
            padding: 24px 28px !important;
            font-family: 'Plus Jakarta Sans', sans-serif !important;
        }
        @media (min-width: 576px) {
            .drewhub-modal-content {
                padding: 32px 36px !important;
            }
        }
        .drewhub-label {
            font-size: 13.5px !important;
            font-weight: 700 !important;
            color: #1e293b !important;
            margin-bottom: 7px !important;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .drewhub-input, .drewhub-select {
            height: 48px !important;
            border-radius: 14px !important;
            border: 1.5px solid #e2e8f0 !important;
            background-color: #ffffff !important;
            font-size: 14.5px !important;
            font-weight: 600 !important;
            color: #0f172a !important;
            padding: 0 16px !important;
            transition: all 0.2s ease-in-out !important;
        }
        .drewhub-input::placeholder {
            color: #94a3b8 !important;
            font-weight: 500 !important;
        }
        .drewhub-input:focus, .drewhub-select:focus {
            border-color: #94a3b8 !important;
            box-shadow: 0 0 0 3px rgba(148, 163, 184, 0.2) !important;
            outline: none !important;
            background-color: #ffffff !important;
        }
        /* REGLAS VERDE / ROJO DREWHUB */
        .drewhub-input.input-valido, .drewhub-select.input-valido {
            border: 2px solid #10b981 !important;
            background-color: #f0fdf4 !important;
            color: #065f46 !important;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.15) !important;
        }
        .drewhub-input.input-invalido, .drewhub-select.input-invalido {
            border: 2px solid #ef4444 !important;
            background-color: #fef2f2 !important;
            color: #991b1b !important;
            box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.15) !important;
        }
        .drewhub-btn-cancel {
            background: transparent !important;
            border: none !important;
            color: #475569 !important;
            font-weight: 700 !important;
            font-size: 14.5px !important;
            padding: 11px 22px !important;
            border-radius: 9999px !important;
            transition: all 0.15s ease !important;
        }
        .drewhub-btn-cancel:hover {
            color: #0f172a !important;
            background-color: #f1f5f9 !important;
        }
        .drewhub-btn-save {
            background: #86efac !important;
            color: #14532d !important;
            font-weight: 800 !important;
            font-size: 14.5px !important;
            padding: 11px 26px !important;
            border-radius: 9999px !important;
            border: none !important;
            box-shadow: 0 4px 14px rgba(134, 239, 172, 0.45) !important;
            transition: all 0.2s ease !important;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .drewhub-btn-save:hover {
            background: #4ade80 !important;
            color: #052e16 !important;
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(74, 222, 128, 0.5) !important;
        }
        .drewhub-btn-save:active {
            transform: translateY(0);
        }
        .badge-drewhub-active {
            background-color: #dcfce7 !important;
            color: #15803d !important;
            font-weight: 700 !important;
            font-size: 12.5px !important;
            padding: 5px 12px !important;
            border-radius: 9999px !important;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .badge-drewhub-active::before {
            content: "";
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background-color: #22c55e;
            display: inline-block;
        }

        /* Estilos de Validación de Alto Contraste (Verde = Correcto / Activo, Rojo = Error / Incompleto) */
        .form-control.input-valido, .form-select.input-valido {
            border: 3px solid #10b981 !important;
            background-color: #f0fdf4 !important;
            color: #065f46 !important;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.2) !important;
        }
        .form-control.input-invalido, .form-select.input-invalido {
            border: 3px solid #ef4444 !important;
            background-color: #fef2f2 !important;
            color: #991b1b !important;
            box-shadow: 0 0 0 4px rgba(239, 68, 68, 0.2) !important;
        }
        .campo-error-msg {
            color: #ef4444;
            font-size: 14px;
            font-weight: 800;
            margin-top: 5px;
            display: none;
        }
        .campo-error-msg.visible {
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .badge-estado-activo {
            background-color: #10b981 !important;
            color: #ffffff !important;
            font-weight: 800;
            font-size: 14px;
            padding: 8px 16px;
            border-radius: 50rem;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .badge-estado-error {
            background-color: #ef4444 !important;
            color: #ffffff !important;
            font-weight: 800;
            font-size: 14px;
            padding: 8px 16px;
            border-radius: 50rem;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .active-mozo {
            background: #10b981 !important;
            color: #ffffff !important;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3) !important;
        }
        .active-cajero {
            background: #0284c7 !important;
            color: #ffffff !important;
            box-shadow: 0 4px 12px rgba(2, 132, 199, 0.3) !important;
        }
        .active-admin {
            background: #eab308 !important;
            color: #ffffff !important;
            box-shadow: 0 4px 12px rgba(234, 179, 8, 0.3) !important;
        }

        /* MODAL MESA MODERNO DREWHUB */
        .mesa-modal-card {
            border: 1.5px solid #e2e8f0;
            border-radius: 24px;
            box-shadow: 0 25px 60px rgba(15, 23, 42, 0.16);
            background: #ffffff;
            overflow: hidden;
        }
        .mesa-modal-header {
            padding: 20px 24px 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #f1f5f9;
        }
        .mesa-status-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 700;
            padding: 7px 18px;
            border-radius: 30px;
            letter-spacing: -0.2px;
        }
        .mesa-status-libre {
            background: #ecfdf5;
            color: #059669;
            border: 1.5px solid #a7f3d0;
        }
        .mesa-status-ocupada {
            background: #fff1f2;
            color: #e11d48;
            border: 1.5px solid #fecdd3;
        }
        .status-indicator-dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            display: inline-block;
        }
        .dot-libre {
            background: #10b981;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.25);
        }
        .dot-ocupada {
            background: #f43f5e;
            box-shadow: 0 0 0 3px rgba(244, 63, 94, 0.25);
        }
        .btn-comanda-hero {
            background: linear-gradient(135deg, #1e40af 0%, #2563eb 100%);
            border: none;
            border-radius: 16px;
            padding: 14px 18px;
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 8px 22px rgba(37, 99, 235, 0.3);
            transition: all 0.2s ease;
            cursor: pointer;
            width: 100%;
            text-decoration: none;
        }
        .btn-comanda-hero:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(37, 99, 235, 0.4);
            color: #ffffff;
        }
        .btn-qr-mesa-hero {
            background: #ffffff;
            border: 2px solid #10b981;
            border-radius: 16px;
            padding: 12px 16px;
            color: #0f172a;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 14px rgba(16, 185, 129, 0.12);
            transition: all 0.2s ease;
            cursor: pointer;
            width: 100%;
            text-decoration: none;
        }
        .btn-qr-mesa-hero:hover {
            background: #f0fdf4;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.22);
            border-color: #059669;
        }
        .btn-state-card {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 13px 14px;
            border-radius: 14px;
            font-weight: 700;
            font-size: 13px;
            transition: all 0.2s ease;
            cursor: pointer;
            background: #ffffff;
        }
        .btn-state-libre {
            border: 1.5px solid #d1fae5;
            color: #065f46;
            background: #f0fdf4;
        }
        .btn-state-libre:hover, .btn-state-libre.active-state-btn {
            background: #10b981;
            color: #ffffff;
            border-color: #10b981;
            box-shadow: 0 4px 14px rgba(16, 185, 129, 0.25);
        }
        .btn-state-ocupada {
            border: 1.5px solid #ffe4e6;
            color: #9f1239;
            background: #fff1f2;
        }
        .btn-state-ocupada:hover, .btn-state-ocupada.active-state-btn {
            background: #e11d48;
            color: #ffffff;
            border-color: #e11d48;
            box-shadow: 0 4px 14px rgba(225, 29, 72, 0.25);
        }

        @keyframes pulseAlertaRoja {
            0% {
                box-shadow: 0 0 0 0 rgba(239, 68, 68, 0.7);
                transform: scale(1);
            }
            50% {
                box-shadow: 0 0 0 24px rgba(239, 68, 68, 0);
                transform: scale(1.02);
            }
            100% {
                box-shadow: 0 0 0 0 rgba(239, 68, 68, 0);
                transform: scale(1);
            }
        }

        /* Parpadeo en rojo para el boton y badge de Platos por Llevar */
        @keyframes parpadeoRojoMozo {
            0%, 100% {
                background-color: #ef4444 !important;
                color: #ffffff !important;
                border-color: #dc2626 !important;
                box-shadow: 0 0 14px rgba(239, 68, 68, 0.85) !important;
            }
            50% {
                background-color: #ffffff !important;
                color: #dc2626 !important;
                border-color: #ef4444 !important;
                box-shadow: 0 0 4px rgba(239, 68, 68, 0.3) !important;
            }
        }

        .btn-parpadeo-rojo {
            animation: parpadeoRojoMozo 0.9s infinite ease-in-out !important;
            font-weight: 800 !important;
        }

        /* ====================================================================
           ADAPTACIÓN RESPONSIVA COMPLETA (ANDROID / IOS / MOBILE / TABLETS)
           ==================================================================== */
        /* Soporte para notch y barras inferiores en iOS */
        @supports (padding-top: env(safe-area-inset-top)) {
            .master-header {
                padding-top: max(8px, env(safe-area-inset-top));
                padding-left: max(12px, env(safe-area-inset-left));
                padding-right: max(12px, env(safe-area-inset-right));
            }
            .kds-bumpbar {
                padding-bottom: max(8px, env(safe-area-inset-bottom));
            }
        }

        /* Tablets y pantallas medianas (<= 991px) */
        @media (max-width: 991.98px) {
            .master-header {
                padding: 10px 14px;
                gap: 10px;
            }
            .master-brand-logo {
                font-size: 1.1rem;
            }
            .btn-nav-tab {
                padding: 7px 12px;
                font-size: 12px;
            }
            .config-grid {
                grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
                gap: 14px;
            }
            .salon-sidebar {
                width: 220px;
                min-width: 220px;
                padding: 14px 10px;
            }
            .mesa-grid {
                grid-template-columns: repeat(auto-fill, minmax(110px, 1fr));
                gap: 14px;
            }
            .mesa-btn {
                height: 96px;
                padding: 12px 8px;
                border-radius: 20px;
            }
            .mesa-numero {
                font-size: 1.75rem;
            }
        }

        /* Teléfonos móviles (Android e iOS <= 767.98px) */
        @media (max-width: 767.98px) {
            html, body {
                -webkit-text-size-adjust: 100%;
                touch-action: manipulation;
            }

            .master-header {
                padding: 8px 10px;
                flex-wrap: nowrap;
                justify-content: space-between;
                gap: 8px;
            }
            .master-brand-box {
                flex: 1;
                min-width: 0;
                gap: 8px;
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
                scrollbar-width: none;
            }
            .master-brand-box::-webkit-scrollbar {
                display: none;
            }
            .master-brand-logo span {
                display: none;
            }
            .master-brand-logo {
                font-size: 1.05rem;
                flex-shrink: 0;
            }
            .master-nav-tabs {
                padding: 2px;
                border-radius: 12px;
                flex-shrink: 0;
            }
            .btn-nav-tab {
                padding: 6px 10px;
                font-size: 11px;
                gap: 5px;
                border-radius: 9px;
            }
            .btn-nav-tab span:not(.badge) {
                font-size: 11px;
            }
            .master-actions {
                flex-shrink: 0;
                gap: 6px;
            }

            /* Salón Móvil: Distribución en columna fluida */
            .salon-wrapper {
                flex-direction: column;
                height: auto;
                min-height: 100%;
                overflow-y: auto;
                -webkit-overflow-scrolling: touch;
            }

            .salon-sidebar {
                width: 100%;
                min-width: 100%;
                border-right: none;
                border-bottom: 2px solid #e2e8f0;
                padding: 12px;
                order: 1;
                overflow: visible;
            }

            /* Selector de rol compacto en móvil */
            .salon-role-switch {
                margin-bottom: 10px;
            }
            #btnRolActual {
                padding: 7px 10px !important;
                font-size: 13px !important;
            }

            /* Pisos en scroll horizontal fluido */
            #salonListaPisos {
                display: flex !important;
                flex-direction: row !important;
                overflow-x: auto !important;
                -webkit-overflow-scrolling: touch;
                padding-bottom: 6px;
                gap: 8px !important;
                scrollbar-width: none;
            }
            #salonListaPisos::-webkit-scrollbar {
                display: none;
            }
            #salonListaPisos .btn-piso-item {
                white-space: nowrap !important;
                flex-shrink: 0 !important;
                padding: 7px 14px !important;
                font-size: 12px !important;
                min-width: auto !important;
            }

            /* Botones rápidos en móvil */
            .salon-buttons-grid {
                grid-template-columns: repeat(3, 1fr);
                gap: 6px;
                margin-bottom: 6px;
            }
            .salon-buttons-grid .btn-3d {
                padding: 9px 4px;
                font-size: 11px;
                border-radius: 12px;
                gap: 4px;
            }
            .btn-salir-sidebar {
                padding: 9px 12px;
                font-size: 11.5px;
                border-radius: 12px;
            }

            /* Canvas de Mesas en móvil */
            .salon-canvas {
                margin: 8px 10px 14px 10px;
                padding: 14px 10px;
                border-radius: 18px;
                order: 2;
                background-size: 20px 20px;
            }

            .mesa-grid {
                grid-template-columns: repeat(auto-fill, minmax(88px, 1fr));
                gap: 10px;
            }

            .mesa-btn {
                height: 84px;
                border-radius: 18px;
                padding: 8px 4px;
                box-shadow: 0 5px 0 rgba(0, 0, 0, 0.18);
            }
            .mesa-numero {
                font-size: 1.45rem;
                margin-bottom: 2px;
            }
            .mesa-estado-text {
                font-size: 8.5px;
                letter-spacing: 0.4px;
            }

            /* KDS en móvil */
            .kds-mobile-tabs {
                display: flex !important;
                padding: 8px 10px;
                gap: 6px;
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
            }
            .kds-tab-btn {
                flex: 1;
                white-space: nowrap;
                font-size: 11px;
                padding: 6px 8px;
            }
            .kds-board {
                padding: 10px;
            }
            .kds-column {
                min-width: 100% !important;
            }

            /* Vista Configuraciones en móvil */
            .config-wrapper {
                padding: 16px 12px;
            }
            .config-grid {
                grid-template-columns: 1fr;
                gap: 12px;
            }
            .config-card {
                padding: 16px 18px;
                border-radius: 18px;
            }

            /* Modales en móvil: ancho completo y toque amigable */
            .modal-dialog {
                margin: 10px auto !important;
                max-width: calc(100vw - 16px) !important;
            }
            .drewhub-modal-content {
                padding: 18px 16px !important;
                border-radius: 20px !important;
            }
            .drewhub-input, .drewhub-select {
                height: 44px !important;
                font-size: 14px !important;
            }
        }
    </style>
</head>
<body>

    <!-- CABECERA MAESTRA UNIFICADA -->
    <header class="master-header">
        <div class="master-brand-box">
            <a href="${ctx}/dashboard" class="master-brand-logo" title="Ir al Dashboard General">
                <i class="fa-solid fa-fire text-warning"></i>
                <div>FASTORDER <span>PE</span></div>
            </a>

            <!-- SELECTOR INTEGRADO DE VISTAS (NO SEPARADO) -->
            <nav class="master-nav-tabs" aria-label="Navegación del sistema">
                <c:if test="${rolUsuarioActivo != 'Mozo' and rolUsuarioActivo != 'Cajero'}">
                <button class="btn-nav-tab active-cocina" id="tabNavCocina" onclick="activarVista('cocina')">
                    <i class="fa-solid fa-kitchen-set"></i>
                    <span>Cocina en Vivo</span>
                    <span class="badge bg-secondary ms-1" id="badgeTotalCocina">0</span>
                </button>
                </c:if>
                <button class="btn-nav-tab ${rolUsuarioActivo == 'Mozo' or rolUsuarioActivo == 'Cajero' ? 'active-salon' : ''}" id="tabNavSalon" onclick="activarVista('salon')">
                    <i class="fa-solid fa-chair"></i>
                    <span>Salón & Mesas</span>
                </button>
                <c:if test="${rolUsuarioActivo == 'Mozo'}">
                <button class="btn-nav-tab" id="tabNavPlatosMozo" onclick="abrirModalPlatosPorLlevarMozo()" style="background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe;">
                    <i class="fa-solid fa-bell-concierge"></i>
                    <span>Platos por Llevar</span>
                    <span class="badge bg-danger ms-1 text-white" id="badgePlatosListosMozo">0</span>
                </button>
                </c:if>
                <c:if test="${rolUsuarioActivo == 'Admin'}">
                <button class="btn-nav-tab" id="tabNavConfig" onclick="activarVista('config')">
                    <i class="fa-solid fa-gear"></i>
                    <span>Configuraciones</span>
                </button>
                <a href="${ctx}/dashboard" class="btn-nav-tab text-decoration-none" style="color: #2563eb; background: #eff6ff; border: 1.5px solid #bfdbfe;" title="Volver al Dashboard General">
                    <i class="fa-solid fa-gauge-high"></i>
                    <span>Dashboard</span>
                </a>
                </c:if>
            </nav>
        </div>

        <div class="master-actions">
            <!-- Controles contextuales para Cocina -->
            <div id="controlesCocina" class="d-flex align-items-center gap-2"></div>

            <div class="d-flex align-items-center gap-2">
                <span class="kds-pulse-dot"></span>
                <small class="fw-bold text-muted d-none d-sm-inline" style="font-size: 11px;">EN VIVO</small>
            </div>

            <form method="post" action="${ctx}/logout" style="margin: 0;">
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                <button type="submit" class="btn btn-sm rounded-pill px-3 py-2 fw-bold" style="background-color: #f00000 !important; border-color: #f00000 !important; color: #ffffff !important; font-size: 12px; box-shadow: 0 2px 6px rgba(240, 0, 0, 0.35);" title="Cerrar sesión">
                    <i class="fa-solid fa-power-off"></i>
                </button>
            </form>
        </div>
    </header>

    <!-- AREA PRINCIPAL CON LAS 3 VISTAS INTEGRADAS DENTRO DE LA MISMA PANTALLA -->
    <div class="content-viewport">

        <!-- =================================================================
             VISTA 1: COCINA EN VIVO (KDS CON 3 COLUMNAS Y BUMP-BAR)
             ================================================================= -->
        <section class="vista-modulo ${rolUsuarioActivo != 'Mozo' ? 'visible' : ''}" id="vistaCocina" style="flex-direction: column;">
            
            <!-- PESTAÑAS MÓVILES PARA KDS -->
            <div class="kds-mobile-tabs" id="mobileTabs">
                <button class="kds-tab-btn btn btn-sm btn-secondary active me-1" data-target="col-espera">
                    PENDIENTE (<span id="mCountEspera">0</span>)
                </button>
                <button class="kds-tab-btn btn btn-sm btn-warning me-1" data-target="col-preparando">
                    PREPARANDO (<span id="mCountPreparando">0</span>)
                </button>
                <button class="kds-tab-btn btn btn-sm btn-success" data-target="col-listo">
                    PARA ENTREGA (<span id="mCountListo">0</span>)
                </button>
            </div>

            <!-- TABLERO KDS -->
            <div class="kds-board" id="kdsBoard">
                <!-- COLUMNA 1: PENDIENTE -->
                <div class="kds-column tab-visible" id="col-espera">
                    <div class="kds-col-header" style="color: #64748b;">
                        <div><i class="fa-solid fa-clock me-1"></i> PENDIENTE</div>
                        <span class="badge bg-light text-dark border" id="countColEspera">0</span>
                    </div>
                    <div class="kds-col-items" id="containerEspera"></div>
                </div>

                <!-- COLUMNA 2: PREPARANDO -->
                <div class="kds-column" id="col-preparando">
                    <div class="kds-col-header" style="color: var(--color-naranja-dark);">
                        <div><i class="fa-solid fa-fire me-1"></i> PREPARANDO</div>
                        <span class="badge bg-warning text-dark" id="countColPreparando">0</span>
                    </div>
                    <div class="kds-col-items" id="containerPreparando"></div>
                </div>

                <!-- COLUMNA 3: PARA ENTREGA -->
                <div class="kds-column" id="col-listo">
                    <div class="kds-col-header" style="color: var(--color-verde);">
                        <div><i class="fa-solid fa-circle-check me-1"></i> PARA ENTREGA</div>
                        <span class="badge bg-success" id="countColListo">0</span>
                    </div>
                    <div class="kds-col-items" id="containerListo"></div>
                </div>
            </div>

            <!-- BUMP-BAR INFERIOR DE ENTREGADOS -->
            <div class="kds-bumpbar" id="kdsBumpBar" style="display: none;">
                <div style="color: var(--color-verde); font-size: 11px; font-weight: 900; letter-spacing: 1px; white-space: nowrap;">
                    <i class="fa-solid fa-circle-check me-1"></i> ENTREGADOS (<span id="countEntregados">0</span>)
                </div>
                <div class="d-flex gap-2 overflow-x-auto align-items-center flex-1" id="containerEntregados"></div>
            </div>
        </section>

        <!-- =================================================================
             VISTA 2: SALÓN & MESAS (MOZO / CAJERO / ADMIN)
             ================================================================= -->
        <section class="vista-modulo ${rolUsuarioActivo == 'Mozo' ? 'visible' : ''}" id="vistaSalon">
            <div class="salon-wrapper">
                
                <!-- SIDEBAR SALÓN -->
                <aside class="salon-sidebar">
                    <div>
                        <!-- ROL ADMIN / CAJERO / MOZO / COCINA -->
                        <div class="mb-3" style="width: 100%;">
                            <div class="salon-role-switch" style="width: 100%; display: flex; background: transparent; padding: 0; margin-bottom: 4px;">
                                <button class="btn-role-tab ${rolUsuarioActivo == 'Mozo' ? 'active-mozo' : (rolUsuarioActivo == 'Cajero' ? 'active-cajero' : (rolUsuarioActivo == 'Cocina' ? 'active-cocina' : 'active-admin'))}" id="btnRolActual" style="width: 100%; border-radius: 12px; cursor: default; font-weight: 800; font-size: 14px; padding: 9px 12px; display: flex; align-items: center; justify-content: center; gap: 8px;">
                                    <i class="fa-solid ${rolUsuarioActivo == 'Mozo' ? 'fa-user-tie' : (rolUsuarioActivo == 'Cajero' ? 'fa-cash-register' : (rolUsuarioActivo == 'Cocina' ? 'fa-fire' : 'fa-shield-halved'))}"></i>
                                    <span>${rolUsuarioActivo}</span>
                                </button>
                            </div>
                            <c:if test="${not empty sessionScope.usuario}">
                                <div class="text-center text-muted fw-semibold" style="font-size: 11.5px; padding-top: 2px;">
                                    <i class="fa-solid fa-circle-user me-1 text-secondary"></i>${sessionScope.usuario.nombres}
                                </div>
                            </c:if>
                        </div>

                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <div class="fw-bold text-dark d-flex align-items-center gap-1.5" style="font-size: 1.1rem; cursor: pointer;" onclick="abrirModalGestionSalones()" title="Administrar Salones">
                                <span>Salones</span>
                                <span class="badge rounded-pill bg-light text-secondary border" id="badgeTotalSalones" style="font-size: 10px;">...</span>
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-success rounded-pill px-2 py-0.5 fw-bold" style="font-size: 11px;" onclick="abrirModalGestionSalones()" title="Agregar o editar salones">
                                <i class="fa-solid fa-plus me-1"></i>Salón
                            </button>
                        </div>
                        <div class="d-flex flex-column gap-1.5 mb-3" id="salonListaPisos">
                            <div class="text-center py-2 text-muted" style="font-size: 11px;">Cargando salones...</div>
                        </div>

                        <!-- WIDGET PEDIDOS QR -->
                        <div class="p-2 bg-white rounded-3 border shadow-sm mb-3" id="salonBoxQR" style="display: none;">
                            <div class="d-flex justify-content-between align-items-center mb-1">
                                <span style="font-size: 11px; font-weight: 900;"><i class="fa-solid fa-qrcode me-1 text-primary"></i> PEDIDOS QR</span>
                                <span class="badge bg-success-subtle text-success border border-success-subtle" style="font-size: 9px;">● 1 cliente</span>
                            </div>
                            <div style="font-size: 11px; font-weight: 800;">
                                <div class="d-flex justify-content-between">
                                    <span>Alex Misael Gallegos</span>
                                    <span class="badge bg-success text-white" style="font-size: 9px;">MESA 01</span>
                                </div>
                                <small class="text-muted d-block">1x Pollo Entero Clásico...</small>
                                <div class="d-flex justify-content-between align-items-center mt-2">
                                    <span class="fw-bold">Total: S/ 64.00</span>
                                    <button class="btn btn-sm btn-outline-primary py-0 px-2" style="font-size: 10px;" onclick="abrirMesaModal('01', 'ocupada', 1)">Ver</button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- BOTONES INFERIORES SIDEBAR (2 HORIZONTAL x 3 VERTICAL + SALIR) -->
                    <div id="salonSidebarButtons">
                        <div class="salon-buttons-grid">
                            <button type="button" class="btn-3d btn-rgb-salon" onclick="activarVista('salon')"><i class="fa-solid fa-utensils"></i> Salón</button>
                            <c:choose>
                                <c:when test="${rolUsuarioActivo == 'Mozo'}">
                                    <button type="button" class="btn-3d" id="btnSidebarPlatosMozo" onclick="abrirModalPlatosPorLlevarMozo()" style="background: rgb(220, 38, 38) !important; box-shadow: 0 4px 0 rgb(185, 28, 28) !important;">
                                        <i class="fa-solid fa-bell-concierge"></i> Platos (<span id="countSidebarPlatosMozo">0</span>)
                                    </button>
                                </c:when>
                                <c:when test="${rolUsuarioActivo == 'Cajero'}">
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn-3d btn-rgb-cocina" onclick="activarVista('cocina')"><i class="fa-solid fa-fire"></i> Cocina</button>
                                </c:otherwise>
                            </c:choose>
                            <c:if test="${rolUsuarioActivo != 'Cajero'}">
                            <button type="button" class="btn-3d btn-rgb-delivery" onclick="abrirModulo('delivery')"><i class="fa-solid fa-motorcycle"></i> Delivery</button>
                            <button type="button" class="btn-3d btn-rgb-llevar" onclick="abrirModulo('deudores')"><i class="fa-solid fa-bag-shopping"></i> Para llevar</button>
                            </c:if>
                            <c:choose>
                                <c:when test="${rolUsuarioActivo == 'Mozo'}">
                                    <button type="button" class="btn-3d btn-rgb-caja" style="opacity: 0.45; cursor: not-allowed;" title="Permiso de Cajero requerido"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>
                                    <button type="button" class="btn-3d btn-rgb-config" style="opacity: 0.45; cursor: not-allowed;" title="Permiso de Admin requerido"><i class="fa-solid fa-gear"></i> Configurar</button>
                                </c:when>
                                <c:when test="${rolUsuarioActivo == 'Cajero'}">
                                    <button type="button" class="btn-3d btn-rgb-caja" onclick="abrirModulo('cajas')"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>
                                    <button type="button" class="btn-3d btn-rgb-config" style="opacity: 0.45; cursor: not-allowed;" title="Permiso de Admin requerido"><i class="fa-solid fa-gear"></i> Configurar</button>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn-3d btn-rgb-caja" onclick="abrirModulo('cajas')"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>
                                    <button type="button" class="btn-3d btn-rgb-config" onclick="activarVista('config')"><i class="fa-solid fa-gear"></i> Configurar</button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <a href="${ctx}/logout" onclick="localStorage.removeItem('fastorder_rol_pantalla_activo')" class="btn-salir-sidebar btn-rgb-salir" style="width: 100%; margin-top: 8px;"><i class="fa-solid fa-power-off"></i> Salir</a>
                    </div>
                </aside>

                <!-- CANVAS DE MESAS INTERACTIVO CON CUADRÍCULA -->
                <main class="salon-canvas">
                    <div class="mesa-grid" id="salonMesaGrid"></div>
                </main>

            </div>
        </section>

        <!-- =================================================================
             VISTA 3: CONFIGURACIONES (12 MÓDULOS DE CONTROL CON FUNCIONES)
             ================================================================= -->
        <section class="vista-modulo" id="vistaConfigurar">
            <div class="config-wrapper">
                <div class="text-center mb-4">
                    <h2 class="fw-black text-uppercase" style="font-size: 2rem; font-weight: 900; letter-spacing: -0.5px;">CONFIGURACIONES GENERALES</h2>
                    <p class="text-muted fw-bold">Haz clic en cualquier módulo para gestionar sus funciones en tiempo real</p>
                </div>

                <div class="config-grid">
                    <!-- EMP -->
                    <div class="config-card" onclick="abrirModulo('empresa')">
                        <div class="config-card-icon">EMP</div>
                        <div class="fw-bold fs-6">Empresa</div>
                        <small class="text-muted">Configura datos fiscales y logo</small>
                    </div>

                    <!-- CAT -->
                    <div class="config-card" onclick="abrirModulo('categorias')">
                        <div class="config-card-icon">CAT</div>
                        <div class="fw-bold fs-6">Categorías de productos</div>
                        <small class="text-muted">Asigna categorías a tu carta</small>
                    </div>

                    <!-- PRO -->
                    <div class="config-card" onclick="abrirModulo('productos')">
                        <div class="config-card-icon">PRO</div>
                        <div class="fw-bold fs-6">Productos y Almacén</div>
                        <small class="text-muted">Kardex y formatos gastronómicos</small>
                    </div>

                    <!-- CLI -->
                    <div class="config-card" onclick="abrirModulo('clientes')">
                        <div class="config-card-icon">CLI</div>
                        <div class="fw-bold fs-6">Clientes</div>
                        <small class="text-muted">Gestiona clientes y proveedores</small>
                    </div>

                    <!-- PAY -->
                    <div class="config-card" onclick="abrirModulo('metodos_pago')">
                        <div class="config-card-icon">PAY</div>
                        <div class="fw-bold fs-6">Métodos de pago</div>
                        <small class="text-muted">Yape, Plin, Tarjeta, Efectivo</small>
                    </div>

                    <!-- DEU -->
                    <div class="config-card" onclick="abrirModulo('deudores')">
                        <div class="config-card-icon">DEU</div>
                        <div class="fw-bold fs-6">Deudores</div>
                        <small class="text-muted">Seguimiento a clientes con fiado</small>
                    </div>

                    <!-- HIS (Historial de Pedidos y Ventas) -->
                    <div class="config-card" onclick="abrirModulo('historial')">
                        <div class="config-card-icon">HIS</div>
                        <div class="fw-bold fs-6">Historial</div>
                        <small class="text-muted">Historial de pedidos y ventas</small>
                    </div>

                    <!-- CAJ -->
                    <div class="config-card" onclick="abrirModulo('cajas')">
                        <div class="config-card-icon">CAJ</div>
                        <div class="fw-bold fs-6">Sucursales y cajas</div>
                        <small class="text-muted">Apertura y cierre de cajas</small>
                    </div>

                    <!-- USR: USUARIOS (MOZO, CAJERO, ADMIN) -->
                    <div class="config-card" onclick="abrirModulo('usuarios')">
                        <div class="config-card-icon">USR</div>
                        <div class="fw-bold fs-6">Usuarios</div>
                        <small class="text-muted">Mozos, cajeros y permisos</small>
                    </div>

                    <!-- MES -->
                    <div class="config-card" onclick="abrirModulo('mesas')">
                        <div class="config-card-icon">MES</div>
                        <div class="fw-bold fs-6">Salones y mesas</div>
                        <small class="text-muted">Distribución física de mesas</small>
                    </div>

                    <!-- DEL -->
                    <div class="config-card" onclick="abrirModulo('delivery')">
                        <div class="config-card-icon">DEL</div>
                        <div class="fw-bold fs-6">Central de Delivery</div>
                        <small class="text-muted">Gestión de repartidores y ruteo</small>
                    </div>

                    <!-- REP -->
                    <div class="config-card" onclick="abrirModulo('reportes')">
                        <div class="config-card-icon">REP</div>
                        <div class="fw-bold fs-6">Reportes</div>
                        <small class="text-muted">Exporta a Excel y PDF</small>
                    </div>
                </div>
            </div>
        </section>

    </div>

    <!-- =====================================================================
         MODALES INTERACTIVOS PARA CADA UNO DE LOS 12 MÓDULOS DE CONFIGURACIÓN
         ===================================================================== -->

    <!-- 1. MODAL USUARIOS (USR: MOZO, CAJERO, ADMIN) -->
    <div class="modal fade" id="modalModUsuarios" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 860px;">
            <div class="modal-content drewhub-modal-content">
                <!-- HEADER MINIMALISTA DREWHUB -->
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Gestión de Personal y Roles</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Registra mozos, cajeros y administradores con permisos de acceso</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <!-- BANNER DE FEEDBACK VISUAL -->
                <div id="alertFeedbackUsuarios" class="alert d-none mb-3 py-2 px-3 rounded-4 fw-bold shadow-sm" style="font-size: 13.5px;" role="alert"></div>

                <!-- FORMULARIO LIMPIO CON CAMPOS DREWHUB -->
                <form id="formNuevoUsuario" novalidate>
                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label class="drewhub-label" for="usrNombres">Nombres</label>
                            <input type="text" class="form-control drewhub-input" id="usrNombres" required placeholder="Ej. Juan" oninput="validarCampoEnVivo(this, 'errorNombres')">
                            <div id="errorNombres" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Ingrese el nombre</div>
                        </div>
                        <div class="col-sm-6">
                            <label class="drewhub-label" for="usrApellidos">Apellidos</label>
                            <input type="text" class="form-control drewhub-input" id="usrApellidos" required placeholder="Ej. Quispe Flores" oninput="validarCampoEnVivo(this, 'errorApellidos')">
                            <div id="errorApellidos" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Ingrese los apellidos</div>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label class="drewhub-label" for="usrCorreo">Correo Electrónico</label>
                            <input type="email" class="form-control drewhub-input" id="usrCorreo" required placeholder="Ej. juan.quispe@fastorder.pe" oninput="validarCampoEnVivo(this, 'errorCorreo')">
                            <div id="errorCorreo" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Ingrese un correo válido</div>
                        </div>
                        <div class="col-sm-6">
                            <label class="drewhub-label" for="usrDoc">DNI / Documento</label>
                            <input type="text" maxlength="12" class="form-control drewhub-input" id="usrDoc" required placeholder="Ej. 70894512" oninput="validarCampoEnVivo(this, 'errorDoc'); onDniPersonalInput(this)">
                            <div id="errorDoc" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Ingrese DNI / doc</div>
                        </div>
                    </div>

                    <div class="row g-3 mb-4">
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="usrRol">Cargo / Rol</label>
                            <select class="form-select drewhub-select" id="usrRol" required onchange="validarCampoEnVivo(this, 'errorRol')">
                                <option value="" disabled selected>Seleccione Cargo</option>
                                <option value="mozo">Mozo (Salón / Tablet)</option>
                                <option value="cajero">Cajero (Caja y Cobros)</option>
                                <option value="admin">Administrador (Control)</option>
                            </select>
                            <div id="errorRol" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Seleccione un cargo</div>
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="usrTel">Número de Celular</label>
                            <input type="tel" class="form-control drewhub-input" id="usrTel" required placeholder="Ej. 987654321" oninput="validarCampoEnVivo(this, 'errorTel')">
                            <div id="errorTel" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Ingrese teléfono</div>
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="usrClave">Contraseña de Acceso</label>
                            <div class="position-relative">
                                <input type="password" class="form-control drewhub-input pe-5" id="usrClave" placeholder="DNI por defecto" oninput="validarCampoEnVivo(this, 'errorClave')">
                                <button type="button" class="btn position-absolute top-50 end-0 translate-middle-y me-2 p-1 text-muted" onclick="togglePasswordVer()" title="Mostrar clave" style="border: none; background: transparent;">
                                    <i class="fa-solid fa-eye" id="iconoVerClave"></i>
                                </button>
                            </div>
                            <div id="errorClave" class="campo-error-msg" style="font-size: 12px;"><i class="fa-solid fa-circle-xmark"></i> Ingrese contraseña</div>
                        </div>
                    </div>

                    <!-- ACCIONES INFERIORES -->
                    <div class="d-flex align-items-center justify-content-end gap-3 pt-2">
                        <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="drewhub-btn-save" id="btnGuardarUsuario">
                            <i class="fa-solid fa-check"></i> Guardar Personal
                        </button>
                    </div>
                </form>

                <!-- LISTA DE EMPLEADOS -->
                <div class="mt-4 pt-4 border-top" style="border-color: #f1f5f9 !important;">
                    <div class="d-flex align-items-center justify-content-between mb-3">
                        <div class="fw-bold" style="font-size: 14.5px; color: #334155;">Personal Activo en el Sistema</div>
                        <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Sincronizado</span>
                    </div>
                    <div class="table-responsive" style="max-height: 220px; overflow-y: auto;">
                        <table class="table table-sm table-borderless align-middle mb-0" style="font-size: 13.5px;">
                            <thead style="border-bottom: 1.5px solid #f1f5f9; color: #94a3b8; font-size: 11.5px; text-transform: uppercase;">
                                <tr>
                                    <th class="py-2">Personal</th>
                                    <th class="py-2">Cargo / Rol</th>
                                    <th class="py-2">DNI / Phone</th>
                                    <th class="py-2">Creación</th>
                                    <th class="py-2">Contraseña</th>
                                    <th class="py-2 text-end">Estado</th>
                                    <th class="py-2 text-end">Acción</th>
                                </tr>
                            </thead>
                            <tbody id="tbodyUsuariosList"></tbody>
                        </table>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- 2. MODAL EMPRESA (EMP) -->
    <div class="modal fade" id="modalModEmpresa" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 860px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Datos Fiscales y de la Empresa</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Configura la información fiscal, RUC y parámetros de facturación</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div id="alertFeedbackEmpresa" class="alert d-none mb-3 py-2 px-3 rounded-4 fw-bold shadow-sm" style="font-size: 13.5px;" role="alert"></div>

                <form onsubmit="event.preventDefault(); guardarEmpresa();">
                    <div class="row g-3 mb-3">
                        <div class="col-sm-8">
                            <label class="drewhub-label" for="empRazon">Razón Social</label>
                            <input type="text" class="form-control drewhub-input" id="empRazon" value="Pollería El Fogón de Oro S.A.C." required placeholder="Ej. Pollería El Fogón S.A.C.">
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="empRuc">RUC (11 dígitos)</label>
                            <input type="text" maxlength="11" class="form-control drewhub-input" id="empRuc" value="20608945123" required placeholder="20XXXXXXXXX">
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-sm-8">
                            <label class="drewhub-label" for="empDir">Dirección Fiscal</label>
                            <input type="text" class="form-control drewhub-input" id="empDir" value="Av. Principal 1024, Huancayo" required placeholder="Dirección completa">
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="empMoneda">Moneda Principal</label>
                            <input type="text" class="form-control drewhub-input" id="empMoneda" value="S/." required>
                        </div>
                    </div>

                    <div class="row g-3 mb-4">
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="empIgv">Tasa IGV (%)</label>
                            <input type="text" class="form-control drewhub-input" id="empIgv" value="18%" required>
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label">Teléfono Central</label>
                            <input type="tel" class="form-control drewhub-input" value="(064) 234567" placeholder="(064) ...">
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label">Correo de Notificaciones</label>
                            <input type="email" class="form-control drewhub-input" value="contacto@elfogondeoro.pe" placeholder="admin@empresa.pe">
                        </div>
                    </div>

                    <div class="d-flex align-items-center justify-content-end gap-3 pt-3 border-top" style="border-color: #f1f5f9 !important;">
                        <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cancelar</button>
                        <button type="button" class="drewhub-btn-save" onclick="guardarEmpresa()">
                            <i class="fa-solid fa-check"></i> Guardar Cambios
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 3. MODAL CATEGORÍAS Y PLATOS (CAT) -->
    <div class="modal fade" id="modalModCategorias" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 960px;">
            <div class="modal-content drewhub-modal-content">
                <!-- HEADER -->
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Categorías y Platos de la Carta</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Registra platos, asigna su categoría y filtra por grupos en tiempo real</small>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn btn-sm btn-primary py-1.5 px-3 fw-bold rounded-pill shadow-sm" onclick="abrirModalCrearCategoria()" style="font-size: 12.5px; background: #2563eb; border-color: #2563eb;">
                            <i class="fa-solid fa-plus me-1"></i> Nueva Categoría
                        </button>
                        <button type="button" class="btn btn-sm btn-light border py-1.5 px-3 fw-bold rounded-pill text-secondary" id="btnToggleAdminCats" onclick="toggleSeccionCategorias()" style="font-size: 12.5px;">
                            <i class="fa-solid fa-list-check me-1"></i> Ver Categorías
                        </button>
                        <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                            <i class="fa-solid fa-xmark"></i>
                        </button>
                    </div>
                </div>

                <!-- FORMULARIO DE REGISTRO DE PLATO -->
                <form id="formNuevoPlatoCarta" class="p-3.5 rounded-4 mb-3" style="background: #f8fafc; border: 1.5px solid #e2e8f0;">
                    <div class="row g-3 align-items-end">
                        <div class="col-md-4">
                            <label class="drewhub-label" for="platoNombre">Nombre del Plato / Producto</label>
                            <input type="text" class="form-control drewhub-input" id="platoNombre" placeholder="Ej. Pollo a la Brasa 1/4, Ceviche, Lomo..." required>
                        </div>
                        <div class="col-md-3">
                            <label class="drewhub-label" for="btnDropdownCategoriaPlato">Categoría</label>
                            <input type="hidden" id="platoCategoriaSelect" value="">
                            <div class="dropdown w-100" id="dropdownCategoriaPlatoContainer">
                                <button type="button" class="form-select drewhub-input d-flex align-items-center justify-content-between text-start w-100 px-3" id="btnDropdownCategoriaPlato" data-bs-toggle="dropdown" aria-expanded="false" style="height: 48px; background-color: #ffffff; cursor: pointer;">
                                    <span id="labelDropdownCategoriaPlato" class="d-flex align-items-center text-muted" style="font-size: 14px;">
                                        Selecciona una categoría...
                                    </span>
                                </button>
                                <ul class="dropdown-menu shadow-lg border p-1.5 w-100" id="menuDropdownCategoriaPlato" style="max-height: 280px; overflow-y: auto; border-radius: 14px; border-color: #cbd5e1 !important; z-index: 1060;">
                                    <li><span class="dropdown-item-text text-muted py-2" style="font-size: 13px;">Cargando categorías...</span></li>
                                </ul>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <label class="drewhub-label" for="platoPrecioVenta">Precio (S/.)</label>
                            <input type="number" step="any" min="0" class="form-control drewhub-input" id="platoPrecioVenta" placeholder="S/ 25.00" required>
                        </div>
                        <div class="col-md-3">
                            <label class="drewhub-label">Imagen / Foto (opcional)</label>
                            <div class="d-flex align-items-center gap-2">
                                <input type="file" id="platoFotoInput" accept="image/*" class="d-none" onchange="procesarImagenPlatoCarta(this)">
                                <button type="button" class="btn btn-light border drewhub-input d-flex align-items-center justify-content-center gap-1.5 flex-grow-1 px-2" style="height: 48px; background: #ffffff;" onclick="document.getElementById('platoFotoInput').click()" title="Subir imagen (PNG, JPG, WEBP, etc.)">
                                    <i class="fa-solid fa-cloud-arrow-up text-primary" style="font-size: 16px;"></i>
                                    <span id="platoFotoBtnTexto" style="font-size: 12.5px; font-weight: 600; color: #475569;">Subir Foto</span>
                                </button>
                                <div id="platoFotoPreviewWrapper" class="position-relative d-none" style="width: 48px; height: 48px; flex-shrink: 0;">
                                    <img id="platoFotoPreview" src="" alt="Vista previa" style="width: 48px; height: 48px; object-fit: cover; border-radius: 10px; border: 1.5px solid #cbd5e1; box-shadow: 0 2px 5px rgba(0,0,0,0.08);">
                                    <button type="button" class="btn btn-danger btn-sm p-0 position-absolute rounded-circle d-flex align-items-center justify-content-center" style="top: -5px; right: -5px; width: 18px; height: 18px; font-size: 10px;" onclick="quitarImagenPlatoCarta()" title="Quitar imagen">
                                        <i class="fa-solid fa-xmark"></i>
                                    </button>
                                </div>
                                <input type="hidden" id="platoFotoBase64" value="">
                                <button type="submit" class="drewhub-btn-save justify-content-center px-3" id="btnGuardarPlatoCarta" style="height: 48px; white-space: nowrap;">
                                    <i class="fa-solid fa-plus"></i> Guardar
                                </button>
                            </div>
                        </div>
                    </div>
                </form>

                <!-- SECCIÓN ADMINISTRAR CATEGORÍAS (COLAPSABLE) -->
                <div id="seccionAdminCategorias" class="d-none p-3 rounded-4 mb-3" style="background: #ffffff; border: 1.5px solid #cbd5e1;">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <span class="fw-bold text-dark" style="font-size: 13.5px;"><i class="fa-solid fa-layer-group text-primary me-1"></i> Categorías Registradas en el Sistema</span>
                        <button type="button" class="btn btn-sm btn-primary py-1 px-3 fw-bold rounded-pill" onclick="abrirModalCrearCategoria()" style="font-size: 12px; background: #2563eb;">
                            <i class="fa-solid fa-plus me-1"></i> + Nueva Categoría
                        </button>
                    </div>
                    <div class="table-responsive" style="max-height: 180px; overflow-y: auto;">
                        <ul class="list-group list-group-flush gap-1" id="listaCategoriasUl"></ul>
                    </div>
                </div>

                <!-- FILTRO INTERACTIVO POR CATEGORÍAS -->
                <div class="mb-3">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <div class="fw-bold" style="font-size: 13.5px; color: #475569;">
                            <i class="fa-solid fa-filter me-1 text-primary"></i> Filtrar Platos por Categoría:
                        </div>
                        <span class="badge bg-light text-muted border px-2 py-1" id="badgeTotalPlatosContador" style="font-size: 11.5px; font-weight: 600;">0 Platos</span>
                    </div>
                    <!-- BARRA DE PILLS DE FILTRO -->
                    <div class="d-flex align-items-center gap-1.5 flex-wrap" id="barraFiltrosCategorias">
                        <button type="button" class="btn btn-sm btn-dark rounded-pill px-3 py-1 fw-bold filter-cat-btn active" data-cat-id="TODOS" onclick="filtrarPlatosPorCategoria('TODOS', this)">
                            Todos
                        </button>
                    </div>
                </div>

                <!-- TABLA DE PLATOS REGISTRADOS -->
                <div class="table-responsive rounded-3 border" style="max-height: 280px; overflow-y: auto; background: #ffffff;">
                    <table class="table table-sm table-hover align-middle mb-0" style="font-size: 13px;">
                        <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 11.5px; text-transform: uppercase;">
                            <tr>
                                <th class="py-2.5 px-3">Plato / Producto</th>
                                <th class="py-2.5">Categoría Asignada</th>
                                <th class="py-2.5 text-end">Precio de Venta</th>
                                <th class="py-2.5 px-3 text-center" style="width: 100px;">Acciones</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyPlatosCartaList">
                            <tr><td colspan="4" class="text-center py-4 text-muted">Cargando platos de la carta...</td></tr>
                        </tbody>
                    </table>
                </div>

                <!-- FOOTER -->
                <div class="d-flex align-items-center justify-content-end pt-3 mt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 4. MODAL CONTROL DE ALMACÉN (PRO) -->
    <div class="modal fade" id="modalModProductos" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 980px;">
            <div class="modal-content drewhub-modal-content">
                <!-- HEADER DREWHUB -->
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Formulario de Control de Almacén</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Vista para rellenar entradas, salidas y mermas de almacén</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <!-- FORMULARIO DE CONTROL DE ALMACÉN (10 CAMPOS SOLICITADOS) -->
                <form id="formNuevoMovimientoAlmacen" class="p-4 rounded-4 mb-4" style="background: #f8fafc; border: 1.5px solid #e2e8f0;">
                    <input type="hidden" id="almEditId" value="">
                    
                    <!-- 1. Fecha de registro & 2. Acción -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-5">
                            <label class="drewhub-label" for="almFechaRegistro">
                                <span>1. Fecha de registro (Ingreso o Salida):</span>
                            </label>
                            <input type="date" class="form-control drewhub-input" id="almFechaRegistro" required>
                        </div>
                        <div class="col-md-7">
                            <label class="drewhub-label">
                                <span>2. ¿Qué acción estás registrando? (Marca una):</span>
                            </label>
                            <div class="d-flex align-items-center gap-2 pt-1">
                                <label class="flex-fill p-2 rounded-3 border d-flex align-items-center gap-2 mb-0" style="background: #ffffff; cursor: pointer;">
                                    <input type="radio" name="almAccionRadio" value="INGRESO" checked style="accent-color: #16a34a;">
                                    <span class="fw-bold" style="font-size: 13px; color: #16a34a;">INGRESO</span>
                                    <small class="text-muted" style="font-size: 11px;">(Entra mercadería)</small>
                                </label>
                                <label class="flex-fill p-2 rounded-3 border d-flex align-items-center gap-2 mb-0" style="background: #ffffff; cursor: pointer;">
                                    <input type="radio" name="almAccionRadio" value="SALIDA" style="accent-color: #2563eb;">
                                    <span class="fw-bold" style="font-size: 13px; color: #2563eb;">SALIDA</span>
                                    <small class="text-muted" style="font-size: 11px;">(Cocina/venta)</small>
                                </label>
                                <label class="flex-fill p-2 rounded-3 border d-flex align-items-center gap-2 mb-0" style="background: #ffffff; cursor: pointer;">
                                    <input type="radio" name="almAccionRadio" value="MERMA" style="accent-color: #dc2626;">
                                    <span class="fw-bold" style="font-size: 13px; color: #dc2626;">MERMA</span>
                                    <small class="text-muted" style="font-size: 11px;">(Malogrado/roto)</small>
                                </label>
                            </div>
                        </div>
                    </div>

                    <!-- 3. Nombre del producto & 4. Presentación o envase -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="drewhub-label" for="almProducto">
                                <span>3. Nombre del producto (Escribe el nombre exacto):</span>
                            </label>
                            <input type="text" class="form-control drewhub-input" id="almProducto" required placeholder="Ej: Papa amarilla / Gaseosa Inca Kola 500ml / Tomate">
                        </div>
                        <div class="col-md-6">
                            <label class="drewhub-label" for="almPresentacion">
                                <span>4. Presentación o envase (Escribe cómo viene):</span>
                            </label>
                            <input type="text" class="form-control drewhub-input" id="almPresentacion" placeholder="Ej: Caja x12 unidades / Saco de 50 kg / Bandeja / Atado">
                        </div>
                    </div>

                    <!-- 5. Cantidad, 6. Unidad de medida, 7. Fecha de vencimiento -->
                    <div class="row g-3 mb-3">
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="almCantidad">
                                <span>5. Cantidad que entra o sale:</span>
                            </label>
                            <input type="number" step="any" min="0" class="form-control drewhub-input" id="almCantidad" required placeholder="Ej: 15">
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="almUnidad">
                                <span>6. Unidad de medida:</span>
                            </label>
                            <input type="text" class="form-control drewhub-input" id="almUnidad" required placeholder="Ej: Cajas (Kg, Unidades, Litros)" list="sugerenciasUnidadesAlmacen">
                            <datalist id="sugerenciasUnidadesAlmacen">
                                <option value="Cajas">
                                <option value="Kg">
                                <option value="Unidades">
                                <option value="Litros">
                                <option value="Sacos">
                                <option value="Bandejas">
                                <option value="Atados">
                                <option value="Botellas">
                                <option value="Platos">
                            </datalist>
                        </div>
                        <div class="col-sm-4">
                            <label class="drewhub-label" for="almFechaVencimiento">
                                <span>7. Fecha de vencimiento o caducidad:</span>
                            </label>
                            <input type="date" class="form-control drewhub-input" id="almFechaVencimiento">
                            <small class="text-muted" style="font-size: 11px;">(Déjalo en blanco si no aplica)</small>
                        </div>
                    </div>

                    <!-- 8. Proveedor o destino & 9. Costo o precio unitario -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-7">
                            <label class="drewhub-label" for="almProveedorDestino">
                                <span>8. Proveedor o destino (¿Quién lo trajo o hacia dónde va?):</span>
                            </label>
                            <input type="text" class="form-control drewhub-input" id="almProveedorDestino" placeholder="Ej: Distribuidora del Sur / Mercado Mayorista / Área de Cocina">
                        </div>
                        <div class="col-md-5">
                            <label class="drewhub-label" for="almPrecio">
                                <span>9. Costo o precio unitario (Opcional):</span>
                            </label>
                            <input type="number" step="any" min="0" class="form-control drewhub-input" id="almPrecio" placeholder="Ej: S/ 24.50">
                        </div>
                    </div>

                    <!-- 10. Notas adicionales -->
                    <div class="row g-3 mb-3">
                        <div class="col-12">
                            <label class="drewhub-label" for="almNotas">
                                <span>10. Notas adicionales (Escribe cualquier detalle importante):</span>
                            </label>
                            <textarea class="form-control drewhub-input" id="almNotas" rows="2" style="height: auto !important; min-height: 52px; padding: 10px 16px !important;" placeholder="Ej: Llegaron 2 tomates chancados, revisar primero"></textarea>
                        </div>
                    </div>

                    <!-- CALCULADORA INTELIGENTE DE MERMA Y RENDIMIENTO DE PAPAS Y COCINA -->
                    <div id="almacenCalculadoraRendimiento" class="p-3 rounded-4 mb-4 border" style="background: #f0fdf4; border-color: #bbf7d0 !important;">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <div class="fw-bold d-flex align-items-center gap-2" style="color: #166534; font-size: 13.5px;">
                                <i class="fa-solid fa-calculator text-success"></i> Sincronización con Cocina: Cálculo de Merma y Rendimiento de Papa
                            </div>
                            <span class="badge bg-white text-success border px-2 py-1" style="font-size: 11px; font-weight: 700;">45% Merma / 55% Útil</span>
                        </div>
                        <div class="row g-2 align-items-center" style="font-size: 12.5px;">
                            <div class="col-md-3">
                                <span class="text-muted d-block" style="font-size: 11px;">Peso Bruto Almacén:</span>
                                <strong id="calcAlmBrutoTxt" class="text-dark">50.00 kg (1 Saco)</strong>
                            </div>
                            <div class="col-md-3">
                                <span class="text-muted d-block" style="font-size: 11px;">Pelado (-28%) + Fritura (-17%):</span>
                                <span class="text-danger fw-bold">-45% merma neta</span>
                            </div>
                            <div class="col-md-3">
                                <span class="text-muted d-block" style="font-size: 11px;">Papa Frita Servible (55%):</span>
                                <strong id="calcAlmNetoTxt" class="text-success fw-bold">27.50 kg listos</strong>
                            </div>
                            <div class="col-md-3">
                                <span class="text-muted d-block" style="font-size: 11px;">Rendimiento Estimado:</span>
                                <span id="calcAlmPlatosTxt" class="badge rounded-pill px-2.5 py-1 fw-bold" style="background: #16a34a; color: #ffffff; font-size: 11.5px;">
                                    ~125 platos (220g)
                                </span>
                            </div>
                        </div>
                    </div>

                    <!-- BOTÓN GUARDAR REGISTRO -->
                    <div class="d-flex align-items-center justify-content-end gap-2 pt-1">
                        <button type="button" class="btn btn-outline-secondary px-3 py-2 d-none" id="btnCancelarEdicionAlmacen" onclick="cancelarEdicionAlmacen()" style="font-size: 13.5px; border-radius: 10px; font-weight: 600;">
                            <i class="fa-solid fa-xmark me-1"></i> Cancelar edición
                        </button>
                        <button type="submit" class="drewhub-btn-save px-4 py-2" id="btnGuardarAlmacen" style="font-size: 14.5px;">
                            <i class="fa-solid fa-floppy-disk me-1"></i> GUARDAR REGISTRO
                        </button>
                    </div>
                </form>

                <!-- TABLA DE MOVIMIENTOS REGISTRADOS EN ALMACÉN -->
                <div class="mt-2">
                    <div class="d-flex align-items-center justify-content-between mb-3">
                        <div class="fw-bold" style="font-size: 14.5px; color: #334155;">
                            <i class="fa-solid fa-clock-rotate-left me-1"></i> Movimientos Registrados en el Almacén
                        </div>
                        <button type="button" class="btn btn-sm btn-light border py-1 px-3" style="font-size: 12.5px; font-weight: 600;" onclick="cargarAlmacenMovimientosList()">
                            <i class="fa-solid fa-arrows-rotate"></i> Actualizar
                        </button>
                    </div>
                    <div class="table-responsive rounded-3 border" style="max-height: 270px; overflow-y: auto; background: #ffffff;">
                        <table class="table table-sm table-hover align-middle mb-0" style="font-size: 13px;">
                            <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 11.5px; text-transform: uppercase;">
                                <tr>
                                    <th class="py-2 px-3">Fecha</th>
                                    <th class="py-2 text-center">Acción</th>
                                    <th class="py-2">Producto</th>
                                    <th class="py-2">Presentación</th>
                                    <th class="py-2 text-end">Cantidad</th>
                                    <th class="py-2">Vencimiento</th>
                                    <th class="py-2">Proveedor / Destino</th>
                                    <th class="py-2 text-end">Precio U.</th>
                                    <th class="py-2 px-3">Notas</th>
                                    <th class="py-2 px-3 text-center">Acciones</th>
                                </tr>
                            </thead>
                            <tbody id="tbodyAlmacenList">
                                <tr><td colspan="10" class="text-center py-4 text-muted">Cargando movimientos de almacén...</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- FOOTER -->
                <div class="d-flex align-items-center justify-content-end pt-3 mt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL POPUP DE CONFIRMACIÓN DE GUARDADO -->
    <div class="modal fade" id="modalConfirmacionGuardadoAlmacen" tabindex="-1" aria-hidden="true" style="z-index: 1065;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 480px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #86efac; box-shadow: 0 25px 70px rgba(16, 185, 129, 0.22);">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 70px; height: 70px; border-radius: 50%; background: #dcfce7; color: #16a34a; font-size: 32px;">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h4 class="fw-bold mb-2" style="font-size: 21px; color: #0f172a;">¡Guardado con Éxito!</h4>
                <p class="text-secondary mb-3" style="font-size: 14px; line-height: 1.5;">
                    El movimiento ha sido registrado y guardado permanentemente en el sistema.
                </p>
                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13.5px;">
                    <div class="d-flex justify-content-between py-1 border-bottom">
                        <span class="text-muted">Acción:</span>
                        <span id="confModalTipo" class="badge bg-success">INGRESO</span>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom">
                        <span class="text-muted">Producto:</span>
                        <strong id="confModalProducto" class="text-dark">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom">
                        <span class="text-muted">Cantidad y Unidad:</span>
                        <strong id="confModalCantidad" class="text-primary">0</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Presentación / Envase:</span>
                        <strong id="confModalPresentacion" class="text-dark">-</strong>
                    </div>
                </div>
                <button type="button" class="drewhub-btn-save w-100 justify-content-center py-2" data-bs-dismiss="modal" style="font-size: 14.5px;">
                    <i class="fa-solid fa-check"></i> Aceptar y Continuar
                </button>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE CONFIRMACIÓN DE ELIMINACIÓN -->
    <div class="modal fade" id="modalConfirmarEliminacionAlmacen" tabindex="-1" aria-hidden="true" style="z-index: 1070;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #fca5a5; border-radius: 24px; box-shadow: 0 25px 70px rgba(220, 38, 38, 0.22); background: #ffffff;">
                <!-- Icono de Advertencia / Eliminar -->
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 72px; height: 72px; border-radius: 50%; background: #fee2e2; color: #dc2626; font-size: 30px;">
                    <i class="fa-solid fa-trash-can"></i>
                </div>
                
                <h4 class="fw-bold mb-2" style="font-size: 20px; color: #0f172a; letter-spacing: -0.3px;">¿Eliminar este registro?</h4>
                <p class="text-secondary mb-3" style="font-size: 13.5px; line-height: 1.5;">
                    Esta acción es irreversible y removerá el registro permanentemente del sistema.
                </p>

                <!-- Tarjeta con detalle del producto a eliminar -->
                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Producto:</span>
                        <strong id="modalEliminarNombreProd" class="text-dark">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Estado:</span>
                        <span class="text-danger fw-semibold"><i class="fa-solid fa-circle-dot me-1" style="font-size: 10px;"></i> Listo para eliminar</span>
                    </div>
                </div>

                <!-- Botones de Acción -->
                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-light border py-2 px-3 flex-fill" data-bs-dismiss="modal" style="border-radius: 12px; font-weight: 600; font-size: 14px; color: #64748b; background: #f8fafc;">
                        Cancelar
                    </button>
                    <button type="button" class="btn btn-danger py-2 px-3 flex-fill d-flex align-items-center justify-content-center gap-2" id="btnConfirmarEliminarAlmacen" style="border-radius: 12px; font-weight: 600; font-size: 14px; background: #dc2626; border-color: #dc2626; box-shadow: 0 4px 12px rgba(220, 38, 38, 0.25);">
                        <i class="fa-solid fa-trash-can"></i> Sí, Eliminar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE ÉXITO TRAS ELIMINAR -->
    <div class="modal fade" id="modalExitoEliminadoAlmacen" tabindex="-1" aria-hidden="true" style="z-index: 1075;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 400px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #86efac; border-radius: 22px; box-shadow: 0 20px 60px rgba(16, 185, 129, 0.18); background: #ffffff;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 62px; height: 62px; border-radius: 50%; background: #dcfce7; color: #16a34a; font-size: 28px;">
                    <i class="fa-solid fa-check"></i>
                </div>
                <h5 class="fw-bold mb-1" style="font-size: 19px; color: #0f172a;">Registro Eliminado</h5>
                <p class="text-secondary mb-3" style="font-size: 13px; line-height: 1.5;">
                    El movimiento ha sido eliminado permanentemente del sistema con éxito.
                </p>
                <button type="button" class="drewhub-btn-save w-100 justify-content-center py-2" data-bs-dismiss="modal" style="font-size: 14px; border-radius: 12px;">
                    Entendido
                </button>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL PARA CREAR NUEVA CATEGORÍA -->
    <div class="modal fade" id="modalCrearNuevaCategoria" tabindex="-1" aria-hidden="true" style="z-index: 1085;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content drewhub-modal-content py-4 px-4" style="border: 1.5px solid #93c5fd; border-radius: 24px; box-shadow: 0 25px 70px rgba(37, 99, 235, 0.22); background: #ffffff;">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div class="d-flex align-items-center gap-2">
                        <div class="d-flex align-items-center justify-content-center" style="width: 40px; height: 40px; border-radius: 12px; background: #eff6ff; color: #2563eb; font-size: 18px;">
                            <i class="fa-solid fa-layer-group"></i>
                        </div>
                        <div>
                            <h5 class="fw-bold mb-0" style="font-size: 18px; color: #0f172a;">Nueva Categoría</h5>
                            <small class="text-muted" style="font-size: 12px;">Guarda la categoría con su color distintivo</small>
                        </div>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 20px;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <form id="formModalCrearCategoriaRapida">
                    <div class="mb-3">
                        <label class="drewhub-label" for="modalCatRapidaNombre">Nombre de la Categoría</label>
                        <input type="text" class="form-control drewhub-input" id="modalCatRapidaNombre" placeholder="Ej. Pollos a la Brasa, Pastas, Bebidas..." required>
                    </div>

                    <div class="mb-4">
                        <label class="drewhub-label mb-2">Color Distintivo de la Categoría</label>
                        
                        <!-- Caja de previsualización de color activo -->
                        <div class="d-flex align-items-center justify-content-between p-2.5 rounded-4 border mb-3" style="background: #f8fafc; border: 1.5px solid #e2e8f0 !important;">
                            <div class="d-flex align-items-center gap-3">
                                <label for="modalCatRapidaColor" class="mb-0 position-relative" style="cursor: pointer;" title="Haz clic para personalizar con el selector">
                                    <div id="previewColorBox" style="width: 44px; height: 44px; border-radius: 12px; background: #f97316; box-shadow: 0 4px 12px rgba(0,0,0,0.15); border: 2.5px solid #ffffff; transition: transform 0.2s ease;"></div>
                                    <input type="color" id="modalCatRapidaColor" value="#f97316" style="position: absolute; opacity: 0; width: 0; height: 0; pointer-events: none;">
                                </label>
                                <div>
                                    <div class="fw-bold font-monospace text-dark" id="modalCatColorHex" style="font-size: 16px; letter-spacing: 0.5px;">#f97316</div>
                                    <small class="text-muted" style="font-size: 11.5px;">Color distintivo para la carta y filtros</small>
                                </div>
                            </div>
                            <label for="modalCatRapidaColor" class="btn btn-sm btn-light border py-1.5 px-3 fw-semibold text-secondary rounded-pill mb-0" style="font-size: 12px; cursor: pointer;">
                                <i class="fa-solid fa-eye-dropper me-1 text-primary"></i> Personalizar
                            </label>
                        </div>

                        <!-- Paleta de colores recomendados (swatches circulares) -->
                        <div class="d-flex align-items-center justify-content-between pt-1 px-1" id="swatchesColoresRapidos">
                            <button type="button" class="color-swatch-circle active" style="background: #f97316;" onclick="seleccionarColorRapido('#f97316', this)" title="Naranja"><i class="fa-solid fa-check"></i></button>
                            <button type="button" class="color-swatch-circle" style="background: #2563eb;" onclick="seleccionarColorRapido('#2563eb', this)" title="Azul"></button>
                            <button type="button" class="color-swatch-circle" style="background: #16a34a;" onclick="seleccionarColorRapido('#16a34a', this)" title="Verde"></button>
                            <button type="button" class="color-swatch-circle" style="background: #dc2626;" onclick="seleccionarColorRapido('#dc2626', this)" title="Rojo"></button>
                            <button type="button" class="color-swatch-circle" style="background: #8b5cf6;" onclick="seleccionarColorRapido('#8b5cf6', this)" title="Púrpura"></button>
                            <button type="button" class="color-swatch-circle" style="background: #ec4899;" onclick="seleccionarColorRapido('#ec4899', this)" title="Rosa"></button>
                            <button type="button" class="color-swatch-circle" style="background: #f59e0b;" onclick="seleccionarColorRapido('#f59e0b', this)" title="Ámbar"></button>
                            <button type="button" class="color-swatch-circle" style="background: #06b6d4;" onclick="seleccionarColorRapido('#06b6d4', this)" title="Celeste"></button>
                        </div>
                    </div>

                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn btn-light border py-2 px-3 flex-fill" data-bs-dismiss="modal" style="border-radius: 12px; font-weight: 600; font-size: 13.5px; color: #64748b;">
                            Cancelar
                        </button>
                        <button type="submit" class="drewhub-btn-save py-2 px-3 flex-fill justify-content-center" id="btnGuardarCategoriaRapida" style="border-radius: 12px; font-size: 13.5px;">
                            <i class="fa-solid fa-floppy-disk me-1"></i> Guardar Categoría
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE CONFIRMACIÓN DE ELIMINACIÓN DE PLATO -->
    <div class="modal fade" id="modalConfirmarEliminacionPlato" tabindex="-1" aria-hidden="true" style="z-index: 1070;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #fca5a5; border-radius: 24px; box-shadow: 0 25px 70px rgba(220, 38, 38, 0.22); background: #ffffff;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 72px; height: 72px; border-radius: 50%; background: #fee2e2; color: #dc2626; font-size: 30px;">
                    <i class="fa-solid fa-trash-can"></i>
                </div>
                
                <h4 class="fw-bold mb-2" style="font-size: 20px; color: #0f172a; letter-spacing: -0.3px;">¿Eliminar este plato?</h4>
                <p class="text-secondary mb-3" style="font-size: 13.5px; line-height: 1.5;">
                    Esta acción removerá el plato permanentemente de la carta y de la base de datos.
                </p>

                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Plato:</span>
                        <strong id="modalEliminarNombrePlato" class="text-dark">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Estado:</span>
                        <span class="text-danger fw-semibold"><i class="fa-solid fa-circle-dot me-1" style="font-size: 10px;"></i> Listo para eliminar</span>
                    </div>
                </div>

                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-light border py-2 px-3 flex-fill" data-bs-dismiss="modal" style="border-radius: 12px; font-weight: 600; font-size: 14px; color: #64748b; background: #f8fafc;">
                        Cancelar
                    </button>
                    <button type="button" class="btn btn-danger py-2 px-3 flex-fill d-flex align-items-center justify-content-center gap-2" id="btnConfirmarEliminarPlato" style="border-radius: 12px; font-weight: 600; font-size: 14px; background: #dc2626; border-color: #dc2626; box-shadow: 0 4px 12px rgba(220, 38, 38, 0.25);">
                        <i class="fa-solid fa-trash-can"></i> Sí, Eliminar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE CONFIRMACIÓN DE ELIMINACIÓN DE CATEGORÍA -->
    <div class="modal fade" id="modalConfirmarEliminacionCategoria" tabindex="-1" aria-hidden="true" style="z-index: 1070;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #fca5a5; border-radius: 24px; box-shadow: 0 25px 70px rgba(220, 38, 38, 0.22); background: #ffffff;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 72px; height: 72px; border-radius: 50%; background: #fee2e2; color: #dc2626; font-size: 30px;">
                    <i class="fa-solid fa-trash-can"></i>
                </div>
                
                <h4 class="fw-bold mb-2" style="font-size: 20px; color: #0f172a; letter-spacing: -0.3px;">¿Eliminar esta categoría?</h4>
                <p class="text-secondary mb-3" style="font-size: 13.5px; line-height: 1.5;">
                    Esta acción removerá la categoría permanentemente de la carta y de la base de datos.
                </p>

                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Categoría:</span>
                        <div class="d-flex align-items-center gap-2">
                            <span id="modalEliminarCatDot" class="badge rounded-pill" style="font-size: 8px;">●</span>
                            <strong id="modalEliminarNombreCat" class="text-dark">-</strong>
                        </div>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Estado:</span>
                        <span class="text-danger fw-semibold"><i class="fa-solid fa-circle-dot me-1" style="font-size: 10px;"></i> Lista para eliminar</span>
                    </div>
                </div>

                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-light border py-2 px-3 flex-fill" data-bs-dismiss="modal" style="border-radius: 12px; font-weight: 600; font-size: 14px; color: #64748b; background: #f8fafc;">
                        Cancelar
                    </button>
                    <button type="button" class="btn btn-danger py-2 px-3 flex-fill d-flex align-items-center justify-content-center gap-2" id="btnConfirmarEliminarCategoria" style="border-radius: 12px; font-weight: 600; font-size: 14px; background: #dc2626; border-color: #dc2626; box-shadow: 0 4px 12px rgba(220, 38, 38, 0.25);">
                        <i class="fa-solid fa-trash-can"></i> Sí, Eliminar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE ÉXITO DE CATEGORÍA -->
    <div class="modal fade" id="modalExitoCategoria" tabindex="-1" aria-hidden="true" style="z-index: 1075;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 400px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #86efac; border-radius: 22px; box-shadow: 0 20px 60px rgba(16, 185, 129, 0.18); background: #ffffff;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 62px; height: 62px; border-radius: 50%; background: #dcfce7; color: #16a34a; font-size: 28px;">
                    <i class="fa-solid fa-check"></i>
                </div>
                <h5 class="fw-bold mb-1" id="modalExitoCatTitulo" style="font-size: 19px; color: #0f172a;">¡Operación Exitosa!</h5>
                <p class="text-secondary mb-3" id="modalExitoCatMensaje" style="font-size: 13px; line-height: 1.5;">
                    La categoría ha sido procesada correctamente en la base de datos.
                </p>
                <button type="button" class="drewhub-btn-save w-100 justify-content-center py-2" data-bs-dismiss="modal" style="font-size: 14px; border-radius: 12px;">
                    Entendido
                </button>
            </div>
        </div>
    </div>

    <!-- 5. MODAL CLIENTES (CLI) -->
    <div class="modal fade" id="modalModClientes" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 920px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Directorio de Clientes</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Administra clientes para salón, delivery y comprobantes de pago</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <form id="formNuevoCliente" class="p-3 rounded-4 mb-4" style="background: #f8fafc; border: 1.5px solid #e2e8f0;">
                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label class="drewhub-label" for="cliNombres">Nombre Completo / Razón Social</label>
                            <input type="text" class="form-control drewhub-input" id="cliNombres" required placeholder="Ej. Juan Pérez">
                        </div>
                        <div class="col-sm-3">
                            <label class="drewhub-label" for="cliDoc">DNI / RUC</label>
                            <input type="text" class="form-control drewhub-input" id="cliDoc" placeholder="8 o 11 dígitos">
                        </div>
                        <div class="col-sm-3">
                            <label class="drewhub-label" for="cliTel">Teléfono Celular</label>
                            <input type="text" class="form-control drewhub-input" id="cliTel" placeholder="Ej. 987654321">
                        </div>
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-sm-12">
                            <label class="drewhub-label" for="cliDir">Dirección de Entrega / Domicilio</label>
                            <input type="text" class="form-control drewhub-input" id="cliDir" placeholder="Ej. Jr. Ancash 320, Huancayo">
                        </div>
                    </div>
                    <div class="d-flex justify-content-end">
                        <button type="submit" class="drewhub-btn-save">
                            <i class="fa-solid fa-user-plus"></i> Registrar Cliente
                        </button>
                    </div>
                </form>

                <div class="mt-2">
                    <div class="d-flex align-items-center justify-content-between mb-3">
                        <div class="fw-bold" style="font-size: 14.5px; color: #334155;">Clientes Registrados</div>
                        <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Sincronizado</span>
                    </div>
                    <div class="table-responsive" style="max-height: 250px; overflow-y: auto;">
                        <table class="table table-sm table-borderless align-middle mb-0" style="font-size: 13.5px;">
                            <thead style="border-bottom: 1.5px solid #f1f5f9; color: #94a3b8; font-size: 11.5px; text-transform: uppercase;">
                                <tr>
                                    <th class="py-2">Cliente</th>
                                    <th class="py-2">DNI / RUC</th>
                                    <th class="py-2">Teléfono</th>
                                    <th class="py-2">Dirección</th>
                                    <th class="py-2 text-center" style="width: 80px;">Acciones</th>
                                </tr>
                            </thead>
                            <tbody id="tbodyClientesList"></tbody>
                        </table>
                    </div>
                </div>

                <div class="d-flex align-items-center justify-content-end pt-3 mt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE CONFIRMACIÓN DE ELIMINACIÓN DE CLIENTE -->
    <div class="modal fade" id="modalConfirmarEliminacionCliente" tabindex="-1" aria-hidden="true" style="z-index: 1070;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #fca5a5; border-radius: 24px; box-shadow: 0 25px 70px rgba(220, 38, 38, 0.22); background: #ffffff;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 72px; height: 72px; border-radius: 50%; background: #fee2e2; color: #dc2626; font-size: 30px;">
                    <i class="fa-solid fa-trash-can"></i>
                </div>
                
                <h4 class="fw-bold mb-2" style="font-size: 20px; color: #0f172a; letter-spacing: -0.3px;">¿Eliminar este cliente?</h4>
                <p class="text-secondary mb-3" style="font-size: 13.5px; line-height: 1.5;">
                    Esta acción removerá el cliente permanentemente del directorio y de la base de datos.
                </p>

                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Cliente:</span>
                        <strong id="modalEliminarNombreCliente" class="text-dark">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">DNI / RUC:</span>
                        <strong id="modalEliminarDocCliente" class="text-dark">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Estado:</span>
                        <span class="text-danger fw-semibold"><i class="fa-solid fa-circle-dot me-1" style="font-size: 10px;"></i> Listo para eliminar</span>
                    </div>
                </div>

                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-light border py-2 px-3 flex-fill" data-bs-dismiss="modal" style="border-radius: 12px; font-weight: 600; font-size: 14px; color: #64748b; background: #f8fafc;">
                        Cancelar
                    </button>
                    <button type="button" class="btn btn-danger py-2 px-3 flex-fill d-flex align-items-center justify-content-center gap-2" id="btnConfirmarEliminarCliente" style="border-radius: 12px; font-weight: 600; font-size: 14px; background: #dc2626; border-color: #dc2626; box-shadow: 0 4px 12px rgba(220, 38, 38, 0.25);">
                        <i class="fa-solid fa-trash-can"></i> Sí, Eliminar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- 6. MODAL METODOS DE PAGO (PAY) -->
    <div class="modal fade" id="modalModMetodosPago" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 860px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Métodos de Pago Habilitados</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Activa o desactiva canales de cobro para caja y terminales en tiempo real</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div class="row g-3">
                    <div class="col-sm-6">
                        <div class="p-3 rounded-4 border d-flex justify-content-between align-items-center bg-white shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 44px; height: 44px; border-radius: 12px; background: #ecfdf5; color: #10b981; display: flex; align-items: center; justify-content: center; font-size: 20px;">
                                    <i class="fa-solid fa-money-bill-wave"></i>
                                </div>
                                <div>
                                    <div class="fw-bold text-dark fs-6">Efectivo (Soles)</div>
                                    <small class="text-muted">Cobro directo en caja</small>
                                </div>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <span id="badgePayEfectivo" class="badge-drewhub-active">ACTIVO</span>
                                <div class="form-check form-switch fs-4 mb-0"><input class="form-check-input" type="checkbox" checked onchange="toggleMetodoPago(this, 'badgePayEfectivo')"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-sm-6">
                        <div class="p-3 rounded-4 border d-flex justify-content-between align-items-center bg-white shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 44px; height: 44px; border-radius: 12px; background: #f5f3ff; color: #7c3aed; display: flex; align-items: center; justify-content: center; font-size: 20px;">
                                    <i class="fa-solid fa-mobile-screen"></i>
                                </div>
                                <div>
                                    <div class="fw-bold text-dark fs-6">Yape (BCP)</div>
                                    <small class="text-muted">Billetera digital QR</small>
                                </div>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <span id="badgePayYape" class="badge-drewhub-active">ACTIVO</span>
                                <div class="form-check form-switch fs-4 mb-0"><input class="form-check-input" type="checkbox" checked onchange="toggleMetodoPago(this, 'badgePayYape')"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-sm-6">
                        <div class="p-3 rounded-4 border d-flex justify-content-between align-items-center bg-white shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 44px; height: 44px; border-radius: 12px; background: #e0f2fe; color: #0284c7; display: flex; align-items: center; justify-content: center; font-size: 20px;">
                                    <i class="fa-solid fa-mobile-screen"></i>
                                </div>
                                <div>
                                    <div class="fw-bold text-dark fs-6">Plin (Interbank/BBVA)</div>
                                    <small class="text-muted">Billetera digital QR</small>
                                </div>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <span id="badgePayPlin" class="badge-drewhub-active">ACTIVO</span>
                                <div class="form-check form-switch fs-4 mb-0"><input class="form-check-input" type="checkbox" checked onchange="toggleMetodoPago(this, 'badgePayPlin')"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-sm-6">
                        <div class="p-3 rounded-4 border d-flex justify-content-between align-items-center bg-white shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 44px; height: 44px; border-radius: 12px; background: #fff7ed; color: #ea580c; display: flex; align-items: center; justify-content: center; font-size: 20px;">
                                    <i class="fa-solid fa-credit-card"></i>
                                </div>
                                <div>
                                    <div class="fw-bold text-dark fs-6">Tarjeta POS</div>
                                    <small class="text-muted">Débito y crédito</small>
                                </div>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <span id="badgePayPOS" class="badge-drewhub-active">ACTIVO</span>
                                <div class="form-check form-switch fs-4 mb-0"><input class="form-check-input" type="checkbox" checked onchange="toggleMetodoPago(this, 'badgePayPOS')"></div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-4 mt-4 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-3 py-2" style="font-size: 12px; font-weight: 600;">Cambios guardados automáticamente</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Listo</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 7. MODAL DEUDORES / FIADOS (DEU) -->
    <div class="modal fade" id="modalModDeudores" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 940px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Cuentas por Cobrar (Deudores y Fiados)</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Seguimiento y registro de abonos a cuentas pendientes</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div id="alertFeedbackDeudores" class="alert d-none mb-3 py-2 px-3 rounded-4 fw-bold shadow-sm" style="font-size: 13.5px;" role="alert"></div>

                <div class="table-responsive rounded-4 border bg-white shadow-sm" style="max-height: 340px; overflow-y: auto;">
                    <table class="table table-hover align-middle mb-0" style="font-size: 14px;">
                        <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 12px; text-transform: uppercase;">
                            <tr>
                                <th class="py-3 px-3">Cliente</th>
                                <th class="py-3 px-3">Teléfono</th>
                                <th class="py-3 px-3">Estado / Deuda</th>
                                <th class="py-3 px-3">Detalle</th>
                                <th class="py-3 px-3 text-center">Acción</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyDeudoresList"></tbody>
                    </table>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 mt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Sincronizado</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 8. MODAL PAGOS RÁPIDOS (S/.) -->
    <div class="modal fade" id="modalModPagosRapidos" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 840px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Botones de Cobro Rápido en Efectivo</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Atajos de billetes y denominaciones sugeridas en el terminal de caja</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div class="p-4 rounded-4 text-center mb-3" style="background: #f8fafc; border: 1.5px solid #e2e8f0;">
                    <p class="text-muted fw-semibold mb-3" style="font-size: 14px;">Denominaciones activas en el módulo de facturación rápida:</p>
                    <div class="d-flex flex-wrap gap-3 justify-content-center">
                        <button type="button" class="btn fw-bold px-4 py-3 rounded-4 shadow-sm" style="background: #ffffff; border: 1.5px solid #cbd5e1; font-size: 16px; color: #0f172a; min-width: 100px;">S/ 10</button>
                        <button type="button" class="btn fw-bold px-4 py-3 rounded-4 shadow-sm" style="background: #ffffff; border: 1.5px solid #cbd5e1; font-size: 16px; color: #0f172a; min-width: 100px;">S/ 20</button>
                        <button type="button" class="btn fw-bold px-4 py-3 rounded-4 shadow-sm" style="background: #ffffff; border: 1.5px solid #cbd5e1; font-size: 16px; color: #0f172a; min-width: 100px;">S/ 50</button>
                        <button type="button" class="btn fw-bold px-4 py-3 rounded-4 shadow-sm" style="background: #ffffff; border: 1.5px solid #cbd5e1; font-size: 16px; color: #0f172a; min-width: 100px;">S/ 100</button>
                        <button type="button" class="btn fw-bold px-4 py-3 rounded-4 shadow-sm" style="background: #ffffff; border: 1.5px solid #cbd5e1; font-size: 16px; color: #0f172a; min-width: 100px;">S/ 200</button>
                        <button type="button" class="btn fw-bold px-4 py-3 rounded-4 shadow-sm" style="background: #10b981; border: none; font-size: 16px; color: #ffffff;">Monto Exacto</button>
                    </div>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Sincronizado con Terminal POS</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Listo</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 9. MODAL SUCURSALES Y CAJAS (CAJ) -->
    <div class="modal fade" id="modalModCajas" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 860px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Sucursales, Cajas y Cobros en Salón</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Control de comandas enviadas a caja, cobro directo e impresión de boletas</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <!-- SECCIÓN COBROS PENDIENTES DE MESAS / CLIENTES -->
                <div class="mb-4">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <span class="fw-bold text-dark" style="font-size: 15px;">
                            <i class="fa-solid fa-receipt me-1.5 text-danger"></i> Comandas Pendientes de Cobro y Boleta
                        </span>
                        <span class="badge bg-danger rounded-pill px-2.5 py-1" id="badgeCajaTotalPendientes">0 pendientes</span>
                    </div>
                    <div class="table-responsive rounded-4 border bg-white shadow-sm" style="max-height: 280px; overflow-y: auto;">
                        <table class="table table-hover align-middle mb-0" style="font-size: 13.5px;">
                            <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 11.5px; text-transform: uppercase;">
                                <tr>
                                    <th class="py-2.5 px-3">Mesa</th>
                                    <th class="py-2.5">Cliente / DNI / Cel</th>
                                    <th class="py-2.5">Platos Pedidos</th>
                                    <th class="py-2.5">Método</th>
                                    <th class="py-2.5 text-end">Total</th>
                                    <th class="py-2.5 px-3 text-center">Acción</th>
                                </tr>
                            </thead>
                            <tbody id="tbodyCajaComandasPendientes">
                                <tr><td colspan="6" class="text-center py-4 text-muted">No hay comandas pendientes de cobro en caja.</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="d-flex flex-column gap-3 mb-4">
                    <div class="p-4 rounded-4 border d-flex justify-content-between align-items-center bg-white shadow-sm" style="border-color: #e2e8f0 !important;">
                        <div>
                            <div class="fw-bold fs-5 text-dark">Caja 01 - Salón Principal</div>
                            <small class="text-muted">Turno Mañana / Tarde · Cajero Asignado</small><br>
                            <span id="badgeCaja1" class="badge-drewhub-active mt-2">
                                ABIERTA (Fondo: S/ 350.00)
                            </span>
                        </div>
                        <button id="btnCaja1" class="btn btn-outline-danger rounded-pill fw-bold px-4 py-2 fs-6 shadow-sm" onclick="toggleCaja(this, 'badgeCaja1', 1)">
                            <i class="fa-solid fa-lock me-1"></i> Cerrar Caja
                        </button>
                    </div>

                    <div class="p-4 rounded-4 border d-flex justify-content-between align-items-center bg-white shadow-sm" style="border-color: #e2e8f0 !important;">
                        <div>
                            <div class="fw-bold fs-5 text-dark">Caja 02 - Delivery & Kiosko</div>
                            <small class="text-muted">Despacho de pedidos telefónicos y web</small><br>
                            <span id="badgeCaja2" class="badge-drewhub-active mt-2">
                                ABIERTA (Fondo: S/ 180.00)
                            </span>
                        </div>
                        <button id="btnCaja2" class="btn btn-outline-danger rounded-pill fw-bold px-4 py-2 fs-6 shadow-sm" onclick="toggleCaja(this, 'badgeCaja2', 2)">
                            <i class="fa-solid fa-lock me-1"></i> Cerrar Caja
                        </button>
                    </div>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Sincronizado</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 10. MODAL SALONES Y MESAS (MES) -->
    <div class="modal fade" id="modalModMesas" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 860px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Gestión de Salones y Pisos</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Configura los salones de tu restaurante y define la cantidad de mesas enumeradas</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <!-- Formulario de Registro / Edición de Salón -->
                <div class="p-3 mb-4 rounded-4" style="background: #f8fafc; border: 1.5px solid #e2e8f0;">
                    <form id="formGestionSalon" onsubmit="guardarSalonForm(event)">
                        <input type="hidden" id="gestionSalonId" value="">
                        <div class="row g-3 align-items-end">
                            <div class="col-sm-6">
                                <label class="drewhub-label" for="gestionSalonNombre">Nombre del Salón o Piso</label>
                                <input type="text" class="form-control drewhub-input" id="gestionSalonNombre" required placeholder="Ej. Piso 1, Piso 2, Terraza, VIP">
                            </div>
                            <div class="col-sm-3">
                                <label class="drewhub-label" for="gestionSalonCantidad">Cantidad de Mesas</label>
                                <input type="number" class="form-control drewhub-input" id="gestionSalonCantidad" min="1" max="100" required placeholder="Ej. 10">
                            </div>
                            <div class="col-sm-3 d-flex gap-2">
                                <button type="submit" class="btn btn-success fw-bold w-100 py-2.5 rounded-pill" id="btnGuardarSalon" style="font-size: 13px;">
                                    <i class="fa-solid fa-plus me-1"></i> Guardar
                                </button>
                                <button type="button" class="btn btn-light border fw-bold py-2.5 px-3 rounded-pill d-none" id="btnCancelarEdicionSalon" onclick="cancelarEdicionSalon()" style="font-size: 13px;" title="Cancelar edición">
                                    <i class="fa-solid fa-xmark"></i>
                                </button>
                            </div>
                        </div>
                    </form>
                </div>

                <!-- Lista de Salones Activos -->
                <div class="d-flex align-items-center justify-content-between mb-2">
                    <span class="fw-bold text-dark" style="font-size: 13.5px;">Salones Registrados en el Sistema</span>
                    <span class="badge bg-light text-muted border" id="badgeModalSalonesCount">0 salones</span>
                </div>

                <div class="table-responsive rounded-3 border" style="max-height: 280px; overflow-y: auto; background: #ffffff;">
                    <table class="table table-hover align-middle mb-0" style="font-size: 13px;">
                        <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 11.5px; text-transform: uppercase;">
                            <tr>
                                <th class="py-2.5 px-3">Salón / Piso</th>
                                <th class="py-2.5 text-center" style="width: 170px;">Mesas Enumeradas</th>
                                <th class="py-2.5 text-end px-3" style="width: 180px;">Acciones</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyGestionSalones">
                            <tr><td colspan="3" class="text-center py-4 text-muted">Cargando salones...</td></tr>
                        </tbody>
                    </table>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 mt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <small class="text-muted"><i class="fa-solid fa-circle-info me-1 text-primary"></i>Las mesas se enumeran automáticamente en orden correlativo (01, 02, 03...)</small>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- VENTANA FLOTANTE DE CONFIRMACIÓN PARA ELIMINAR SALÓN -->
    <div class="modal fade" id="modalConfirmarEliminacionSalon" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 420px;">
            <div class="modal-content drewhub-modal-content text-center p-4">
                <div class="d-flex align-items-center justify-content-center mx-auto mb-3" 
                     style="width: 56px; height: 56px; border-radius: 50%; background: #fee2e2; color: #dc2626; font-size: 24px;">
                    <i class="fa-solid fa-trash-can"></i>
                </div>
                
                <h4 class="fw-bold mb-2" style="font-size: 20px; color: #0f172a; letter-spacing: -0.3px;">¿Eliminar este salón?</h4>
                <p class="text-secondary mb-3" style="font-size: 13.5px; line-height: 1.5;">
                    Esta acción removerá el salón y todas sus mesas asociadas de la base de datos.
                </p>

                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Salón:</span>
                        <strong id="modalEliminarNombreSalon" class="text-dark">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Estado:</span>
                        <span class="text-danger fw-semibold"><i class="fa-solid fa-circle-dot me-1" style="font-size: 10px;"></i> Listo para eliminar</span>
                    </div>
                </div>

                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-light border py-2 px-3 flex-fill" data-bs-dismiss="modal" style="border-radius: 12px; font-weight: 600; font-size: 14px; color: #64748b; background: #f8fafc;">
                        Cancelar
                    </button>
                    <button type="button" class="btn btn-danger py-2 px-3 flex-fill" id="btnConfirmarEliminarSalon" style="border-radius: 12px; font-weight: 600; font-size: 14px; background: #dc2626; border: none;">
                        <i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- 11. MODAL CENTRAL DE DELIVERY (DEL) -->
    <div class="modal fade" id="modalModDelivery" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 940px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Central de Despacho Delivery</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Monitoreo de pedidos en ruta, repartidores y tiempos de entrega</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div class="table-responsive rounded-4 border bg-white shadow-sm mb-3">
                    <table class="table table-hover align-middle mb-0" style="font-size: 13.5px;">
                        <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 12px; text-transform: uppercase;">
                            <tr>
                                <th class="py-3 px-3">Pedido</th>
                                <th class="py-3 px-3">Cliente</th>
                                <th class="py-3 px-3">Destino</th>
                                <th class="py-3 px-3">Motorizado</th>
                                <th class="py-3 px-3 text-end">Estado</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="py-3 px-3 fw-bold text-primary">#1008</td>
                                <td class="py-3 px-3 fw-bold text-dark">Alex Misael Gallegos</td>
                                <td class="py-3 px-3 text-muted">Carretera Central PE-3S</td>
                                <td class="py-3 px-3"><span class="badge bg-light text-dark border px-2 py-1"><i class="fa-solid fa-motorcycle me-1 text-warning"></i> Juan Pérez</span></td>
                                <td class="py-3 px-3 text-end"><span class="badge bg-warning text-dark px-3 py-2 rounded-pill fw-bold">En camino</span></td>
                            </tr>
                            <tr>
                                <td class="py-3 px-3 fw-bold text-primary">#1009</td>
                                <td class="py-3 px-3 fw-bold text-dark">María Sánchez</td>
                                <td class="py-3 px-3 text-muted">Av. Ferrocarril 412</td>
                                <td class="py-3 px-3"><span class="badge bg-light text-dark border px-2 py-1"><i class="fa-solid fa-motorcycle me-1 text-primary"></i> Pedro Ramos</span></td>
                                <td class="py-3 px-3 text-end"><span class="badge bg-primary px-3 py-2 rounded-pill fw-bold">Asignado</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Monitoreo en Tiempo Real</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 12. MODAL REPORTES (REP) -->
    <div class="modal fade" id="modalModReportes" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 860px;">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Centro de Reportes y Cierres de Ventas</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Exporta información financiera, auditorías y métricas del restaurante</small>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div class="row g-3 mb-4">
                    <div class="col-sm-4">
                        <div class="p-4 rounded-4 border bg-white h-100 d-flex flex-column justify-content-between text-center shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div>
                                <div style="width: 50px; height: 50px; border-radius: 14px; background: #ecfdf5; color: #10b981; display: inline-flex; align-items: center; justify-content: center; font-size: 24px; margin-bottom: 14px;">
                                    <i class="fa-solid fa-file-excel"></i>
                                </div>
                                <h6 class="fw-bold text-dark mb-1">Ventas del Día</h6>
                                <p class="text-muted small mb-3">Descarga detallada de pedidos y cobros en formato Excel</p>
                            </div>
                            <button class="btn btn-sm btn-outline-success rounded-pill fw-bold py-2" onclick="alert('Descargando reporte de ventas en Excel...')">
                                Exportar .xlsx
                            </button>
                        </div>
                    </div>

                    <div class="col-sm-4">
                        <div class="p-4 rounded-4 border bg-white h-100 d-flex flex-column justify-content-between text-center shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div>
                                <div style="width: 50px; height: 50px; border-radius: 14px; background: #fef2f2; color: #ef4444; display: inline-flex; align-items: center; justify-content: center; font-size: 24px; margin-bottom: 14px;">
                                    <i class="fa-solid fa-file-pdf"></i>
                                </div>
                                <h6 class="fw-bold text-dark mb-1">Cierre Z Diario</h6>
                                <p class="text-muted small mb-3">Arqueo fiscal consolidado listo para imprimir en PDF</p>
                            </div>
                            <button class="btn btn-sm btn-outline-danger rounded-pill fw-bold py-2" onclick="alert('Generando Cierre Z del Día en PDF...')">
                                Imprimir PDF
                            </button>
                        </div>
                    </div>

                    <div class="col-sm-4">
                        <div class="p-4 rounded-4 border bg-white h-100 d-flex flex-column justify-content-between text-center shadow-sm" style="border-color: #e2e8f0 !important;">
                            <div>
                                <div style="width: 50px; height: 50px; border-radius: 14px; background: #eff6ff; color: #0052ff; display: inline-flex; align-items: center; justify-content: center; font-size: 24px; margin-bottom: 14px;">
                                    <i class="fa-solid fa-ranking-star"></i>
                                </div>
                                <h6 class="fw-bold text-dark mb-1">Platos Más Vendidos</h6>
                                <p class="text-muted small mb-3">Ranking de popularidad y rotación de tu carta</p>
                            </div>
                            <button class="btn btn-sm btn-outline-primary rounded-pill fw-bold py-2" onclick="alert('Consultando ranking de platos más vendidos...')">
                                Ver Ranking
                            </button>
                        </div>
                    </div>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-2 py-1" style="font-size: 11px; font-weight: 600;">Reportes Generados en Tiempo Real</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL MESA REDISEÑADO DREWHUB (ELEGANTE, SUAVE Y SIN ESTRÉS VISUAL) -->
    <div class="modal fade" id="modalMesa" tabindex="-1" aria-hidden="true" style="z-index: 1075;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content mesa-modal-card">
                <div class="mesa-modal-header">
                    <div class="d-flex align-items-center gap-3">
                        <div style="width: 44px; height: 44px; border-radius: 14px; background: #f8fafc; border: 1.5px solid #e2e8f0; display: flex; align-items: center; justify-content: center; font-size: 18px; color: #334155;">
                            <i class="fa-solid fa-chair"></i>
                        </div>
                        <div>
                            <h4 class="mb-0 fw-bold" id="modalMesaTitulo" style="color: #0f172a; font-size: 20px; letter-spacing: -0.3px;">Mesa 01</h4>
                            <small class="text-muted fw-semibold" style="font-size: 12.5px;">Gestión de Comanda y Turno</small>
                        </div>
                    </div>
                    <button type="button" class="btn btn-sm text-secondary p-1" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 20px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div class="modal-body p-4 text-center">
                    <!-- BADGE DE ESTADO SUAVE -->
                    <div id="mesaModalEstadoBadge" class="mb-4"></div>

                    <!-- BOTÓN HERO COMANDA -->
                    <div class="mb-3 d-flex flex-column gap-2">
                        <c:if test="${rolUsuarioActivo != 'Cajero'}">
                        <button type="button" class="btn-comanda-hero" onclick="abrirModalTomarPedidoMesa()">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(255, 255, 255, 0.2); display: flex; align-items: center; justify-content: center; font-size: 18px;">
                                    <i class="fa-solid fa-receipt"></i>
                                </div>
                                <div class="text-start">
                                    <div style="font-weight: 800; font-size: 15px; line-height: 1.2;">Tomar Pedido / Comanda</div>
                                    <div style="font-size: 12px; opacity: 0.88; font-weight: 500;">Añadir platos a esta mesa</div>
                                </div>
                            </div>
                            <i class="fa-solid fa-arrow-right" style="font-size: 15px; opacity: 0.85;"></i>
                        </button>
                        </c:if>

                        <c:if test="${rolUsuarioActivo == 'Cajero' or rolUsuarioActivo == 'Admin' or rolUsuarioActivo == 'Administrador'}">
                        <button type="button" onclick="abrirModalCobroCaja()" style="width: 100%; border: none; border-radius: 14px; padding: 14px 18px; background: linear-gradient(135deg, #16a34a, #15803d); color: #fff; display: flex; align-items: center; justify-content: space-between; cursor: pointer; box-shadow: 0 6px 16px rgba(22,163,74,0.28);">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 40px; height: 40px; border-radius: 10px; background: rgba(255,255,255,0.2); display: flex; align-items: center; justify-content: center; font-size: 18px;">
                                    <i class="fa-solid fa-cash-register"></i>
                                </div>
                                <div class="text-start">
                                    <div style="font-weight: 800; font-size: 15px; line-height: 1.2;">Cobrar Mesa / Emitir Ticket</div>
                                    <div style="font-size: 12px; opacity: 0.9;">DNI, Efectivo / Tarjeta / Yape y liberar mesa</div>
                                </div>
                            </div>
                            <i class="fa-solid fa-arrow-right" style="font-size: 15px;"></i>
                        </button>
                        </c:if>
                    </div>

                    <!-- SELECTOR DE ESTADOS SUAVE -->
                    <div class="mb-2 text-start">
                        <small class="text-uppercase fw-bold text-muted" style="font-size: 11px; letter-spacing: 0.5px;">Cambiar disponibilidad</small>
                    </div>
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <button type="button" class="btn-state-card btn-state-libre" id="btnMesaMarcarLibre" onclick="cambiarEstadoMesa(mesaSeleccionadaId, 'libre')">
                            <i class="fa-solid fa-circle-check"></i>
                            <span>Disponible (Libre)</span>
                        </button>
                        <button type="button" class="btn-state-card btn-state-ocupada" id="btnMesaMarcarOcupada" onclick="cambiarEstadoMesa(mesaSeleccionadaId, 'ocupada')">
                            <i class="fa-solid fa-user-group"></i>
                            <span>Ocupada</span>
                        </button>
                    </div>
                </div>

                <div class="d-flex align-items-center justify-content-between py-3 px-4" style="background: #f8fafc; border-top: 1px solid #f1f5f9;">
                    <span class="text-muted" style="font-size: 12px;"><i class="fa-solid fa-bolt me-1 text-warning"></i> Sincronizado en tiempo real</span>
                    <button type="button" class="btn btn-sm btn-light border text-secondary fw-semibold px-3 py-1.5" data-bs-dismiss="modal" style="border-radius: 10px; font-size: 12.5px;">
                        Cerrar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL DE GENERACIÓN DE CÓDIGO QR PARA EL CLIENTE -->
    <div class="modal fade" id="modalQRMesaCliente" tabindex="-1" aria-hidden="true" style="z-index: 1085;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content text-center p-4 border-0 shadow-lg" style="border-radius: 26px; background: #ffffff;">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div class="d-flex align-items-center gap-2">
                        <div style="width: 38px; height: 38px; border-radius: 12px; background: #ecfdf5; color: #10b981; display: flex; align-items: center; justify-content: center; font-size: 18px;">
                            <i class="fa-solid fa-qrcode"></i>
                        </div>
                        <div class="text-start">
                            <h5 class="mb-0 fw-bold" id="qrMesaModalTitulo" style="color: #0f172a; font-size: 18px;">QR Mesa 01</h5>
                            <small class="text-muted fw-semibold" style="font-size: 12px;">El cliente escanea con su celular</small>
                        </div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="p-3 my-2 bg-light rounded-4 border d-inline-block shadow-sm position-relative">
                    <img id="qrMesaImagen" src="" alt="QR Mesa" style="width: 220px; height: 220px; object-fit: contain; border-radius: 12px;" />
                    <div id="qrMesaSpinner" class="position-absolute top-50 start-50 translate-middle">
                        <i class="fa-solid fa-spinner fa-spin text-primary" style="font-size: 32px;"></i>
                    </div>
                </div>

                <div class="mt-3 text-start bg-slate-50 p-3 rounded-3 border" style="background: #f8fafc;">
                    <div class="d-flex align-items-center gap-2 mb-1.5">
                        <i class="fa-solid fa-circle-info text-primary" style="font-size: 14px;"></i>
                        <span class="fw-bold text-dark" style="font-size: 12.5px;">Flujo de Comanda Digital:</span>
                    </div>
                    <ul class="mb-0 text-muted ps-3" style="font-size: 11.5px; line-height: 1.5;">
                        <li>El cliente escanea y completa: <strong>Nombre, DNI y Celular</strong>.</li>
                        <li>Elige sus platos y visualiza el total a pagar en tiempo real.</li>
                        <li>Al pedir, la solicitud llega a la pantalla del <strong>Mozo</strong> para confirmación y luego a <strong>Cocina</strong>.</li>
                    </ul>
                </div>

                <div class="mt-3 d-flex gap-2">
                    <button type="button" class="btn btn-outline-primary flex-fill rounded-pill py-2 fw-bold" style="font-size: 12.5px;" onclick="copiarEnlaceMesaQR()">
                        <i class="fa-solid fa-link me-1"></i> Copiar Link
                    </button>
                    <button type="button" class="btn btn-success flex-fill rounded-pill py-2 fw-bold text-white" style="font-size: 12.5px;" onclick="probarEnlaceMesaQR()">
                        <i class="fa-solid fa-arrow-up-right-from-square me-1"></i> Abrir Carta
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL DE CONFIRMACIÓN DEL MOZO: PEDIDO RECIBIDO POR QR -->
    <div class="modal fade" id="modalConfirmarPedidoQRMozo" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" style="z-index: 1095;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 480px;">
            <div class="modal-content p-4 border-0 shadow-lg text-center" style="border-radius: 26px; border: 2px solid #3b82f6 !important;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 70px; height: 70px; border-radius: 50%; background: #eff6ff; color: #2563eb; font-size: 30px;">
                    <i class="fa-solid fa-bell"></i>
                </div>
                <h4 class="fw-bold mb-1" style="color: #0f172a;" id="confirmarQRMozoTitulo">¡Nuevo Pedido QR de Mesa 01!</h4>
                <p class="text-muted mb-3" style="font-size: 13px;">El cliente ha enviado su solicitud. Revisa los datos antes de enviarla a cocina.</p>

                <div class="text-start bg-light p-3 rounded-3 border mb-3" style="font-size: 13px;">
                    <div class="d-flex justify-content-between mb-1">
                        <span class="text-muted">Cliente:</span>
                        <strong class="text-dark" id="confirmarQRMozoCliente">-</strong>
                    </div>
                    <div class="d-flex justify-content-between mb-1">
                        <span class="text-muted">DNI / Celular:</span>
                        <span class="text-dark fw-semibold" id="confirmarQRMozoDniCel">-</span>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Mesa:</span>
                        <span class="badge bg-primary text-white" id="confirmarQRMozoMesa">-</span>
                    </div>
                    <div class="border-top pt-2 mt-2">
                        <span class="text-muted d-block mb-1">Platos solicitados:</span>
                        <div class="fw-bold text-dark p-2 bg-white rounded border" id="confirmarQRMozoProductos" style="font-size: 13.5px; line-height: 1.4;">-</div>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mt-3 pt-2 border-top">
                        <span class="fw-bold text-muted" style="font-size: 14px;">Total a pagar:</span>
                        <span class="fw-bold text-success fs-5" id="confirmarQRMozoTotal">S/ 0.00</span>
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <button type="button" class="btn btn-light border flex-fill py-2.5 rounded-pill fw-bold text-secondary" data-bs-dismiss="modal">
                        Cancelar
                    </button>
                    <button type="button" class="btn btn-success flex-fill py-2.5 rounded-pill fw-bold text-white shadow" id="btnMozoAprobarQR" onclick="aprobarPedidoQRParaCocina()">
                        <i class="fa-solid fa-paper-plane me-1"></i> Enviar a Cocina
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL DE TOMAR PEDIDO / COMANDA CON CARTA Y CATEGORÍAS REGISTRADAS -->
    <div class="modal fade" id="modalTomarPedido" tabindex="-1" aria-hidden="true" style="z-index: 1080;">
        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable" style="max-width: 1100px;">
            <div class="modal-content drewhub-modal-content p-0" style="overflow: hidden; border-radius: 26px;">
                
                <!-- Encabezado del Modal de Comanda -->
                <div class="d-flex align-items-center justify-content-between p-3 px-4 bg-white border-bottom" style="border-color: #f1f5f9 !important;">
                    <div class="d-flex align-items-center gap-3">
                        <div style="width: 44px; height: 44px; border-radius: 14px; background: #eff6ff; color: #2563eb; display: flex; align-items: center; justify-content: center; font-size: 20px;">
                            <i class="fa-solid fa-receipt"></i>
                        </div>
                        <div>
                            <div class="d-flex align-items-center gap-2">
                                <h4 class="mb-0 fw-bold" id="comandaModalMesaTitulo" style="font-size: 20px; color: #0f172a;">Tomar Pedido - Mesa</h4>
                                <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2.5 py-1 fw-bold" style="font-size: 11px;">
                                    <i class="fa-solid fa-circle-dot me-1" style="font-size: 8px;"></i> Comanda en Vivo
                                </span>
                            </div>
                            <small class="text-muted" style="font-size: 12.5px;">Selecciona platos de la carta por categoría y envíalos directamente a cocina</small>
                        </div>
                    </div>
                    <button type="button" class="btn btn-sm text-secondary p-1" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <!-- Cuerpo: 2 Columnas (Izquierda: Carta y Categorías / Derecha: Resumen de Comanda) -->
                <div class="modal-body p-0">
                    <div class="row g-0" style="min-height: 480px;">
                        
                        <!-- Columna Izquierda: Carta de Platos y Filtros de Categoría -->
                        <div class="col-lg-7 col-md-12 p-3 p-md-4 border-end" style="border-color: #f1f5f9 !important; background: #f8fafc;">
                            
                            <!-- Barra de Categorías Registradas (Pills Horizontales) -->
                            <div class="d-flex align-items-center gap-2 mb-3 overflow-x-auto pb-2" id="comandaCategoriasPills" style="-webkit-overflow-scrolling: touch; scrollbar-width: none;">
                                <button type="button" class="btn btn-sm rounded-pill px-3 py-1.5 fw-bold btn-dark active" onclick="filtrarCartaComanda('TODOS', this)">
                                    Todos
                                </button>
                                <!-- Se inyectan dinámicamente las categorías registradas -->
                            </div>

                            <!-- Barra de Búsqueda Rápida de Platos -->
                            <div class="mb-3 position-relative d-flex align-items-center">
                                <i class="fa-solid fa-magnifying-glass position-absolute text-muted" style="left: 16px; font-size: 15px; pointer-events: none; z-index: 5;"></i>
                                <input type="text" id="buscarPlatoComandaInput" class="form-control drewhub-input w-100" style="padding-left: 44px !important;" placeholder="Buscar plato o bebida..." oninput="filtrarPlatosComandaPorTexto(this.value)">
                            </div>

                            <!-- Cuadrícula de Platos Registrados de la Carta -->
                            <div class="row g-2.5 overflow-y-auto" id="comandaPlatosGrid" style="max-height: 380px; padding-right: 4px;">
                                <div class="col-12 text-center py-5 text-muted">
                                    <i class="fa-solid fa-spinner fa-spin me-2"></i> Cargando carta de productos...
                                </div>
                            </div>
                        </div>

                        <!-- Columna Derecha: Canasta / Comanda de la Mesa -->
                        <div class="col-lg-5 col-md-12 p-3 p-md-4 bg-white d-flex flex-column justify-content-between">
                            <div>
                                <div class="d-flex align-items-center justify-content-between mb-3 pb-2 border-bottom">
                                    <span class="fw-bold text-dark" style="font-size: 15px;">
                                        <i class="fa-solid fa-bell-concierge me-1.5 text-primary"></i> Platos Añadidos
                                    </span>
                                    <span class="badge bg-light text-secondary border rounded-pill px-2.5 py-1" id="comandaContadorItems" style="font-size: 11px;">0 items</span>
                                </div>

                                <!-- Datos del Cliente y Nota Opcional -->
                                <div class="mb-3">
                                    <div class="row g-2 mb-2">
                                        <div class="col-12">
                                            <div class="d-flex align-items-center justify-content-between mb-1">
                                                <label class="drewhub-label mb-0" style="font-size: 11.5px;">Nombre del Cliente / Señor</label>
                                                <span id="reniecStatusBadge" class="badge bg-light text-muted border px-2 py-0.5 rounded-pill d-none" style="font-size: 10px;">
                                                    <i class="fa-solid fa-spinner fa-spin me-1"></i> Consultando RENIEC...
                                                </span>
                                            </div>
                                            <input type="text" id="comandaClienteNombre" class="form-control form-control-sm drewhub-input" style="height: 38px !important; font-size: 13px !important;" placeholder="Ej. Juan Pérez Ramos" required>
                                        </div>
                                        <div class="col-6">
                                            <label class="drewhub-label" style="font-size: 11.5px; margin-bottom: 3px;">
                                                DNI <small class="text-primary fw-bold">(Auto-rellenar)</small>
                                            </label>
                                            <div class="position-relative">
                                                <input type="text" id="comandaClienteDni" maxlength="8" class="form-control form-control-sm drewhub-input pe-4" style="height: 38px !important; font-size: 13px !important;" placeholder="Ej. 74859612" oninput="validarYConsultarReniecComanda(this.value)">
                                                <i id="comandaDniIcon" class="fa-solid fa-id-card position-absolute text-muted" style="right: 10px; top: 11px; font-size: 13px;"></i>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <label class="drewhub-label" style="font-size: 11.5px; margin-bottom: 3px;">Número de Celular</label>
                                            <input type="tel" id="comandaClienteCelular" maxlength="9" class="form-control form-control-sm drewhub-input" style="height: 38px !important; font-size: 13px !important;" placeholder="Ej. 987654321" oninput="this.value = this.value.replace(/[^0-9]/g, '')">
                                        </div>
                                        <div class="col-12">
                                            <label class="drewhub-label" style="font-size: 11.5px; margin-bottom: 3px;">Método de Pago</label>
                                            <select id="comandaMetodoPago" class="form-select form-select-sm drewhub-select" style="height: 38px !important; font-size: 12.5px !important;">
                                                <option value="Efectivo">Efectivo</option>
                                                <option value="Yape / Plin">Yape / Plin</option>
                                                <option value="Tarjeta">Tarjeta POS</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div>
                                        <label class="drewhub-label" style="font-size: 11.5px; margin-bottom: 3px;">Nota para Cocina (opcional)</label>
                                        <input type="text" id="comandaNotaCocina" class="form-control form-control-sm drewhub-input" style="height: 38px !important; font-size: 12.5px !important;" placeholder="Ej. Sin ensalada, ají aparte...">
                                    </div>
                                </div>

                                <!-- Lista de Platos en la Comanda -->
                                <div class="overflow-y-auto mb-3" id="comandaItemsLista" style="max-height: 220px; min-height: 140px;">
                                    <div class="text-center py-4 text-muted border rounded-3 border-dashed" style="font-size: 13px;">
                                        <i class="fa-solid fa-utensils mb-2 d-block text-secondary" style="font-size: 20px; opacity: 0.5;"></i>
                                        Haz clic en un plato de la carta para agregarlo a la mesa
                                    </div>
                                </div>
                            </div>

                            <!-- Total y Botón de Envío -->
                            <div class="pt-3 border-top" style="border-color: #f1f5f9 !important;">
                                <div class="d-flex align-items-center justify-content-between mb-3">
                                    <span class="text-muted fw-bold" style="font-size: 14px;">Total a Pagar</span>
                                    <strong class="text-success" id="comandaTotalMonto" style="font-size: 22px; font-weight: 900;">S/ 0.00</strong>
                                </div>

                                <div class="d-flex align-items-center gap-2">
                                    <button type="button" class="btn btn-light border py-2.5 px-3 flex-fill text-secondary fw-bold" data-bs-dismiss="modal" style="border-radius: 14px; font-size: 13.5px;">
                                        Cancelar
                                    </button>
                                    <button type="button" class="btn btn-success py-2.5 px-3 flex-fill d-flex align-items-center justify-content-center gap-2 fw-bold text-white shadow-sm" id="btnEnviarComandaCocina" onclick="enviarComandaCocina()" style="border-radius: 14px; font-size: 14px; background: #10b981; border-color: #059669; box-shadow: 0 4px 14px rgba(16, 185, 129, 0.35);">
                                        <i class="fa-solid fa-paper-plane"></i> Enviar a Cocina y Caja
                                    </button>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE CENTRAL DE ÉXITO: COMANDA ENVIADA A COCINA -->
    <div class="modal fade" id="modalExitoComanda" tabindex="-1" aria-hidden="true" style="z-index: 1095;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
            <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 1.5px solid #86efac; border-radius: 24px; box-shadow: 0 25px 70px rgba(16, 185, 129, 0.22); background: #ffffff;">
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 72px; height: 72px; border-radius: 50%; background: #dcfce7; color: #16a34a; font-size: 32px;">
                    <i class="fa-solid fa-bell-concierge"></i>
                </div>
                
                <h4 class="fw-bold mb-1" style="font-size: 21px; color: #0f172a; letter-spacing: -0.3px;">¡Comanda en Cocina!</h4>
                <div class="d-inline-block px-3 py-1 mb-2 mx-auto" style="font-size: 12.5px; font-weight: 800; background: #ecfdf5; color: #059669; border: 1.5px solid #a7f3d0; border-radius: 20px;">
                    <span id="modalExitoComandaMesa">Mesa</span> · SINCRONIZADO
                </div>
                
                <p class="text-secondary mb-3" style="font-size: 13.5px; line-height: 1.5;" id="modalExitoComandaTexto">
                    Los platos han sido enviados a las pantallas de cocina en tiempo real.
                </p>

                <!-- Tarjeta con resumen de platos enviados -->
                <div class="p-3 rounded-4 mb-4 text-start" style="background: #f8fafc; border: 1.5px solid #e2e8f0; font-size: 13px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Total a Pagar:</span>
                        <strong class="text-success" id="modalExitoComandaTotal" style="font-size: 14.5px;">S/ 0.00</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Cliente:</span>
                        <strong class="text-dark" id="modalExitoComandaCliente">-</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">DNI / Celular:</span>
                        <span class="text-secondary fw-bold" id="modalExitoComandaDniCel">-</span>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #e2e8f0 !important;">
                        <span class="text-muted">Método de Pago:</span>
                        <span class="badge bg-light text-dark border px-2 py-1" id="modalExitoComandaMetodo">Efectivo</span>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted">Destino:</span>
                        <span class="text-primary fw-semibold"><i class="fa-solid fa-fire me-1"></i> Cocina y Caja (Cobro)</span>
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <button type="button" class="btn btn-outline-primary flex-fill py-2.5 fw-bold" id="btnImprimirTicketComanda" onclick="imprimirBoletaComandaUltima()" style="border-radius: 14px; font-size: 13.5px;">
                        <i class="fa-solid fa-print me-1.5"></i> Imprimir Boleta / Ticket
                    </button>
                    <button type="button" class="drewhub-btn-save flex-fill justify-content-center py-2.5" data-bs-dismiss="modal" style="font-size: 13.5px; border-radius: 14px;">
                        <i class="fa-solid fa-check"></i> Continuar
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL FLOTANTE DE ALERTA ROJA: PEDIDO LISTO PARA SERVIR / LLEVAR -->
    <div class="modal fade" id="modalAlertaRojaCocina" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" style="z-index: 1099;">
        <div class="modal-dialog modal-dialog-centered" style="max-width: 460px;">
            <div class="modal-content text-center py-4 px-4" style="background: linear-gradient(135deg, #ffffff 0%, #fff1f2 100%); border: 3px solid #ef4444; border-radius: 28px; box-shadow: 0 25px 80px rgba(239, 68, 68, 0.45); animation: pulseAlertaRoja 1.5s infinite;">
                
                <!-- Icono de Sirena / Campana de Alerta Roja -->
                <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 84px; height: 84px; border-radius: 50%; background: #fee2e2; color: #dc2626; font-size: 40px; box-shadow: 0 0 0 10px rgba(239, 68, 68, 0.2);">
                    <i class="fa-solid fa-bell fa-shake"></i>
                </div>

                <div class="badge bg-danger text-white rounded-pill px-3 py-1.5 fw-bold mb-2 mx-auto" style="font-size: 13px; letter-spacing: 0.8px; text-transform: uppercase;">
                    <i class="fa-solid fa-triangle-exclamation me-1.5"></i> ¡Alerta Cocina: Pedido Terminado!
                </div>

                <h3 class="fw-bold mb-1" id="alertaRojaMesaTitulo" style="color: #991b1b; font-size: 26px; font-weight: 900; letter-spacing: -0.5px;">
                    Mesa 02
                </h3>
                <p class="text-secondary mb-3" style="font-size: 14.5px; font-weight: 600;">
                    El pedido ya se preparó y está listo en mostrador. Debe llevarse inmediatamente al cliente.
                </p>

                <!-- Detalle del mozo responsable y platos listos -->
                <div class="p-3 rounded-4 mb-4 text-start bg-white border" style="border: 1.5px solid #fecdd3 !important; font-size: 13.5px;">
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #ffe4e6 !important;">
                        <span class="text-muted fw-semibold">Atendido por (Mozo):</span>
                        <strong class="text-dark" id="alertaRojaMozoNombre">${not empty sessionScope.usuario ? sessionScope.usuario.nombres : 'Mozo Asignado'}</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1 border-bottom" style="border-color: #ffe4e6 !important;">
                        <span class="text-muted fw-semibold">Platos Listos:</span>
                        <strong class="text-danger" id="alertaRojaPlatosResumen">Comanda terminada</strong>
                    </div>
                    <div class="d-flex justify-content-between py-1">
                        <span class="text-muted fw-semibold">Acción Inmediata:</span>
                        <span class="badge bg-danger-subtle text-danger border border-danger-subtle fw-bold px-2 py-1">
                            LLEVAR A LA MESA AHORA
                        </span>
                    </div>
                </div>

                <!-- Botón de Silenciar y Confirmar Entrega -->
                <button type="button" class="btn w-100 py-3 fw-bold text-white shadow-lg d-flex align-items-center justify-content-center gap-2" onclick="detenerAlertaRojaPitido()" style="border-radius: 16px; font-size: 16px; background: #dc2626; border: none; box-shadow: 0 8px 24px rgba(220, 38, 38, 0.45);">
                    <i class="fa-solid fa-utensils"></i> ¡Voy a Llevarlo Ahora! (Silenciar)
                </button>
            </div>
        </div>
    </div>

    <!-- MODAL DE PLATOS POR LLEVAR PARA EL MOZO -->
    <div class="modal fade" id="modalPlatosPorLlevarMozo" tabindex="-1" aria-hidden="true" style="z-index: 1085;">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div class="d-flex align-items-center gap-3">
                        <div style="width: 46px; height: 46px; border-radius: 14px; background: #fee2e2; color: #dc2626; display: flex; align-items: center; justify-content: center; font-size: 22px;">
                            <i class="fa-solid fa-bell-concierge"></i>
                        </div>
                        <div>
                            <h4 class="mb-0 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Platos Listos para Llevar a Mesa</h4>
                            <small class="text-muted fw-semibold" style="font-size: 13.5px;">Comandas finalizadas por la cocina que deben servirse a los clientes</small>
                        </div>
                    </div>
                    <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <div class="table-responsive rounded-4 border bg-white shadow-sm mb-3" style="max-height: 380px; overflow-y: auto;">
                    <table class="table table-hover align-middle mb-0" style="font-size: 14px;">
                        <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 12px; text-transform: uppercase;">
                            <tr>
                                <th class="py-3 px-3">Mesa / Cliente</th>
                                <th class="py-3 px-3">Platos a Servir</th>
                                <th class="py-3 px-3">Mozo</th>
                                <th class="py-3 px-3 text-center">Estado</th>
                                <th class="py-3 px-3 text-center">Acción</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyPlatosListosMozo">
                            <tr><td colspan="5" class="text-center py-4 text-muted">No hay pedidos pendientes de servir en este momento.</td></tr>
                        </tbody>
                    </table>
                </div>

                <div class="d-flex align-items-center justify-content-between pt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <span class="badge bg-light text-muted border px-3 py-1.5" style="font-size: 12px; font-weight: 600;"><i class="fa-solid fa-bolt text-warning me-1"></i> Actualizado en tiempo real</span>
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalPedido" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <form class="modal-content" id="formPedido" style="border-radius: 20px; border: none;">
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                <div class="modal-header bg-light">
                    <h5 class="modal-title fw-bold"><i class="fa-solid fa-pen-to-square text-primary me-2"></i> Anotar Comanda Manual</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-2"><label class="form-label small fw-bold">Cliente / Mesa</label><input class="form-control form-control-sm rounded-3" name="cliente" required></div>
                    <div class="mb-2"><label class="form-label small fw-bold">Ubicación</label><input class="form-control form-control-sm rounded-3" name="ubicacion" required></div>
                    <div class="mb-2"><label class="form-label small fw-bold">Platos</label><input class="form-control form-control-sm rounded-3" name="producto" required></div>
                    <div class="mb-2"><label class="form-label small fw-bold">Nota</label><input class="form-control form-control-sm rounded-3" name="nota"></div>
                    <div class="mb-2">
                        <label class="form-label small fw-bold d-flex justify-content-between"><span>Minutero:</span><span id="lblMinuteroBadge" class="badge bg-primary">20 min</span></label>
                        <input type="range" class="form-range" id="minuteroCocina" name="minutos" min="5" max="60" step="5" value="20">
                    </div>
                    <button type="submit" class="btn btn-primary w-100 rounded-pill fw-bold" id="btnGuardarComanda">Guardar Comanda</button>
                </div>
            </form>
        </div>
    </div>

    <div class="modal fade" id="modalHistorial" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content drewhub-modal-content">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h4 class="mb-1 fw-bold" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">Historial de Pedidos y Ventas</h4>
                        <small class="text-muted fw-semibold" style="font-size: 13.5px;">Registro completo de comandas y pedidos finalizados</small>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn btn-sm btn-light border py-1.5 px-3 fw-bold rounded-pill" onclick="cargarHistorialPedidosCompleto()" style="font-size: 12.5px;">
                            <i class="fa-solid fa-arrows-rotate me-1"></i> Actualizar
                        </button>
                        <button type="button" class="btn btn-sm p-1 text-secondary" data-bs-dismiss="modal" style="background: transparent; border: none; font-size: 22px; line-height: 1;">
                            <i class="fa-solid fa-xmark"></i>
                        </button>
                    </div>
                </div>
                <div class="table-responsive rounded-3 border" style="max-height: 480px; overflow-y: auto; background: #ffffff;">
                    <table class="table table-hover align-middle mb-0" style="font-size: 13px;">
                        <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0; color: #64748b; font-size: 11.5px; text-transform: uppercase;">
                            <tr>
                                <th class="py-2.5 px-3" style="width: 90px;">Pedido</th>
                                <th class="py-2.5">Cliente</th>
                                <th class="py-2.5">Ubicación / Mesa</th>
                                <th class="py-2.5">Detalle / Productos</th>
                                <th class="py-2.5 text-end">Total</th>
                                <th class="py-2.5 px-3 text-center" style="width: 120px;">Estado</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyHistorialPedidos">
                            <tr><td colspan="6" class="text-center py-4 text-muted">Cargando historial de pedidos...</td></tr>
                        </tbody>
                    </table>
                </div>
                <div class="d-flex align-items-center justify-content-end pt-3 mt-3 border-top" style="border-color: #f1f5f9 !important;">
                    <button type="button" class="drewhub-btn-cancel" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap Bundle -->
    <script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>

    <!-- MOTOR INTEGRADO UNIFICADO -->
    <script>
        var ctx = "${ctx}";
        var csrfToken = "${sessionScope.csrf}";

        // Supabase Client
        var SUPABASE_URL = "https://qkzybkelsdmoezaaypou.supabase.co";
        var SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFrenlia2Vsc2Rtb2V6YWF5cG91Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MDU2NzYwMDksImV4cCI6MjAyMTI1MjAwOX0.-0Ej_P8RFcCRG9sI4gJ7us2oRdVGTaVM5iJT10o9lG8";
        var supabaseClient = null;
        if (window.supabase) {
            try { supabaseClient = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY); } catch(e) {}
        }

        // =====================================================================
        // CONMUTADOR DE VISTAS (TODO DENTRO DE LA MISMA PANTALLA)
        // =====================================================================
        function activarVista(nombreVista) {
            document.querySelectorAll(".vista-modulo").forEach(function(el) { el.classList.remove("visible"); });
            document.querySelectorAll(".btn-nav-tab").forEach(function(b) { b.className = "btn-nav-tab"; });
            var controlesCocina = document.getElementById("controlesCocina");

            if (nombreVista === "cocina") {
                document.getElementById("vistaCocina").classList.add("visible");
                document.getElementById("tabNavCocina").className = "btn-nav-tab active-cocina";
                controlesCocina.style.display = "flex";
            } else if (nombreVista === "salon") {
                document.getElementById("vistaSalon").classList.add("visible");
                document.getElementById("tabNavSalon").className = "btn-nav-tab active-salon";
                controlesCocina.style.display = "none";
                cargarMesasSalon();
            } else if (nombreVista === "config") {
                document.getElementById("vistaConfigurar").classList.add("visible");
                document.getElementById("tabNavConfig").className = "btn-nav-tab active-config";
                controlesCocina.style.display = "none";
            }
        }

        // =====================================================================
        // GESTIÓN DE LOS 12 MÓDULOS DE CONFIGURACIÓN
        // =====================================================================
        function abrirModulo(modulo) {
            var modalIdMap = {
                'usuarios': 'modalModUsuarios',
                'empresa': 'modalModEmpresa',
                'categorias': 'modalModCategorias',
                'productos': 'modalModProductos',
                'clientes': 'modalModClientes',
                'metodos_pago': 'modalModMetodosPago',
                'deudores': 'modalModDeudores',
                'historial': 'modalHistorial',
                'cajas': 'modalModCajas',
                'mesas': 'modalModMesas',
                'delivery': 'modalModDelivery',
                'reportes': 'modalModReportes'
            };
            var modalEl = document.getElementById(modalIdMap[modulo]);
            if (!modalEl) return;

            // Siempre abrir limpio desde el inicio (sin solaparse ni taparse)
            var bdy = modalEl.querySelector('.modal-body');
            if (bdy) bdy.scrollTop = 0;

            if (modulo === 'usuarios') {
                var fAlert = document.getElementById("alertFeedbackUsuarios");
                if (fAlert) fAlert.className = "alert d-none";
                cargarUsuariosList();
            } else if (modulo === 'categorias') {
                cargarCategoriasList();
                cargarPlatosCartaList();
            } else if (modulo === 'productos') {
                cargarAlmacenMovimientosList();
            } else if (modulo === 'clientes') {
                cargarClientesList();
            } else if (modulo === 'deudores') {
                cargarDeudoresList();
            } else if (modulo === 'historial') {
                cargarHistorialPedidosCompleto();
            } else if (modulo === 'cajas') {
                cargarComandasCajaPendientes();
            } else if (modulo === 'mesas') {
                abrirModalGestionSalones();
                return;
            }

            new bootstrap.Modal(modalEl).show();
        }

        // FUNCIÓN PARA CARGAR HISTORIAL COMPLETO DE PEDIDOS
        function cargarHistorialPedidosCompleto() {
            var tbody = document.getElementById("tbodyHistorialPedidos");
            if (!tbody) return;
            tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-muted"><i class="fa-solid fa-spinner fa-spin me-2"></i>Cargando historial de pedidos...</td></tr>';

            fetch(ctx + "/pedidos?vista=historial&formato=json")
                .then(function(r) { return r.json(); })
                .then(function(pedidos) {
                    if (!Array.isArray(pedidos) || pedidos.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-muted">Aún no hay pedidos registrados en el historial.</td></tr>';
                        return;
                    }
                    var html = "";
                    pedidos.forEach(function(p) {
                        var est = (p.estado || "espera").toLowerCase();
                        var badgeEst = '<span class="badge bg-secondary">Espera</span>';
                        if (est === "cocina") badgeEst = '<span class="badge bg-warning text-dark">En Cocina</span>';
                        else if (est === "listo") badgeEst = '<span class="badge bg-success">Listo</span>';
                        else if (est === "entregado" || est === "finalizado") badgeEst = '<span class="badge bg-primary">Entregado</span>';
                        else if (est === "cancelado") badgeEst = '<span class="badge bg-danger">Cancelado</span>';

                        html += '<tr>' +
                            '<td class="py-2.5 px-3"><strong>#' + p.id + '</strong></td>' +
                            '<td class="py-2.5"><strong class="text-dark">' + (p.cliente || 'Cliente Mostrador') + '</strong></td>' +
                            '<td class="py-2.5 text-muted">' + (p.ubicacion || '-') + '</td>' +
                            '<td class="py-2.5">' + (p.productosResumen || p.producto || 'Comanda de Cocina') + '</td>' +
                            '<td class="py-2.5 text-end fw-bold text-success">S/ ' + Number(p.total || 0).toFixed(2) + '</td>' +
                            '<td class="py-2.5 px-3 text-center">' + badgeEst + '</td>' +
                        '</tr>';
                    });
                    tbody.innerHTML = html;
                })
                .catch(function(err) {
                    console.error("Error cargando historial de pedidos:", err);
                    tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-danger">Error de conexión al cargar el historial.</td></tr>';
                });
        }

        // =====================================================================
        // REGLAS VISUALES: VERDE (CORRECTO / ACTIVO) | ROJO (ERROR / INACTIVO)
        // =====================================================================
        function validarCampoEnVivo(input, errorId) {
            var val = input.value.trim();
            var errEl = document.getElementById(errorId);
            if (val.length > 0) {
                input.classList.remove("input-invalido");
                input.classList.add("input-valido");
                if (errEl) errEl.classList.remove("visible");
            } else {
                input.classList.remove("input-valido");
            }
        }

        // 1. USUARIOS (ESTILO DREWHUB - VALIDACIÓN LIVE VERDE/ROJO)
        function togglePasswordVer() {
            var passInput = document.getElementById("usrContraseña de Acceso");
            var icon = document.getElementById("iconoVerClave");
            if (passInput.type === "password") {
                passInput.type = "text";
                icon.className = "fa-solid fa-eye-slash text-success";
            } else {
                passInput.type = "password";
                icon.className = "fa-solid fa-eye";
            }
        }

        function cargarUsuariosList() {
            fetch(ctx + "/api/salon/usuarios")
                .then(function(r) { return r.json(); })
                .then(function(usuarios) {
                    var tbody = document.getElementById("tbodyUsuariosList");
                    if (!tbody) return;
                    if (!Array.isArray(usuarios) || usuarios.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="4" class="text-center py-3 text-muted">No hay personal registrado</td></tr>';
                        return;
                    }
                    var html = "";
                    usuarios.forEach(function(u) {
                        var rol = (u.rol_nombre || "mozo").toLowerCase();
                        var rolLabel = rol === "admin" ? "Admin" : (rol === "cajero" ? "Cajero" : "Mozo");
                        var nombreCompleto = u.nombres + (u.apellidos ? " " + u.apellidos : "");

                        var fechaCreacion = u.fecharegistro || u.fecha_registro || u.fechaCreacion || '-';
                        var passInfo = '<span class="badge bg-light text-secondary border" style="font-size: 11px;" title="Protegida con hash BCrypt"><i class="fa-solid fa-lock me-1"></i>••••••••</span>';

                        html += '<tr style="border-bottom: 1px solid #f8fafc;">' +
                            '<td class="py-2.5"><div><strong class="text-dark">' + nombreCompleto + '</strong></div><div class="text-muted" style="font-size: 11.5px;">' + (u.correo || u.email || 'No email') + '</div></td>' +
                            '<td class="py-2.5"><span class="badge bg-light text-dark border px-2 py-1 rounded-pill fw-semibold" style="font-size: 11.5px;">' + rolLabel + '</span></td>' +
                            '<td class="py-2.5"><div class="fw-semibold text-secondary" style="font-size: 12px;">' + (u.nro_doc || u.dni || '-') + '</div><div class="text-muted" style="font-size: 11px;">' + (u.telefono || '-') + '</div></td>' +
                            '<td class="py-2.5"><div class="text-muted" style="font-size: 11.5px;">' + fechaCreacion + '</div></td>' +
                            '<td class="py-2.5">' + passInfo + '</td>' +
                            '<td class="py-2.5 text-end"><span class="badge-drewhub-active">Activo</span></td>' +
                            '<td class="py-2.5 text-end"><button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-2 py-1" style="font-size: 11px;" onclick="confirmarEliminarUsuario(' + u.id + ', \'' + nombreCompleto.replace(/'/g, "\\'") + '\')"><i class="fa-solid fa-trash-can"></i> Eliminar</button></td>' +
                        '</tr>';
                    });
                    tbody.innerHTML = html;
                }).catch(function(e) {
                    console.error("Error cargando usuarios:", e);
                });
        }

        function onDniPersonalInput(inp) {
            var val = (inp.value || '').trim();
            var claveInp = document.getElementById("usrClave");
            var correoInp = document.getElementById("usrCorreo");
            if (val && claveInp && !claveInp.value) {
                claveInp.placeholder = val;
            }
            if (val && correoInp && !correoInp.value) {
                correoInp.placeholder = val + "@fastorder.pe";
            }
        }

        var formUsrEl = document.getElementById("formNuevoUsuario");
        if (formUsrEl) {
            formUsrEl.addEventListener("submit", function(e) {
            e.preventDefault();
            var btn = document.getElementById("btnGuardarUsuario");
            var alertFeedback = document.getElementById("alertFeedbackUsuarios");

            var nombres = document.getElementById("usrNombres").value.trim();
            var apellidos = document.getElementById("usrApellidos").value.trim();
            var rol = document.getElementById("usrRol").value;
            var doc = document.getElementById("usrDoc").value.trim();
            var tel = document.getElementById("usrTel").value.trim();
            var correo = document.getElementById("usrCorreo").value.trim();
            var pass = document.getElementById("usrClave").value.trim();

            if (!correo && doc) {
                correo = doc + "@fastorder.pe";
            }
            if (!pass && doc) {
                pass = doc;
            }

            var campos = [
                { input: document.getElementById("usrNombres"), err: document.getElementById("errorNombres"), val: nombres },
                { input: document.getElementById("usrApellidos"), err: document.getElementById("errorApellidos"), val: apellidos },
                { input: document.getElementById("usrRol"), err: document.getElementById("errorRol"), val: rol },
                { input: document.getElementById("usrDoc"), err: document.getElementById("errorDoc"), val: doc }
            ];

            var primerInvalido = null;
            campos.forEach(function(item) {
                if (!item.val) {
                    item.input.classList.remove("input-valido");
                    item.input.classList.add("input-invalido");
                    if (item.err) item.err.classList.add("visible");
                    if (!primerInvalido) primerInvalido = item.input;
                } else {
                    item.input.classList.remove("input-invalido");
                    item.input.classList.add("input-valido");
                    if (item.err) item.err.classList.remove("visible");
                }
            });

            // Si hay error (campo faltante) -> Feedback ROJO DrewHub
            if (primerInvalido) {
                alertFeedback.className = "alert alert-danger bg-danger text-white border-0 py-2 px-3 rounded-4 fw-bold shadow-sm d-block";
                alertFeedback.innerHTML = '<i class="fa-solid fa-circle-xmark me-2"></i> Falta completar los campos obligatorios resaltados en ROJO.';
                primerInvalido.focus();
                return;
            }

            // Si todo está correcto -> Enviar al sistema
            btn.disabled = true;
            btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-2"></i> Guardando...';

            fetch(ctx + "/api/salon/usuarios", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: "nombres=" + encodeURIComponent(nombres) +
                      "&apellidos=" + encodeURIComponent(apellidos) +
                      "&rol=" + encodeURIComponent(rol) +
                      "&nro_doc=" + encodeURIComponent(doc) +
                      "&telefono=" + encodeURIComponent(tel) +
                      "&correo=" + encodeURIComponent(correo) +
                      "&password=" + encodeURIComponent(pass)
            }).then(function(r) { return r.json(); })
            .then(function(res) {
                btn.disabled = false;
                btn.innerHTML = '<i class="fa-solid fa-check"></i> Guardar Personal';
                if (res.ok) {
                    // Éxito -> Feedback VERDE DrewHub
                    alertFeedback.className = "alert alert-success border-0 py-2 px-3 rounded-4 fw-bold shadow-sm d-block";
                    alertFeedback.style.backgroundColor = "#dcfce7";
                    alertFeedback.style.color = "#15803d";
                    alertFeedback.innerHTML = '<i class="fa-solid fa-circle-check me-2"></i> ¡Correcto! ' + rol.toUpperCase() + ' "' + nombres + ' ' + apellidos + '" guardado con éxito.';
                    document.getElementById("formNuevoUsuario").reset();
                    campos.forEach(function(item) {
                        item.input.classList.remove("input-valido", "input-invalido");
                        if (item.err) item.err.classList.remove("visible");
                    });
                    cargarUsuariosList();
                } else {
                    // Error backend -> Feedback ROJO
                    alertFeedback.className = "alert alert-danger bg-danger text-white border-0 py-2 px-3 rounded-4 fw-bold shadow-sm d-block";
                    alertFeedback.innerHTML = '<i class="fa-solid fa-circle-xmark me-2"></i> ERROR: ' + (res.mensaje || "No se pudo registrar el personal");
                }
            }).catch(function(err) {
                btn.disabled = false;
                btn.innerHTML = '<i class="fa-solid fa-check"></i> Guardar Personal';
                alertFeedback.className = "alert alert-danger bg-danger text-white border-0 py-2 px-3 rounded-4 fw-bold shadow-sm d-block";
                alertFeedback.innerHTML = '<i class="fa-solid fa-circle-xmark me-2"></i> ERROR de conexión al servidor.';
            });
            });
        }

        // 6. METODOS DE PAGO (INTERRUPTORES VERDE = ACTIVO / ROJO = INACTIVO)
        function toggleMetodoPago(cb, badgeId) {
            var b = document.getElementById(badgeId);
            if (cb.checked) {
                b.className = "badge bg-success px-3 py-2 fs-6 rounded-pill";
                b.innerHTML = '<i class="fa-solid fa-circle-check me-1"></i> ACTIVO';
            } else {
                b.className = "badge bg-danger px-3 py-2 fs-6 rounded-pill";
                b.innerHTML = '<i class="fa-solid fa-circle-xmark me-1"></i> INACTIVO';
            }
        }

        // 7. DEUDORES (ROJO = DEUDA PENDIENTE / VERDE = PAGADO AL DÍA)
        function cobrarDeuda(btn, rowId, nombre) {
            var badgeDeuda = document.getElementById("badgeDeuda_" + rowId);
            var saldoDeuda = document.getElementById("saldoDeuda_" + rowId);
            var alertDeudores = document.getElementById("alertFeedbackDeudores");

            badgeDeuda.className = "badge bg-success px-3 py-2 fs-6 rounded-pill";
            badgeDeuda.innerHTML = '<i class="fa-solid fa-circle-check me-1"></i> PAGADO / AL DÍA';
            saldoDeuda.className = "badge bg-success fs-6";
            saldoDeuda.innerText = "S/ 0.00";

            btn.disabled = true;
            btn.className = "btn btn-sm btn-success rounded-pill fw-bold px-3";
            btn.innerHTML = '<i class="fa-solid fa-check me-1"></i> Cobrado';

            alertDeudores.className = "alert alert-success bg-success text-white border-0 py-2 px-3 rounded-3 fw-bold fs-6 d-block mb-3";
            alertDeudores.innerHTML = '<i class="fa-solid fa-circle-check me-1"></i> ¡Abono de "' + nombre + '" cobrado y registrado con éxito!';
        }

        // 9. SUCURSALES Y CAJAS (VERDE = ABIERTA / ROJO = CERRADA)
        function toggleCaja(btn, badgeId, num) {
            var b = document.getElementById(badgeId);
            if (b.innerText.includes("ABIERTA")) {
                b.className = "badge bg-danger fs-6 px-3 py-2 rounded-pill mt-2 d-inline-flex align-items-center";
                b.innerHTML = '<i class="fa-solid fa-lock me-1"></i> CERRADA (Arqueo Z Realizado)';
                btn.className = "btn btn-outline-success rounded-pill fw-bold px-4 py-2 fs-6 shadow-sm";
                btn.innerHTML = '<i class="fa-solid fa-lock-open me-1"></i> Reabrir Caja';
                alert("¡Caja 0" + num + " cerrada! Arqueo Z guardado correctamente.");
            } else {
                b.className = "badge bg-success fs-6 px-3 py-2 rounded-pill mt-2 d-inline-flex align-items-center";
                b.innerHTML = '<i class="fa-solid fa-circle-check me-1"></i> ABIERTA (S/ 200.00)';
                btn.className = "btn btn-outline-danger rounded-pill fw-bold px-4 py-2 fs-6 shadow-sm";
                btn.innerHTML = '<i class="fa-solid fa-lock me-1"></i> Cerrar Caja';
                alert("¡Caja 0" + num + " abierta con fondo inicial!");
            }
        }

        // 2. EMPRESA (VERDE = CORRECTO / ROJO = ERROR)
        function guardarEmpresa() {
            var razon = document.getElementById("empRazon").value.trim();
            var ruc = document.getElementById("empRuc").value.trim();
            var alertEmp = document.getElementById("alertFeedbackEmpresa");
            if (!razon || !ruc || ruc.length < 11) {
                alertEmp.className = "alert alert-danger bg-danger text-white border-0 py-3 px-4 rounded-4 fw-bold fs-6 d-block mb-3 shadow-sm";
                alertEmp.innerHTML = '<i class="fa-solid fa-circle-xmark fa-lg me-2"></i> ERROR: RUC debe tener 11 dígitos y Razón Social no puede estar vacía.';
                return;
            }
            alertEmp.className = "alert alert-success bg-success text-white border-0 py-3 px-4 rounded-4 fw-bold fs-6 d-block mb-3 shadow-sm";
            alertEmp.innerHTML = '<i class="fa-solid fa-circle-check fa-lg me-2"></i> ¡CORRECTO! Datos de la empresa actualizados con éxito.';
        }

        // 3. CATEGORIAS Y PLATOS DE LA CARTA
        window.categoriasCache = [];
        window.platosCartaCache = [];
        window.categoriaFiltroActual = 'TODOS';
        var categoriaIdAEliminar = null;
        var platoIdAEliminar = null;

        function toggleSeccionCategorias() {
            var sec = document.getElementById("seccionAdminCategorias");
            var btn = document.getElementById("btnToggleAdminCats");
            if (!sec) return;
            if (sec.classList.contains("d-none")) {
                sec.classList.remove("d-none");
                if (btn) btn.innerHTML = '<i class="fa-solid fa-eye-slash me-1"></i> Ocultar Categorías';
            } else {
                sec.classList.add("d-none");
                if (btn) btn.innerHTML = '<i class="fa-solid fa-list-check me-1"></i> Ver Categorías';
            }
        }

        function abrirModalCrearCategoria() {
            var inp = document.getElementById("modalCatRapidaNombre");
            if (inp) {
                inp.value = "";
                inp.classList.remove("input-invalido");
            }
            seleccionarColorRapido('#f97316');
            var modalEl = document.getElementById("modalCrearNuevaCategoria");
            if (modalEl) {
                var modal = bootstrap.Modal.getInstance(modalEl) || new bootstrap.Modal(modalEl);
                modal.show();
            }
        }

        function seleccionarColorRapido(hex, btnEl) {
            var colInp = document.getElementById("modalCatRapidaColor");
            var hexSpan = document.getElementById("modalCatColorHex");
            var preview = document.getElementById("previewColorBox");
            if (colInp) colInp.value = hex;
            if (hexSpan) hexSpan.innerText = hex;
            if (preview) preview.style.background = hex;

            var swatches = document.querySelectorAll('.color-swatch-circle');
            swatches.forEach(function(s) {
                if (s === btnEl || s.style.backgroundColor === hex || s.getAttribute('title') && s.style.background.includes(hex)) {
                    s.classList.add('active');
                    s.innerHTML = '<i class="fa-solid fa-check"></i>';
                } else {
                    s.classList.remove('active');
                    s.innerHTML = '';
                }
            });
        }

        var colPickerInput = document.getElementById("modalCatRapidaColor");
        if (colPickerInput) {
            colPickerInput.addEventListener("input", function() {
                var hexSpan = document.getElementById("modalCatColorHex");
                var preview = document.getElementById("previewColorBox");
                if (hexSpan) hexSpan.innerText = this.value;
                if (preview) preview.style.background = this.value;
            });
        }

        // GUARDAR NUEVA CATEGORÍA DESDE VENTANA FLOTANTE
        var formModalCatRapida = document.getElementById("formModalCrearCategoriaRapida");
        if (formModalCatRapida) {
            formModalCatRapida.addEventListener("submit", function(e) {
                e.preventDefault();
                var inp = document.getElementById("modalCatRapidaNombre");
                var nom = inp.value.trim();
                var col = document.getElementById("modalCatRapidaColor").value;
                if (!nom) {
                    inp.classList.add("input-invalido");
                    return;
                }
                var btn = document.getElementById("btnGuardarCategoriaRapida");
                if (btn) {
                    btn.disabled = true;
                    btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Guardando...';
                }

                fetch(ctx + "/api/salon/categorias", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "nombre=" + encodeURIComponent(nom) + "&color=" + encodeURIComponent(col)
                }).then(function(r) { return r.json(); })
                .then(function(data) {
                    if (btn) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fa-solid fa-floppy-disk me-1"></i> Guardar Categoría';
                    }
                    if (data.ok) {
                        var modalEl = document.getElementById("modalCrearNuevaCategoria");
                        if (modalEl) {
                            var modal = bootstrap.Modal.getInstance(modalEl);
                            if (modal) modal.hide();
                        }
                        cargarCategoriasList(nom);
                        document.getElementById("modalExitoCatTitulo").innerText = "Categoría Guardada";
                        document.getElementById("modalExitoCatMensaje").innerText = "La categoría '" + nom + "' ha sido registrada con éxito en la base de datos.";
                        var modalExitoEl = document.getElementById("modalExitoCategoria");
                        if (modalExitoEl) {
                            var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                            mExito.show();
                        }
                    } else {
                        alert("Error al guardar: " + (data.mensaje || "intente nuevamente"));
                    }
                }).catch(function(err) {
                    if (btn) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fa-solid fa-floppy-disk me-1"></i> Guardar Categoría';
                    }
                    console.error("Error al guardar categoría:", err);
                    alert("Error de conexión al guardar categoría.");
                });
            });
        }

        function seleccionarCategoriaDropdown(id, nombre, color) {
            var hiddenInp = document.getElementById("platoCategoriaSelect");
            var labelEl = document.getElementById("labelDropdownCategoriaPlato");
            var btnEl = document.getElementById("btnDropdownCategoriaPlato");

            if (hiddenInp) hiddenInp.value = id;

            if (labelEl) {
                if (id) {
                    labelEl.className = "d-flex align-items-center";
                    labelEl.innerHTML = '<span class="rounded-circle me-2 d-inline-block shadow-sm" style="width: 14px; height: 14px; min-width: 14px; background: ' + color + '; border: 2px solid #ffffff;"></span>' +
                        '<strong style="color: ' + color + '; font-size: 14px;">' + nombre + '</strong>';
                    if (btnEl) btnEl.style.borderColor = color;
                } else {
                    labelEl.className = "d-flex align-items-center text-muted";
                    labelEl.innerHTML = 'Selecciona una categoría...';
                    if (btnEl) btnEl.style.borderColor = '#e2e8f0';
                }
            }
        }

        // CARGAR CATEGORÍAS (LISTA + SELECT + FILTROS)
        function cargarCategoriasList(catNombreSeleccionar) {
            fetch(ctx + "/api/salon/categorias")
                .then(function(r) { return r.json(); })
                .then(function(cats) {
                    window.categoriasCache = Array.isArray(cats) ? cats : [];
                    
                    // 1. Llenar Dropdown personalizado de Categoría con sus colores reales
                    var menuUl = document.getElementById("menuDropdownCategoriaPlato");
                    if (menuUl) {
                        var menuHtml = '<li><button type="button" class="dropdown-item py-2 px-3 text-muted rounded-3" onclick="seleccionarCategoriaDropdown(\'\', \'\', \'\')" style="font-size: 13.5px;">Selecciona una categoría...</button></li>';
                        var catSeleccionadaObj = null;

                        window.categoriasCache.forEach(function(c) {
                            var col = c.color || '#f97316';
                            var nomEsc = (c.nombre || '').replace(/'/g, "\\'");
                            var isSelected = (catNombreSeleccionar && c.nombre === catNombreSeleccionar);
                            if (isSelected) catSeleccionadaObj = c;

                            menuHtml += '<li>' +
                                '<button type="button" class="dropdown-item d-flex align-items-center justify-content-between py-2 px-3 rounded-3 fw-bold mb-1" onclick="seleccionarCategoriaDropdown(' + c.id + ', \'' + nomEsc + '\', \'' + col + '\')" style="font-size: 13.5px; transition: all 0.15s ease;">' +
                                    '<div class="d-flex align-items-center">' +
                                        '<span class="rounded-circle me-2.5 d-inline-block shadow-sm" style="width: 14px; height: 14px; min-width: 14px; background: ' + col + '; border: 2px solid #ffffff;"></span>' +
                                        '<span style="color: ' + col + ';">' + c.nombre + '</span>' +
                                    '</div>' +
                                    '<span class="badge rounded-pill px-2 py-0.5" style="background: ' + col + '15; color: ' + col + '; font-size: 11px;">● ' + col + '</span>' +
                                '</button>' +
                            '</li>';
                        });

                        menuUl.innerHTML = menuHtml;

                        if (catSeleccionadaObj) {
                            seleccionarCategoriaDropdown(catSeleccionadaObj.id, catSeleccionadaObj.nombre, catSeleccionadaObj.color || '#f97316');
                        }
                    }

                    // 2. Llenar lista en Administrar Categorías
                    var ul = document.getElementById("listaCategoriasUl");
                    if (ul) {
                        if (window.categoriasCache.length === 0) {
                            ul.innerHTML = '<li class="list-group-item text-center py-3 text-muted border-0">No hay categorías registradas en la carta</li>';
                        } else {
                            var ulHtml = "";
                            window.categoriasCache.forEach(function(c) {
                                var nomEsc = (c.nombre || '').replace(/'/g, "\\'");
                                var colEsc = (c.color || '#f97316');
                                ulHtml += '<li class="list-group-item d-flex justify-content-between align-items-center p-2.5 rounded-3 border mb-1 bg-white" style="border-color: #e2e8f0 !important;">' +
                                    '<span class="fw-bold text-dark fs-6 d-flex align-items-center"><span class="badge rounded-pill me-2 px-2 py-0.5" style="background:' + colEsc + '; font-size: 10px;">●</span>' + c.nombre + '</span>' +
                                    '<button type="button" class="btn btn-sm btn-outline-danger rounded-pill px-2.5 py-0.5 fw-bold" onclick="eliminarCategoriaPrompt(' + c.id + ', \'' + nomEsc + '\', \'' + colEsc + '\')" style="font-size:12px;"><i class="fa-solid fa-trash-can me-1"></i> Eliminar</button>' +
                                '</li>';
                            });
                            ul.innerHTML = ulHtml;
                        }
                    }

                    // 3. Renderizar Barra de Filtros
                    renderBarraFiltrosCategorias();
                }).catch(function(err) {
                    console.error("Error cargando categorías:", err);
                });
        }

        function renderBarraFiltrosCategorias() {
            var contenedor = document.getElementById("barraFiltrosCategorias");
            if (!contenedor) return;

            var totalPlatos = window.platosCartaCache.length;
            var isTodosActive = (window.categoriaFiltroActual === 'TODOS');

            var html = '<button type="button" class="btn btn-sm rounded-pill px-3 py-1 fw-bold filter-cat-btn ' + (isTodosActive ? 'btn-dark' : 'btn-light border text-secondary') + '" data-cat-id="TODOS" onclick="filtrarPlatosPorCategoria(\'TODOS\', this)" style="font-size: 12.5px;">' +
                'Todos (' + totalPlatos + ')' +
                '</button>';

            window.categoriasCache.forEach(function(c) {
                var isActive = (String(window.categoriaFiltroActual) === String(c.id));
                var cant = window.platosCartaCache.filter(function(p) { return String(p.id_categoria) === String(c.id); }).length;
                var col = c.color || '#f97316';

                var estiloBoton = isActive ? 
                    ('background: ' + col + '; color: #ffffff; border-color: ' + col + ';') : 
                    ('background: #ffffff; color: #334155; border: 1.5px solid #e2e8f0;');

                html += '<button type="button" class="btn btn-sm rounded-pill px-3 py-1 fw-bold filter-cat-btn" data-cat-id="' + c.id + '" onclick="filtrarPlatosPorCategoria(\'' + c.id + '\', this)" style="font-size: 12.5px; ' + estiloBoton + '">' +
                    '<span style="color:' + (isActive ? '#ffffff' : col) + ';">●</span> ' + c.nombre + ' (' + cant + ')' +
                    '</button>';
            });

            contenedor.innerHTML = html;
        }

        function filtrarPlatosPorCategoria(catId, btnEl) {
            window.categoriaFiltroActual = catId;
            renderBarraFiltrosCategorias();
            renderPlatosCarta();
        }

        // CARGAR Y RENDERIZAR PLATOS DE LA CARTA
        function cargarPlatosCartaList() {
            fetch(ctx + "/api/salon/productos")
                .then(function(r) { return r.json(); })
                .then(function(prods) {
                    window.platosCartaCache = Array.isArray(prods) ? prods : [];
                    renderBarraFiltrosCategorias();
                    renderPlatosCarta();
                }).catch(function(err) {
                    console.error("Error cargando platos:", err);
                });
        }

        function renderPlatosCarta() {
            var tbody = document.getElementById("tbodyPlatosCartaList");
            if (!tbody) return;

            var platosFiltrados = window.platosCartaCache;
            if (window.categoriaFiltroActual !== 'TODOS') {
                platosFiltrados = window.platosCartaCache.filter(function(p) {
                    return String(p.id_categoria) === String(window.categoriaFiltroActual);
                });
            }

            var contadorEl = document.getElementById("badgeTotalPlatosContador");
            if (contadorEl) {
                contadorEl.innerText = platosFiltrados.length + " Plato" + (platosFiltrados.length === 1 ? "" : "s");
            }

            if (platosFiltrados.length === 0) {
                tbody.innerHTML = '<tr><td colspan="4" class="text-center py-4 text-muted">No se encontraron platos en esta categoría.</td></tr>';
                return;
            }

            var html = "";
            platosFiltrados.forEach(function(p) {
                var col = p.categoria_color || '#64748b';
                var nomEsc = (p.nombre || '').replace(/'/g, "\\'");
                var imgThumb = '';
                if (p.imagen && p.imagen.trim() !== '') {
                    imgThumb = '<img src="' + p.imagen + '" alt="' + nomEsc + '" style="width: 38px; height: 38px; object-fit: cover; border-radius: 8px; border: 1.5px solid #e2e8f0; flex-shrink: 0;">';
                } else {
                    imgThumb = '<div class="d-flex align-items-center justify-content-center bg-light text-muted border" style="width: 38px; height: 38px; border-radius: 8px; flex-shrink: 0; font-size: 15px;"><i class="fa-solid fa-bowl-food" style="opacity: 0.5;"></i></div>';
                }

                html += '<tr>' +
                    '<td class="px-3">' +
                        '<div class="d-flex align-items-center gap-2.5">' +
                            imgThumb +
                            '<div>' +
                                '<strong style="color: #0f172a; font-size: 13.5px; display: block; line-height: 1.2;">' + p.nombre + '</strong>' +
                            '</div>' +
                        '</div>' +
                    '</td>' +
                    '<td><span class="badge px-2.5 py-1 rounded-pill fw-bold" style="background:' + col + '15; color:' + col + '; border: 1px solid ' + col + '40; font-size: 11.5px;">● ' + p.categoria_nombre + '</span></td>' +
                    '<td class="text-end fw-bold text-success" style="font-size: 13.5px;">S/ ' + Number(p.precio_venta).toFixed(2) + '</td>' +
                    '<td class="px-3 text-center">' +
                        '<button type="button" class="btn btn-sm btn-light border text-danger py-1 px-2.5" title="Eliminar plato" onclick="eliminarPlatoPrompt(' + p.id + ', \'' + nomEsc + '\')" style="font-size: 12px; font-weight:600; border-radius: 8px;">' +
                            '<i class="fa-solid fa-trash-can"></i>' +
                        '</button>' +
                    '</td>' +
                '</tr>';
            });
            tbody.innerHTML = html;
        }

        // PROCESAR Y COMPRIMIR IMAGEN (CUALQUIER FORMATO Y RESOLUCION A WEBP/JPEG OPTIMIZADO)
        function procesarImagenPlatoCarta(input) {
            if (!input.files || !input.files[0]) return;
            var file = input.files[0];
            var reader = new FileReader();
            reader.onload = function(e) {
                var img = new Image();
                img.onload = function() {
                    var maxDim = 600;
                    var w = img.width;
                    var h = img.height;
                    if (w > maxDim || h > maxDim) {
                        if (w > h) {
                            h = Math.round((h * maxDim) / w);
                            w = maxDim;
                        } else {
                            w = Math.round((w * maxDim) / h);
                            h = maxDim;
                        }
                    }
                    var canvas = document.createElement("canvas");
                    canvas.width = w;
                    canvas.height = h;
                    var ctx2d = canvas.getContext("2d");
                    ctx2d.drawImage(img, 0, 0, w, h);
                    var dataUrl = canvas.toDataURL("image/webp", 0.85);
                    if (!dataUrl || dataUrl.indexOf("data:image/webp") !== 0) {
                        dataUrl = canvas.toDataURL("image/jpeg", 0.85);
                    }
                    document.getElementById("platoFotoBase64").value = dataUrl;
                    document.getElementById("platoFotoPreview").src = dataUrl;
                    document.getElementById("platoFotoPreviewWrapper").classList.remove("d-none");
                    var btnTxt = document.getElementById("platoFotoBtnTexto");
                    if (btnTxt) btnTxt.innerText = "Cambiar";
                };
                img.src = e.target.result;
            };
            reader.readAsDataURL(file);
        }

        function quitarImagenPlatoCarta() {
            var inpFile = document.getElementById("platoFotoInput");
            if (inpFile) inpFile.value = "";
            var b64 = document.getElementById("platoFotoBase64");
            if (b64) b64.value = "";
            var prevWrap = document.getElementById("platoFotoPreviewWrapper");
            if (prevWrap) prevWrap.classList.add("d-none");
            var prevImg = document.getElementById("platoFotoPreview");
            if (prevImg) prevImg.src = "";
            var btnTxt = document.getElementById("platoFotoBtnTexto");
            if (btnTxt) btnTxt.innerText = "Subir Foto";
        }

        // GUARDAR NUEVO PLATO
        var formPlatoCartaEl = document.getElementById("formNuevoPlatoCarta");
        if (formPlatoCartaEl) {
            formPlatoCartaEl.addEventListener("submit", function(e) {
                e.preventDefault();
                var inpNom = document.getElementById("platoNombre");
                var inpVta = document.getElementById("platoPrecioVenta");
                var selCat = document.getElementById("platoCategoriaSelect");
                var inpImg = document.getElementById("platoFotoBase64");

                var nom = inpNom.value.trim();
                var vta = parseFloat(inpVta.value);
                var idCat = selCat.value;
                var foto = inpImg ? inpImg.value : "";

                if (!nom) {
                    alert("Por favor ingresa el nombre del plato.");
                    inpNom.focus();
                    return;
                }
                if (!idCat) {
                    alert("Por favor selecciona una categoría para el plato.");
                    var btnCat = document.getElementById("btnDropdownCategoriaPlato");
                    if (btnCat) btnCat.focus();
                    return;
                }
                if (isNaN(vta) || vta <= 0) {
                    alert("Por favor ingresa un precio válido mayor a 0.");
                    inpVta.focus();
                    return;
                }

                var btn = document.getElementById("btnGuardarPlatoCarta");
                if (btn) {
                    btn.disabled = true;
                    btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i>';
                }

                fetch(ctx + "/api/salon/productos", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "nombre=" + encodeURIComponent(nom) +
                          "&precio_venta=" + encodeURIComponent(vta) +
                          "&id_categoria=" + encodeURIComponent(idCat) +
                          "&imagen=" + encodeURIComponent(foto)
                }).then(function(r) { return r.json(); })
                .then(function(data) {
                    if (btn) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fa-solid fa-plus"></i> Guardar';
                    }
                    if (data.ok) {
                        inpNom.value = "";
                        inpVta.value = "";
                        quitarImagenPlatoCarta();
                        seleccionarCategoriaDropdown('', '', '');
                        cargarPlatosCartaList();
                        document.getElementById("modalExitoCatTitulo").innerText = "Plato Guardado";
                        document.getElementById("modalExitoCatMensaje").innerText = "El plato '" + nom + "' ha sido registrado exitosamente.";
                        var modalExitoEl = document.getElementById("modalExitoCategoria");
                        if (modalExitoEl) {
                            var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                            mExito.show();
                        }
                    } else {
                        alert("Error al registrar plato: " + (data.mensaje || "intente nuevamente"));
                    }
                }).catch(function(err) {
                    if (btn) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fa-solid fa-plus"></i> Guardar';
                    }
                    console.error("Error al registrar plato:", err);
                    alert("Error de conexión al registrar plato.");
                });
            });
        }

        // ELIMINAR PLATO (VENTANA FLOTANTE CENTRAL)
        function eliminarPlatoPrompt(id, nombre) {
            platoIdAEliminar = id;
            var nomEl = document.getElementById("modalEliminarNombrePlato");
            if (nomEl) nomEl.innerText = nombre || "Plato seleccionado";

            var modalEl = document.getElementById("modalConfirmarEliminacionPlato");
            if (modalEl) {
                var modal = bootstrap.Modal.getInstance(modalEl) || new bootstrap.Modal(modalEl);
                modal.show();
            }
        }

        var btnConfirmDelPlato = document.getElementById("btnConfirmarEliminarPlato");
        if (btnConfirmDelPlato) {
            btnConfirmDelPlato.addEventListener("click", function() {
                if (!platoIdAEliminar) return;
                var btn = this;
                btn.disabled = true;
                btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Eliminando...';

                fetch(ctx + "/api/salon/productos", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "accion=eliminar&id=" + encodeURIComponent(platoIdAEliminar)
                })
                .then(function(r) { return r.json(); })
                .then(function(res) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';

                    var modalEl = document.getElementById("modalConfirmarEliminacionPlato");
                    if (modalEl) {
                        var modal = bootstrap.Modal.getInstance(modalEl);
                        if (modal) modal.hide();
                    }

                    if (res.ok) {
                        cargarPlatosCartaList();
                        document.getElementById("modalExitoCatTitulo").innerText = "Plato Eliminado";
                        document.getElementById("modalExitoCatMensaje").innerText = "El plato ha sido eliminado exitosamente de la base de datos.";
                        var modalExitoEl = document.getElementById("modalExitoCategoria");
                        if (modalExitoEl) {
                            var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                            mExito.show();
                        }
                    } else {
                        alert("Error al eliminar plato: " + (res.mensaje || "intente nuevamente"));
                    }
                    platoIdAEliminar = null;
                })
                .catch(function(err) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';
                    console.error("Error al eliminar plato:", err);
                    alert("Error de conexión al eliminar plato.");
                });
            });
        }

        // ELIMINAR CATEGORÍA (VENTANA FLOTANTE CENTRAL)
        function eliminarCategoriaPrompt(id, nombre, color) {
            categoriaIdAEliminar = id;
            var nomEl = document.getElementById("modalEliminarNombreCat");
            if (nomEl) nomEl.innerText = nombre || "Categoría";
            var dotEl = document.getElementById("modalEliminarCatDot");
            if (dotEl) {
                dotEl.style.background = color || '#dc2626';
            }

            var modalEl = document.getElementById("modalConfirmarEliminacionCategoria");
            if (modalEl) {
                var modal = bootstrap.Modal.getInstance(modalEl) || new bootstrap.Modal(modalEl);
                modal.show();
            }
        }

        var btnConfirmDelCat = document.getElementById("btnConfirmarEliminarCategoria");
        if (btnConfirmDelCat) {
            btnConfirmDelCat.addEventListener("click", function() {
                if (!categoriaIdAEliminar) return;
                var btn = this;
                btn.disabled = true;
                btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Eliminando...';

                fetch(ctx + "/api/salon/categorias", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "accion=eliminar&id=" + encodeURIComponent(categoriaIdAEliminar)
                })
                .then(function(r) { return r.json(); })
                .then(function(res) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';

                    var modalEl = document.getElementById("modalConfirmarEliminacionCategoria");
                    if (modalEl) {
                        var modal = bootstrap.Modal.getInstance(modalEl);
                        if (modal) modal.hide();
                    }

                    if (res.ok) {
                        cargarCategoriasList();
                        cargarPlatosCartaList();
                        document.getElementById("modalExitoCatTitulo").innerText = "Categoría Eliminada";
                        document.getElementById("modalExitoCatMensaje").innerText = "La categoría ha sido eliminada permanentemente de la base de datos.";
                        var modalExitoEl = document.getElementById("modalExitoCategoria");
                        if (modalExitoEl) {
                            var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                            mExito.show();
                        }
                    } else {
                        alert("Error al eliminar categoría: " + (res.mensaje || "intente nuevamente"));
                    }
                    categoriaIdAEliminar = null;
                })
                .catch(function(err) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';
                    console.error("Error al eliminar categoría:", err);
                    alert("Error de conexión al eliminar categoría.");
                });
            });
        }

        // 3. CONTROL DE ALMACÉN
        window.almacenMovimientosCache = [];

        function actualizarCalculadoraMermaPapa() {
            var prod = (document.getElementById("almProducto") ? document.getElementById("almProducto").value : '').toLowerCase();
            var cant = parseFloat(document.getElementById("almCantidad") ? document.getElementById("almCantidad").value : '0') || 0;
            var pres = (document.getElementById("almPresentacion") ? document.getElementById("almPresentacion").value : '').toLowerCase();
            var unid = (document.getElementById("almUnidad") ? document.getElementById("almUnidad").value : '').toLowerCase();

            // Calcular peso bruto en kg
            var pesoBrutoKg = 50.0;
            if (pres.includes("100") || unid.includes("100")) {
                pesoBrutoKg = 100.0 * (cant > 0 ? cant : 1);
            } else if (pres.includes("90") || unid.includes("90")) {
                pesoBrutoKg = 90.0 * (cant > 0 ? cant : 1);
            } else if (unid.includes("kg") && cant > 0) {
                pesoBrutoKg = cant;
            } else if (cant > 0) {
                pesoBrutoKg = 50.0 * cant;
            }

            var pesoNetoFrita = pesoBrutoKg * 0.55;
            var platosStd = Math.round(pesoNetoFrita / 0.22);
            var platosGen = Math.round(pesoNetoFrita / 0.25);

            var bTxt = document.getElementById("calcAlmBrutoTxt");
            var nTxt = document.getElementById("calcAlmNetoTxt");
            var pTxt = document.getElementById("calcAlmPlatosTxt");

            if (bTxt) bTxt.innerText = pesoBrutoKg.toFixed(1) + " kg (" + (cant > 0 ? cant : 1) + " Saco/U)";
            if (nTxt) nTxt.innerText = pesoNetoFrita.toFixed(1) + " kg fritos listos";
            if (pTxt) pTxt.innerText = "~" + platosStd + " platos (220g) | ~" + platosGen + " (250g)";
        }

        // Vincular inputs a la calculadora de merma
        ['almProducto', 'almPresentacion', 'almCantidad', 'almUnidad'].forEach(function(id) {
            var el = document.getElementById(id);
            if (el) {
                el.addEventListener('input', actualizarCalculadoraMermaPapa);
                el.addEventListener('change', actualizarCalculadoraMermaPapa);
            }
        });

        function cargarAlmacenMovimientosList() {
            var tbody = document.getElementById("tbodyAlmacenList");
            if (!tbody) return;
            fetch(ctx + "/api/salon/almacen-movimientos")
                .then(function(r) { return r.json(); })
                .then(function(movs) {
                    window.almacenMovimientosCache = Array.isArray(movs) ? movs : [];
                    if (!Array.isArray(movs) || movs.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="10" class="text-center py-4 text-muted">Aún no hay movimientos registrados en el almacén.</td></tr>';
                        return;
                    }
                    var html = "";
                    movs.forEach(function(m) {
                        var tip = (m.tipo_movimiento || 'INGRESO').toUpperCase();
                        var badgeTipo = '<span class="badge" style="background:#dcfce7; color:#15803d; font-weight:700; border:1px solid #bbf7d0;">INGRESO</span>';
                        if (tip === 'SALIDA') {
                            badgeTipo = '<span class="badge" style="background:#dbeafe; color:#1d4ed8; font-weight:700; border:1px solid #bfdbfe;">SALIDA</span>';
                        } else if (tip === 'MERMA') {
                            badgeTipo = '<span class="badge" style="background:#fee2e2; color:#b91c1c; font-weight:700; border:1px solid #fecaca;">MERMA</span>';
                        }
                        var precioVal = Number(m.precio_unitario || 0);
                        var precioStr = precioVal > 0 ? ('S/ ' + precioVal.toFixed(2)) : '-';

                        var prodEsc = (m.producto || '').replace(/'/g, "\\'");

                        html += '<tr>' +
                            '<td class="px-3 text-muted" style="white-space:nowrap; font-size:12px;">' + (m.fecha || '-') + '</td>' +
                            '<td class="text-center">' + badgeTipo + '</td>' +
                            '<td><strong style="color:#0f172a;">' + m.producto + '</strong></td>' +
                            '<td class="text-muted"><small>' + (m.presentacion || '-') + '</small></td>' +
                            '<td class="text-end fw-bold text-dark">' + Number(m.cantidad) + ' ' + (m.unidad_medida || '') + '</td>' +
                            '<td style="white-space:nowrap;"><small class="text-secondary">' + (m.fecha_vencimiento || '-') + '</small></td>' +
                            '<td><small class="text-secondary">' + (m.proveedor_destino || '-') + '</small></td>' +
                            '<td class="text-end text-muted">' + precioStr + '</td>' +
                            '<td class="px-3 text-secondary"><small>' + (m.notas || '-') + '</small></td>' +
                            '<td class="px-2 text-center" style="white-space:nowrap;">' +
                                '<button type="button" class="btn btn-sm btn-light border text-primary me-1 py-1 px-2" title="Modificar este registro" onclick="iniciarEdicionAlmacen(' + m.id + ')" style="font-size:12px; font-weight:600; border-radius:8px;">' +
                                    '<i class="fa-solid fa-pen-to-square"></i> Editar' +
                                '</button>' +
                                '<button type="button" class="btn btn-sm btn-light border text-danger py-1 px-2" title="Eliminar de la base de datos" onclick="eliminarAlmacenMovimiento(' + m.id + ', \'' + prodEsc + '\')" style="font-size:12px; font-weight:600; border-radius:8px;">' +
                                    '<i class="fa-solid fa-trash-can"></i>' +
                                '</button>' +
                            '</td>' +
                        '</tr>';
                    });
                    tbody.innerHTML = html;
                }).catch(function(err) {
                    console.error("Error cargando almacén:", err);
                });
        }

        function iniciarEdicionAlmacen(id) {
            var reg = (window.almacenMovimientosCache || []).find(function(item) { return item.id == id; });
            if (!reg) return;

            document.getElementById("almEditId").value = reg.id;
            if (reg.fecha) document.getElementById("almFechaRegistro").value = reg.fecha;
            document.getElementById("almProducto").value = reg.producto || '';
            document.getElementById("almPresentacion").value = reg.presentacion || '';
            document.getElementById("almCantidad").value = reg.cantidad || '';
            document.getElementById("almUnidad").value = reg.unidad_medida || '';
            document.getElementById("almFechaVencimiento").value = reg.fecha_vencimiento || '';
            document.getElementById("almProveedorDestino").value = reg.proveedor_destino || '';
            document.getElementById("almPrecio").value = reg.precio_unitario || '';
            document.getElementById("almNotas").value = reg.notas || '';

            var tip = (reg.tipo_movimiento || 'INGRESO').toUpperCase();
            var radios = document.querySelectorAll('input[name="almAccionRadio"]');
            radios.forEach(function(r) {
                r.checked = (r.value === tip);
            });

            actualizarCalculadoraMermaPapa();

            var btnGuardar = document.getElementById("btnGuardarAlmacen");
            if (btnGuardar) {
                btnGuardar.innerHTML = '<i class="fa-solid fa-pen-to-square me-1"></i> ACTUALIZAR REGISTRO';
                btnGuardar.style.background = '#2563eb';
            }
            var btnCancelar = document.getElementById("btnCancelarEdicionAlmacen");
            if (btnCancelar) btnCancelar.classList.remove("d-none");

            var formEl = document.getElementById("formNuevoMovimientoAlmacen");
            if (formEl) formEl.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }

        function cancelarEdicionAlmacen() {
            var formEl = document.getElementById("formNuevoMovimientoAlmacen");
            if (formEl) formEl.reset();
            document.getElementById("almEditId").value = "";

            var inputFechaReg = document.getElementById("almFechaRegistro");
            if (inputFechaReg) {
                var hoy = new Date();
                var yyyy = hoy.getFullYear();
                var mm = String(hoy.getMonth() + 1).padStart(2, '0');
                var dd = String(hoy.getDate()).padStart(2, '0');
                inputFechaReg.value = yyyy + '-' + mm + '-' + dd;
            }

            var btnGuardar = document.getElementById("btnGuardarAlmacen");
            if (btnGuardar) {
                btnGuardar.innerHTML = '<i class="fa-solid fa-floppy-disk me-1"></i> GUARDAR REGISTRO';
                btnGuardar.style.background = '';
            }
            var btnCancelar = document.getElementById("btnCancelarEdicionAlmacen");
            if (btnCancelar) btnCancelar.classList.add("d-none");
        }

        var movimientoIdAEliminar = null;

        function eliminarAlmacenMovimiento(id, prodNombre) {
            movimientoIdAEliminar = id;
            var prodEl = document.getElementById("modalEliminarNombreProd");
            if (prodEl) prodEl.innerText = prodNombre || "Producto seleccionado";
            
            var modalEl = document.getElementById("modalConfirmarEliminacionAlmacen");
            if (modalEl) {
                var modal = bootstrap.Modal.getInstance(modalEl) || new bootstrap.Modal(modalEl);
                modal.show();
            }
        }

        // Listener para confirmar eliminación desde la ventana flotante
        var btnConfirmDelEl = document.getElementById("btnConfirmarEliminarAlmacen");
        if (btnConfirmDelEl) {
            btnConfirmDelEl.addEventListener("click", function() {
                if (!movimientoIdAEliminar) return;
                var btn = this;
                btn.disabled = true;
                btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Eliminando...';

                fetch(ctx + "/api/salon/almacen-movimientos", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "accion=eliminar&id=" + encodeURIComponent(movimientoIdAEliminar)
                })
                .then(function(r) { return r.json(); })
                .then(function(res) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';

                    var modalEl = document.getElementById("modalConfirmarEliminacionAlmacen");
                    if (modalEl) {
                        var modal = bootstrap.Modal.getInstance(modalEl);
                        if (modal) modal.hide();
                    }

                    if (res.ok) {
                        if (document.getElementById("almEditId").value == movimientoIdAEliminar) {
                            cancelarEdicionAlmacen();
                        }
                        cargarAlmacenMovimientosList();

                        var modalExitoEl = document.getElementById("modalExitoEliminadoAlmacen");
                        if (modalExitoEl) {
                            var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                            mExito.show();
                        }
                    } else {
                        alert("Error al eliminar: " + (res.mensaje || "intente nuevamente"));
                    }
                    movimientoIdAEliminar = null;
                })
                .catch(function(err) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';
                    console.error("Error al eliminar movimiento:", err);
                    alert("Error de conexión al eliminar el registro.");
                });
            });
        }

        // GUARDAR O MODIFICAR MOVIMIENTO DE ALMACÉN
        var formAlmacenEl = document.getElementById("formNuevoMovimientoAlmacen");
        if (formAlmacenEl) {
            // Inicializar fecha actual por defecto (YYYY-MM-DD)
            var inputFechaReg = document.getElementById("almFechaRegistro");
            if (inputFechaReg && !inputFechaReg.value) {
                var hoy = new Date();
                var yyyy = hoy.getFullYear();
                var mm = String(hoy.getMonth() + 1).padStart(2, '0');
                var dd = String(hoy.getDate()).padStart(2, '0');
                inputFechaReg.value = yyyy + '-' + mm + '-' + dd;
            }

            formAlmacenEl.addEventListener("submit", function(e) {
                e.preventDefault();
                var editId = document.getElementById("almEditId").value;
                var fec = document.getElementById("almFechaRegistro").value;
                var prd = document.getElementById("almProducto").value.trim();
                var pres = document.getElementById("almPresentacion").value.trim();
                var cant = parseFloat(document.getElementById("almCantidad").value);
                var und = document.getElementById("almUnidad").value.trim();
                var venc = document.getElementById("almFechaVencimiento").value;
                var provDest = document.getElementById("almProveedorDestino").value.trim();
                var prc = document.getElementById("almPrecio").value || 0;
                var nts = document.getElementById("almNotas").value.trim();

                var tip = "INGRESO";
                var radioChecked = document.querySelector('input[name="almAccionRadio"]:checked');
                if (radioChecked) tip = radioChecked.value;

                if (!prd) {
                    alert("Por favor ingrese el nombre del producto.");
                    return;
                }
                if (isNaN(cant) || cant <= 0) {
                    alert("Por favor ingrese una cantidad válida mayor a 0.");
                    return;
                }
                if (!und) {
                    alert("Por favor ingrese la unidad de medida.");
                    return;
                }

                var btnGuardar = document.getElementById("btnGuardarAlmacen");
                if (btnGuardar) {
                    btnGuardar.disabled = true;
                    btnGuardar.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Guardando...';
                }

                var bodyParams = "fecha_registro=" + encodeURIComponent(fec) +
                    "&tipo_movimiento=" + encodeURIComponent(tip) +
                    "&producto=" + encodeURIComponent(prd) +
                    "&presentacion=" + encodeURIComponent(pres) +
                    "&cantidad=" + encodeURIComponent(cant) +
                    "&unidad_medida=" + encodeURIComponent(und) +
                    "&fecha_vencimiento=" + encodeURIComponent(venc) +
                    "&proveedor_destino=" + encodeURIComponent(provDest) +
                    "&precio_unitario=" + encodeURIComponent(prc) +
                    "&notas=" + encodeURIComponent(nts);

                if (editId) {
                    bodyParams += "&accion=modificar&id=" + encodeURIComponent(editId);
                }

                fetch(ctx + "/api/salon/almacen-movimientos", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: bodyParams
                })
                .then(function(r) { return r.json(); })
                .then(function(data) {
                    if (btnGuardar) {
                        btnGuardar.disabled = false;
                        if (editId) {
                            btnGuardar.innerHTML = '<i class="fa-solid fa-pen-to-square me-1"></i> ACTUALIZAR REGISTRO';
                        } else {
                            btnGuardar.innerHTML = '<i class="fa-solid fa-floppy-disk me-1"></i> GUARDAR REGISTRO';
                        }
                    }

                    if (data.ok) {
                        if (editId) {
                            cancelarEdicionAlmacen();
                            cargarAlmacenMovimientosList();
                            alert("¡Registro actualizado exitosamente en la base de datos!");
                        } else {
                            var badgeTipoEl = document.getElementById("confModalTipo");
                            badgeTipoEl.innerText = tip;
                            if (tip === "INGRESO") {
                                badgeTipoEl.className = "badge bg-success";
                            } else if (tip === "SALIDA") {
                                badgeTipoEl.className = "badge bg-primary";
                            } else {
                                badgeTipoEl.className = "badge bg-danger";
                            }

                            document.getElementById("confModalProducto").innerText = prd;
                            document.getElementById("confModalCantidad").innerText = cant + " " + und;
                            document.getElementById("confModalPresentacion").innerText = pres || "(Sin presentación especificada)";

                            var modalConf = new bootstrap.Modal(document.getElementById("modalConfirmacionGuardadoAlmacen"));
                            modalConf.show();

                            // Limpiar formulario y mantener fecha actual
                            cancelarEdicionAlmacen();
                            cargarAlmacenMovimientosList();
                        }
                    } else {
                        alert("Error al guardar: " + (data.mensaje || "intente nuevamente"));
                    }
                })
                .catch(function(err) {
                    if (btnGuardar) {
                        btnGuardar.disabled = false;
                        if (editId) {
                            btnGuardar.innerHTML = '<i class="fa-solid fa-pen-to-square me-1"></i> ACTUALIZAR REGISTRO';
                        } else {
                            btnGuardar.innerHTML = '<i class="fa-solid fa-floppy-disk me-1"></i> GUARDAR REGISTRO';
                        }
                    }
                    console.error("Error al registrar o modificar movimiento:", err);
                    alert("Error de conexión al guardar el movimiento.");
                });
            });
        }

        // 3.1 PRODUCTOS CATÁLOGO
        function cargarProductosList() {
            fetch(ctx + "/api/salon/productos")
                .then(function(r) { return r.json(); })
                .then(function(prods) {
                    var tbody = document.getElementById("tbodyProductosList");
                    if (!Array.isArray(prods) || !tbody) return;
                    var html = "";
                    prods.forEach(function(p) {
                        html += '<tr><td><strong>' + p.nombre + '</strong></td><td><span class="badge bg-secondary">' + p.categoria_nombre + '</span></td><td><strong class="text-success">S/ ' + Number(p.precio_venta).toFixed(2) + '</strong></td><td>S/ ' + Number(p.precio_compra).toFixed(2) + '</td></tr>';
                    });
                    tbody.innerHTML = html;
                });
        }

        var formProdEl = document.getElementById("formNuevoProducto");
        if (formProdEl) {
            formProdEl.addEventListener("submit", function(e) {
                e.preventDefault();
                var inpNom = document.getElementById("proNombre");
                var inpVta = document.getElementById("proVenta");
                var nom = inpNom.value.trim();
                var vta = parseFloat(inpVta.value);
                var cmp = document.getElementById("proCompra").value || 0;

                if (!nom) {
                    inpNom.classList.add("input-invalido");
                    return;
                } else inpNom.classList.remove("input-invalido");

                if (isNaN(vta) || vta <= 0) {
                    inpVta.classList.add("input-invalido");
                    return;
                } else inpVta.classList.remove("input-invalido");

                fetch(ctx + "/api/salon/productos", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "nombre=" + encodeURIComponent(nom) + "&precio_venta=" + encodeURIComponent(vta) + "&precio_compra=" + encodeURIComponent(cmp)
                }).then(function(r) { return r.json(); })
                .then(function(data) {
                    if (data.ok) {
                        formProdEl.reset();
                        cargarProductosList();
                        alert("¡Plato '" + nom + "' registrado con éxito!");
                    }
                });
            });
        }

        // 4. CLIENTES
        var clienteIdAEliminar = null;

        function cargarClientesList() {
            var tbody = document.getElementById("tbodyClientesList");
            if (tbody) {
                tbody.innerHTML = '<tr><td colspan="5" class="text-center py-3 text-muted"><i class="fa-solid fa-spinner fa-spin me-2"></i>Cargando clientes...</td></tr>';
            }
            fetch(ctx + "/api/salon/clientes")
                .then(function(r) { return r.json(); })
                .then(function(clis) {
                    if (!tbody) return;
                    if (!Array.isArray(clis) || clis.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="5" class="text-center py-4 text-muted">No hay clientes registrados en la base de datos.</td></tr>';
                        return;
                    }
                    var html = "";
                    clis.forEach(function(c) {
                        var safeNombre = (c.nombres || '').replace(/'/g, "\\'").replace(/"/g, "&quot;");
                        var safeDoc = (c.nro_documento || '-').replace(/'/g, "\\'");
                        html += '<tr>' +
                            '<td><strong>' + (c.nombres || '-') + '</strong></td>' +
                            '<td>' + (c.nro_documento || '-') + '</td>' +
                            '<td>' + (c.telefono || '-') + '</td>' +
                            '<td>' + (c.direccion || '-') + '</td>' +
                            '<td class="text-center">' +
                                '<button type="button" class="btn btn-sm btn-light border text-danger" title="Eliminar cliente" style="width: 32px; height: 32px; border-radius: 8px; padding: 0; display: inline-flex; align-items: center; justify-content: center; box-shadow: 0 1px 2px rgba(0,0,0,0.05);" onclick="eliminarClientePrompt(' + c.id + ', \'' + safeNombre + '\', \'' + safeDoc + '\')">' +
                                    '<i class="fa-solid fa-trash-can" style="font-size: 13px;"></i>' +
                                '</button>' +
                            '</td>' +
                        '</tr>';
                    });
                    tbody.innerHTML = html;
                })
                .catch(function(err) {
                    if (tbody) tbody.innerHTML = '<tr><td colspan="5" class="text-center py-3 text-danger">Error al cargar clientes</td></tr>';
                });
        }

        function eliminarClientePrompt(id, nombre, doc) {
            clienteIdAEliminar = id;
            var nomEl = document.getElementById("modalEliminarNombreCliente");
            if (nomEl) nomEl.innerText = nombre || "Cliente";
            var docEl = document.getElementById("modalEliminarDocCliente");
            if (docEl) docEl.innerText = doc || "-";

            var modalEl = document.getElementById("modalConfirmarEliminacionCliente");
            if (modalEl) {
                var modal = bootstrap.Modal.getInstance(modalEl) || new bootstrap.Modal(modalEl);
                modal.show();
            }
        }

        var btnConfirmDelCli = document.getElementById("btnConfirmarEliminarCliente");
        if (btnConfirmDelCli) {
            btnConfirmDelCli.addEventListener("click", function() {
                if (!clienteIdAEliminar) return;
                var btn = this;
                btn.disabled = true;
                btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Eliminando...';

                fetch(ctx + "/api/salon/clientes", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "accion=eliminar&id=" + encodeURIComponent(clienteIdAEliminar)
                })
                .then(function(r) { return r.json(); })
                .then(function(res) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';

                    var modalEl = document.getElementById("modalConfirmarEliminacionCliente");
                    if (modalEl) {
                        var modal = bootstrap.Modal.getInstance(modalEl);
                        if (modal) modal.hide();
                    }

                    if (res.ok) {
                        cargarClientesList();
                        document.getElementById("modalExitoCatTitulo").innerText = "Cliente Eliminado";
                        document.getElementById("modalExitoCatMensaje").innerText = "El cliente ha sido eliminado permanentemente de la base de datos.";
                        var modalExitoEl = document.getElementById("modalExitoCategoria");
                        if (modalExitoEl) {
                            var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                            mExito.show();
                        }
                    } else {
                        alert("Error al eliminar cliente: " + (res.mensaje || "intente nuevamente"));
                    }
                    clienteIdAEliminar = null;
                })
                .catch(function(err) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';
                    console.error("Error al eliminar cliente:", err);
                    alert("Error de conexión al eliminar cliente.");
                });
            });
        }

        var formCliEl = document.getElementById("formNuevoCliente");
        if (formCliEl) {
            formCliEl.addEventListener("submit", function(e) {
                e.preventDefault();
                var inpNom = document.getElementById("cliNombres");
                var nom = inpNom.value.trim();
                var doc = document.getElementById("cliDoc").value.trim();
                var tel = document.getElementById("cliTel").value.trim();
                var dir = document.getElementById("cliDir").value.trim();

                if (!nom) {
                    inpNom.classList.add("input-invalido");
                    return;
                } else inpNom.classList.remove("input-invalido");

                fetch(ctx + "/api/salon/clientes", {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "nombres=" + encodeURIComponent(nom) + "&nro_doc=" + encodeURIComponent(doc) + "&telefono=" + encodeURIComponent(tel) + "&direccion=" + encodeURIComponent(dir)
                }).then(function(r) { return r.json(); })
                .then(function(data) {
                    if (data.ok) {
                        formCliEl.reset();
                        cargarClientesList();
                        alert("¡Cliente '" + nom + "' registrado con éxito!");
                    }
                });
            });
        }

        // 5. DEUDORES (ROJO = DEUDA PENDIENTE / VERDE = PAGADO AL DÍA)
        function cargarDeudoresList() {
            fetch(ctx + "/api/salon/deudores")
                .then(function(r) { return r.json(); })
                .then(function(deus) {
                    var tbody = document.getElementById("tbodyDeudoresList");
                    if (!Array.isArray(deus)) return;
                    var html = "";
                    deus.forEach(function(d, index) {
                        html += '<tr>' +
                            '<td class="py-3 px-3"><strong class="fs-6 text-dark">' + d.cliente + '</strong></td>' +
                            '<td class="py-3 px-3"><span class="fw-bold text-dark">' + d.telefono + '</span></td>' +
                            '<td class="py-3 px-3"><span id="badgeDeuda_' + index + '" class="badge bg-danger fs-6 px-3 py-2 rounded-pill"><i class="fa-solid fa-circle-exclamation me-1"></i> DEUDA: <span id="saldoDeuda_' + index + '">S/ ' + Number(d.deuda).toFixed(2) + '</span></span></td>' +
                            '<td class="py-3 px-3"><small class="text-muted fw-semibold">' + d.nota + '</small></td>' +
                            '<td class="py-3 px-3 text-center"><button class="btn btn-sm btn-success rounded-pill fw-bold px-3 py-2 shadow-sm" onclick="cobrarDeuda(this, ' + index + ', \'' + d.cliente.replace(/'/g, "") + '\')"><i class="fa-solid fa-hand-holding-dollar me-1"></i> Cobrar / Abonar</button></td>' +
                        '</tr>';
                    });
                    tbody.innerHTML = html;
                });
        }

        // =====================================================================
        // LOGICA DE COCINA (KDS 3 COLUMNAS Y TEMPORIZADORES)
        // =====================================================================
        var TIEMPO_EN_BANDEJA_MS = 90000;
        var itemsKDS = [];
        var entregadosKDS = [];

        var containerEspera = document.getElementById("containerEspera");
        var containerPreparando = document.getElementById("containerPreparando");
        var containerListo = document.getElementById("containerListo");
        var countColEspera = document.getElementById("countColEspera");
        var countColPreparando = document.getElementById("countColPreparando");
        var countColListo = document.getElementById("countColListo");
        var badgeTotalCocina = document.getElementById("badgeTotalCocina");
        var mCountEspera = document.getElementById("mCountEspera");
        var mCountPreparando = document.getElementById("mCountPreparando");
        var mCountListo = document.getElementById("mCountListo");
        var kdsBumpBar = document.getElementById("kdsBumpBar");
        var containerEntregados = document.getElementById("containerEntregados");
        var countEntregados = document.getElementById("countEntregados");
        var filtroOrigen = document.getElementById("filtroOrigen");

        function reproducirSonidoCampana() {
            try {
                var AudioContextClass = window.AudioContext || window.webkitAudioContext;
                if (!AudioContextClass) return;
                var actx = new AudioContextClass();
                if (actx.state === "suspended") actx.resume();
                var t = actx.currentTime;
                var osc1 = actx.createOscillator(); var gain1 = actx.createGain();
                osc1.type = "sine"; osc1.frequency.setValueAtTime(587.33, t);
                gain1.gain.setValueAtTime(0.3, t); gain1.gain.exponentialRampToValueAtTime(0.001, t + 0.6);
                osc1.connect(gain1); gain1.connect(actx.destination); osc1.start(t); osc1.stop(t + 0.6);
                var osc2 = actx.createOscillator(); var gain2 = actx.createGain();
                osc2.type = "sine"; osc2.frequency.setValueAtTime(880.0, t + 0.18);
                gain2.gain.setValueAtTime(0.35, t + 0.18); gain2.gain.exponentialRampToValueAtTime(0.001, t + 1.2);
                osc2.connect(gain2); gain2.connect(actx.destination); osc2.start(t + 0.18); osc2.stop(t + 1.2);
            } catch(e) {}
        }

        // =====================================================================
        // ALERTA ROJA Y PITIDO DE ALARMA PARA EL MOZO (CUANDO COCINA TERMINA)
        // =====================================================================
        var audioCtxPitido = null;
        var intervaloPitidoAlarma = null;

        function emitirPitidoAgudo() {
            try {
                var AudioContextClass = window.AudioContext || window.webkitAudioContext;
                if (!AudioContextClass) return;
                if (!audioCtxPitido || audioCtxPitido.state === "closed") {
                    audioCtxPitido = new AudioContextClass();
                }
                if (audioCtxPitido.state === "suspended") audioCtxPitido.resume();

                var t = audioCtxPitido.currentTime;
                var osc = audioCtxPitido.createOscillator();
                var gain = audioCtxPitido.createGain();

                // Frecuencia aguda tipo beeper de restaurante (980 Hz y luego 1200 Hz)
                osc.type = "square";
                osc.frequency.setValueAtTime(980, t);
                osc.frequency.setValueAtTime(1250, t + 0.12);

                gain.gain.setValueAtTime(0.4, t);
                gain.gain.exponentialRampToValueAtTime(0.01, t + 0.28);

                osc.connect(gain);
                gain.connect(audioCtxPitido.destination);

                osc.start(t);
                osc.stop(t + 0.28);
            } catch(e) {
                console.warn("Audio Context pitido:", e);
            }
        }

        var usuarioLogueadoRol = "${rolUsuarioActivo}";
        var usuarioLogueadoNombre = "${nombreUsuarioActivo}";

        // Almacén persistente de platos listos para llevar del mozo
        var platosListosMozoMemoria = [];
        try {
            var plGuardados = localStorage.getItem("fastorder_platos_listos_mozo");
            if (plGuardados) {
                platosListosMozoMemoria = JSON.parse(plGuardados);
            }
        } catch(e) {
            platosListosMozoMemoria = [];
        }

        function guardarPlatosListosMozoStorage() {
            try {
                localStorage.setItem("fastorder_platos_listos_mozo", JSON.stringify(platosListosMozoMemoria));
            } catch(e) {}
        }

        var temporizadorAlerta10s = null;

        function activarAlarmaRojaCocina(mesaNombre, platosResumen, mozoNombre, itemOriginal) {
            // Regla: La ventana de alerta roja debe salirle al mozo que atendió la mesa, NO al admin ni al cocinero en su pantalla
            var esRolMozo = (usuarioLogueadoRol || "").toLowerCase() === "mozo";
            if (!esRolMozo) {
                // Si la sesión activa es Admin o Cocinero, no abrir ventana de alerta roja ni hacer pitido intrusivo aquí
                console.log("Alerta de pedido listo generado para el mozo: " + mozoNombre);
                return;
            }

            // Si hay un mozo específico asignado y esta sesión tiene otro nombre, verificar coincidencia
            if (mozoNombre && usuarioLogueadoNombre && usuarioLogueadoNombre !== "Administrador") {
                var nomMozoNormalizado = mozoNombre.toLowerCase().trim();
                var nomSesionNormalizado = usuarioLogueadoNombre.toLowerCase().trim();
                if (!nomMozoNormalizado.includes(nomSesionNormalizado) && !nomSesionNormalizado.includes(nomMozoNormalizado)) {
                    // Es para otro mozo
                    return;
                }
            }

            // Guardar automáticamente en la lista de 'Platos listos para llevar' si no existe ya
            var idItem = itemOriginal && itemOriginal.id ? itemOriginal.id : ("plato_" + Date.now() + "_" + Math.floor(Math.random()*1000));
            var existe = platosListosMozoMemoria.some(function(p) { return p.id === idItem || (p.mesa === mesaNombre && p.platos === platosResumen); });
            if (!existe) {
                platosListosMozoMemoria.unshift({
                    id: idItem,
                    mesa: mesaNombre || "Mesa de Salón",
                    platos: platosResumen || "Pedido terminado listo",
                    mozo: mozoNombre || usuarioLogueadoNombre,
                    fecha: Date.now()
                });
                guardarPlatosListosMozoStorage();
            }

            // Actualizar vista y badges de platos listos
            renderizarTablaPlatosListosMozo();

            // Detener cualquier pitido o timer anterior si hubiera
            detenerAlertaRojaPitido();

            // Configurar textos de la ventana roja
            var titEl = document.getElementById("alertaRojaMesaTitulo");
            if (titEl) titEl.textContent = mesaNombre || "Mesa de Salón";
            var platosEl = document.getElementById("alertaRojaPlatosResumen");
            if (platosEl) platosEl.textContent = platosResumen || "Pedido terminado listo para entregar";
            var mozoEl = document.getElementById("alertaRojaMozoNombre");
            if (mozoEl) mozoEl.textContent = mozoNombre || usuarioLogueadoNombre;

            // Abrir ventana emergente roja flotante
            var mEl = document.getElementById("modalAlertaRojaCocina");
            if (mEl) {
                var modal = bootstrap.Modal.getInstance(mEl) || new bootstrap.Modal(mEl);
                modal.show();
            }

            // Iniciar pitido continuo (cada 650ms emite un 'bip-bip' penetrante)
            emitirPitidoAgudo();
            intervaloPitidoAlarma = setInterval(function() {
                emitirPitidoAgudo();
            }, 650);

            // Temporizador de 10 segundos: si el mozo no la cierra antes, se apaga la alerta sonora,
            // se oculta la ventana flotante y el pedido permanece guardado en 'Platos listos para llevar'
            temporizadorAlerta10s = setTimeout(function() {
                detenerAlertaRojaPitido();
            }, 10000);
        }

        function detenerAlertaRojaPitido() {
            if (temporizadorAlerta10s) {
                clearTimeout(temporizadorAlerta10s);
                temporizadorAlerta10s = null;
            }
            if (intervaloPitidoAlarma) {
                clearInterval(intervaloPitidoAlarma);
                intervaloPitidoAlarma = null;
            }
            var mEl = document.getElementById("modalAlertaRojaCocina");
            if (mEl) {
                var modal = bootstrap.Modal.getInstance(mEl);
                if (modal) modal.hide();
            }
        }

        // =====================================================================
        // LISTA Y MODAL DE PLATOS POR LLEVAR (EXCLUSIVO PARA EL MOZO)
        // =====================================================================
        function abrirModalPlatosPorLlevarMozo() {
            detenerAlertaRojaPitido();
            renderizarTablaPlatosListosMozo();
            var modalEl = document.getElementById("modalPlatosPorLlevarMozo");
            if (modalEl) {
                var modal = bootstrap.Modal.getInstance(modalEl) || new bootstrap.Modal(modalEl);
                modal.show();
            }
        }

        function renderizarTablaPlatosListosMozo() {
            var tbody = document.getElementById("tbodyPlatosListosMozo");
            var badgeNav = document.getElementById("badgePlatosListosMozo");
            var badgeSide = document.getElementById("countSidebarPlatosMozo");
            var btnNav = document.getElementById("tabNavPlatosMozo");
            var btnSide = document.getElementById("btnSidebarPlatosMozo");

            // Reunir platos en despacho de KDS más los acumulados en memoria/storage
            var mapaItems = {};
            itemsKDS.forEach(function(it) {
                if (it.estado === "en_despacho") {
                    mapaItems[it.id] = {
                        id: it.id,
                        mesa: it.mesa || (it.cliente ? it.cliente : "Salón"),
                        platos: (it.cant || 1) + "x " + it.producto,
                        mozo: it.mozo || "Mozo de Turno"
                    };
                }
            });

            platosListosMozoMemoria.forEach(function(it) {
                if (!mapaItems[it.id]) {
                    mapaItems[it.id] = {
                        id: it.id,
                        mesa: it.mesa,
                        platos: it.platos,
                        mozo: it.mozo
                    };
                }
            });

            var listaFinal = Object.values(mapaItems);
            var cantidad = listaFinal.length;

            if (badgeNav) badgeNav.textContent = cantidad;
            if (badgeSide) badgeSide.textContent = cantidad;

            // Parpadeo en color rojo si tiene platos listos dentro
            if (cantidad > 0) {
                if (btnNav) btnNav.classList.add("btn-parpadeo-rojo");
                if (btnSide) btnSide.classList.add("btn-parpadeo-rojo");
            } else {
                if (btnNav) btnNav.classList.remove("btn-parpadeo-rojo");
                if (btnSide) btnSide.classList.remove("btn-parpadeo-rojo");
            }

            if (!tbody) return;

            if (cantidad === 0) {
                tbody.innerHTML = '<tr><td colspan="5" class="text-center py-5 text-muted">' +
                    '<i class="fa-solid fa-check-double mb-2 d-block text-success" style="font-size: 28px; opacity: 0.6;"></i>' +
                    'No hay platos pendientes de llevar a las mesas.' +
                    '</td></tr>';
                return;
            }

            var html = "";
            listaFinal.forEach(function(it) {
                html += '<tr>' +
                    '<td class="py-3 px-3">' +
                        '<div class="fw-bold text-dark fs-6"><i class="fa-solid fa-chair me-1 text-primary"></i> ' + (it.mesa || "Salón") + '</div>' +
                    '</td>' +
                    '<td class="py-3 px-3">' +
                        '<strong class="text-danger fs-6">' + it.platos + '</strong>' +
                    '</td>' +
                    '<td class="py-3 px-3"><span class="badge bg-light text-dark border px-2.5 py-1.5 fw-bold"><i class="fa-solid fa-user-tie me-1 text-secondary"></i>' + (it.mozo || "Mozo") + '</span></td>' +
                    '<td class="py-3 px-3 text-center">' +
                        '<span class="badge bg-danger text-white px-3 py-1.5 rounded-pill fw-bold" style="letter-spacing: 0.5px;">' +
                            '<i class="fa-solid fa-bell me-1"></i> LISTO PARA LLEVAR' +
                        '</span>' +
                    '</td>' +
                    '<td class="py-3 px-3 text-center">' +
                        '<button type="button" class="btn btn-sm btn-danger fw-bold px-3 py-1.5 rounded-pill shadow-sm d-inline-flex align-items-center gap-1.5" onclick="mozoRecogerPlato(\'' + it.id + '\')">' +
                            '<i class="fa-solid fa-hand-holding-hand"></i> Recoger' +
                        '</button>' +
                    '</td>' +
                '</tr>';
            });

            tbody.innerHTML = html;
        }

        function mozoRecogerPlato(itemId) {
            // Eliminar de la lista de platos listos
            platosListosMozoMemoria = platosListosMozoMemoria.filter(function(x) { return x.id !== itemId; });
            guardarPlatosListosMozoStorage();

            // Si estaba en itemsKDS en fase de despacho, moverlo o retirarlo
            var it = itemsKDS.find(function(x) { return x.id === itemId; });
            if (it) {
                window.moverKDS(itemId, 1);
            }

            // Actualizar la vista de la tabla y los parpadeos
            renderizarTablaPlatosListosMozo();
        }

        function parseFecha(fechaStr) {
            if (!fechaStr) return null;
            var tieneZona = /(Z|[+-]\d{2}:?\d{2})$/i.test(fechaStr);
            var d = new Date(tieneZona ? fechaStr : fechaStr.replace(" ", "T") + "Z");
            return isNaN(d.getTime()) ? null : d;
        }

        function segundosDesde(fechaStr) {
            var d = parseFecha(fechaStr);
            if (!d) return 0;
            return Math.max(0, Math.floor((Date.now() - d.getTime()) / 1000));
        }

        function formatearTiempo(segundos) {
            if (segundos < 60) return segundos + " s";
            var minutos = Math.floor(segundos / 60);
            if (minutos < 60) {
                var s = segundos % 60;
                return minutos + " min " + (s < 10 ? "0" : "") + s + " s";
            }
            var h = Math.floor(minutos / 60); var m = minutos % 60;
            return m ? h + " h " + m + " min" : h + " h";
        }

        function mapearEstado(estadoDB) {
            var s = (estadoDB || "").toLowerCase().trim();
            if (s === "en_despacho" || s === "listo" || s.includes("ready") || s.includes("despacho")) return "en_despacho";
            if (s === "en_proceso" || s === "preparando" || s.includes("prep") || s.includes("fuego")) return "en_proceso";
            if (s === "en_cocina" || s === "espera" || s.includes("cola") || s.includes("pend")) return "en_cocina";
            return "en_cocina";
        }

        function cargarSupabase() {
            if (!supabaseClient) return Promise.resolve([]);
            return supabaseClient.from("detalle_venta")
                .select("id, id_venta, cantidad, descripcion, estado, nota, ventas(fecha, id_mesa, nombre_ref, mesas(nombre))")
                .in("estado", ["en_cocina", "en_proceso", "en_despacho"])
                .then(function(res) {
                    if (res.error) return [];
                    return (res.data || []).map(function(r) {
                        var nombreMesa = (r.ventas && r.ventas.mesas && r.ventas.mesas.nombre) ? r.ventas.mesas.nombre : null;
                        var esParaLlevar = (nombreMesa || "").toLowerCase().includes("llevar");
                        return {
                            id: "sb_" + r.id, rawId: r.id, origen: "supabase", pedidoId: r.id_venta,
                            cant: Number(r.cantidad || 1), producto: r.descripcion || ("Item #" + r.id),
                            nota: r.nota && r.nota !== "-" ? r.nota : "", mesa: esParaLlevar ? null : nombreMesa,
                            cliente: esParaLlevar ? ((r.ventas && r.ventas.nombre_ref) ? r.ventas.nombre_ref.trim() : "Para Llevar") : null,
                            estado: mapearEstado(r.estado), desde: (r.ventas && r.ventas.fecha) ? r.ventas.fecha : null
                        };
                    });
                }).catch(function() { return []; });
        }

        function cargarFastOrder() {
            return fetch(ctx + "/pedidos?formato=json")
                .then(function(res) { return res.json(); })
                .then(function(pedidos) {
                    if (!Array.isArray(pedidos)) return [];
                    return pedidos.filter(function(p) { return p.estado === 'espera' || p.estado === 'preparando' || p.estado === 'listo'; })
                        .map(function(p) {
                            var notaStr = p.nota || "";
                            var mozoDetectado = "";
                            var matchMozo = notaStr.match(/\[Mozo:\s*([^\]]+)\]/i);
                            if (matchMozo && matchMozo[1]) {
                                mozoDetectado = matchMozo[1].trim();
                            }
                            return {
                                id: "fo_" + p.id, rawId: p.id, origen: "fastorder", pedidoId: p.numero || ("#" + p.id),
                                cant: 1, producto: p.productosResumen || "Pedido FastOrder", nota: p.nota || "",
                                mesa: p.ubicacion && p.ubicacion.toLowerCase().includes("mesa") ? p.ubicacion : null,
                                cliente: p.cliente || "Cliente", mozo: mozoDetectado,
                                estado: mapearEstado(p.estado),
                                desde: new Date(Date.now() - 120000).toISOString()
                            };
                        });
                }).catch(function() { return []; });
        }

        // Almacenamiento de pedidos ya alertados para no repetir la alarma del mismo pedido
        var pedidosAlertadosMozoSet = new Set();

        function verificarPedidosListosParaMozo(listaItems) {
            var esRolMozo = (usuarioLogueadoRol || "").toLowerCase() === "mozo";
            if (!esRolMozo) return;

            var listos = listaItems.filter(function(it) {
                return it.estado === "en_despacho";
            });

            listos.forEach(function(it) {
                if (!pedidosAlertadosMozoSet.has(it.id)) {
                    pedidosAlertadosMozoSet.add(it.id);
                    activarAlarmaRojaCocina(it.mesa || it.cliente || "Mesa de Salón", it.producto, it.mozo || usuarioLogueadoNombre, it);
                }
            });
        }

        // Mapa de bloqueos temporales para que el polling no regrese el estado mientras se actualiza en el servidor
        var transicionesPendientesKDS = {};

        function sincronizarKDS() {
            Promise.all([cargarSupabase(), cargarFastOrder()]).then(function(results) {
                var ahora = Date.now();
                var combinados = results[0].concat(results[1]);

                // Aplicar estados de transición reciente
                combinados.forEach(function(it) {
                    if (transicionesPendientesKDS[it.id]) {
                        var trans = transicionesPendientesKDS[it.id];
                        if (ahora - trans.timestamp < 4000) {
                            it.estado = trans.estado;
                        } else {
                            delete transicionesPendientesKDS[it.id];
                        }
                    }
                });

                // Si fue entregado recientemente, no mostrarlo en columnas activas
                itemsKDS = combinados.filter(function(it) {
                    if (transicionesPendientesKDS[it.id] && transicionesPendientesKDS[it.id].entregado) {
                        return false;
                    }
                    return true;
                });

                renderizarKDS();
                verificarPedidosListosParaMozo(itemsKDS);
                renderizarTablaPlatosListosMozo();
            });
        }

        // Canal de sincronización inter-pestañas inmediato (BroadcastChannel y Storage)
        var canalComandasEnVivo = null;
        try {
            canalComandasEnVivo = new BroadcastChannel("fastorder_kds_comandas");
            canalComandasEnVivo.onmessage = function(ev) {
                var data = ev.data || {};
                if (data.accion === "alerta_pedido_listo_mozo") {
                    // Recibir la señal de la cocina: activar la ventana roja y pitido solo si esta pantalla es del mozo
                    activarAlarmaRojaCocina(data.mesa, data.producto, data.mozo, { id: data.id || ("bc_" + Date.now()) });
                } else if (data.accion === "solicitud_pedido_qr_cliente") {
                    // El cliente escaneó el QR y envió el pedido al mozo
                    recibirPedidoQRClienteParaMozo(data);
                }
                // Refrescar KDS y mesas inmediatamente
                sincronizarKDS();
                cargarMesasSalon();
            };
        } catch(e) {}

        window.addEventListener("storage", function(e) {
            if (e.key === "fastorder_alerta_mozo_ping") {
                try {
                    var data = JSON.parse(e.newValue || "{}");
                    if (data && data.mesa) {
                        activarAlarmaRojaCocina(data.mesa, data.producto, data.mozo, { id: data.id || ("st_" + Date.now()) });
                    }
                } catch(err) {}
                sincronizarKDS();
                cargarMesasSalon();
            } else if (e.key === "fastorder_qr_solicitud_ping") {
                try {
                    var dataQR = JSON.parse(e.newValue || "{}");
                    if (dataQR && dataQR.mesa) {
                        recibirPedidoQRClienteParaMozo(dataQR);
                    }
                } catch(err) {}
            } else if (e.key === "fastorder_kds_sync_ping") {
                sincronizarKDS();
                cargarMesasSalon();
            }
        });

        function notificarCambioKDS() {
            try {
                if (canalComandasEnVivo) {
                    canalComandasEnVivo.postMessage({ accion: "cambio_estado_kds", time: Date.now() });
                }
                localStorage.setItem("fastorder_kds_sync_ping", Date.now());
            } catch(e) {}
        }

        function emitirAlertaParaMozo(it) {
            var mesaNom = it.mesa || it.cliente || "Mesa de Salón";
            var prodNom = (it.cant || 1) + "x " + (it.producto || "Pedido Terminado");
            var mozoNom = it.mozo || "${sessionScope.usuario.nombres}";
            var itemId = it.id || ("plato_" + Date.now());

            // Enviar mensaje al mozo a través del canal inter-pestañas y localStorage
            try {
                if (canalComandasEnVivo) {
                    canalComandasEnVivo.postMessage({
                        accion: "alerta_pedido_listo_mozo",
                        id: itemId,
                        mesa: mesaNom,
                        producto: prodNom,
                        mozo: mozoNom,
                        time: Date.now()
                    });
                }
                localStorage.setItem("fastorder_alerta_mozo_ping", JSON.stringify({
                    id: itemId,
                    mesa: mesaNom,
                    producto: prodNom,
                    mozo: mozoNom,
                    time: Date.now()
                }));
            } catch(e) {}

            // Si por casualidad la misma pantalla estuviera en rol mozo, activarla
            activarAlarmaRojaCocina(mesaNom, prodNom, mozoNom, it);
        }

        // Sincronización continua de alta velocidad (cada 1.5 segundos) sin recargar página
        setInterval(function() {
            sincronizarKDS();
        }, 1500);

        window.moverKDS = function(itemId, direccion) {
            var it = itemsKDS.find(function(x) { return x.id === itemId; });
            if (!it) return;
            var estados = ["en_cocina", "en_proceso", "en_despacho"];
            var actualIdx = estados.indexOf(it.estado);
            // Siempre hacia adelante
            var nuevoIdx = actualIdx + 1;

            if (nuevoIdx >= estados.length) {
                // FASE FINAL: ENTREGAR
                transicionesPendientesKDS[it.id] = { estado: "entregado", entregado: true, timestamp: Date.now() };
                itemsKDS = itemsKDS.filter(function(x) { return x.id !== it.id; });
                entregadosKDS.unshift({ item: it, entregadoAt: Date.now() });
                renderizarKDS();
                reproducirSonidoCampana();

                if (it.origen === "supabase" && supabaseClient) {
                    supabaseClient.from("detalle_venta").update({ estado: "listo" }).eq("id", it.rawId).then(function() {
                        emitirAlertaParaMozo(it);
                        notificarCambioKDS();
                    });
                } else {
                    fetch(ctx + "/pedidos", {
                        method: "POST",
                        headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8", "X-CSRF-TOKEN": csrfToken },
                        body: "accion=cambiarEstado&id=" + encodeURIComponent(it.rawId) + "&nuevoEstado=recogido&_csrf=" + encodeURIComponent(csrfToken)
                    }).then(function() {
                        emitirAlertaParaMozo(it);
                        notificarCambioKDS();
                    });
                }
                return;
            }

            if (nuevoIdx >= 0) {
                var nuevoEstado = estados[nuevoIdx];
                it.estado = nuevoEstado;
                transicionesPendientesKDS[it.id] = { estado: nuevoEstado, timestamp: Date.now() };
                reproducirSonidoCampana();
                renderizarKDS();

                if (it.origen === "supabase" && supabaseClient) {
                    supabaseClient.from("detalle_venta").update({ estado: nuevoEstado }).eq("id", it.rawId).then(function() {
                        notificarCambioKDS();
                    });
                } else {
                    var mapFO = nuevoEstado === "en_proceso" ? "preparando" : (nuevoEstado === "en_despacho" ? "listo" : "espera");
                    fetch(ctx + "/pedidos", {
                        method: "POST",
                        headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8", "X-CSRF-TOKEN": csrfToken },
                        body: "accion=cambiarEstado&id=" + encodeURIComponent(it.rawId) + "&nuevoEstado=" + encodeURIComponent(mapFO) + "&_csrf=" + encodeURIComponent(csrfToken)
                    }).then(function() {
                        notificarCambioKDS();
                    });
                }
            }
        };

        window.deshacerEntrega = function(itemId) {
            var idx = entregadosKDS.findIndex(function(e) { return e.item.id === itemId; });
            if (idx === -1) return;
            var ent = entregadosKDS[idx];
            entregadosKDS.splice(idx, 1);
            ent.item.estado = "en_despacho";
            itemsKDS.push(ent.item);
            renderizarKDS();
        };

        function renderizarKDS() {
            var filtro = filtroOrigen ? filtroOrigen.value : "todos";
            var visibles = itemsKDS.filter(function(it) {
                if (filtro === "supabase") return it.origen === "supabase";
                if (filtro === "fastorder") return it.origen === "fastorder";
                return true;
            });

            var cEspera = visibles.filter(function(i) { return i.estado === "en_cocina"; });
            var cPrep = visibles.filter(function(i) { return i.estado === "en_proceso"; });
            var cListo = visibles.filter(function(i) { return i.estado === "en_despacho"; });

            countColEspera.textContent = cEspera.length;
            countColPreparando.textContent = cPrep.length;
            countColListo.textContent = cListo.length;
            mCountEspera.textContent = cEspera.length;
            mCountPreparando.textContent = cPrep.length;
            mCountListo.textContent = cListo.length;
            badgeTotalCocina.textContent = visibles.length;

            renderColumnaHtml(containerEspera, cEspera, "en_cocina");
            renderColumnaHtml(containerPreparando, cPrep, "en_proceso");
            renderColumnaHtml(containerListo, cListo, "en_despacho");
            renderBumpBarHtml();
        }

        function renderColumnaHtml(container, items, estadoCol) {
            if (items.length === 0) {
                container.innerHTML = '<div class="text-center py-5 text-muted fst-italic border rounded-4 border-dashed">Sin pedidos en esta fase</div>';
                return;
            }
            var html = "";
            items.forEach(function(it) {
                var seg = segundosDesde(it.desde);
                var esUrgente = seg >= 15 * 60;
                var esLlevar = it.cliente !== null;
                var avatar = esLlevar ? "🥡" : (it.mesa || "?");
                var titulo = it.cliente ? it.cliente : ("Mesa " + (it.mesa || "?"));

                var btnActionHtml = '';
                if (estadoCol === 'en_cocina') {
                    btnActionHtml = '<button class="kds-btn-action btn-next w-100 d-flex align-items-center justify-content-center gap-2" onclick="moverKDS(\'' + it.id + '\', 1)" style="height: 52px; font-size: 15px; font-weight: 900; border-radius: 18px; background: #e0f2fe; color: #0284c7; border: 2px solid #bae6fd;">' +
                                        '<i class="fa-solid fa-fire-burner"></i> INICIAR PREPARACIÓN →' +
                                    '</button>';
                } else if (estadoCol === 'en_proceso') {
                    btnActionHtml = '<button class="kds-btn-action btn-next w-100 d-flex align-items-center justify-content-center gap-2" onclick="moverKDS(\'' + it.id + '\', 1)" style="height: 52px; font-size: 15px; font-weight: 900; border-radius: 18px; background: #fef3c7; color: #d97706; border: 2px solid #fde68a;">' +
                                        '<i class="fa-solid fa-bell-concierge"></i> PLATO LISTO PARA SERVIR →' +
                                    '</button>';
                } else {
                    btnActionHtml = '<button class="kds-btn-action btn-deliver w-100 d-flex align-items-center justify-content-center gap-2" onclick="moverKDS(\'' + it.id + '\', 1)" style="height: 52px; font-size: 15.5px; font-weight: 900; border-radius: 18px; background: #16a34a; color: #ffffff; border: 2px solid #15803d; box-shadow: 0 4px 14px rgba(22, 163, 74, 0.4);">' +
                                        '<i class="fa-solid fa-check-double"></i> ENTREGAR A MOZO / DESPACHAR' +
                                    '</button>';
                }

                html += '<article class="kds-card ' + (esUrgente ? 'es-urgente ' : '') + (it.estado === 'en_proceso' ? 'estado-en_proceso ' : '') + '">' +
                    '<div class="kds-card-header">' +
                        '<div class="d-flex align-items-center gap-3">' +
                            '<div class="kds-avatar-circle">' + avatar + '</div>' +
                            '<div>' +
                                '<h3 style="font-size: 1.15rem; font-weight: 900; margin: 0;">' + titulo + '</h3>' +
                                '<div style="font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase;">' + (esLlevar ? '🥡 Llevar' : '🪑 Local') + ' • #' + it.pedidoId + '</div>' +
                            '</div>' +
                        '</div>' +
                        '<div class="fw-bold" style="font-size: 1.1rem; color: #94a3b8;">' +
                            '<span class="timer-tick" data-desde="' + (it.desde || '') + '">' + formatearTiempo(seg) + '</span>' +
                        '</div>' +
                    '</div>' +
                    '<div class="kds-item-box">' +
                        '<div class="kds-cant-number">' + it.cant + '</div>' +
                        '<div class="flex-1">' +
                            '<p class="kds-item-title">' + it.producto + '</p>' +
                            (it.nota ? '<small class="text-warning fw-bold d-block mt-1">¡ ' + it.nota + ' !</small>' : '') +
                        '</div>' +
                    '</div>' +
                    '<div class="w-100">' +
                        btnActionHtml +
                    '</div>' +
                '</article>';
            });
            container.innerHTML = html;
        }

        function renderBumpBarHtml() {
            if (entregadosKDS.length === 0) {
                kdsBumpBar.style.display = "none";
                return;
            }
            kdsBumpBar.style.display = "flex";
            countEntregados.textContent = entregadosKDS.length;
            var html = "";
            entregadosKDS.forEach(function(e) {
                var s = Math.max(0, Math.floor((Date.now() - e.entregadoAt) / 1000));
                var nombre = e.item.cliente ? e.item.cliente : ("Mesa " + (e.item.mesa || "?"));
                html += '<div class="kds-bumpbar-pill">' +
                    '<span style="color: var(--color-verde); font-weight: 900;">✓</span>' +
                    '<div style="font-size: 11px; line-height: 1.1;">' +
                        '<strong>' + nombre + '</strong> · ' + e.item.cant + 'x ' + e.item.producto + ' · hace ' + s + 's' +
                    '</div>' +
                    '<button class="btn btn-sm btn-dark py-0 px-2 fw-bold" onclick="deshacerEntrega(\'' + e.item.id + '\')">↺</button>' +
                '</div>';
            });
            containerEntregados.innerHTML = html;
        }

        // =====================================================================
        // LOGICA DE SALÓN & MESAS
        // =====================================================================
        // El rol activo de pantalla se vincula y valida estrictamente con el rol autenticado de la sesión
        var rolBaseServidor = "${rolUsuarioActivo}".toLowerCase();
        var rolGuardadoLS = localStorage.getItem("fastorder_rol_pantalla_activo");
        var usuarioGuardadoIdLS = localStorage.getItem("fastorder_auth_user_id");
        var currentUserId = "${empty sessionScope.usuario ? '' : sessionScope.usuario.idUsuario}";

        // Si cambió el usuario logueado o no coincide con el guardado, resetear al rol del servidor
        if (!usuarioGuardadoIdLS || usuarioGuardadoIdLS !== currentUserId) {
            rolGuardadoLS = null;
            localStorage.setItem("fastorder_auth_user_id", currentUserId);
            localStorage.setItem("fastorder_rol_pantalla_activo", rolBaseServidor);
        }

        var rolSalonActual = (rolGuardadoLS && rolGuardadoLS.trim() !== "") ? rolGuardadoLS.toLowerCase() : rolBaseServidor;
        var mesaSeleccionadaId = null;

        function cambiarRolSalon(rol) {
            var rolElegido = (rol || rolSalonActual || "${rolUsuarioActivo}").toLowerCase();
            rolSalonActual = rolElegido;
            localStorage.setItem("fastorder_rol_pantalla_activo", rolElegido);
            localStorage.setItem("fastorder_auth_user_id", currentUserId);

            var btnActual = document.getElementById("btnRolActual");
            var boxQR = document.getElementById("salonBoxQR");
            var sidebarButtons = document.getElementById("salonSidebarButtons");

            if (btnActual) {
                btnActual.className = "btn-role-tab " + (rolSalonActual === "mozo" ? "active-mozo" : (rolSalonActual === "cajero" ? "active-cajero" : (rolSalonActual === "cocina" ? "active-cocina" : "active-admin")));
                var iconTag = rolSalonActual === "mozo" ? '<i class="fa-solid fa-user-tie"></i>' : (rolSalonActual === "cajero" ? '<i class="fa-solid fa-cash-register"></i>' : (rolSalonActual === "cocina" ? '<i class="fa-solid fa-fire"></i>' : '<i class="fa-solid fa-shield-halved"></i>'));
                var rolText = rolSalonActual === "mozo" ? "Mozo" : (rolSalonActual === "cajero" ? "Cajero" : (rolSalonActual === "cocina" ? "Cocina" : "Admin"));
                btnActual.innerHTML = iconTag + ' <span>' + rolText + '</span>';
            }
            if (boxQR) boxQR.style.display = "none";

            if (sidebarButtons) {
                var btnCajaHtml = '';
                var btnConfigHtml = '';
                if (rolSalonActual === "mozo") {
                    btnCajaHtml = '<button type="button" class="btn-3d btn-rgb-caja" style="opacity: 0.45; cursor: not-allowed;" title="Permiso de Cajero requerido"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>';
                    btnConfigHtml = '<button type="button" class="btn-3d btn-rgb-config" style="opacity: 0.45; cursor: not-allowed;" title="Permiso de Admin requerido"><i class="fa-solid fa-gear"></i> Configurar</button>';
                } else if (rolSalonActual === "cajero") {
                    btnCajaHtml = '<button type="button" class="btn-3d btn-rgb-caja" onclick="abrirModulo(\'cajas\')"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>';
                    btnConfigHtml = '<button type="button" class="btn-3d btn-rgb-config" style="opacity: 0.45; cursor: not-allowed;" title="Permiso de Admin requerido"><i class="fa-solid fa-gear"></i> Configurar</button>';
                } else {
                    btnCajaHtml = '<button type="button" class="btn-3d btn-rgb-caja" onclick="abrirModulo(\'cajas\')"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>';
                    btnConfigHtml = '<button type="button" class="btn-3d btn-rgb-config" onclick="activarVista(\'config\')"><i class="fa-solid fa-gear"></i> Configurar</button>';
                }

                sidebarButtons.innerHTML = 
                    '<div class="salon-buttons-grid">' +
                        '<button type="button" class="btn-3d btn-rgb-salon" onclick="activarVista(\'salon\')"><i class="fa-solid fa-utensils"></i> Salón</button>' +
                        '<button type="button" class="btn-3d btn-rgb-cocina" onclick="activarVista(\'cocina\')"><i class="fa-solid fa-fire"></i> Cocina</button>' +
                        '<button type="button" class="btn-3d btn-rgb-delivery" onclick="abrirModulo(\'delivery\')"><i class="fa-solid fa-motorcycle"></i> Delivery</button>' +
                        '<button type="button" class="btn-3d btn-rgb-llevar" onclick="abrirModulo(\'deudores\')"><i class="fa-solid fa-bag-shopping"></i> Para llevar</button>' +
                        btnCajaHtml +
                        btnConfigHtml +
                    '</div>' +
                    '<a href="${ctx}/logout" onclick="localStorage.removeItem(\'fastorder_rol_pantalla_activo\')" class="btn-salir-sidebar btn-rgb-salir" style="width: 100%; margin-top: 8px;"><i class="fa-solid fa-power-off"></i> Salir</a>';
            }
        }

        var salonActivoId = null;
        var listaSalonesCache = [];
        var todasLasMesasCache = [];
        var salonIdAEliminar = null;

        function abrirModalGestionSalones() {
            cancelarEdicionSalon();
            cargarSalonesYMesas();
            var mEl = document.getElementById("modalModMesas");
            if (mEl) {
                var m = bootstrap.Modal.getInstance(mEl) || new bootstrap.Modal(mEl);
                m.show();
            }
        }

        function cargarSalonesYMesas() {
            fetch(ctx + "/api/salon/salones")
                .then(function(res) { return res.json(); })
                .then(function(salones) {
                    if (!Array.isArray(salones)) return;
                    listaSalonesCache = salones;

                    // Actualizar contadores
                    var badgeCount = document.getElementById("badgeTotalSalones");
                    if (badgeCount) badgeCount.textContent = salones.length;
                    var badgeModal = document.getElementById("badgeModalSalonesCount");
                    if (badgeModal) badgeModal.textContent = salones.length + (salones.length === 1 ? " salón" : " salones");

                    // Si no hay salón activo o el actual fue eliminado, seleccionar el primero
                    var existeActivo = salones.some(function(s) { return Number(s.id) === Number(salonActivoId); });
                    if (!existeActivo && salones.length > 0) {
                        salonActivoId = salones[0].id;
                    }

                    // Renderizar botones de pisos en el sidebar de Salón
                    renderizarPisosSidebar();

                    // Renderizar tabla en el modal de gestión
                    renderizarTablaGestionSalones();

                    // Renderizar las mesas del salón activo
                    renderizarMesasCanvas();
                })
                .catch(function(err) {
                    console.error("Error al cargar salones:", err);
                });
        }

        function renderizarPisosSidebar() {
            var cont = document.getElementById("salonListaPisos");
            if (!cont) return;
            if (listaSalonesCache.length === 0) {
                cont.innerHTML = '<div class="text-center py-2 text-muted" style="font-size: 11px;">No hay salones creados. Haz clic en "+ Salón".</div>';
                return;
            }

            var html = "";
            listaSalonesCache.forEach(function(s) {
                var esActivo = Number(salonActivoId) === Number(s.id);
                var btnClass = esActivo ? 'btn-success text-white shadow-sm' : 'btn-light text-muted';
                var btnStyle = esActivo ? 'background: #10b981; border: 1.5px solid #059669; box-shadow: 0 3px 0 #059669;' : 'background: #f8fafc; border: 1.5px solid #e2e8f0;';
                var badgeStyle = esActivo ? 'background: rgba(255,255,255,0.25); color: #ffffff;' : 'background: #e2e8f0; color: #64748b;';
                
                html += '<button type="button" class="btn btn-sm text-start fw-bold py-2 px-3 rounded-3 d-flex align-items-center justify-content-between ' + btnClass + '" ' +
                    'style="' + btnStyle + '" onclick="seleccionarSalon(' + s.id + ')">' +
                    '<span><i class="fa-solid fa-layer-group me-2"></i>' + (s.nombre || "Salón") + '</span>' +
                    '<span class="badge rounded-pill fw-bold" style="' + badgeStyle + ' font-size: 10px;">' + s.total_mesas + ' mesas</span>' +
                    '</button>';
            });
            cont.innerHTML = html;
        }

        function seleccionarSalon(id) {
            salonActivoId = id;
            renderizarPisosSidebar();
            renderizarMesasCanvas();
        }

        function renderizarTablaGestionSalones() {
            var tbody = document.getElementById("tbodyGestionSalones");
            if (!tbody) return;
            if (listaSalonesCache.length === 0) {
                tbody.innerHTML = '<tr><td colspan="3" class="text-center py-4 text-muted">Aún no hay salones registrados. Agrega uno arriba.</td></tr>';
                return;
            }

            var html = "";
            listaSalonesCache.forEach(function(s) {
                var safeNom = (s.nombre || '').replace(/'/g, "\\'");
                html += '<tr>' +
                    '<td class="py-2.5 px-3 fw-bold text-dark"><i class="fa-solid fa-layer-group me-2 text-success"></i>' + s.nombre + '</td>' +
                    '<td class="py-2.5 text-center"><span class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1 rounded-pill fw-bold" style="font-size: 12px;">' + s.total_mesas + ' mesas</span></td>' +
                    '<td class="py-2.5 text-end px-3">' +
                        '<button type="button" class="btn btn-sm btn-light border py-1 px-2.5 me-1 text-primary fw-bold" onclick="prepararEdicionSalon(' + s.id + ', \'' + safeNom + '\', ' + s.total_mesas + ')" title="Editar salón y cantidad de mesas"><i class="fa-solid fa-pen-to-square me-1"></i>Editar</button>' +
                        '<button type="button" class="btn btn-sm btn-light border py-1 px-2 text-danger fw-bold" onclick="eliminarSalonPrompt(' + s.id + ', \'' + safeNom + '\')" title="Eliminar salón"><i class="fa-solid fa-trash-can"></i></button>' +
                    '</td>' +
                '</tr>';
            });
            tbody.innerHTML = html;
        }

        function renderizarMesasCanvas() {
            var grid = document.getElementById("salonMesaGrid");
            if (!grid) return;
            if (!Array.isArray(todasLasMesasCache) || todasLasMesasCache.length === 0) {
                grid.innerHTML = '<div class="text-center py-5 text-muted col-12 fw-bold"><i class="fa-solid fa-spinner fa-spin me-2"></i>Cargando mesas...</div>';
                return;
            }

            var mesasFiltradas = todasLasMesasCache.filter(function(m) {
                return Number(m.id_salon) === Number(salonActivoId);
            });

            if (mesasFiltradas.length === 0) {
                grid.innerHTML = '<div class="text-center py-5 text-muted col-12 fw-bold" style="font-size: 15px;">Este salón no tiene mesas registradas. Puedes agregar mesas editándolo en "+ Salón".</div>';
                return;
            }

            var html = "";
            mesasFiltradas.forEach(function(m) {
                var esOcupada = (m.estado || "").toLowerCase() === "ocupada";
                html += '<button class="mesa-btn ' + (esOcupada ? 'ocupada' : 'libre') + '" onclick="abrirMesaModal(\'' + m.nombre + '\', \'' + m.estado + '\', ' + m.id + ')">' +
                    '<div class="mesa-numero">' + m.nombre + '</div>' +
                    '<div class="mesa-estado-text">' + m.estado + '</div>' +
                '</button>';
            });
            grid.innerHTML = html;
        }

        function cargarMesasSalon() {
            fetch(ctx + "/api/salon/mesas")
                .then(function(res) { return res.json(); })
                .then(function(mesas) {
                    if (Array.isArray(mesas)) {
                        todasLasMesasCache = mesas;
                        cargarSalonesYMesas();
                    }
                })
                .catch(function(err) {
                    console.error("Error al cargar mesas:", err);
                });
        }

        // GUARDAR / EDITAR SALÓN
        function guardarSalonForm(event) {
            event.preventDefault();
            var id = document.getElementById("gestionSalonId").value;
            var nombre = document.getElementById("gestionSalonNombre").value.trim();
            var cantidad = document.getElementById("gestionSalonCantidad").value;

            if (!nombre) {
                alert("Por favor escribe el nombre del salón o piso.");
                return;
            }
            if (!cantidad || Number(cantidad) < 1) {
                alert("Por favor ingresa una cantidad de mesas válida (mínimo 1).");
                return;
            }

            var accion = id ? "editar" : "crear";
            var params = "accion=" + encodeURIComponent(accion) +
                         "&nombre=" + encodeURIComponent(nombre) +
                         "&cantidad_mesas=" + encodeURIComponent(cantidad);
            if (id) params += "&id=" + encodeURIComponent(id);

            var btnSubmit = document.getElementById("btnGuardarSalon");
            btnSubmit.disabled = true;
            btnSubmit.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Guardando...';

            fetch(ctx + "/api/salon/salones", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: params
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                btnSubmit.disabled = false;
                btnSubmit.innerHTML = '<i class="fa-solid fa-plus me-1"></i> Guardar';
                cancelarEdicionSalon();
                cargarMesasSalon();
            })
            .catch(function(err) {
                btnSubmit.disabled = false;
                btnSubmit.innerHTML = '<i class="fa-solid fa-plus me-1"></i> Guardar';
                alert("Error al guardar el salón.");
            });
        }

        function prepararEdicionSalon(id, nombre, totalMesas) {
            document.getElementById("gestionSalonId").value = id;
            document.getElementById("gestionSalonNombre").value = nombre;
            document.getElementById("gestionSalonCantidad").value = totalMesas;
            var btnSubmit = document.getElementById("btnGuardarSalon");
            btnSubmit.innerHTML = '<i class="fa-solid fa-check me-1"></i> Actualizar';
            btnSubmit.className = "btn btn-primary fw-bold w-100 py-2.5 rounded-pill";
            document.getElementById("btnCancelarEdicionSalon").classList.remove("d-none");
            document.getElementById("gestionSalonNombre").focus();
        }

        function cancelarEdicionSalon() {
            var f = document.getElementById("formGestionSalon");
            if (f) f.reset();
            var idEl = document.getElementById("gestionSalonId");
            if (idEl) idEl.value = "";
            var btnSubmit = document.getElementById("btnGuardarSalon");
            if (btnSubmit) {
                btnSubmit.innerHTML = '<i class="fa-solid fa-plus me-1"></i> Guardar';
                btnSubmit.className = "btn btn-success fw-bold w-100 py-2.5 rounded-pill";
            }
            var btnCan = document.getElementById("btnCancelarEdicionSalon");
            if (btnCan) btnCan.classList.add("d-none");
        }

        // ELIMINAR SALÓN CON MODAL FLOTANTE
        function eliminarSalonPrompt(id, nombre) {
            salonIdAEliminar = id;
            var nomEl = document.getElementById("modalEliminarNombreSalon");
            if (nomEl) nomEl.textContent = nombre || "Salón seleccionado";

            var mEl = document.getElementById("modalConfirmarEliminacionSalon");
            if (mEl) {
                var m = bootstrap.Modal.getInstance(mEl) || new bootstrap.Modal(mEl);
                m.show();
            }
        }

        // Listener para confirmar eliminación de salón
        document.addEventListener("DOMContentLoaded", function() {
            var btnDelSalon = document.getElementById("btnConfirmarEliminarSalon");
            if (btnDelSalon) {
                btnDelSalon.addEventListener("click", function() {
                    if (!salonIdAEliminar) return;
                    var btn = this;
                    btn.disabled = true;
                    btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Eliminando...';

                    fetch(ctx + "/api/salon/salones", {
                        method: "POST",
                        headers: { "Content-Type": "application/x-www-form-urlencoded" },
                        body: "accion=eliminar&id=" + encodeURIComponent(salonIdAEliminar)
                    })
                    .then(function(r) { return r.json(); })
                    .then(function(res) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';
                        var mEl = document.getElementById("modalConfirmarEliminacionSalon");
                        if (mEl) {
                            var m = bootstrap.Modal.getInstance(mEl);
                            if (m) m.hide();
                        }
                        if (Number(salonActivoId) === Number(salonIdAEliminar)) {
                            salonActivoId = null;
                        }
                        cargarMesasSalon();
                    })
                    .catch(function(err) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fa-solid fa-trash-can me-1"></i> Sí, Eliminar';
                        alert("Error al eliminar el salón.");
                    });
                });
            }
        });

        function abrirMesaModal(nombre, estado, id) {
            mesaSeleccionadaId = id;
            var numEl = document.getElementById("modalMesaTitulo");
            if (numEl) numEl.textContent = "Mesa " + nombre;

            var esOcupada = (estado || "").toLowerCase() === "ocupada";
            var badge = document.getElementById("mesaModalEstadoBadge");
            if (badge) {
                if (esOcupada) {
                    badge.innerHTML = '<span class="mesa-status-pill mesa-status-ocupada"><span class="status-indicator-dot dot-ocupada"></span> OCUPADA · Con clientes</span>';
                } else {
                    badge.innerHTML = '<span class="mesa-status-pill mesa-status-libre"><span class="status-indicator-dot dot-libre"></span> LIBRE · Disponible</span>';
                }
            }

            var btnLibre = document.getElementById("btnMesaMarcarLibre");
            var btnOcupada = document.getElementById("btnMesaMarcarOcupada");
            if (btnLibre && btnOcupada) {
                if (esOcupada) {
                    btnLibre.classList.remove("active-state-btn");
                    btnOcupada.classList.add("active-state-btn");
                } else {
                    btnLibre.classList.add("active-state-btn");
                    btnOcupada.classList.remove("active-state-btn");
                }
            }

            var mEl = document.getElementById("modalMesa");
            if (mEl) {
                var m = bootstrap.Modal.getInstance(mEl) || new bootstrap.Modal(mEl);
                m.show();
            }
        }

        function cambiarEstadoMesa(id, nuevoEstado) {
            fetch(ctx + "/api/salon/cambiar-estado-mesa", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: "id=" + id + "&estado=" + nuevoEstado
            }).then(function(r) { return r.json(); })
            .then(function(data) {
                bootstrap.Modal.getInstance(document.getElementById("modalMesa")).hide();
                cargarMesasSalon();
            });
        }

        // =====================================================================
        // GESTIÓN DE TOMAR PEDIDO / COMANDA (CARTA Y CATEGORÍAS)
        // =====================================================================
        var comandaMesaActual = { id: null, nombre: "" };
        var comandaItems = []; // [{ id, nombre, precio, cantidad, color, categoria }]
        var categoriaComandaActiva = 'TODOS';
        var textoBusquedaComanda = '';
        var reniecTimeout = null;

        function validarYConsultarReniecComanda(val) {
            var dniLimpiado = (val || '').replace(/[^0-9]/g, '').slice(0, 8);
            var dniInp = document.getElementById("comandaClienteDni");
            if (dniInp && dniInp.value !== dniLimpiado) {
                dniInp.value = dniLimpiado;
            }

            var badge = document.getElementById("reniecStatusBadge");
            var icon = document.getElementById("comandaDniIcon");
            var nombreInp = document.getElementById("comandaClienteNombre");

            if (reniecTimeout) clearTimeout(reniecTimeout);

            if (dniLimpiado.length < 8) {
                if (badge) badge.classList.add("d-none");
                if (icon) icon.className = "fa-solid fa-id-card position-absolute text-muted";
                return;
            }

            // DNI completo de 8 dígitos: consultar API RENIEC
            if (badge) {
                badge.className = "badge bg-warning-subtle text-dark border border-warning-subtle px-2 py-0.5 rounded-pill";
                badge.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Buscando RENIEC...';
                badge.classList.remove("d-none");
            }
            if (icon) {
                icon.className = "fa-solid fa-spinner fa-spin position-absolute text-warning";
            }

            reniecTimeout = setTimeout(function() {
                fetch(ctx + "/api/reniec?dni=" + encodeURIComponent(dniLimpiado))
                    .then(function(res) {
                        return res.json();
                    })
                    .then(function(data) {
                        var nombreCompleto = "";
                        if (data.full_name && data.full_name.trim() !== "") {
                            nombreCompleto = data.full_name.trim();
                        } else if (data.nombres || data.first_name) {
                            var nom = data.nombres || data.first_name || "";
                            var ape = data.apellidos || ((data.first_last_name || "") + " " + (data.second_last_name || "")) || "";
                            nombreCompleto = (nom + " " + ape).trim();
                        }

                        if (nombreCompleto) {
                            if (nombreInp) {
                                nombreInp.value = nombreCompleto;
                                nombreInp.style.backgroundColor = "#f0fdf4";
                                setTimeout(function() { nombreInp.style.backgroundColor = ""; }, 1200);
                            }
                            if (badge) {
                                badge.className = "badge bg-success-subtle text-success border border-success-subtle px-2 py-0.5 rounded-pill";
                                badge.innerHTML = '<i class="fa-solid fa-check me-1"></i> RENIEC Verificado';
                                badge.classList.remove("d-none");
                            }
                            if (icon) {
                                icon.className = "fa-solid fa-circle-check position-absolute text-success";
                            }
                        } else {
                            if (badge) {
                                badge.className = "badge bg-light text-muted border px-2 py-0.5 rounded-pill";
                                badge.innerHTML = '<i class="fa-solid fa-info-circle me-1"></i> No encontrado en RENIEC';
                                badge.classList.remove("d-none");
                            }
                            if (icon) {
                                icon.className = "fa-solid fa-id-card position-absolute text-muted";
                            }
                        }
                    })
                    .catch(function(err) {
                        console.error("Error consultando RENIEC:", err);
                        if (badge) {
                            badge.className = "badge bg-light text-muted border px-2 py-0.5 rounded-pill";
                            badge.innerHTML = '<i class="fa-solid fa-circle-exclamation me-1"></i> No disponible';
                            badge.classList.remove("d-none");
                        }
                        if (icon) {
                            icon.className = "fa-solid fa-id-card position-absolute text-muted";
                        }
                    });
            }, 300);
        }

        var pedidoQRPendienteMozo = null;

        function abrirModalQRMesa() {
            var mesaModalEl = document.getElementById("modalMesa");
            if (mesaModalEl) {
                var mInst = bootstrap.Modal.getInstance(mesaModalEl);
                if (mInst) mInst.hide();
            }

            var numEl = document.getElementById("modalMesaTitulo");
            var mesaNombreTexto = numEl ? numEl.textContent.trim() : "Mesa 01";
            var mesaNumeroSolo = mesaNombreTexto.replace(/[^0-9]/g, '') || "1";

            var qrTit = document.getElementById("qrMesaModalTitulo");
            if (qrTit) qrTit.textContent = "QR " + mesaNombreTexto;

            var origin = window.location.origin;
            var path = "${ctx}/cliente?mesa=" + encodeURIComponent(mesaNombreTexto) + "&mId=" + encodeURIComponent(mesaSeleccionadaId || mesaNumeroSolo);
            var urlCompleta = origin + path;

            window._urlQRMesaActual = urlCompleta;

            var img = document.getElementById("qrMesaImagen");
            var spin = document.getElementById("qrMesaSpinner");
            if (img) {
                if (spin) spin.style.display = "block";
                var qrApiUrl = "https://api.qrserver.com/v1/create-qr-code/?size=240x240&margin=10&data=" + encodeURIComponent(urlCompleta);
                img.onload = function() {
                    if (spin) spin.style.display = "none";
                };
                img.onerror = function() {
                    if (spin) spin.style.display = "none";
                };
                img.src = qrApiUrl;
            }

            var modalQREl = document.getElementById("modalQRMesaCliente");
            if (modalQREl) {
                var mQR = bootstrap.Modal.getInstance(modalQREl) || new bootstrap.Modal(modalQREl);
                mQR.show();
            }
        }

        function copiarEnlaceMesaQR() {
            if (window._urlQRMesaActual) {
                navigator.clipboard.writeText(window._urlQRMesaActual).then(function() {
                    alert("¡Enlace copiado al portapapeles!\nPuedes compartirlo o abrirlo en cualquier dispositivo.");
                }).catch(function() {
                    prompt("Copia el siguiente enlace:", window._urlQRMesaActual);
                });
            }
        }

        function probarEnlaceMesaQR() {
            if (window._urlQRMesaActual) {
                window.open(window._urlQRMesaActual, "_blank");
            }
        }

        function recibirPedidoQRClienteParaMozo(data) {
            pedidoQRPendienteMozo = data;
            reproducirSonidoCampana();

            var tit = document.getElementById("confirmarQRMozoTitulo");
            if (tit) tit.textContent = "¡Nuevo Pedido QR de " + (data.mesa || "Mesa") + "!";

            var cli = document.getElementById("confirmarQRMozoCliente");
            if (cli) cli.textContent = data.cliente || "Cliente";

            var dniCel = document.getElementById("confirmarQRMozoDniCel");
            if (dniCel) dniCel.textContent = "DNI: " + (data.dni || "-") + " · Cel: " + (data.telefono || "-");

            var mesaBadge = document.getElementById("confirmarQRMozoMesa");
            if (mesaBadge) mesaBadge.textContent = data.mesa || "Mesa";

            var prod = document.getElementById("confirmarQRMozoProductos");
            if (prod) prod.textContent = data.productos || "Platos pedidos";

            var tot = document.getElementById("confirmarQRMozoTotal");
            if (tot) tot.textContent = "S/ " + Number(data.total || 0).toFixed(2);

            var modalConfirm = document.getElementById("modalConfirmarPedidoQRMozo");
            if (modalConfirm) {
                var m = bootstrap.Modal.getInstance(modalConfirm) || new bootstrap.Modal(modalConfirm);
                m.show();
            }
        }

        function aprobarPedidoQRParaCocina() {
            if (!pedidoQRPendienteMozo) return;
            var btn = document.getElementById("btnMozoAprobarQR");
            if (btn) {
                btn.disabled = true;
                btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Enviando...';
            }

            var formData = new URLSearchParams();
            formData.append("accion", "crearManual");
            formData.append("cliente", pedidoQRPendienteMozo.cliente || "Cliente QR");
            formData.append("dni", pedidoQRPendienteMozo.dni || "");
            formData.append("telefono", pedidoQRPendienteMozo.telefono || "");
            formData.append("ubicacion", pedidoQRPendienteMozo.mesa || "Salón");
            formData.append("producto", pedidoQRPendienteMozo.productos || "");
            formData.append("nota", pedidoQRPendienteMozo.nota || "");
            formData.append("mozoNombre", usuarioLogueadoNombre || "Mozo");
            formData.append("total", Number(pedidoQRPendienteMozo.total || 0).toFixed(2));
            formData.append("metodoPago", pedidoQRPendienteMozo.metodoPago || "Efectivo");
            formData.append("tiempoEstimado", "15 min");
            formData.append("mesaId", pedidoQRPendienteMozo.mesaId || "");
            formData.append("_csrf", csrfToken);

            fetch(ctx + "/pedidos", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8" },
                body: formData.toString()
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-paper-plane me-1"></i> Enviar a Cocina';
                }
                var modalConfirm = document.getElementById("modalConfirmarPedidoQRMozo");
                if (modalConfirm) {
                    var m = bootstrap.Modal.getInstance(modalConfirm);
                    if (m) m.hide();
                }

                if (res.ok) {
                    reproducirSonidoCampana();
                    sincronizarKDS();
                    cargarMesasSalon();
                    try {
                        if (canalComandasEnVivo) {
                            canalComandasEnVivo.postMessage({ accion: "nueva_comanda", mesa: pedidoQRPendienteMozo.mesa, time: Date.now() });
                            canalComandasEnVivo.postMessage({ accion: "pedido_qr_aprobado_cocina", mesa: pedidoQRPendienteMozo.mesa, time: Date.now() });
                        }
                        localStorage.setItem("fastorder_kds_sync_ping", Date.now());
                        localStorage.setItem("fastorder_qr_aprobado_ping", JSON.stringify({ mesa: pedidoQRPendienteMozo.mesa, time: Date.now() }));
                    } catch(e) {}
                    pedidoQRPendienteMozo = null;
                    alert("¡Pedido aprobado y enviado a cocina con éxito!");
                } else {
                    alert("Error al enviar a cocina: " + (res.mensaje || "Intente nuevamente"));
                }
            })
            .catch(function(err) {
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-paper-plane me-1"></i> Enviar a Cocina';
                }
                alert("Error de conexión al enviar a cocina.");
            });
        }

        function abrirModalTomarPedidoMesa() {
            var mesaModalEl = document.getElementById("modalMesa");
            if (mesaModalEl) {
                var mInst = bootstrap.Modal.getInstance(mesaModalEl);
                if (mInst) mInst.hide();
            }

            var numEl = document.getElementById("modalMesaTitulo");
            var mesaNombreTexto = numEl ? numEl.textContent.trim() : "Mesa";
            comandaMesaActual = {
                id: mesaSeleccionadaId,
                nombre: mesaNombreTexto
            };

            var titEl = document.getElementById("comandaModalMesaTitulo");
            if (titEl) titEl.textContent = "Tomar Pedido - " + comandaMesaActual.nombre;

            var cliInp = document.getElementById("comandaClienteNombre");
            if (cliInp) cliInp.value = "";
            var dniInp = document.getElementById("comandaClienteDni");
            if (dniInp) dniInp.value = "";
            var celInp = document.getElementById("comandaClienteCelular");
            if (celInp) celInp.value = "";
            var notaInp = document.getElementById("comandaNotaCocina");
            if (notaInp) notaInp.value = "";
            var busqInp = document.getElementById("buscarPlatoComandaInput");
            if (busqInp) busqInp.value = "";

            var badgeReniec = document.getElementById("reniecStatusBadge");
            if (badgeReniec) badgeReniec.classList.add("d-none");
            var iconDni = document.getElementById("comandaDniIcon");
            if (iconDni) {
                iconDni.className = "fa-solid fa-id-card position-absolute text-muted";
            }

            comandaItems = [];
            categoriaComandaActiva = 'TODOS';
            textoBusquedaComanda = '';
            actualizarResumenComanda();

            // Cargar categorías y productos de la base de datos
            cargarDatosComanda();

            var comandaModalEl = document.getElementById("modalTomarPedido");
            if (comandaModalEl) {
                var modal = bootstrap.Modal.getInstance(comandaModalEl) || new bootstrap.Modal(comandaModalEl);
                modal.show();
            }
        }

        function cargarDatosComanda() {
            Promise.all([
                fetch(ctx + "/api/salon/categorias").then(function(r) { return r.json(); }).catch(function() { return []; }),
                fetch(ctx + "/api/salon/productos").then(function(r) { return r.json(); }).catch(function() { return []; })
            ]).then(function(results) {
                var categorias = Array.isArray(results[0]) ? results[0] : [];
                var productos = Array.isArray(results[1]) ? results[1] : [];
                window.categoriasComandaCache = categorias;
                window.productosComandaCache = productos;

                renderizarPillsCategoriasComanda(categorias);
                renderizarPlatosComanda(productos);
            }).catch(function(err) {
                console.error("Error cargando comanda:", err);
            });
        }

        function renderizarPillsCategoriasComanda(categorias) {
            var cont = document.getElementById("comandaCategoriasPills");
            if (!cont) return;

            var todosActivo = (categoriaComandaActiva === 'TODOS');
            var html = '<button type="button" class="btn btn-sm d-flex align-items-center justify-content-center text-center fw-bold transition-all" ' +
                       'style="min-width: 82px; height: 58px; padding: 6px 16px; border-radius: 16px; font-size: 13px; letter-spacing: -0.2px; ' +
                       (todosActivo 
                            ? 'background: #0f172a; color: #ffffff; border: 2px solid #0f172a; box-shadow: 0 4px 14px rgba(15,23,42,0.25); transform: translateY(-1px);' 
                            : 'background: #ffffff; color: #475569; border: 2px solid #e2e8f0; box-shadow: 0 2px 5px rgba(0,0,0,0.03);') + '" ' +
                       'onclick="filtrarCartaComanda(\'TODOS\', this)">' +
                       '<span>Todos</span>' +
                       '</button>';

            var iconosPorCat = {
                '1': 'fa-drumstick-bite',
                '2': 'fa-fire-flame-curry',
                '3': 'fa-wine-bottle',
                '4': 'fa-bowl-food'
            };

            categorias.forEach(function(cat) {
                var esActiva = String(categoriaComandaActiva) === String(cat.id);
                var col = cat.color || '#2563eb';
                var iconCls = iconosPorCat[String(cat.id)] || 'fa-tag';

                var btnStyle = esActiva 
                    ? 'background: ' + col + '; color: #ffffff; border: 2px solid ' + col + '; box-shadow: 0 6px 16px ' + col + '45; transform: translateY(-2px);'
                    : 'background: #ffffff; color: #334155; border: 2px solid #e2e8f0; box-shadow: 0 2px 6px rgba(0,0,0,0.04);';

                html += '<button type="button" class="btn btn-sm d-flex flex-column align-items-center justify-content-center text-center fw-bold transition-all flex-shrink-0" ' +
                        'style="min-width: 105px; max-width: 130px; height: 58px; padding: 4px 10px; border-radius: 16px; line-height: 1.15; ' + btnStyle + '" ' +
                        'onclick="filtrarCartaComanda(' + cat.id + ', this)">' +
                        '<div class="d-flex align-items-center gap-1.5 mb-1" style="font-size: 11px; opacity: 0.9;">' +
                            '<i class="fa-solid ' + iconCls + '"></i>' +
                        '</div>' +
                        '<span style="font-size: 12px; font-weight: 700; word-break: break-word; white-space: normal;">' + cat.nombre + '</span>' +
                        '</button>';
            });
            cont.innerHTML = html;
        }

        function filtrarCartaComanda(catId, btnElement) {
            categoriaComandaActiva = catId;
            renderizarPillsCategoriasComanda(window.categoriasComandaCache || []);
            renderizarPlatosComanda(window.productosComandaCache || []);
        }

        function filtrarPlatosComandaPorTexto(txt) {
            textoBusquedaComanda = (txt || '').toLowerCase().trim();
            renderizarPlatosComanda(window.productosComandaCache || []);
        }

        function renderizarPlatosComanda(productos) {
            var grid = document.getElementById("comandaPlatosGrid");
            if (!grid) return;

            var filtrados = productos.filter(function(p) {
                var coincideCat = (categoriaComandaActiva === 'TODOS') || (String(p.id_categoria) === String(categoriaComandaActiva));
                var coincideTxt = !textoBusquedaComanda || (p.nombre || '').toLowerCase().includes(textoBusquedaComanda);
                return coincideCat && coincideTxt;
            });

            if (filtrados.length === 0) {
                grid.innerHTML = '<div class="col-12 text-center py-5 text-muted">' +
                                 '<i class="fa-solid fa-burger mb-2 d-block text-secondary" style="font-size: 26px; opacity: 0.4;"></i>' +
                                 'No se encontraron productos registrados en esta sección.' +
                                 '</div>';
                return;
            }

            var html = "";
            filtrados.forEach(function(p) {
                var col = p.categoria_color || '#2563eb';
                var precioNum = Number(p.precio_venta || 0).toFixed(2);
                var nombreSafe = (p.nombre || '').replace(/'/g, "\\'");
                var imgHtml = '';
                if (p.imagen && p.imagen.trim() !== '') {
                    imgHtml = '<img src="' + p.imagen + '" alt="' + nombreSafe + '" style="width: 52px; height: 52px; object-fit: cover; border-radius: 12px; border: 1.5px solid #e2e8f0; flex-shrink: 0; box-shadow: 0 2px 6px rgba(0,0,0,0.06);">';
                }

                html += '<div class="col-sm-6 col-12">' +
                    '<div class="plato-card-mozo p-3 rounded-4 border bg-white h-100 d-flex flex-column justify-content-between" ' +
                         'style="border: 2px solid #e2e8f0 !important; cursor: pointer; transition: all 0.18s ease; box-shadow: 0 2px 8px rgba(0,0,0,0.04);" ' +
                         'onmouseover="this.style.borderColor=\'#10b981\'; this.style.transform=\'translateY(-2px)\'; this.style.boxShadow=\'0 8px 20px rgba(16, 185, 129, 0.15)\';" ' +
                         'onmouseout="this.style.borderColor=\'#e2e8f0\'; this.style.transform=\'translateY(0)\'; this.style.boxShadow=\'0 2px 8px rgba(0,0,0,0.04)\';" ' +
                         'onclick="agregarPlatoAComanda(' + p.id + ', \'' + nombreSafe + '\', ' + p.precio_venta + ', \'' + col + '\', \'' + (p.categoria_nombre || '') + '\')">' +
                        '<div>' +
                            '<div class="d-flex align-items-center justify-content-between mb-2">' +
                                '<span class="badge rounded-pill fw-bold" style="background:' + col + '15; color:' + col + '; border: 1.5px solid ' + col + '40; font-size: 11px; padding: 4px 10px;">' +
                                    '● ' + (p.categoria_nombre || 'General') +
                                '</span>' +
                                '<span class="badge bg-light text-muted border rounded-pill" style="font-size: 10px;"><i class="fa-solid fa-plus me-1 text-success"></i>Tocar</span>' +
                            '</div>' +
                            '<div class="d-flex align-items-center gap-2.5">' +
                                imgHtml +
                                '<h5 class="fw-bold text-dark mb-0" style="font-size: 14.5px; line-height: 1.3; letter-spacing: -0.2px;">' + p.nombre + '</h5>' +
                            '</div>' +
                        '</div>' +
                        '<div class="d-flex align-items-center justify-content-between mt-3 pt-2.5 border-top" style="border-color: #f1f5f9 !important;">' +
                            '<div>' +
                                '<span class="text-muted d-block" style="font-size: 10px; font-weight: 700; text-transform: uppercase;">Precio</span>' +
                                '<span class="fw-bold text-success" style="font-size: 17px; font-weight: 900;">S/ ' + precioNum + '</span>' +
                            '</div>' +
                            '<span class="btn btn-sm btn-success rounded-pill px-3 py-1.5 fw-bold d-flex align-items-center gap-1.5 shadow-sm" style="background: #10b981; border: none; font-size: 12px;">' +
                                '<i class="fa-solid fa-plus"></i> Agregar' +
                            '</span>' +
                        '</div>' +
                    '</div>' +
                '</div>';
            });
            grid.innerHTML = html;
        }

        function agregarPlatoAComanda(id, nombre, precio, color, categoria) {
            var item = comandaItems.find(function(it) { return it.id === id; });
            if (item) {
                item.cantidad += 1;
            } else {
                comandaItems.push({
                    id: id,
                    nombre: nombre,
                    precio: Number(precio),
                    cantidad: 1,
                    color: color,
                    categoria: categoria
                });
            }
            actualizarResumenComanda();
        }

        function cambiarCantidadItemComanda(id, delta) {
            var idx = comandaItems.findIndex(function(it) { return it.id === id; });
            if (idx === -1) return;
            comandaItems[idx].cantidad += delta;
            if (comandaItems[idx].cantidad <= 0) {
                comandaItems.splice(idx, 1);
            }
            actualizarResumenComanda();
        }

        function eliminarItemComanda(id) {
            comandaItems = comandaItems.filter(function(it) { return it.id !== id; });
            actualizarResumenComanda();
        }

        function actualizarResumenComanda() {
            var listaCont = document.getElementById("comandaItemsLista");
            var totalEl = document.getElementById("comandaTotalMonto");
            var countBadge = document.getElementById("comandaContadorItems");

            var totalCalculado = 0;
            var totalCantidad = 0;

            if (!listaCont) return;

            if (comandaItems.length === 0) {
                listaCont.innerHTML = '<div class="text-center py-4 text-muted border rounded-3 border-dashed" style="font-size: 13px;">' +
                                      '<i class="fa-solid fa-utensils mb-2 d-block text-secondary" style="font-size: 20px; opacity: 0.5;"></i>' +
                                      'Haz clic en un plato de la carta para agregarlo a la mesa' +
                                      '</div>';
                if (totalEl) totalEl.textContent = "S/ 0.00";
                if (countBadge) countBadge.textContent = "0 items";
                return;
            }

            var html = "";
            comandaItems.forEach(function(it) {
                var subtotal = it.precio * it.cantidad;
                totalCalculado += subtotal;
                totalCantidad += it.cantidad;

                html += '<div class="d-flex align-items-center justify-content-between p-2 mb-2 rounded-3 bg-light border" style="font-size: 13px;">' +
                    '<div class="flex-grow-1 me-2" style="min-width: 0;">' +
                        '<div class="fw-bold text-dark text-truncate">' + it.nombre + '</div>' +
                        '<small class="text-muted">S/ ' + it.precio.toFixed(2) + ' c/u</small>' +
                    '</div>' +
                    '<div class="d-flex align-items-center gap-1.5">' +
                        '<button type="button" class="btn btn-sm btn-white border px-2 py-0 fw-bold" onclick="cambiarCantidadItemComanda(' + it.id + ', -1)">-</button>' +
                        '<span class="fw-bold px-1.5" style="min-width: 20px; text-align: center;">' + it.cantidad + '</span>' +
                        '<button type="button" class="btn btn-sm btn-white border px-2 py-0 fw-bold" onclick="cambiarCantidadItemComanda(' + it.id + ', 1)">+</button>' +
                        '<span class="fw-bold text-success ms-2" style="min-width: 60px; text-align: right;">S/ ' + subtotal.toFixed(2) + '</span>' +
                        '<button type="button" class="btn btn-sm text-danger p-0 ms-1.5" onclick="eliminarItemComanda(' + it.id + ')"><i class="fa-solid fa-trash-can"></i></button>' +
                    '</div>' +
                '</div>';
            });

            listaCont.innerHTML = html;
            if (totalEl) totalEl.textContent = "S/ " + totalCalculado.toFixed(2);
            if (countBadge) countBadge.textContent = totalCantidad + " item" + (totalCantidad === 1 ? "" : "s");
        }

        function enviarComandaCocina() {
            if (comandaItems.length === 0) {
                alert("Por favor añade al menos un plato a la comanda antes de enviar.");
                return;
            }

            var btn = document.getElementById("btnEnviarComandaCocina");
            if (btn) {
                btn.disabled = true;
                btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Enviando...';
            }

            var cliInp = document.getElementById("comandaClienteNombre");
            var cliente = cliInp && cliInp.value.trim() ? cliInp.value.trim() : (comandaMesaActual.nombre || "Mesa");
            var dniInp = document.getElementById("comandaClienteDni");
            var dni = dniInp ? dniInp.value.trim() : "";
            var celInp = document.getElementById("comandaClienteCelular");
            var celular = celInp ? celInp.value.trim() : "";
            var notaInp = document.getElementById("comandaNotaCocina");
            var nota = notaInp ? notaInp.value.trim() : "";
            var metSel = document.getElementById("comandaMetodoPago");
            var metodo = metSel ? metSel.value : "Efectivo";

            // Resumen de productos: "1x 1/4 Pollo, 2x Gaseosa"
            var resumen = comandaItems.map(function(it) {
                return it.cantidad + "x " + it.nombre;
            }).join(", ");

            var totalMonto = comandaItems.reduce(function(acc, it) {
                return acc + (it.precio * it.cantidad);
            }, 0);

            var formData = new URLSearchParams();
            formData.append("accion", "crearManual");
            formData.append("cliente", cliente);
            formData.append("dni", dni);
            formData.append("telefono", celular);
            formData.append("ubicacion", comandaMesaActual.nombre || "Salón");
            formData.append("producto", resumen);
            formData.append("nota", nota);
            formData.append("mozoNombre", usuarioLogueadoNombre || "Mozo");
            formData.append("total", totalMonto.toFixed(2));
            formData.append("metodoPago", metodo);
            formData.append("tiempoEstimado", "15 min");
            formData.append("mesaId", comandaMesaActual.id || "");
            formData.append("_csrf", csrfToken);

            fetch(ctx + "/pedidos", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8" },
                body: formData.toString()
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-paper-plane me-1"></i> Enviar a Cocina';
                }

                if (res.ok) {
                    var comandaModalEl = document.getElementById("modalTomarPedido");
                    if (comandaModalEl) {
                        var modal = bootstrap.Modal.getInstance(comandaModalEl);
                        if (modal) modal.hide();
                    }

                    // Guardar los datos de la última comanda registrada para la impresión de ticket / boleta
                    ultimaComandaRegistrada = {
                        id: res.pedido && res.pedido.id ? res.pedido.id : Date.now(),
                        cliente: cliente,
                        dni: dni || celular,
                        telefono: celular,
                        ubicacion: comandaMesaActual.nombre || "Salón",
                        producto: resumen,
                        total: totalMonto,
                        metodoPago: metodo
                    };

                    // Notificar con campana y actualizar cocina y salón inmediatamente
                    reproducirSonidoCampana();
                    sincronizarKDS();
                    cargarMesasSalon();
                    cargarComandasCajaPendientes();

                    // Emitir evento por canal broadcast y localStorage para que cocina y caja lo reciban al instante
                    try {
                        if (canalComandasEnVivo) {
                            canalComandasEnVivo.postMessage({ accion: "nueva_comanda", mesa: comandaMesaActual.nombre, time: Date.now() });
                        }
                        localStorage.setItem("fastorder_kds_sync_ping", Date.now());
                    } catch(e) {}

                    // Configurar y abrir ventana emergente centrada de éxito
                    var mExitoMesa = document.getElementById("modalExitoComandaMesa");
                    if (mExitoMesa) mExitoMesa.textContent = comandaMesaActual.nombre || "Mesa";
                    var mExitoTxt = document.getElementById("modalExitoComandaTexto");
                    if (mExitoTxt) mExitoTxt.textContent = "La comanda de " + comandaMesaActual.nombre + " ha sido enviada exitosamente a la pantalla de cocina y a la bandeja de caja.";
                    var mExitoTotal = document.getElementById("modalExitoComandaTotal");
                    if (mExitoTotal) mExitoTotal.textContent = "S/ " + totalMonto.toFixed(2);
                    var mExitoCli = document.getElementById("modalExitoComandaCliente");
                    if (mExitoCli) mExitoCli.textContent = cliente;
                    var mExitoDniCel = document.getElementById("modalExitoComandaDniCel");
                    if (mExitoDniCel) mExitoDniCel.textContent = (dni ? "DNI: " + dni : "") + (celular ? " · Cel: " + celular : "");
                    var mExitoMet = document.getElementById("modalExitoComandaMetodo");
                    if (mExitoMet) mExitoMet.textContent = metodo;

                    var modalExitoEl = document.getElementById("modalExitoComanda");
                    if (modalExitoEl) {
                        var mExito = bootstrap.Modal.getInstance(modalExitoEl) || new bootstrap.Modal(modalExitoEl);
                        mExito.show();
                    }
                } else {
                    alert("Error al enviar la comanda: " + (res.mensaje || "Intente nuevamente"));
                }
            })
            .catch(function(err) {
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-paper-plane me-1"></i> Enviar a Cocina';
                }
                console.error("Error al enviar comanda:", err);
                alert("Error de conexión al enviar la comanda a cocina.");
            });
        }

        var ultimaComandaRegistrada = null;

        function imprimirBoletaComandaUltima() {
            if (!ultimaComandaRegistrada) {
                alert("No hay comanda reciente para imprimir boleta.");
                return;
            }
            abrirTicketBoletaCaja(ultimaComandaRegistrada);
        }

        function abrirTicketBoletaCaja(comanda) {
            var pedidoId = comanda.id || "000";
            var cliente = comanda.cliente || "Cliente";
            var dni = comanda.dni || (comanda.telefono || "DNI 00000000");
            var mesa = comanda.ubicacion || comanda.mesa || "Mesa de Salón";
            var productos = comanda.producto || comanda.productosResumen || "Consumo en salón";
            var total = Number(comanda.total || 0).toFixed(2);
            var subtotal = (Number(total) / 1.18).toFixed(2);
            var igv = (Number(total) - Number(subtotal)).toFixed(2);
            var metodo = comanda.metodoPago || "Efectivo";
            var fecha = new Date().toLocaleString();

            var ticketHtml = 
                '<html><head><title>Boleta de Venta - FastOrder PE</title>' +
                '<style>' +
                    '@page { margin: 0; size: 80mm auto; }' +
                    'body { font-family: monospace; width: 78mm; padding: 12px; margin: 0; font-size: 12px; color: #000; line-height: 1.35; }' +
                    '.text-center { text-align: center; }' +
                    '.text-end { text-align: right; }' +
                    '.fw-bold { font-weight: bold; }' +
                    '.linea { border-top: 1px dashed #000; margin: 8px 0; }' +
                    '.table-items { width: 100%; border-collapse: collapse; margin-top: 6px; }' +
                    '.table-items th { text-align: left; font-size: 11px; border-bottom: 1px dashed #000; padding: 3px 0; }' +
                    '.table-items td { padding: 4px 0; font-size: 11.5px; }' +
                '</style></head><body>' +
                '<div class="text-center">' +
                    '<div class="fw-bold" style="font-size: 16px;">FASTORDER PERU S.A.C.</div>' +
                    '<div>RUC: 20608945123</div>' +
                    '<div>Av. Real 450, Huancayo</div>' +
                    '<div>CENTRAL: 987-654-321</div>' +
                    '<div class="linea"></div>' +
                    '<div class="fw-bold" style="font-size: 13px;">BOLETA DE VENTA ELECTRÓNICA</div>' +
                    '<div class="fw-bold">B001-' + String(pedidoId).padStart(8, '0') + '</div>' +
                '</div>' +
                '<div class="linea"></div>' +
                '<div><strong>FECHA:</strong> ' + fecha + '</div>' +
                '<div><strong>MESA:</strong> ' + mesa + '</div>' +
                '<div><strong>SEÑOR(A):</strong> ' + cliente + '</div>' +
                '<div><strong>DNI:</strong> ' + dni + '</div>' +
                '<div><strong>MÉTODO:</strong> ' + metodo + '</div>' +
                '<div class="linea"></div>' +
                '<table class="table-items">' +
                    '<thead><tr><th>DESCRIPCIÓN</th><th class="text-end">IMPORTE</th></tr></thead>' +
                    '<tbody>' +
                        '<tr><td>' + productos + '</td><td class="text-end fw-bold">S/ ' + total + '</td></tr>' +
                    '</tbody>' +
                '</table>' +
                '<div class="linea"></div>' +
                '<div style="display: flex; justify-content: space-between;"><span>OP. GRAVADA:</span><span>S/ ' + subtotal + '</span></div>' +
                '<div style="display: flex; justify-content: space-between;"><span>I.G.V. (18%):</span><span>S/ ' + igv + '</span></div>' +
                '<div class="linea"></div>' +
                '<div style="display: flex; justify-content: space-between; font-size: 15px; font-weight: bold;"><span>TOTAL A PAGAR:</span><span>S/ ' + total + '</span></div>' +
                '<div class="linea"></div>' +
                '<div class="text-center" style="font-size: 11px; margin-top: 10px;">' +
                    '<div>Representación impresa de la Boleta Electrónica</div>' +
                    '<div>¡Gracias por su preferencia!</div>' +
                '</div>' +
                '<script>' +
                    'window.onload = function() { window.print(); };' +
                '<\/script>' +
                '</body></html>';

            var printWin = window.open('', '_blank', 'width=380,height=600');
            if (printWin) {
                printWin.document.open();
                printWin.document.write(ticketHtml);
                printWin.document.close();
            } else {
                alert("Por favor habilita las ventanas emergentes (popups) para imprimir el ticket.");
            }
        }

        function cargarComandasCajaPendientes() {
            var tbody = document.getElementById("tbodyCajaComandasPendientes");
            var badge = document.getElementById("badgeCajaTotalPendientes");
            if (!tbody) return;

            fetch(ctx + "/pedidos?formato=json")
                .then(function(r) { return r.json(); })
                .then(function(pedidos) {
                    if (!Array.isArray(pedidos) || pedidos.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-muted">No hay comandas pendientes de cobro en caja.</td></tr>';
                        if (badge) badge.textContent = "0 pendientes";
                        return;
                    }

                    // Filtrar pedidos que no estén cobrados
                    var pendientes = pedidos.filter(function(p) {
                        return (p.estadoPago || "").toLowerCase() !== "pagado" && (p.estadoPago || "").toLowerCase() !== "cancelado";
                    });

                    if (badge) badge.textContent = pendientes.length + " pendiente" + (pendientes.length === 1 ? "" : "s");

                    if (pendientes.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-muted">Todas las comandas han sido cobradas.</td></tr>';
                        return;
                    }

                    var html = "";
                    pendientes.forEach(function(p) {
                        var comandaObj = JSON.stringify(p).replace(/"/g, '&quot;');
                        html += '<tr>' +
                            '<td class="py-2.5 px-3 fw-bold text-primary"><i class="fa-solid fa-chair me-1"></i> ' + (p.ubicacion || 'Salón') + '</td>' +
                            '<td class="py-2.5">' +
                                '<strong class="text-dark d-block">' + (p.cliente || 'Cliente') + '</strong>' +
                                '<small class="text-muted">' + (p.telefono ? p.telefono : (p.nota && p.nota.includes('[DNI:') ? p.nota : 'Sin DNI')) + '</small>' +
                            '</td>' +
                            '<td class="py-2.5 text-danger fw-semibold">' + (p.productosResumen || p.producto) + '</td>' +
                            '<td class="py-2.5"><span class="badge bg-light text-dark border">' + (p.metodoPago || 'Efectivo') + '</span></td>' +
                            '<td class="py-2.5 text-end fw-bold text-success fs-6">S/ ' + Number(p.total || 0).toFixed(2) + '</td>' +
                            '<td class="py-2.5 px-3 text-center">' +
                                '<div class="d-inline-flex gap-1.5">' +
                                    '<button type="button" class="btn btn-sm btn-outline-primary fw-bold px-2.5 py-1 rounded-pill" onclick="abrirTicketBoletaCaja(' + comandaObj + ')" title="Imprimir Boleta / Ticket">' +
                                        '<i class="fa-solid fa-print"></i> Boleta' +
                                    '</button>' +
                                    '<button type="button" class="btn btn-sm btn-success fw-bold px-3 py-1 rounded-pill text-white shadow-sm" onclick="cajeroCobrarComanda(' + p.id + ')" style="background: #10b981; border: none;">' +
                                        '<i class="fa-solid fa-cash-register me-1"></i> Cobrar' +
                                    '</button>' +
                                '</div>' +
                            '</td>' +
                        '</tr>';
                    });
                    tbody.innerHTML = html;
                })
                .catch(function(err) {
                    console.error("Error cargando comandas caja:", err);
                });
        }

        function cajeroCobrarComanda(pedidoId) {
            if (!confirm("¿Confirmar que la mesa ha pagado y registrar la venta en caja?")) return;
            fetch(ctx + "/pedidos", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8" },
                body: "accion=cambiarEstado&id=" + encodeURIComponent(pedidoId) + "&nuevoEstado=entregado&_csrf=" + encodeURIComponent(csrfToken)
            })
            .then(function(r) { return r.json(); })
            .then(function() {
                alert("¡Cobro registrado exitosamente en Caja!");
                cargarComandasCajaPendientes();
                sincronizarKDS();
                cargarMesasSalon();
            });
        }

        // Timer Tick cada segundo
        setInterval(function() {
            document.querySelectorAll(".timer-tick").forEach(function(el) {
                var d = el.dataset.desde;
                if (d) {
                    var s = segundosDesde(d);
                    el.textContent = formatearTiempo(s);
                    var card = el.closest(".kds-card");
                    if (card) {
                        if (s >= 15 * 60) card.classList.add("es-urgente");
                        else card.classList.remove("es-urgente");
                    }
                }
            });
            if (entregadosKDS.length > 0) {
                entregadosKDS = entregadosKDS.filter(function(e) {
                    return (Date.now() - e.entregadoAt) < TIEMPO_EN_BANDEJA_MS;
                });
                renderBumpBarHtml();
            }
        }, 1000);

        // Inicialización
        if (filtroOrigen) filtroOrigen.addEventListener("change", renderizarKDS);
        cambiarRolSalon(rolSalonActual);
        sincronizarKDS();
        cargarMesasSalon();

        if (rolSalonActual === "mozo" || rolSalonActual === "cajero") {
            activarVista('salon');
        } else {
            activarVista('cocina');
        }
    </script>

    <c:if test="${not empty sessionScope.mostrar_bienvenida_rol}">
        <!-- MODAL FLOTANTE CENTRAL DE BIENVENIDA AL PERSONAL -->
        <div class="modal fade" id="modalBienvenidaPersonal" tabindex="-1" aria-hidden="true" style="z-index: 1090;">
            <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
                <div class="modal-content drewhub-modal-content text-center py-4 px-4" style="border: 2px solid ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#10b981' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#0284c7' : '#eab308')}; border-radius: 24px; box-shadow: 0 25px 70px rgba(0, 0, 0, 0.18); background: #ffffff;">
                    <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 76px; height: 76px; border-radius: 50%; background: ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#dcfce7' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#e0f2fe' : '#fef9c3')}; color: ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#16a34a' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#0284c7' : '#ca8a04')}; font-size: 34px;">
                        <i class="fa-solid ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? 'fa-user-tie' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? 'fa-cash-register' : 'fa-shield-halved')}"></i>
                    </div>
                    
                    <h4 class="fw-bold mb-1" style="font-size: 22px; color: #0f172a; letter-spacing: -0.3px;">¡Bienvenido al Turno!</h4>
                    <div class="d-inline-block px-3 py-1 mb-3 mx-auto" style="font-size: 13px; font-weight: 800; background: ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#f0fdf4' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#f0f9ff' : '#fefce8')}; color: ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#15803d' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#0369a1' : '#a16207')}; border: 1.5px solid ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#bbf7d0' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#bae6fd' : '#fef08a')}; border-radius: 20px;">
                        ROL ACTIVO: <span class="text-uppercase">${sessionScope.mostrar_bienvenida_rol}</span>
                    </div>
                    <p class="text-secondary mb-4" style="font-size: 14px; line-height: 1.5;">
                        Hola <strong>${sessionScope.mostrar_bienvenida_nombre}</strong>, tu interfaz de <strong>${sessionScope.mostrar_bienvenida_rol}</strong> está conectada y sincronizada en tiempo real con el salón y la cocina.
                    </p>
                    <button type="button" class="btn w-100 py-2.5 fw-bold text-white" data-bs-dismiss="modal" style="border-radius: 14px; font-size: 15px; background: ${sessionScope.mostrar_bienvenida_rol == 'Mozo' ? '#10b981' : (sessionScope.mostrar_bienvenida_rol == 'Cajero' ? '#0284c7' : '#eab308')}; border: none; box-shadow: 0 4px 14px rgba(0,0,0,0.15);">
                        Comenzar Turno
                    </button>
                </div>
            </div>
        </div>
        <script>
            document.addEventListener("DOMContentLoaded", function() {
                var mBienvenidaEl = document.getElementById('modalBienvenidaPersonal');
                if (mBienvenidaEl) {
                    var mBienvenida = new bootstrap.Modal(mBienvenidaEl);
                    mBienvenida.show();
                }
            });
        </script>
        <c:remove var="mostrar_bienvenida_rol" scope="session" />
        <c:remove var="mostrar_bienvenida_nombre" scope="session" />
    </c:if>
<!-- MODAL COBRO EN CAJA (DNI + MÉTODO DE PAGO + TICKET + LIBERAR MESA) -->
<div class="modal fade" id="modalCobroCaja" tabindex="-1" aria-hidden="true" style="z-index: 1085;">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 20px; overflow: hidden;">
            <div class="modal-header border-0 text-white" style="background: linear-gradient(135deg, #0f172a, #1e293b); padding: 18px 24px;">
                <div>
                    <h5 class="modal-title fw-bold mb-0"><i class="fa-solid fa-cash-register me-2 text-success"></i>Cobro en Caja — <span id="cobroMesaLabel">Mesa</span></h5>
                    <small class="text-white-50">Verifica consumo, consulta DNI, cobra y libera la mesa</small>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body p-4">
                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="p-3 rounded-3 border bg-light h-100">
                            <h6 class="fw-bold mb-2"><i class="fa-solid fa-utensils me-1 text-primary"></i> Consumo de la Mesa</h6>
                            <div id="cobroDetalleItems" style="max-height: 180px; overflow-y: auto; font-size: 13px;">Cargando pedidos...</div>
                            <hr>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="fw-bold text-muted">TOTAL A PAGAR:</span>
                                <span id="cobroTotalMonto" class="fs-4 fw-black text-success">S/ 0.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label fw-bold small">DNI del Cliente</label>
                            <div class="input-group">
                                <input type="text" id="cobroDniInput" class="form-control" maxlength="8" placeholder="8 dígitos (opcional)">
                                <button type="button" class="btn btn-outline-primary fw-bold" onclick="buscarDniCobroCaja()">
                                    <i class="fa-solid fa-magnifying-glass"></i> Buscar
                                </button>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold small">Nombre / Razón Social</label>
                            <input type="text" id="cobroNombreInput" class="form-control" placeholder="Cliente General">
                        </div>
                        <div class="mb-2">
                            <label class="form-label fw-bold small">Método de Pago</label>
                            <div class="btn-group w-100" role="group">
                                <input type="radio" class="btn-check" name="cobroMetodoPago" id="pagoEfectivo" value="Efectivo" checked>
                                <label class="btn btn-outline-success fw-bold" for="pagoEfectivo"><i class="fa-solid fa-money-bill-wave me-1"></i>Efectivo</label>
                                <input type="radio" class="btn-check" name="cobroMetodoPago" id="pagoTarjeta" value="Tarjeta">
                                <label class="btn btn-outline-primary fw-bold" for="pagoTarjeta"><i class="fa-solid fa-credit-card me-1"></i>Tarjeta</label>
                                <input type="radio" class="btn-check" name="cobroMetodoPago" id="pagoYape" value="Yape">
                                <label class="btn btn-outline-secondary fw-bold" for="pagoYape" style="border-color:#742284;color:#742284;"><i class="fa-solid fa-mobile-screen me-1"></i>Yape</label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer border-0 bg-light px-4 py-3 d-flex justify-content-between">
                <button type="button" class="btn btn-outline-dark fw-bold" onclick="imprimirTicketCobroCaja()">
                    <i class="fa-solid fa-print me-1"></i> Imprimir Ticket
                </button>
                <button type="button" class="btn btn-success fw-bold px-4" onclick="confirmarPagoYLiberarMesa()">
                    <i class="fa-solid fa-circle-check me-1"></i> Ya pagó (Liberar Mesa)
                </button>
            </div>
        </div>
    </div>
</div>

<script>
var cobroMesaActual = { numero: '', total: 0, items: [] };

var usuarioEliminarIdPendiente = null;

function confirmarEliminarUsuario(id, nombre) {
    usuarioEliminarIdPendiente = id;
    var modalEl = document.getElementById('modalConfirmarEliminarUsuario');
    if (!modalEl) {
        var div = document.createElement('div');
        div.innerHTML = '<div class="modal fade" id="modalConfirmarEliminarUsuario" tabindex="-1" aria-hidden="true" style="z-index: 1080;">'
            + '<div class="modal-dialog modal-dialog-centered modal-sm">'
            + '<div class="modal-content border-0 shadow-lg" style="border-radius: 20px; overflow: hidden;">'
            + '<div class="modal-body text-center p-4">'
            + '<div style="width: 56px; height: 56px; border-radius: 50%; background: #fef2f2; color: #dc2626; display: inline-flex; align-items: center; justify-content: center; font-size: 24px; margin-bottom: 12px;"><i class="fa-solid fa-triangle-exclamation"></i></div>'
            + '<h5 class="fw-bold mb-2" style="color: #0f172a;">¿Estás seguro?</h5>'
            + '<p class="text-muted small mb-4">¿Deseas eliminar a <strong id="eliminarUsuarioNombre"></strong>? Luego podrás crear otro usuario.</p>'
            + '<div class="d-flex gap-2 justify-content-center">'
            + '<button type="button" class="btn btn-light fw-bold px-3 rounded-pill" data-bs-dismiss="modal">Cancelar</button>'
            + '<button type="button" id="btnConfirmarEliminarUsuario" class="btn btn-danger fw-bold px-3 rounded-pill">Sí, eliminar</button>'
            + '</div></div></div></div></div>';
        document.body.appendChild(div.firstChild);
        modalEl = document.getElementById('modalConfirmarEliminarUsuario');
    }
    var nombreEl = document.getElementById('eliminarUsuarioNombre');
    if (nombreEl) nombreEl.textContent = nombre;
    var btnConfirm = document.getElementById('btnConfirmarEliminarUsuario');
    if (btnConfirm) {
        btnConfirm.onclick = function() {
            if (!usuarioEliminarIdPendiente) return;
            fetch((typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/salon/usuarios', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'accion=eliminar&id=' + encodeURIComponent(usuarioEliminarIdPendiente)
            })
            .then(function(r) { return r.json(); })
            .then(function(res) {
                if (modalEl && window.bootstrap) {
                    var inst = bootstrap.Modal.getInstance(modalEl);
                    if (inst) inst.hide();
                }
                if (res.ok) {
                    if (typeof cargarUsuarios === 'function') cargarUsuarios();
                    else location.reload();
                } else {
                    alert(res.mensaje || 'No se pudo eliminar el usuario.');
                }
            });
        };
    }
    if (modalEl && window.bootstrap) {
        new bootstrap.Modal(modalEl).show();
    }
}

function abrirModalCobroCaja() {
    var modalMesaEl = document.getElementById('modalMesa');
    if (modalMesaEl && window.bootstrap) {
        var inst = bootstrap.Modal.getInstance(modalMesaEl);
        if (inst) inst.hide();
    }
    var tituloMesa = document.getElementById('modalMesaTitulo') ? document.getElementById('modalMesaTitulo').textContent : '';
    var numMesa = tituloMesa.replace(/\D/g, '') || '01';
    cobroMesaActual.numero = numMesa;
    document.getElementById('cobroMesaLabel').textContent = 'Mesa ' + numMesa;
    document.getElementById('cobroDniInput').value = '';
    document.getElementById('cobroNombreInput').value = '';
    document.getElementById('cobroDetalleItems').innerHTML = '<div class="text-muted">Consultando consumo...</div>';
    document.getElementById('cobroTotalMonto').textContent = 'S/ 0.00';

    fetch((typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/pedidos?formato=json')
        .then(function(r) { return r.json(); })
        .then(function(lista) {
            var numTarget = parseInt(numMesa, 10);
            var pedidosMesa = (Array.isArray(lista) ? lista : []).filter(function(p) {
                var ubNum = parseInt(String(p.ubicacion || p.mesa || p.numeroMesa || '').replace(/\D/g, ''), 10);
                var estPago = (p.estadoPago || '').toLowerCase();
                return ubNum === numTarget && estPago !== 'pagado' && estPago !== 'cancelado';
            });
            var total = 0;
            var html = '';
            cobroMesaActual.items = pedidosMesa;
            if (pedidosMesa.length === 0) {
                html = '<div class="text-muted">No hay pedidos pendientes registrados en esta mesa.</div>';
            } else {
                var primer = pedidosMesa[0];
                if (primer.cliente && document.getElementById('cobroNombreInput')) {
                    document.getElementById('cobroNombreInput').value = primer.cliente;
                }
                if ((primer.dni || primer.telefono) && document.getElementById('cobroDniInput')) {
                    var docVal = (primer.dni || primer.telefono || '').replace(/\D/g, '');
                    if (docVal.length === 8) document.getElementById('cobroDniInput').value = docVal;
                }
                pedidosMesa.forEach(function(p) {
                    var sub = parseFloat(p.total || p.montoTotal || 0);
                    total += sub;
                    html += '<div class="d-flex justify-content-between border-bottom py-1"><span>' + (p.productosResumen || p.detalle || p.descripcion || ('Pedido #' + p.idPedido)) + '</span><strong>S/ ' + sub.toFixed(2) + '</strong></div>';
                });
            }
            cobroMesaActual.total = total;
            document.getElementById('cobroDetalleItems').innerHTML = html;
            document.getElementById('cobroTotalMonto').textContent = 'S/ ' + total.toFixed(2);
        })
        .catch(function() {
            document.getElementById('cobroDetalleItems').innerHTML = '<div class="text-muted">Listo para registrar cobro manual.</div>';
        });

    var cobroEl = document.getElementById('modalCobroCaja');
    if (cobroEl && window.bootstrap) {
        new bootstrap.Modal(cobroEl).show();
    }
}

function buscarDniCobroCaja() {
    var dni = (document.getElementById('cobroDniInput').value || '').trim();
    if (!/^\d{8}$/.test(dni)) {
        alert('Ingresa un DNI válido de 8 dígitos.');
        return;
    }
    fetch((typeof ctx !== 'undefined' ? ctx : '/Plantillaweb') + '/api/reniec?dni=' + dni)
        .then(function(r) { return r.json(); })
        .then(function(d) {
            if (d && (d.nombreCompleto || d.nombres)) {
                document.getElementById('cobroNombreInput').value = d.nombreCompleto || (d.nombres + ' ' + (d.apellidoPaterno || '') + ' ' + (d.apellidoMaterno || '')).trim();
            } else {
                alert('No se encontró el DNI en RENIEC.');
            }
        })
        .catch(function() { alert('Error consultando DNI.'); });
}

function imprimirTicketCobroCaja() {
    var dni = document.getElementById('cobroDniInput').value || '-';
    var nombre = document.getElementById('cobroNombreInput').value || 'Cliente General';
    var metodoEl = document.querySelector('input[name="cobroMetodoPago"]:checked');
    var metodo = metodoEl ? metodoEl.value : 'Efectivo';
    var ahora = new Date();
    var fechaStr = ahora.toLocaleDateString('es-PE') + ' ' + ahora.toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' });
    var totalNum = cobroMesaActual.total || 0;
    var opGravada = totalNum / 1.18;
    var igv = totalNum - opGravada;

    var win = window.open('', '_blank', 'width=340,height=600');
    win.document.write('<!DOCTYPE html><html><head><meta charset="UTF-8"><style>'
        + '@page { size: 80mm auto; margin: 0; }'
        + 'body { font-family: "Courier New", Courier, monospace; width: 72mm; margin: 0 auto; padding: 6mm 4mm; color: #000; font-size: 11.5px; line-height: 1.35; }'
        + '.center { text-align: center; } .right { text-align: right; } .bold { font-weight: bold; }'
        + '.line { border-top: 1px dashed #000; margin: 6px 0; }'
        + '.row { display: flex; justify-content: space-between; gap: 6px; margin: 2px 0; }'
        + '</style></head><body>'
        + '<div class="center bold" style="font-size:15px;letter-spacing:1px;">FASTORDER PE</div>'
        + '<div class="center" style="font-size:10.5px;">RUC: 20608945123</div>'
        + '<div class="center" style="font-size:10.5px;">BOLETA DE VENTA ELECTRÓNICA</div>'
        + '<div class="line"></div>'
        + '<div><span class="bold">Mesa:</span> ' + cobroMesaActual.numero + '</div>'
        + '<div><span class="bold">Fecha:</span> ' + fechaStr + '</div>'
        + '<div><span class="bold">Cliente:</span> ' + nombre + '</div>'
        + '<div><span class="bold">DNI:</span> ' + dni + '</div>'
        + '<div><span class="bold">Pago:</span> ' + metodo + '</div>'
        + '<div class="line"></div>'
        + '<div class="bold" style="margin-bottom:4px;">DESCRIPCIÓN &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; IMPORTE</div>'
        + document.getElementById('cobroDetalleItems').innerHTML
        + '<div class="line"></div>'
        + '<div class="row"><span>OP. GRAVADA:</span><span>S/ ' + opGravada.toFixed(2) + '</span></div>'
        + '<div class="row"><span>I.G.V. (18%):</span><span>S/ ' + igv.toFixed(2) + '</span></div>'
        + '<div class="row bold" style="font-size:14px;margin-top:4px;"><span>TOTAL A PAGAR:</span><span>S/ ' + totalNum.toFixed(2) + '</span></div>'
        + '<div class="line"></div>'
        + '<div class="center" style="font-size:10.5px;margin-top:6px;">¡Gracias por su preferencia!<br>Vuelva pronto</div>'
        + '<script>window.onload=function(){window.print();};<\/script></body></html>');
    win.document.close();
}

function confirmarPagoYLiberarMesa() {
    var base = (typeof ctx !== 'undefined' ? ctx : '/Plantillaweb');
    var idMesa = (typeof mesaActualId !== 'undefined' && mesaActualId) ? mesaActualId : parseInt(cobroMesaActual.numero, 10);

    var promesas = (cobroMesaActual.items || []).map(function(p) {
        return fetch(base + '/pedidos', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'accion=cambiarEstado&id=' + encodeURIComponent(p.idPedido || p.id) + '&nuevoEstado=entregado'
        });
    });

    promesas.push(fetch(base + '/api/salon/cambiar-estado-mesa', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'id=' + encodeURIComponent(idMesa) + '&estado=LIBRE'
    }));

    Promise.all(promesas).then(function() {
        var cobroEl = document.getElementById('modalCobroCaja');
        if (cobroEl && window.bootstrap) {
            var inst = bootstrap.Modal.getInstance(cobroEl);
            if (inst) inst.hide();
        }
        if (typeof cargarMesasSalon === 'function') cargarMesasSalon();
        else location.reload();
    });
}
setInterval(function() {
    if (document.hidden) return;
    if (typeof cargarMesasSalon === 'function') cargarMesasSalon();
    if (typeof sincronizarKDS === 'function') sincronizarKDS();
}, 3000);
</script>
</body>
</html>
