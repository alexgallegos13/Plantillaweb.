<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     SECCIÓN COBERTURA EN PERÚ (16 CIUDADES - ESTILO LLAMAFOOD)
     ======================================================================= -->
<section class="fo-ciudades-section" id="cobertura">
    <div class="fo-ciudades-container">
        
        <!-- Encabezado de la Sección -->
        <div class="fo-ciudades-header">
            <h2 class="fo-ciudades-heading">La app de Delivery que llega a más lugares</h2>
            <p class="fo-ciudades-subtitle">
                Estamos en <strong class="fo-ciudades-highlight">16 ciudades</strong> conectando a más peruanos.
            </p>
        </div>

        <!-- Contenido Principal: Mapa Izquierda + Grid 4x4 Derecha -->
        <div class="fo-ciudades-body">
            
            <!-- Columna Izquierda: Mapa de Cobertura en Perú (Sin fondo blanco, transparente y ampliado) -->
            <div class="fo-ciudades-map-col">
                <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/mapa_peru_transparente.png?v=20261121_cleanTransparent" 
                     alt="Mapa de Cobertura en Perú Fastorder" 
                     class="fo-ciudades-map-img" />
            </div>

            <!-- Columna Derecha: Grid 4x4 de Ciudades en Alta Calidad HD -->
            <div class="fo-ciudades-grid">
                
                <!-- Fila 1 -->
                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/arequipa.jpg?v=20261121_hd" alt="Arequipa" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Arequipa</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/huancayo.jpg?v=20261121_hd" alt="Huancayo" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Huancayo</span>
                </div>

                <!-- Tarjeta Activa Inicial: Huánuco (efecto tarjeta elevada seleccionada estilo Llamafood) -->
                <div class="fo-ciudad-card active fo-ciudad-selected">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/huanuco.jpg?v=20261121_hd" alt="Huánuco" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Huánuco</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/huacho.jpg?v=20261121_hd" alt="Huacho" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Huacho</span>
                </div>

                <!-- Fila 2 -->
                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/ayacucho.jpg?v=20261121_hd" alt="Ayacucho" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Ayacucho</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/huaraz.jpg?v=20261121_hd" alt="Huaraz" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Huaraz</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/tumbes.jpg?v=20261121_hd" alt="Tumbes" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Tumbes</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/tarapoto.jpg?v=20261121_hd" alt="Tarapoto" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Tarapoto</span>
                </div>

                <!-- Fila 3 -->
                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/chincha.jpg?v=20261121_hd" alt="Chincha" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Chincha</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/canete.jpg?v=20261121_hd" alt="Cañete" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Cañete</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/cusco.jpg?v=20261121_hd" alt="Cusco" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Cusco</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/moquegua.jpg?v=20261121_hd" alt="Moquegua" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Moquegua</span>
                </div>

                <!-- Fila 4 -->
                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/tacna.jpg?v=20261121_hd" alt="Tacna" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Tacna</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/chimbote.jpg?v=20261121_hd" alt="Chimbote" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Chimbote</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/nuevo_chimbote.jpg?v=20261121_hd" alt="Nuevo Chimbote" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Nuevo Chimbote</span>
                </div>

                <div class="fo-ciudad-card">
                    <div class="fo-ciudad-thumb">
                        <img src="${ctx}/assets/images/ciudades/huaral.jpg?v=20261121_hd" alt="Huaral" loading="lazy" />
                    </div>
                    <span class="fo-ciudad-name">Huaral</span>
                </div>

            </div>

        </div>

    </div>
</section>

<!-- Script Interactivo para Selección y Efecto de Tarjeta Elevada -->
<script>
(function initCiudadesSelection() {
    function setup() {
        var cards = document.querySelectorAll('.fo-ciudad-card');
        if (!cards.length) return;
        cards.forEach(function(card) {
            card.addEventListener('click', function() {
                cards.forEach(function(c) {
                    c.classList.remove('active', 'fo-ciudad-selected');
                });
                this.classList.add('active', 'fo-ciudad-selected');
            });
        });
    }
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', setup);
    } else {
        setup();
    }
})();
</script>
