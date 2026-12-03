<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!-- =======================================================================
     PANTALLA COMPLETA OFICIAL BEMBOS: ¿CÓMO QUIERES HACER TU PEDIDO?
     ======================================================================= -->
<div class="bembos-modal-source-backdrop clean-source-screen" id="modalTipoPedidoBembos" style="display:none;">
    <div class="clean-source-wrapper">
        
        <!-- Barra Superior Limpia y Blanca (Volver + Cerrar) -->
        <div class="clean-source-topbar">
            <button type="button" class="btn-clean-back" id="btnSourceVolverMenu">
                <i class="fa-solid fa-arrow-left"></i>
                <span>Volver al menú</span>
            </button>
            <button type="button" class="btn-clean-close" id="btnCerrarModalSource" aria-label="Cerrar">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>

        <!-- Contenido Central Dividido en 2 Columnas Limpias -->
        <div class="clean-source-grid">
            
            <!-- Columna Izquierda: Opciones de Pedido -->
            <div class="clean-source-left-col">
                <div class="clean-source-inner-box">
                    
                    <!-- Tag / Badge superior -->
                    <div class="clean-source-eyebrow">
                        <span class="eyebrow-pill"><i class="fa-solid fa-bolt-lightning text-warning"></i> Fastorder Express</span>
                        <span class="eyebrow-time"><i class="fa-solid fa-stopwatch text-primary"></i> 20 &ndash; 30 min</span>
                    </div>

                    <h1 class="clean-source-title">¿CÓMO QUIERES HACER TU PEDIDO?</h1>
                    
                    <p class="clean-source-subtitle">
                        Ten en cuenta el horario de los locales. Tomamos pedidos hasta 30 min antes de su hora de cierre.
                    </p>

                    <!-- Botones de Delivery y Retiro en tienda estilo Bembos oficiales -->
                    <div class="clean-source-buttons-row">
                        <button type="button" class="btn-clean-choice btn-choice-delivery" id="btnSourceElegirDelivery">
                            <i class="fa-solid fa-motorcycle"></i>
                            <span>Delivery</span>
                        </button>
                        <button type="button" class="btn-clean-choice btn-choice-retiro" id="btnSourceElegirRetiro">
                            <i class="fa-solid fa-store"></i>
                            <span>Retiro en tienda</span>
                        </button>
                    </div>

                    <!-- Insignia de Confianza y Calidad Fastorder -->
                    <div class="clean-source-trust-box">
                        <div class="clean-trust-pill">
                            <i class="fa-solid fa-shield-check text-primary"></i>
                            <span>Preparado al instante con ingredientes frescos</span>
                        </div>
                    </div>

                </div>
            </div>

            <!-- Columna Derecha: Imagen del Plato Limpia y Grande -->
            <div class="clean-source-right-col">
                <div class="clean-source-photo-wrap">
                    <img src="${ctx}/assets/images/platos/hero/runonweb-remover.png" id="imgSourceBanner" alt="Plato Seleccionado" class="clean-source-photo">
                </div>
            </div>

        </div>

    </div>

</div>
