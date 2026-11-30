<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     SECCIÓN CARACTERÍSTICAS DESTACADAS (ESTILO LLAMAFOOD CON HAMBURGUESA FLOTANTE)
     ======================================================================= -->
<section class="fo-features-section" id="caracteristicas">

    <!-- Hamburguesa Explosiva con efecto de caída al hacer scroll (sin límites ni bordes cortados) -->
    <div class="fo-features-burger-wrapper" id="foBurgerWrapper" aria-hidden="true">
        <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/amburgesa.png?v=20261121_noLimitsClean" 
             alt="Hamburguesa Gourmet Fastorder" 
             id="foBurgerImg"
             class="fo-features-burger-img" />
    </div>

    <!-- Contenedor Principal Centrado -->
    <div class="fo-features-container">
        
        <!-- Título de la Sección -->
        <h2 class="fo-features-heading">Características destacadas</h2>

        <!-- Grid de 3 Tarjetas -->
        <div class="fo-features-grid">
            
            <!-- Tarjeta 1: Manda y pide (Group2.jpeg / Group2.png) -->
            <div class="fo-features-card fo-feat-card-1">
                <div class="fo-feat-badge">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/Llamafood%20_%20Delivery%20de%20comida,%20farmacias%20y%20m%C3%A1s%20en%20todo%20el%20Per%C3%BA/Group2.png?v=20261121_v1" 
                         alt="Manda y pide lo que quieras" 
                         class="fo-feat-icon-img" />
                </div>
                <p class="fo-feat-text">Manda y pide lo que quieras, a donde quieras</p>
            </div>

            <!-- Tarjeta 2: Sigue tu pedido (Group1.jpeg / Group1.png) -->
            <div class="fo-features-card fo-feat-card-2">
                <div class="fo-feat-badge">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/Llamafood%20_%20Delivery%20de%20comida,%20farmacias%20y%20m%C3%A1s%20en%20todo%20el%20Per%C3%BA/Group1.png?v=20261121_v1" 
                         alt="Sigue tu pedido o envio" 
                         class="fo-feat-icon-img" />
                </div>
                <p class="fo-feat-text">Sigue tu pedido o envio durante todo el camino</p>
            </div>

            <!-- Tarjeta 3: Recíbelo en tiempo record (Group3.jpeg / Group3.png) -->
            <div class="fo-features-card fo-feat-card-3">
                <div class="fo-feat-badge">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/Llamafood%20_%20Delivery%20de%20comida,%20farmacias%20y%20m%C3%A1s%20en%20todo%20el%20Per%C3%BA/Group3.png?v=20261121_v1" 
                         alt="Recíbelo en tiempo record" 
                         class="fo-feat-icon-img" />
                </div>
                <p class="fo-feat-text">Recíbelo en tiempo record (30 minutos)</p>
            </div>

        </div>

        <!-- Botón Inferior: Conoce más -->
        <div class="fo-features-btn-wrapper">
            <a href="#carta" class="fo-features-cta-btn">
                Conoce más
            </a>
        </div>

    </div>

    <!-- Silueta curva decorativa inferior orgánica (onda exacta Llamafood con caída a la derecha) -->
    <div class="fo-features-bg-bottom-curve" aria-hidden="true">
        <svg viewBox="0 0 1440 300" preserveAspectRatio="none" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M 0,140 C 120,175 220,185 320,185 C 450,185 650,80 820,80 C 950,80 1060,115 1150,160 C 1260,215 1370,275 1440,300 L 1440,300 L 0,300 Z" fill="#ffffff" />
        </svg>
    </div>

</section>

<!-- Script de Caída de la Hamburguesa al Hacer Scroll -->
<script>
(function initBurgerScrollEffect() {
    function setup() {
        var burger = document.getElementById('foBurgerImg');
        var section = document.getElementById('caracteristicas');
        if (!burger || !section) return;

        var ticking = false;

        function onScroll() {
            if (!ticking) {
                window.requestAnimationFrame(function() {
                    var rect = section.getBoundingClientRect();
                    var windowH = window.innerHeight || document.documentElement.clientHeight;
                    
                    if (window.innerWidth <= 950) {
                        burger.style.transform = 'none';
                        ticking = false;
                        return;
                    }

                    // Rango de scroll: empieza cuando la sección se asoma y culmina al centrarse
                    var startY = windowH * 0.95;
                    var endY = windowH * 0.25;
                    
                    var progress = (startY - rect.top) / (startY - endY);
                    progress = Math.max(0, Math.min(1, progress));
                    
                    // Efecto de caída de arriba hacia abajo con física suave (ease-out cubic)
                    var ease = 1 - Math.pow(1 - progress, 3);
                    
                    // Cae desde -180px hasta su punto de reposo (0px), quedando 100% visible sin cortarse
                    var startDrop = -180;
                    var currentY = startDrop + (ease * Math.abs(startDrop));
                    
                    // Leve rotación dinámica para sensación de gravedad/vuelo
                    var currentRotate = (1 - ease) * -4;
                    
                    burger.style.transform = 'translate3d(0, ' + currentY.toFixed(1) + 'px, 0) rotate(' + currentRotate.toFixed(1) + 'deg)';
                    ticking = false;
                });
                ticking = true;
            }
        }

        window.addEventListener('scroll', onScroll, { passive: true });
        window.addEventListener('resize', onScroll, { passive: true });
        onScroll();
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', setup);
    } else {
        setup();
    }
})();
</script>
