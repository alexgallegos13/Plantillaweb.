<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="dashboard" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<section class="dashboard-operativo" aria-labelledby="dashboard-operativo-titulo">
    <header class="dashboard-operativo-encabezado">
        <div>
            <p class="dashboard-operativo-eyebrow">Sazón de María · Centro de operaciones</p>
            <h1 id="dashboard-operativo-titulo">Todo el negocio, en un solo lugar</h1>
        </div>
        <div class="dashboard-operativo-en-vivo">
            <span class="dashboard-operativo-punto" aria-hidden="true"></span>
            <span>Vista de demostración · <%= java.time.LocalDate.now().format(java.time.format.DateTimeFormatter.ofPattern("EEEE, d 'de' MMMM", new java.util.Locale("es", "ES"))) %></span>
        </div>
    </header>

    <div class="dashboard-operativo-metricas">
        <article class="dashboard-operativo-metrica">
            <div class="dashboard-operativo-metrica-cabecera">
                <span>Pedidos hoy</span>
                <span class="dashboard-operativo-codigo">PH</span>
            </div>
            <p class="dashboard-operativo-valor">48 <span>comandas</span></p>
        </article>
        <article class="dashboard-operativo-metrica">
            <div class="dashboard-operativo-metrica-cabecera">
                <span>En cocina</span>
                <span class="dashboard-operativo-codigo">EC</span>
            </div>
            <p class="dashboard-operativo-valor">6 <span>preparando</span></p>
        </article>
        <article class="dashboard-operativo-metrica">
            <div class="dashboard-operativo-metrica-cabecera">
                <span>Por entregar</span>
                <span class="dashboard-operativo-codigo">PE</span>
            </div>
            <p class="dashboard-operativo-valor">4 <span>pedidos listos</span></p>
        </article>
        <article class="dashboard-operativo-metrica">
            <div class="dashboard-operativo-metrica-cabecera">
                <span>Tiempo promedio</span>
                <span class="dashboard-operativo-codigo">TP</span>
            </div>
            <p class="dashboard-operativo-valor">14 <span>min</span></p>
        </article>
    </div>

    <div class="dashboard-operativo-paneles">
        <section class="dashboard-operativo-panel dashboard-operativo-flujo" aria-labelledby="dashboard-flujo-titulo">
            <div class="dashboard-operativo-panel-encabezado">
                <div>
                    <p class="dashboard-operativo-eyebrow">Flujo de comandas · datos de muestra</p>
                    <h2 id="dashboard-flujo-titulo">Pedidos por hora · 48 hoy</h2>
                </div>
                <span class="dashboard-operativo-etiqueta">En tiempo real</span>
            </div>
            <div class="dashboard-operativo-grafico" role="img" aria-label="Gráfico de pedidos por hora, de 10 a 22 horas">
                <div class="dashboard-operativo-barras" aria-hidden="true">
                    <span style="--altura-barra: 27%"></span>
                    <span style="--altura-barra: 41%"></span>
                    <span style="--altura-barra: 31%"></span>
                    <span style="--altura-barra: 54%"></span>
                    <span style="--altura-barra: 72%"></span>
                    <span style="--altura-barra: 62%"></span>
                    <span style="--altura-barra: 89%"></span>
                    <span style="--altura-barra: 77%"></span>
                    <span class="dashboard-operativo-barra-activa" style="--altura-barra: 96%"></span>
                    <span style="--altura-barra: 83%"></span>
                    <span style="--altura-barra: 70%"></span>
                    <span style="--altura-barra: 59%"></span>
                    <span style="--altura-barra: 47%"></span>
                    <span style="--altura-barra: 36%"></span>
                </div>
                <div class="dashboard-operativo-horas" aria-hidden="true">
                    <span>10h</span><span>12h</span><span>14h</span><span>16h</span>
                    <span>18h</span><span>20h</span><span>22h</span>
                </div>
            </div>
        </section>

        <aside class="dashboard-operativo-panel dashboard-operativo-zona" aria-labelledby="dashboard-zona-titulo">
            <div class="dashboard-operativo-mapa" aria-hidden="true">
                <span class="dashboard-operativo-mapa-ruta dashboard-operativo-mapa-ruta-uno"></span>
                <span class="dashboard-operativo-mapa-ruta dashboard-operativo-mapa-ruta-dos"></span>
                <span class="dashboard-operativo-mapa-ruta dashboard-operativo-mapa-ruta-tres"></span>
                <span class="dashboard-operativo-mapa-pulso"><i class="fa-solid fa-location-dot"></i></span>
            </div>
            <div class="dashboard-operativo-zona-contenido">
                <p class="dashboard-operativo-eyebrow">Zona de entrega activa</p>
                <h2 id="dashboard-zona-titulo">Ica y Libertad</h2>
                <div class="dashboard-operativo-repartidor">
                    <span class="dashboard-operativo-avatar" aria-hidden="true">D</span>
                    <div>
                        <p>Diego <span>(Repartidor)</span></p>
                        <small>2 entregas en curso en zona de muebles</small>
                    </div>
                </div>
            </div>
        </aside>
    </div>
</section>

<section class="op-page" aria-label="Accesos por rol">
    <header class="op-head">
        <div>
            <p class="op-kicker">Cada persona tiene su espacio</p>
            <h2>¿A dónde vamos?</h2>
            <p>Atajos para la carta del cliente, las comandas de Mamita María y las entregas de Diego.</p>
        </div>
    </header>
    <div class="op-grid op-shortcuts">
        <a class="op-card op-shortcut" href="${ctx}/cliente">
            <i class="fa-solid fa-utensils" aria-hidden="true"></i>
            <span><strong>Vista del cliente</strong><br><small class="op-muted">Carta de hoy y carrito</small></span>
        </a>
        <a class="op-card op-shortcut" href="${ctx}/pedidos">
            <i class="fa-solid fa-kitchen-set" aria-hidden="true"></i>
            <span><strong>Cocina · Mamita María</strong><br><small class="op-muted">Anotar platos y hora de entrega</small></span>
        </a>
        <a class="op-card op-shortcut" href="${ctx}/repartidor">
            <i class="fa-solid fa-motorcycle" aria-hidden="true"></i>
            <span><strong>Repartos · Diego</strong><br><small class="op-muted">Recoger, entregar y marcar pago</small></span>
        </a>
    </div>
    <p class="op-note" style="margin-top:18px">Los pedidos, métricas y cambios de estado de esta versión son demostrativos y solo viven en la pantalla. Aún no se guardan en la base de datos.</p>
</section>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
