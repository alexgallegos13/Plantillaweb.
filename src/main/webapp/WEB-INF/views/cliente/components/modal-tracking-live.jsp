<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!-- =======================================================================
     MODAL DE SEGUIMIENTO EN VIVO (ESTILO APP MÓVIL EXACTO A LA IMAGEN)
     ======================================================================= -->
<div class="kfc-modal-backdrop tracking-corner-backdrop" id="modalLocationPickerRealTime" style="display:none;" onclick="if(event.target === this) cerrarLocationPickerModal()">
    <div class="app-tracking-phone-card">
        
        <!-- Zona Superior: Mapa a Sangre con Botón Volver y Badge Flotante -->
        <div class="app-tracking-map-wrapper">
            <div id="mapLocationPicker"></div>

            <!-- Botón Volver circular blanco flotante arriba a la izquierda -->
            <button type="button" class="app-tracking-btn-back" onclick="cerrarLocationPickerModal()" aria-label="Volver">
                <i class="fa-solid fa-arrow-left"></i>
            </button>

            <!-- Control flotante Mapa | Satélite estilo Google Maps -->
            <div class="cliente-map-type-bar" style="position: absolute; top: 14px; left: 60px; z-index: 500; display: flex; background: rgba(255,255,255,0.95); backdrop-filter: blur(8px); border-radius: 8px; box-shadow: 0 4px 14px rgba(0,0,0,0.22); overflow: hidden; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; height: 32px; border: 1px solid rgba(0,0,0,0.12);">
                <button type="button" id="btnClienteMapRoad" onclick="cambiarCapaMapaCliente('roadmap')" style="background: transparent; color: #565656; font-weight: 600; border: none; padding: 0 10px; font-size: 11.5px; cursor: pointer; border-right: 1px solid #e2e8f0; outline: none; transition: all 0.2s ease;">Mapa</button>
                <button type="button" id="btnClienteMapSat" onclick="cambiarCapaMapaCliente('satellite')" style="background: #0234B1; color: #ffffff; font-weight: 800; border: none; padding: 0 10px; font-size: 11.5px; cursor: pointer; outline: none; transition: all 0.2s ease;">Satélite</button>
            </div>

            <!-- Badge flotante de nuestra paleta de colores (.color3 #0041FF) con los Km -->
            <div class="app-tracking-badge-distance" id="pillTrackingDistancia">
                <span id="txtTrackingKm">2.0</span> <small>km</small>
            </div>

            <!-- Badge flotante indicador de GPS Real vs Simulación -->
            <div id="badgeTrackingGpsMode" style="position: absolute; top: 14px; right: 14px; z-index: 500; background: rgba(15,23,42,0.85); color: #94a3b8; backdrop-filter: blur(8px); border: 1px solid rgba(255,255,255,0.15); font-size: 0.72rem; font-weight: 750; padding: 5px 12px; border-radius: 999px; display: flex; align-items: center; gap: 6px; box-shadow: 0 4px 12px rgba(0,0,0,0.25); transition: all 0.3s ease;">
                <i class="fa-solid fa-satellite-dish" id="iconTrackingGpsMode"></i>
                <span id="txtTrackingGpsMode">Modo Simulación</span>
            </div>
        </div>

        <!-- Zona Inferior: Información del Pedido y Repartidor -->
        <div class="app-tracking-bottom-sheet">
            
            <!-- Card Principal de Estados: Enlace Cocina y Repartidor -->
            <div class="app-tracking-driver-darkcard">
                <div class="darkcard-icon-wrap" id="trackingDynamicIcon">
                    <i class="fa-solid fa-fire-burner"></i>
                </div>
                <div class="darkcard-info-wrap">
                    <div class="darkcard-status-title" id="txtDarkCardTitle">Cocina · Preparando tu pedido</div>
                    <div class="darkcard-status-sub" id="txtDarkCardSub">El cocinero está preparando tus platos con ingredientes frescos</div>
                    <!-- Barra de progreso -->
                    <div class="darkcard-progress-bar">
                        <div class="darkcard-progress-fill" id="trackingProgressFill" style="width: 35%;"></div>
                    </div>
                </div>
            </div>

            <!-- Línea de Tiempo de Estados (Cocina -> Listo -> Entregado a Repartidor -> En Camino -> Entregado) -->
            <div class="tracking-live-stepper">
                <div class="live-step" id="stepCocinaVisto">
                    <div class="live-step-dot"><i class="fa-solid fa-utensils"></i></div>
                    <div class="live-step-txt">
                        <strong>En Cocina</strong>
                        <small id="subCocinaVisto">Cocinando</small>
                    </div>
                </div>
                <div class="live-step-line" id="lineCocinaListo"></div>
                <div class="live-step" id="stepCocinaListo">
                    <div class="live-step-dot"><i class="fa-solid fa-box-open"></i></div>
                    <div class="live-step-txt">
                        <strong>Plato Listo</strong>
                        <small id="subCocinaListo">Empacado</small>
                    </div>
                </div>
                <div class="live-step-line" id="lineListoCamino"></div>
                <div class="live-step" id="stepDeliveryCamino">
                    <div class="live-step-dot"><i class="fa-solid fa-motorcycle"></i></div>
                    <div class="live-step-txt">
                        <strong>En Camino</strong>
                        <small id="subDeliveryCamino">Repartidor Oficial</small>
                    </div>
                </div>
            </div>

            <!-- Sección 'Tu Pedido' / Métricas clave en 3 columnas idénticas a la imagen -->
            <div class="app-tracking-metrics-section">
                <div class="app-tracking-section-title">Tu Pedido</div>
                <div class="app-tracking-metrics-grid">
                    
                    <!-- Métrica 1: Distancia -->
                    <div class="app-tracking-metric-col">
                        <div class="metric-icon-circle">
                            <i class="fa-solid fa-route"></i>
                        </div>
                        <strong class="metric-num-val" id="valTrackingMetricKm">2.0</strong>
                        <span class="metric-label-val">Kilómetros</span>
                    </div>

                    <!-- Métrica 2: Tiempo estimado -->
                    <div class="app-tracking-metric-col">
                        <div class="metric-icon-circle">
                            <i class="fa-regular fa-clock"></i>
                        </div>
                        <strong class="metric-num-val" id="valTrackingMetricMin">15</strong>
                        <span class="metric-label-val">Minutos</span>
                    </div>

                    <!-- Métrica 3: Estado / Comida lista -->
                    <div class="app-tracking-metric-col">
                        <div class="metric-icon-circle">
                            <i class="fa-solid fa-bell-concierge"></i>
                        </div>
                        <strong class="metric-num-val" id="valTrackingMetricTemp">Cocina</strong>
                        <span class="metric-label-val" id="lblTrackingMetricSub">Estado</span>
                    </div>

                </div>
            </div>

        </div>

    </div>

</div>
