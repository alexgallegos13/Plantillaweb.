<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="rolPantalla" value="Caja · Validación de Pagos" />
<%@ include file="/WEB-INF/views/layout/rol-header.jspf" %>

<style>
    .caja-modulo {
        max-width: 1200px;
        margin: 24px auto;
        padding: 0 20px;
    }
    .caja-encabezado {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: #ffffff;
        border-radius: 18px;
        padding: 24px 28px;
        box-shadow: 0 4px 16px rgba(0,0,0,0.04);
        border: 1px solid #e2e8f0;
        margin-bottom: 24px;
    }
    .caja-encabezado h1 {
        font-size: 24px;
        font-weight: 800;
        color: #1e293b;
        margin: 0 0 6px 0;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .caja-encabezado p {
        color: #64748b;
        margin: 0;
        font-size: 14px;
    }
    .caja-pill-rol {
        background: #f3e8ff;
        color: #73228B;
        font-weight: 800;
        border: 1.5px solid #d8b4fe;
        border-radius: 999px;
        padding: 8px 18px;
        font-size: 13.5px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .caja-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
        gap: 20px;
    }
    .caja-card {
        background: #ffffff;
        border-radius: 18px;
        border: 1.5px solid #e2e8f0;
        padding: 20px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }
    .caja-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 24px rgba(0,0,0,0.07);
    }
    .caja-card-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        margin-bottom: 14px;
        border-bottom: 1px solid #f1f5f9;
        padding-bottom: 12px;
    }
    .badge-comprobante-pendiente {
        background: #fef3c7;
        color: #b45309;
        font-weight: 800;
        border: 1px solid #fde68a;
        border-radius: 8px;
        padding: 4px 10px;
        font-size: 12px;
    }
    .badge-comprobante-validado {
        background: #dcfce7;
        color: #166534;
        font-weight: 800;
        border: 1px solid #86efac;
        border-radius: 8px;
        padding: 4px 10px;
        font-size: 12px;
    }
    .comprobante-thumbnail {
        width: 100%;
        height: 180px;
        border-radius: 12px;
        border: 1.5px dashed #cbd5e1;
        background: #f8fafc;
        overflow: hidden;
        cursor: pointer;
        display: grid;
        place-items: center;
        position: relative;
        margin: 12px 0;
    }
    .comprobante-thumbnail img {
        width: 100%;
        height: 100%;
        object-fit: contain;
    }
    .comprobante-thumbnail:hover::after {
        content: "🔍 Clic para ampliar";
        position: absolute;
        inset: 0;
        background: rgba(115, 34, 139, 0.7);
        color: #ffffff;
        font-weight: 800;
        font-size: 14px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .btn-validar-pago {
        background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        color: #ffffff;
        border: none;
        border-radius: 12px;
        padding: 12px 18px;
        font-weight: 800;
        font-size: 14px;
        width: 100%;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        box-shadow: 0 4px 14px rgba(16, 185, 129, 0.25);
        transition: all 0.2s ease;
    }
    .btn-validar-pago:hover {
        transform: translateY(-1px);
        box-shadow: 0 6px 18px rgba(16, 185, 129, 0.35);
    }
    .caja-empty {
        text-align: center;
        padding: 60px 20px;
        background: #ffffff;
        border-radius: 18px;
        border: 1.5px dashed #cbd5e1;
        grid-column: 1 / -1;
    }
</style>

<main class="caja-modulo">
    <header class="caja-encabezado">
        <div>
            <h1><i class="fa-solid fa-cash-register text-purple" style="color: #73228B;"></i> Panel de Caja · Confirmación de Pagos</h1>
            <p>Verifica los comprobantes de pago subidos por los clientes vía Yape. Al validar el comprobante, el pedido pasa de inmediato a la <strong>Cocinera</strong>.</p>
        </div>
        <div class="caja-pill-rol">
            <i class="fa-solid fa-user-shield"></i> Cajero Activo
        </div>
    </header>

    <!-- Notificación en vivo -->
    <div id="alertaCajero" class="alert alert-success d-none py-2 px-3 mb-3 d-flex align-items-center justify-content-between" style="border-radius: 12px; font-weight: 600;">
        <span><i class="fa-solid fa-bell me-2"></i> <span id="alertaCajeroTexto">Actualizado</span></span>
        <button type="button" class="btn-close btn-sm" onclick="this.parentElement.classList.add('d-none')"></button>
    </div>

    <!-- Lista de Comprobantes por Validar -->
    <div class="caja-grid" id="listaCajero">
        <c:choose>
            <c:when test="${empty pedidos}">
                <div class="caja-empty">
                    <i class="fa-solid fa-receipt" style="font-size: 48px; color: #cbd5e1; margin-bottom: 12px;"></i>
                    <h3 style="font-weight: 800; color: #1e293b;">No hay comprobantes pendientes en este momento</h3>
                    <p style="color: #64748b; margin-top: 4px;">Cuando un cliente realice su pedido por Yape y adjunte su comprobante, aparecerá aquí al instante para su validación.</p>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${pedidos}" var="p">
                    <article class="caja-card" data-id="${p.id}" data-estado="${p.estado}">
                        <div>
                            <div class="caja-card-header">
                                <div>
                                    <span class="badge bg-primary fw-bold mb-1" style="font-size: 12.5px;">${p.numero}</span>
                                    <h4 style="font-size: 17px; font-weight: 800; color: #0f172a; margin: 4px 0 0 0;">
                                        <c:out value="${p.cliente}" />
                                    </h4>
                                    <small class="text-muted"><i class="fa-solid fa-phone me-1"></i> <c:out value="${p.telefono}" /> · <c:out value="${p.horaTexto}" /></small>
                                </div>
                                <c:choose>
                                    <c:when test="${p.estado == 'pago_pendiente'}">
                                        <span class="badge-comprobante-pendiente"><i class="fa-solid fa-clock-rotate-left"></i> Por validar</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge-comprobante-validado"><i class="fa-solid fa-check"></i> Validado</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div style="font-size: 13.5px; margin-bottom: 8px;">
                                <strong style="color: #1e293b;"><i class="fa-solid fa-utensils text-primary me-1"></i> Platos:</strong>
                                <span class="text-muted"><c:out value="${p.productosResumen}" /></span>
                            </div>

                            <div style="font-size: 13.5px; margin-bottom: 10px;">
                                <strong style="color: #1e293b;"><i class="fa-solid fa-location-dot text-danger me-1"></i> Destino:</strong>
                                <span class="text-muted"><c:out value="${p.ubicacion}" /></span>
                            </div>

                            <div class="d-flex justify-content-between align-items-center p-2 rounded-3 mb-2" style="background: #fbf5fc; border: 1px solid #e9d5f0;">
                                <span style="font-size: 13px; font-weight: 700; color: #73228B;">Monto Yape:</span>
                                <strong style="font-size: 18px; color: #73228B;">S/ ${p.total}</strong>
                            </div>

                            <!-- Comprobante / Captura -->
                            <div class="comprobante-thumbnail" onclick="verComprobanteGrande('<c:out value="${p.comprobante}" />', '${p.numero}', '<c:out value="${p.cliente}" />')">
                                <c:choose>
                                    <c:when test="${not empty p.comprobante}">
                                        <img src="${p.comprobante}" alt="Comprobante ${p.numero}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="text-muted text-center p-3">
                                            <i class="fa-regular fa-image fs-1 mb-2"></i><br>
                                            <small>Comprobante adjunto no disponible</small>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Botón de acción para el Cajero -->
                        <div class="mt-3">
                            <c:choose>
                                <c:when test="${p.estado == 'pago_pendiente'}">
                                    <button type="button" class="btn-validar-pago btn-confirmar-caja" data-id="${p.id}" data-numero="${p.numero}">
                                        <i class="fa-solid fa-circle-check"></i> Validar Pago y Mandar a Cocina
                                    </button>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn-validar-pago" disabled style="background: #94a3b8; box-shadow: none;">
                                        <i class="fa-solid fa-check-double"></i> Pago Confirmado (En Cocina)
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </article>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- =======================================================================
         HISTORIAL COMPLETO DE CLIENTES Y PAGOS (SOLICITADO POR EL USUARIO)
         ======================================================================= -->
    <section class="caja-historial-section" style="margin-top: 48px;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 18px; flex-wrap: wrap; gap: 12px;">
            <div>
                <h2 style="font-size: 20px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; display: flex; align-items: center; gap: 8px;">
                    <i class="fa-solid fa-clock-rotate-left text-primary"></i> Historial de Clientes y Pedidos Pagados
                </h2>
                <p style="font-size: 13.5px; color: #64748b; margin: 0;">Registro detallado de transacciones: cliente, fecha, hora, comanda, platos, tipo de pago y comprobante.</p>
            </div>
            <div style="background: #f8fafc; border: 1.5px solid #e2e8f0; border-radius: 999px; padding: 6px 16px; font-size: 13px; font-weight: 700; color: #334155;">
                Total Registros: <span class="badge bg-primary rounded-pill">${not empty historial ? historial.size() : 0}</span>
            </div>
        </div>

        <div style="background: #ffffff; border: 1.5px solid #e2e8f0; border-radius: 20px; overflow: hidden; box-shadow: 0 4px 20px rgba(15, 23, 42, 0.04);">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 13.5px;">
                    <thead style="background: #f8fafc; border-bottom: 1.5px solid #e2e8f0;">
                        <tr style="color: #475569; font-weight: 800; text-transform: uppercase; font-size: 11.5px; letter-spacing: 0.04em;">
                            <th class="ps-4 py-3">Comanda</th>
                            <th class="py-3">Cliente</th>
                            <th class="py-3">Fecha y Hora</th>
                            <th class="py-3">Platos / Pedido</th>
                            <th class="py-3">Tipo de Pago</th>
                            <th class="py-3">Monto</th>
                            <th class="py-3">Estado</th>
                            <th class="pe-4 py-3 text-center">Comprobante</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty historial}">
                                <tr>
                                    <td colspan="8" class="text-center py-4 text-muted">
                                        <i class="fa-regular fa-folder-open fs-2 mb-2 d-block text-secondary"></i>
                                        No hay historial registrado aún.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${historial}" var="h">
                                    <tr style="border-bottom: 1px solid #f1f5f9;">
                                        <td class="ps-4 py-3">
                                            <span class="badge bg-primary fw-bold" style="font-size: 12px; padding: 6px 10px; border-radius: 8px;">
                                                ${h.numero}
                                            </span>
                                        </td>
                                        <td class="py-3">
                                            <strong style="color: #0f172a; display: block;"><c:out value="${h.cliente}" /></strong>
                                            <small class="text-muted"><i class="fa-solid fa-phone me-1"></i> <c:out value="${h.telefono}" /></small>
                                        </td>
                                        <td class="py-3">
                                            <span style="color: #334155; font-weight: 600;"><c:out value="${h.fechaHoraTexto}" /></span>
                                        </td>
                                        <td class="py-3" style="max-width: 280px;">
                                            <span style="color: #1e293b; font-weight: 500;"><c:out value="${h.productosResumen}" /></span>
                                        </td>
                                        <td class="py-3">
                                            <c:choose>
                                                <c:when test="${h.metodoPago == 'Yape' || h.metodoPago == 'yape'}">
                                                    <span style="background: #fdf4ff; color: #73228B; border: 1.5px solid #f5d0fe; padding: 4px 10px; border-radius: 999px; font-weight: 800; font-size: 11.5px;">
                                                        🟣 Yape
                                                    </span>
                                                </c:when>
                                                <c:when test="${h.metodoPago == 'Stripe' || h.metodoPago == 'stripe'}">
                                                    <span style="background: #eff6ff; color: #0041FF; border: 1.5px solid #bfdbfe; padding: 4px 10px; border-radius: 999px; font-weight: 800; font-size: 11.5px;">
                                                        💳 Tarjeta (Stripe)
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="background: #f1f5f9; color: #334155; padding: 4px 10px; border-radius: 999px; font-weight: 700; font-size: 11.5px;">
                                                        <c:out value="${h.metodoPago}" />
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="py-3">
                                            <strong style="font-size: 14.5px; color: #0f172a;">S/ ${h.total}</strong>
                                        </td>
                                        <td class="py-3">
                                            <c:choose>
                                                <c:when test="${h.estado == 'pago_pendiente'}">
                                                    <span class="badge bg-warning text-dark fw-bold">Por Validar</span>
                                                </c:when>
                                                <c:when test="${h.estado == 'entregado'}">
                                                    <span class="badge bg-success fw-bold">Entregado</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-info text-dark fw-bold">${h.estado}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="pe-4 py-3 text-center">
                                            <c:choose>
                                                <c:when test="${not empty h.comprobante}">
                                                    <button type="button" class="btn btn-sm btn-outline-purple fw-bold" style="border-radius: 8px; border: 1.5px solid #73228B; color: #73228B;" onclick="verComprobanteGrande('<c:out value="${h.comprobante}" />', '${h.numero}', '<c:out value="${h.cliente}" />')">
                                                        <i class="fa-solid fa-image me-1"></i> Ver Captura
                                                    </button>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted" style="font-size: 12px;">Sin captura (Pago Online)</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
</main>

<!-- Modal para ver el Comprobante en Grande -->
<div class="modal fade" id="modalZoomComprobante" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 520px;">
        <div class="modal-content" style="border-radius: 20px; overflow: hidden; border: none;">
            <div class="modal-header text-white" style="background: #73228B; padding: 16px 20px;">
                <h5 class="modal-title fw-bold text-white mb-0" id="zoomTitulo">Comprobante de Pago</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body p-3 text-center" style="background: #f8fafc;">
                <img id="zoomImg" src="" alt="Comprobante en Grande" style="max-width: 100%; max-height: 70vh; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.15);">
            </div>
            <div class="modal-footer p-2 bg-white d-flex justify-content-end">
                <button type="button" class="btn btn-secondary px-4 fw-bold" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
<script>
    (function () {
        var ctx = "${ctx}";
        var csrfToken = "${sessionScope.csrf}";
        var lista = document.getElementById("listaCajero");
        var alertaCajero = document.getElementById("alertaCajero");
        var alertaTexto = document.getElementById("alertaCajeroTexto");
        var modalZoom = new bootstrap.Modal(document.getElementById("modalZoomComprobante"));

        window.verComprobanteGrande = function(src, num, cliente) {
            if (!src || src.trim() === "") return;
            document.getElementById("zoomTitulo").textContent = "Comprobante Yape " + num + " · " + cliente;
            document.getElementById("zoomImg").src = src;
            modalZoom.show();
        };

        function mostrarAlerta(msg) {
            alertaTexto.textContent = msg;
            alertaCajero.classList.remove("d-none");
            setTimeout(function() { alertaCajero.classList.add("d-none"); }, 4000);
        }

        // Delegación de eventos para validar pago
        lista.addEventListener("click", function(e) {
            var btn = e.target.closest(".btn-confirmar-caja");
            if (!btn) return;

            var pedidoId = btn.dataset.id;
            var num = btn.dataset.numero;
            var card = btn.closest(".caja-card");

            btn.disabled = true;
            btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Confirmando pago...';

            var bodyParams = "accion=confirmarPago&id=" + encodeURIComponent(pedidoId) + "&_csrf=" + encodeURIComponent(csrfToken);

            fetch(ctx + "/cajero", {
                method: "POST",
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8",
                    "X-CSRF-TOKEN": csrfToken
                },
                body: bodyParams
            })
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data.ok) {
                    btn.className = "btn-validar-pago";
                    btn.style.background = "#94a3b8";
                    btn.style.boxShadow = "none";
                    btn.innerHTML = '<i class="fa-solid fa-check-double"></i> Pago Confirmado (En Cocina)';

                    var badge = card.querySelector(".badge-comprobante-pendiente");
                    if (badge) {
                        badge.className = "badge-comprobante-validado";
                        badge.innerHTML = '<i class="fa-solid fa-check"></i> Validado';
                    }

                    mostrarAlerta("✅ ¡Pago de la comanda " + num + " verificado! El pedido fue enviado a la cocina de FASTORDER.");
                } else {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-circle-check"></i> Validar Pago y Mandar a Cocina';
                    alert("No se pudo validar el pago: " + (data.mensaje || "Error"));
                }
            })
            .catch(function(err) {
                btn.disabled = false;
                btn.innerHTML = '<i class="fa-solid fa-circle-check"></i> Validar Pago y Mandar a Cocina';
                console.error("Error al validar pago:", err);
            });
        });

        // Polling para nuevos comprobantes en caja (cada 8 seg)
        setInterval(function() {
            fetch(ctx + "/cajero?formato=json")
            .then(function(res) { return res.json(); })
            .then(function(pedidos) {
                if (!Array.isArray(pedidos)) return;
                var idsExistentes = new Set();
                lista.querySelectorAll(".caja-card").forEach(function(f) {
                    if (f.dataset.id) idsExistentes.add(parseInt(f.dataset.id, 10));
                });
                var nuevos = 0;
                pedidos.forEach(function(p) {
                    if (!idsExistentes.has(p.id) && p.estado === 'pago_pendiente') {
                        nuevos++;
                        var emptyMsg = lista.querySelector(".caja-empty");
                        if (emptyMsg) emptyMsg.remove();

                        var card = document.createElement("article");
                        card.className = "caja-card";
                        card.dataset.id = p.id;
                        card.dataset.estado = p.estado;
                        card.innerHTML = 
                            '<div>' +
                                '<div class="caja-card-header">' +
                                    '<div>' +
                                        '<span class="badge bg-primary fw-bold mb-1" style="font-size: 12.5px;">' + p.numero + '</span>' +
                                        '<h4 style="font-size: 17px; font-weight: 800; color: #0f172a; margin: 4px 0 0 0;">' + p.cliente + '</h4>' +
                                        '<small class="text-muted"><i class="fa-solid fa-phone me-1"></i> ' + p.telefono + ' · ' + p.horaTexto + '</small>' +
                                    '</div>' +
                                    '<span class="badge-comprobante-pendiente"><i class="fa-solid fa-clock-rotate-left"></i> Por validar</span>' +
                                '</div>' +
                                '<div style="font-size: 13.5px; margin-bottom: 8px;">' +
                                    '<strong style="color: #1e293b;"><i class="fa-solid fa-utensils text-primary me-1"></i> Platos:</strong> ' +
                                    '<span class="text-muted">' + p.productosResumen + '</span>' +
                                '</div>' +
                                '<div style="font-size: 13.5px; margin-bottom: 10px;">' +
                                    '<strong style="color: #1e293b;"><i class="fa-solid fa-location-dot text-danger me-1"></i> Destino:</strong> ' +
                                    '<span class="text-muted">' + p.ubicacion + '</span>' +
                                '</div>' +
                                '<div class="d-flex justify-content-between align-items-center p-2 rounded-3 mb-2" style="background: #fbf5fc; border: 1px solid #e9d5f0;">' +
                                    '<span style="font-size: 13px; font-weight: 700; color: #73228B;">Monto Yape:</span>' +
                                    '<strong style="font-size: 18px; color: #73228B;">S/ ' + parseFloat(p.total).toFixed(2) + '</strong>' +
                                '</div>' +
                                '<div class="comprobante-thumbnail" onclick="verComprobanteGrande(\'' + (p.comprobante || '') + '\', \'' + p.numero + '\', \'' + p.cliente + '\')">' +
                                    (p.comprobante ? '<img src="' + p.comprobante + '" alt="Comprobante ' + p.numero + '">' : '<div class="text-muted text-center p-3"><i class="fa-regular fa-image fs-1 mb-2"></i><br><small>Comprobante adjunto no disponible</small></div>') +
                                '</div>' +
                            '</div>' +
                            '<div class="mt-3">' +
                                '<button type="button" class="btn-validar-pago btn-confirmar-caja" data-id="' + p.id + '" data-numero="' + p.numero + '">' +
                                    '<i class="fa-solid fa-circle-check"></i> Validar Pago y Mandar a Cocina' +
                                '</button>' +
                            '</div>';
                        lista.prepend(card);
                    }
                });
                if (nuevos > 0) {
                    mostrarAlerta("🔔 ¡" + nuevos + " nuevo(s) comprobante(s) de pago entraron para validación!");
                }
            })
            .catch(function(err) {});
        }, 8000);
    })();
</script>
</body>
</html>

