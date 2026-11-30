<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="repartidor" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="op-page">
    <header class="op-head">
        <div>
            <p class="op-kicker">Panel de reparto · Diego</p>
            <h1>Entregas del día</h1>
            <p>Revisa qué está listo, confirma el recojo y registra el pago al terminar.</p>
        </div>
        <span class="op-pill"><i class="fa-solid fa-motorcycle" aria-hidden="true"></i> Repartidor activo</span>
    </header>

    <div class="op-grid op-metrics">
        <article class="op-card"><span class="op-metric-label">Por recoger</span><p class="op-metric-value" id="porRecoger">2</p><small class="op-muted">Listos en cocina</small></article>
        <article class="op-card"><span class="op-metric-label">En camino</span><p class="op-metric-value" id="enCamino">1</p><small class="op-muted">Entregas pendientes</small></article>
        <article class="op-card"><span class="op-metric-label">Pago pendiente</span><p class="op-metric-value" id="pagoPendiente">2</p><small class="op-muted">Cobrar al entregar</small></article>
        <article class="op-card"><span class="op-metric-label">Entregados</span><p class="op-metric-value" id="entregados">0</p><small class="op-muted">En esta demostración</small></article>
    </div>

    <section class="op-order-list" aria-label="Pedidos asignados">
        <article class="op-card op-order" data-reparto data-fase="listo" data-pago="pendiente">
            <div><span class="op-pill op-pill-ready">Listo para llevar</span><h3 style="margin-top:10px">Pedido #041 · Taller El Mueble</h3><small class="op-muted">1 pescado frito · 12:30 p. m.</small></div>
            <div class="op-step"><i class="fa-solid fa-location-dot" aria-hidden="true"></i> Libertad N.º 88, zona de muebles</div>
            <div><strong>Pago: S/ 18.00</strong><br><small class="op-muted">Cobrar al cliente</small></div>
            <button type="button" class="op-btn avanzar-reparto">Confirmar recojo</button>
        </article>
        <article class="op-card op-order" data-reparto data-fase="listo" data-pago="pagado">
            <div><span class="op-pill op-pill-ready">Listo para llevar</span><h3 style="margin-top:10px">Pedido #039 · Mueblería Central</h3><small class="op-muted">3 chaufa con broaster · 12:40 p. m.</small></div>
            <div class="op-step"><i class="fa-solid fa-location-dot" aria-hidden="true"></i> Libertad N.º 120, zona de muebles</div>
            <div><strong>Pago: S/ 60.00</strong><br><small class="op-muted">Pagado por Yape (muestra)</small></div>
            <button type="button" class="op-btn avanzar-reparto">Confirmar recojo</button>
        </article>
        <article class="op-card op-order" data-reparto data-fase="camino" data-pago="pendiente">
            <div><span class="op-pill op-pill-wait">En camino</span><h3 style="margin-top:10px">Pedido #040 · Ferretería López</h3><small class="op-muted">1 pescado frito + 1 chaufa · 12:50 p. m.</small></div>
            <div class="op-step"><i class="fa-solid fa-location-dot" aria-hidden="true"></i> Av. Libertad 215</div>
            <div><strong>Pago: S/ 28.00</strong><br><small class="op-muted">Cobrar al cliente</small></div>
            <button type="button" class="op-btn avanzar-reparto">Marcar entregado</button>
        </article>
    </section>
    <p class="op-note" style="margin-top:18px">Las asignaciones y estados son de muestra. No se sincronizan con cocina ni registran pagos reales.</p>
</div>

<script>
    (function () {
        document.querySelectorAll("[data-reparto]").forEach(function (pedido) {
            pedido.querySelector(".avanzar-reparto").addEventListener("click", function (evento) {
                var boton = evento.currentTarget;
                if (pedido.dataset.fase === "listo") {
                    pedido.dataset.fase = "camino";
                    pedido.querySelector(".op-pill").textContent = "Recogido · en camino";
                    boton.textContent = "Marcar entregado";
                    document.getElementById("porRecoger").textContent =
                        String(Math.max(0, Number(document.getElementById("porRecoger").textContent) - 1));
                    document.getElementById("enCamino").textContent =
                        String(Number(document.getElementById("enCamino").textContent) + 1);
                    return;
                }
                if (pedido.dataset.pago === "pendiente") {
                    var confirmar = window.confirm("¿Confirmas la entrega y el cobro en efectivo?");
                    if (!confirmar) return;
                    pedido.dataset.pago = "pagado";
                    document.getElementById("pagoPendiente").textContent =
                        String(Math.max(0, Number(document.getElementById("pagoPendiente").textContent) - 1));
                }
                pedido.dataset.fase = "entregado";
                pedido.querySelector(".op-pill").textContent = "Entregado · pagado";
                boton.disabled = true;
                boton.textContent = "Entrega completada";
                document.getElementById("enCamino").textContent =
                    String(Math.max(0, Number(document.getElementById("enCamino").textContent) - 1));
                document.getElementById("entregados").textContent =
                    String(Number(document.getElementById("entregados").textContent) + 1);
            });
        });
    })();
</script>
<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
