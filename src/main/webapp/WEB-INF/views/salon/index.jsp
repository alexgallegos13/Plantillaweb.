<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, viewport-fit=cover">
    <title>Salón Gastronómico · Mozo, Caja y Administración</title>
    <!-- Bootstrap & FontAwesome -->
    <link rel="stylesheet" href="${ctx}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="${ctx}/assets/libs/fontawesome/css/all.min.css">
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <!-- Supabase JS Client -->
    <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>

    <style>
        :root {
            --color-verde: #58cc02;
            --color-verde-dark: #46a302;
            --color-rojo: #ff4b4b;
            --color-rojo-dark: #d33131;
            --color-celeste: #0284c7;
            --color-amarillo: #eab308;
            --color-naranja: #f97316;
            --color-naranja-dark: #ea580c;
            --color-morado: #8b5cf6;
            --color-azul: #0052ff;
        }

        * {
            box-sizing: border-box;
            -webkit-tap-highlight-color: transparent;
        }

        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background-color: #f8fafc;
            color: #0f172a;
            margin: 0;
            padding: 0;
            overflow: hidden;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* BARRA SUPERIOR */
        .salon-header {
            height: 64px;
            background: #ffffff;
            border-bottom: 2px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
            z-index: 100;
        }

        .salon-title-tag {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 13px;
            font-weight: 900;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .salon-role-switch {
            display: inline-flex;
            background: #f1f5f9;
            border-radius: 12px;
            padding: 4px;
            gap: 4px;
        }

        .btn-role-tab {
            border: none;
            background: transparent;
            padding: 6px 14px;
            border-radius: 9px;
            font-size: 12px;
            font-weight: 800;
            color: #64748b;
            cursor: pointer;
            transition: all 0.15s ease;
        }

        .btn-role-tab.active-mozo {
            background: var(--color-verde);
            color: #ffffff;
            box-shadow: 0 2px 4px rgba(88, 204, 2, 0.3);
        }
        .btn-role-tab.active-cajero {
            background: var(--color-celeste);
            color: #ffffff;
            box-shadow: 0 2px 4px rgba(2, 132, 199, 0.3);
        }
        .btn-role-tab.active-admin {
            background: var(--color-amarillo);
            color: #000000;
            box-shadow: 0 2px 4px rgba(234, 179, 8, 0.3);
        }

        .badge-servidor-ok {
            background: #f0fdf4;
            color: #16a34a;
            border: 1px solid #bbf7d0;
            border-radius: 9999px;
            font-size: 11px;
            font-weight: 800;
            padding: 4px 12px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        /* LAYOUT PRINCIPAL */
        .salon-body {
            flex: 1;
            display: flex;
            min-height: 0;
        }

        /* SIDEBAR LATERAL IZQUIERDO */
        .salon-sidebar {
            width: 250px;
            min-width: 250px;
            background: #ffffff;
            border-right: 2px solid #e2e8f0;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 20px 16px;
            overflow-y: auto;
        }

        .section-label {
            font-size: 1.1rem;
            font-weight: 900;
            color: #0f172a;
            margin-bottom: 12px;
        }

        .piso-list {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 20px;
        }

        .btn-piso {
            width: 100%;
            text-align: left;
            padding: 10px 14px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 800;
            border: none;
            background: transparent;
            color: #64748b;
            cursor: pointer;
            transition: all 0.15s ease;
        }
        .btn-piso.active {
            background: #f0fdf4;
            color: #16a34a;
            font-weight: 900;
        }

        .user-chip {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 8px 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 16px;
        }
        .user-chip-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--color-verde);
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 900;
            font-size: 14px;
        }

        .qr-card-widget {
            background: #ffffff;
            border: 2px solid #e2e8f0;
            border-radius: 16px;
            padding: 12px;
            margin-bottom: 16px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        /* BOTONES DE ACCIÓN 3D SIDEBAR */
        .sidebar-actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .btn-3d {
            border: none;
            border-radius: 16px;
            padding: 12px 16px;
            font-size: 13px;
            font-weight: 900;
            letter-spacing: 0.3px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            transition: all 0.1s ease;
        }
        .btn-3d:active {
            transform: translateY(2px);
        }

        .btn-3d-qr {
            background: var(--color-azul);
            color: #ffffff;
            box-shadow: 0 4px 0 #003bbb;
        }
        .btn-3d-cocina {
            background: var(--color-morado);
            color: #ffffff;
            box-shadow: 0 4px 0 #6d28d9;
        }
        .btn-3d-danger {
            background: var(--color-rojo);
            color: #ffffff;
            box-shadow: 0 4px 0 var(--color-rojo-dark);
        }
        .btn-3d-gray {
            background: #94a3b8;
            color: #ffffff;
            box-shadow: 0 4px 0 #64748b;
        }
        .btn-3d-caja {
            background: var(--color-naranja-dark);
            color: #ffffff;
            box-shadow: 0 4px 0 #c2410c;
        }
        .btn-3d-delivery {
            background: var(--color-naranja);
            color: #ffffff;
            box-shadow: 0 4px 0 var(--color-naranja-dark);
        }
        .btn-3d-config {
            background: var(--color-azul);
            color: #ffffff;
            box-shadow: 0 4px 0 #003bbb;
        }

        /* CANVAS DE MESAS CON CUADRÍCULA DE PUNTOS */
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

        /* TARJETA 3D DE MESA */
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
            position: relative;
        }
        .mesa-btn:active {
            transform: translateY(3px);
        }

        .mesa-btn.libre {
            background: var(--color-verde);
            color: #ffffff;
            box-shadow: 0 8px 0 var(--color-verde-dark);
        }
        .mesa-btn.libre:active {
            box-shadow: 0 2px 0 var(--color-verde-dark);
        }

        .mesa-btn.ocupada {
            background: var(--color-rojo);
            color: #ffffff;
            box-shadow: 0 8px 0 var(--color-rojo-dark);
        }
        .mesa-btn.ocupada:active {
            box-shadow: 0 2px 0 var(--color-rojo-dark);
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
    </style>
</head>
<body>

    <!-- CABECERA -->
    <header class="salon-header">
        <div class="salon-title-tag">
            <span id="txtHeaderRoleIcon">📱</span>
            <span id="txtHeaderRoleTitle">TABLET MOZO • SALÓN: PISO 1</span>
        </div>

        <!-- SWITCH DE ROL (MOZO, CAJERO, ADMIN) -->
        <div class="salon-role-switch">
            <button class="btn-role-tab ${rolActual == 'mozo' ? 'active-mozo' : ''}" onclick="cambiarRol('mozo')">Mozo</button>
            <button class="btn-role-tab ${rolActual == 'cajero' ? 'active-cajero' : ''}" onclick="cambiarRol('cajero')">Cajero</button>
            <button class="btn-role-tab ${rolActual == 'admin' ? 'active-admin' : ''}" onclick="cambiarRol('admin')">Admin</button>
        </div>

        <div class="badge-servidor-ok">
            <i class="fa-solid fa-wifi text-success"></i> Servidor Central Conectado
        </div>
    </header>

    <!-- CUERPO PRINCIPAL -->
    <div class="salon-body">

        <!-- SIDEBAR -->
        <aside class="salon-sidebar">
            <div>
                <div class="section-label">Salones</div>
                <div class="piso-list">
                    <button class="btn-piso active"><i class="fa-solid fa-layer-group me-2"></i> piso 1</button>
                    <button class="btn-piso"><i class="fa-solid fa-layer-group me-2"></i> piso 2</button>
                </div>

                <div class="user-chip">
                    <div class="user-chip-avatar" id="avatarLetra">G</div>
                    <div style="font-size: 11px; font-weight: 800; line-height: 1.2;">
                        <div id="usuarioNombre">gallegosingaaq</div>
                        <small class="text-muted" id="usuarioSub">Salón Activo</small>
                    </div>
                </div>

                <!-- WIDGET PEDIDOS QR (Para rol Mozo) -->
                <div class="qr-card-widget" id="boxPedidosQR">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span style="font-size: 11px; font-weight: 900; color: #1e293b;"><i class="fa-solid fa-qrcode me-1"></i> PEDIDOS QR</span>
                        <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill" style="font-size: 9px;">● 1 cliente</span>
                    </div>
                    <div style="font-size: 11px; font-weight: 800;">
                        <div class="d-flex justify-content-between">
                            <strong>Alex Misael Gallegos</strong>
                            <span class="badge bg-success text-white" style="font-size: 9px;">MESA 01</span>
                        </div>
                        <div class="text-muted" style="font-size: 9px;">1x Pollo Entero Clásico...</div>
                        <div class="d-flex justify-content-between align-items-center mt-2">
                            <span class="fw-bold text-dark">Total: S/ 64.00</span>
                            <button class="btn btn-sm btn-outline-primary py-0 px-2" style="font-size: 10px;" onclick="abrirMesa('01', 'ocupada')">Ver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- BOTONES INFERIORES SEGÚN EL ROL -->
            <div class="sidebar-actions" id="sidebarButtons">
                <!-- Rellenado dinámicamente según rol -->
            </div>
        </aside>

        <!-- CANVAS DE MESAS INTERACTIVO -->
        <main class="salon-canvas">
            <div class="mesa-grid" id="mesaGrid">
                <!-- Mesas generadas desde SQL Server -->
                <c:forEach items="${mesas}" var="m">
                    <button class="mesa-btn ${m.estado == 'ocupada' ? 'ocupada' : 'libre'}" onclick="abrirMesa('${m.nombre}', '${m.estado}', ${m.id})">
                        <div class="mesa-numero">${m.nombre}</div>
                        <div class="mesa-estado-text">${m.estado}</div>
                    </button>
                </c:forEach>
            </div>
        </main>

    </div>

    <!-- MODAL DE ACCIONES DE MESA (COMANDA / COBRO / DETALLE) -->
    <div class="modal fade" id="modalMesa" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 24px; border: none; box-shadow: 0 20px 50px rgba(0,0,0,0.15);">
                <div class="modal-header bg-light py-3">
                    <h5 class="modal-title fw-bold" id="modalMesaTitulo">Mesa 01</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4 text-center">
                    <div id="mesaModalEstadoBadge" class="mb-3"></div>
                    <p class="text-muted fw-bold" style="font-size: 13px;">Gestiona la comanda, toma pedidos en mesa o procesa el cobro.</p>
                    
                    <div class="d-grid gap-2">
                        <button class="btn btn-primary py-3 fw-bold rounded-4" style="background: var(--color-azul); font-size: 15px;" onclick="irPuntoVenta()">
                            <i class="fa-solid fa-utensils me-2"></i> Tomar Pedido / Comanda
                        </button>
                        <button class="btn btn-success py-3 fw-bold rounded-4" style="background: var(--color-verde); border-color: var(--color-verde); font-size: 15px;" onclick="cambiarEstadoMesaModal('libre')">
                            <i class="fa-solid fa-circle-check me-2"></i> Marcar como LIBRE
                        </button>
                        <button class="btn btn-danger py-3 fw-bold rounded-4" style="background: var(--color-rojo); border-color: var(--color-rojo); font-size: 15px;" onclick="cambiarEstadoMesaModal('ocupada')">
                            <i class="fa-solid fa-chair me-2"></i> Marcar como OCUPADA
                        </button>
                    </div>
                </div>
                <div class="modal-footer bg-light">
                    <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Cerrar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap Bundle -->
    <script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>

    <script>
        var rolActual = "${rolActual}";
        var mesaSeleccionadaId = null;
        var mesaSeleccionadaNombre = null;

        function cambiarRol(nuevoRol) {
            rolActual = nuevoRol;
            var headerIcon = document.getElementById("txtHeaderRoleIcon");
            var headerTitle = document.getElementById("txtHeaderRoleTitle");
            var boxQR = document.getElementById("boxPedidosQR");
            var avatarLetra = document.getElementById("avatarLetra");
            var usuarioNombre = document.getElementById("usuarioNombre");
            var sidebarButtons = document.getElementById("sidebarButtons");

            document.querySelectorAll(".btn-role-tab").forEach(function(b) {
                b.className = "btn-role-tab";
            });

            if (rolActual === "mozo") {
                document.querySelector(".btn-role-tab:nth-child(1)").classList.add("active-mozo");
                headerIcon.textContent = "📱";
                headerTitle.textContent = "TABLET MOZO • SALÓN: PISO 1";
                boxQR.style.display = "block";
                avatarLetra.textContent = "G";
                avatarLetra.style.background = "var(--color-verde)";
                usuarioNombre.textContent = "gallegosingaaq";

                sidebarButtons.innerHTML = 
                    '<a href="${ctx}/cliente" class="btn-3d btn-3d-qr"><i class="fa-solid fa-qrcode"></i> QR Carta Digital</a>' +
                    '<a href="${ctx}/pedidos" class="btn-3d btn-3d-cocina"><i class="fa-solid fa-fire"></i> Cocina en Vivo • 2 pedidos</a>' +
                    '<a href="${ctx}/logout" class="btn-3d btn-3d-danger"><i class="fa-solid fa-power-off"></i> Cerrar Sesión</a>';
            } else if (rolActual === "cajero") {
                document.querySelector(".btn-role-tab:nth-child(2)").classList.add("active-cajero");
                headerIcon.textContent = "💵";
                headerTitle.textContent = "TERMINAL CAJA • SALÓN: PISO 1";
                boxQR.style.display = "none";
                avatarLetra.textContent = "C";
                avatarLetra.style.background = "var(--color-celeste)";
                usuarioNombre.textContent = "cajero.fogon";

                sidebarButtons.innerHTML = 
                    '<button class="btn-3d btn-3d-gray"><i class="fa-solid fa-bag-shopping"></i> Para llevar</button>' +
                    '<button class="btn-3d btn-3d-caja"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>' +
                    '<button class="btn-3d btn-3d-delivery"><i class="fa-solid fa-motorcycle"></i> Delivery • Central</button>' +
                    '<a href="${ctx}/pedidos" class="btn-3d btn-3d-cocina"><i class="fa-solid fa-kitchen-set"></i> Cocina</a>' +
                    '<a href="${ctx}/logout" class="btn-3d btn-3d-danger"><i class="fa-solid fa-power-off"></i> Salir</a>';
            } else if (rolActual === "admin") {
                document.querySelector(".btn-role-tab:nth-child(3)").classList.add("active-admin");
                headerIcon.textContent = "👑";
                headerTitle.textContent = "ADMIN GENERAL • SALÓN: PISO 1";
                boxQR.style.display = "none";
                avatarLetra.textContent = "A";
                avatarLetra.style.background = "var(--color-amarillo)";
                avatarLetra.style.color = "#000";
                usuarioNombre.textContent = "admin.general";

                sidebarButtons.innerHTML = 
                    '<button class="btn-3d btn-3d-gray"><i class="fa-solid fa-bag-shopping"></i> Para llevar</button>' +
                    '<a href="${ctx}/configurar" class="btn-3d btn-3d-config"><i class="fa-solid fa-gear"></i> Configurar</a>' +
                    '<button class="btn-3d btn-3d-caja"><i class="fa-solid fa-cash-register"></i> Cerrar caja</button>' +
                    '<a href="${ctx}/pedidos" class="btn-3d btn-3d-cocina"><i class="fa-solid fa-kitchen-set"></i> Cocina</a>' +
                    '<button class="btn-3d btn-3d-delivery"><i class="fa-solid fa-motorcycle"></i> Delivery</a>' +
                    '<a href="${ctx}/logout" class="btn-3d btn-3d-danger"><i class="fa-solid fa-power-off"></i> Salir</a>';
            }
        }

        function abrirMesa(nombre, estado, id) {
            mesaSeleccionadaNombre = nombre;
            mesaSeleccionadaId = id;
            document.getElementById("modalMesaTitulo").textContent = "Mesa " + nombre;
            var badge = document.getElementById("mesaModalEstadoBadge");
            if (estado === "ocupada") {
                badge.innerHTML = '<span class="badge bg-danger fs-6 px-4 py-2 rounded-pill">🔴 OCUPADA</span>';
            } else {
                badge.innerHTML = '<span class="badge bg-success fs-6 px-4 py-2 rounded-pill">🟢 LIBRE</span>';
            }
            new bootstrap.Modal(document.getElementById("modalMesa")).show();
        }

        function cambiarEstadoMesaModal(nuevoEstado) {
            if (!mesaSeleccionadaId) return;
            fetch("${ctx}/api/salon/cambiar-estado-mesa", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: "id=" + mesaSeleccionadaId + "&estado=" + nuevoEstado
            }).then(function(r) { return r.json(); })
            .then(function(data) {
                if (data.ok) {
                    location.reload();
                } else {
                    alert("No se pudo actualizar: " + data.mensaje);
                }
            });
        }

        function irPuntoVenta() {
            window.location.href = "${ctx}/cajero";
        }

        // Inicializar rol al cargar
        cambiarRol(rolActual);
    </script>
</body>
</html>
