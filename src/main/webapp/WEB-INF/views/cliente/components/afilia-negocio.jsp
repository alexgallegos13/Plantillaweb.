<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     VISTA: AFILIA TU NEGOCIO (CLON EXACTO PDF - ESTILO FASTORDER AZUL)
     ======================================================================= -->
<div class="fo-afilia-page-wrapper">

    <!-- 1. HERO SECTION: LLEVA TU NEGOCIO DONDE ES REQUERIDO -->
    <section class="fo-afilia-hero-section">
        <div class="fo-afilia-container">
            <div class="fo-afilia-hero-grid">
                
                <!-- Columna Izquierda: Título Principal -->
                <div class="fo-afilia-hero-content">
                    <h1 class="fo-afilia-hero-title">
                        Lleva tu negocio<br>donde es requerido
                    </h1>
                </div>

                <!-- Columna Derecha: Imagen Pack / Producto Negocio -->
                <div class="fo-afilia-hero-visual" data-img-slot="hero-pack-producto">
                    <div class="fo-afilia-pack-frame">
                        <img src="${ctx}/assets/images/Sobre%20Nosotros/corona.png" alt="Fastorder Afilia tu Negocio" class="fo-afilia-pack-img">
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- 2. SECCIÓN: AUMENTA TUS VENTAS + 4 BENEFICIOS CHECKLIST -->
    <section class="fo-afilia-benefits-section">
        <div class="fo-afilia-container">
            <div class="fo-afilia-benefits-grid">
                
                <!-- Columna Izquierda: Aumenta tus ventas + Botón -->
                <div class="fo-afilia-benefits-intro">
                    <h2 class="fo-afilia-benefits-title">
                        Aumenta tus ventas a través del app con más 16.000 negocios afiliados
                    </h2>
                    <p class="fo-afilia-benefits-desc">
                        A través del delivery el nivel de tus ventas se incrementará exponencialmente. Tu negocio llegará a más y más personas, aumentando su potencial de crecimiento.
                    </p>
                    <button type="button" class="fo-afilia-btn-primary" onclick="abrirModalInfoNegocio();">
                        <span>Quiero afiliar mi negocio</span>
                    </button>
                </div>

                <!-- Columna Derecha: 4 Items con Checkmarks Circulares Azules -->
                <div class="fo-afilia-checklist">
                    
                    <div class="fo-afilia-check-item">
                        <div class="fo-afilia-check-icon">
                            <i class="fa-solid fa-check"></i>
                        </div>
                        <div class="fo-afilia-check-text">
                            Accede a una flota profesional de courier independiente de 8:00 a 23:00, los 7 días de la semana.
                        </div>
                    </div>

                    <div class="fo-afilia-check-item">
                        <div class="fo-afilia-check-icon">
                            <i class="fa-solid fa-check"></i>
                        </div>
                        <div class="fo-afilia-check-text">
                            Entrega a tus clientes en 30 minutos o menos.
                        </div>
                    </div>

                    <div class="fo-afilia-check-item">
                        <div class="fo-afilia-check-icon">
                            <i class="fa-solid fa-check"></i>
                        </div>
                        <div class="fo-afilia-check-text">
                            Personaliza tu menú como tú lo desees.
                        </div>
                    </div>

                    <div class="fo-afilia-check-item">
                        <div class="fo-afilia-check-icon">
                            <i class="fa-solid fa-check"></i>
                        </div>
                        <div class="fo-afilia-check-text">
                            Trabaja con la comisión más razonable del mercado.
                        </div>
                    </div>

                </div>

            </div>
        </div>
    </section>

    <!-- 3. SECCIÓN ONDA AZUL: ELLOS YA DESCUBRIERON SU POTENCIAL DE CRECIMIENTO -->
    <section class="fo-afilia-wave-section">
        <!-- SVG Vector de Fondo Curvo -->
        <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/vector-afilia-wave.svg?v=20261129_solid1"
            alt="" class="fo-afilia-bg-vector">

        <div class="fo-afilia-wave-inner">
            <div class="fo-afilia-container">
                
                <div class="fo-afilia-wave-header">
                    <h2 class="fo-afilia-wave-title">
                        Ellos ya descubrieron su potencial de crecimiento con Fastorder
                    </h2>
                </div>

                <!-- Marco de Carrusel (954x587px) con 3 Slides -->
                <div class="fo-afilia-video-slider">
                    <!-- Flecha Izquierda -->
                    <button type="button" class="fo-afilia-carousel-btn prev" aria-label="Anterior imagen" onclick="moverSlideAliados(-1);">
                        <i class="fa-solid fa-arrow-left"></i>
                    </button>

                    <!-- Carrusel Container (954x587) -->
                    <div class="fo-afilia-slider-frame">
                        <div class="fo-afilia-slides-track" id="afiliaSlidesTrack">
                            <!-- Slide 1 -->
                            <div class="fo-afilia-slide-item active" data-slide="0">
                                <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_9ft7d29ft7d29ft7.jpeg?v=20261129_1"
                                    alt="Aliado Fastorder 1" class="fo-afilia-slide-img">
                            </div>
                            <!-- Slide 2 -->
                            <div class="fo-afilia-slide-item" data-slide="1">
                                <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_xwb2iixwb2iixwb2.jpeg?v=20261129_2"
                                    alt="Aliado Fastorder 2" class="fo-afilia-slide-img">
                            </div>
                            <!-- Slide 3 -->
                            <div class="fo-afilia-slide-item" data-slide="2">
                                <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_sztvu2sztvu2sztv.jpeg?v=20261129_3"
                                    alt="Aliado Fastorder 3" class="fo-afilia-slide-img">
                            </div>
                        </div>
                    </div>

                    <!-- Flecha Derecha -->
                    <button type="button" class="fo-afilia-carousel-btn next" aria-label="Siguiente imagen" onclick="moverSlideAliados(1);">
                        <i class="fa-solid fa-arrow-right"></i>
                    </button>
                </div>

                <!-- Indicadores Dots -->
                <div class="fo-afilia-video-dots" id="afiliaSliderDots">
                    <span class="fo-dot active" onclick="setSlideAliados(0)"></span>
                    <span class="fo-dot" onclick="setSlideAliados(1)"></span>
                    <span class="fo-dot" onclick="setSlideAliados(2)"></span>
                </div>

            </div>
        </div>
    </section>

    <!-- 4. SECCIÓN: NUESTRO COMPROMISO ES NUESTRO PRINCIPAL VALOR -->
    <section class="fo-afilia-values-section">
        <div class="fo-afilia-container">
            
            <h2 class="fo-afilia-values-heading">Nuestro compromiso es nuestro principal valor</h2>

            <div class="fo-afilia-values-grid">
                
                <div class="fo-afilia-val-card">
                    <div class="fo-afilia-val-img-box">
                        <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/Entregas%20a%20tiempo.png?v=20261129_1"
                            alt="Entregas a tiempo" class="fo-afilia-val-img">
                    </div>
                    <span class="fo-afilia-val-text">Entregas a tiempo</span>
                </div>

                <div class="fo-afilia-val-card">
                    <div class="fo-afilia-val-img-box">
                        <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/Área%20de%20soporte%20real%20y%20personalizado.png?v=20261129_1"
                            alt="Área de soporte real y personalizado" class="fo-afilia-val-img">
                    </div>
                    <span class="fo-afilia-val-text">Área de soporte real y personalizado</span>
                </div>

                <div class="fo-afilia-val-card">
                    <div class="fo-afilia-val-img-box">
                        <img src="${ctx}/assets/images/Afilia%20tu%20Negocio/Comisiones%20más%20bajas.png?v=20261129_1"
                            alt="Comisiones más bajas" class="fo-afilia-val-img">
                    </div>
                    <span class="fo-afilia-val-text">Comisiones más bajas</span>
                </div>

            </div>

        </div>
    </section>

    <!-- 5. SECCIÓN: AFILIARTE ES MUY FÁCIL (3 PASOS + LAPTOP MOCKUP + APP STORE BADGES) -->
    <section class="fo-afilia-guide-section">
        <div class="fo-afilia-container">
            
            <!-- Header: Afiliarte es muy fácil -->
            <div class="fo-afilia-guide-header">
                <div class="fo-afilia-guide-header-text">
                    <h2 class="fo-afilia-guide-title">
                        Afiliarte es muy fácil,<br>puedes hacerlo ahora mismo
                    </h2>
                </div>
            </div>

            <!-- Contenido: 3 Botones Tabs a la Izquierda + Laptop con Pantalla a la Derecha -->
            <div class="fo-afilia-guide-body">
                
                <!-- Columna Izquierda: 3 Botones Interactivos -->
                <div class="fo-afilia-steps-tabs">
                    <button type="button" class="fo-afilia-step-tab active" id="tabStep1" onclick="cambiarPasoAfiliacion(1)">
                        <div class="fo-afilia-step-play">
                            <i class="fa-solid fa-play"></i>
                        </div>
                        <span class="fo-afilia-step-label">Cómo afiliar tu negocio</span>
                    </button>

                    <button type="button" class="fo-afilia-step-tab" id="tabStep2" onclick="cambiarPasoAfiliacion(2)">
                        <div class="fo-afilia-step-play">
                            <i class="fa-solid fa-play"></i>
                        </div>
                        <span class="fo-afilia-step-label">Cómo configurar tu tienda</span>
                    </button>

                    <button type="button" class="fo-afilia-step-tab" id="tabStep3" onclick="cambiarPasoAfiliacion(3)">
                        <div class="fo-afilia-step-play">
                            <i class="fa-solid fa-play"></i>
                        </div>
                        <span class="fo-afilia-step-label">Cómo crear operadores y conseguir pedidos</span>
                    </button>
                </div>

                <!-- Columna Derecha: Cuadro Simple 855x617px (Color Plomo) -->
                <div class="fo-afilia-step-frame-wrap">
                    <div class="fo-afilia-step-frame">
                        <div class="fo-afilia-screen-slides" id="afiliaStepSlides">
                            <!-- Slide 1: Cómo afiliar tu negocio -->
                            <div class="fo-afilia-step-slide active" id="stepSlide1">
                                <img src="${pageContext.request.contextPath}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_9j9qth9j9qth9j9q.jpeg" 
                                     alt="Cómo afiliar tu negocio" class="fo-afilia-step-img">
                            </div>
                            <!-- Slide 2: Cómo configurar tu tienda -->
                            <div class="fo-afilia-step-slide" id="stepSlide2">
                                <img src="${pageContext.request.contextPath}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_mhlk9dmhlk9dmhlk.jpeg" 
                                     alt="Cómo configurar tu tienda" class="fo-afilia-step-img">
                            </div>
                            <!-- Slide 3: Cómo crear operadores y conseguir pedidos -->
                            <div class="fo-afilia-step-slide" id="stepSlide3">
                                <img src="${pageContext.request.contextPath}/assets/images/Afilia%20tu%20Negocio/Gemini_Generated_Image_by7irsby7irsby7i.jpeg" 
                                     alt="Cómo crear operadores y conseguir pedidos" class="fo-afilia-step-img">
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </section>

    <!-- 6. SECCIÓN: ÚNETE A LOS MÁS DE 16,000 NEGOCIOS (MARCAS ALIADAS + BOTÓN CTA) -->
    <section class="fo-afilia-partners-section">
        <div class="fo-afilia-container">
            
            <h2 class="fo-afilia-partners-title">
                Únete a los más de 16,000 negocios que ya venden con Fastorder
            </h2>

            <!-- Grid de Logos de Marcas Aliadas -->
            <div class="fo-afilia-partners-grid">
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/bembos.png?v=20261121" alt="Bembos" onerror="this.src='${ctx}/assets/images/platos/iconos/marcas/burgerking.png';">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/kfc.png?v=20261121" alt="KFC">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/popeyes.png?v=20261121" alt="Popeyes" onerror="this.src='${ctx}/assets/images/platos/iconos/marcas/papajohns.png';">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=20261121" alt="McDonald's">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=20261121" alt="Domino's Pizza">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=20261121" alt="Burger King">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=20261121" alt="Starbucks">
                </div>
                <div class="fo-afilia-brand-tile">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/papajohns.png?v=20261121" alt="Papa John's">
                </div>
            </div>

            <!-- Dots Decorativos -->
            <div class="fo-afilia-partners-dots">
                <span class="fo-dot active"></span>
                <span class="fo-dot"></span>
                <span class="fo-dot"></span>
                <span class="fo-dot"></span>
            </div>

            <!-- Botón CTA Final -->
            <div class="fo-afilia-partners-action">
                <button type="button" class="fo-afilia-btn-final" onclick="abrirModalInfoNegocio();">
                    <span>Afilia tu negocio</span>
                </button>
            </div>

        </div>
    </section>

</div>

<script>
// Script interactivo de carrusel de 3 imágenes (954x587) y pasos de Afiliación
(function() {
    var totalSlides = 3;
    var currentSlide = 0;

    window.moverSlideAliados = function(dir) {
        setSlideAliados((currentSlide + dir + totalSlides) % totalSlides);
    };

    window.setSlideAliados = function(idx) {
        currentSlide = idx;
        var slides = document.querySelectorAll('.fo-afilia-slide-item');
        slides.forEach(function(s, i) {
            if (i === currentSlide) s.classList.add('active');
            else s.classList.remove('active');
        });
        var dots = document.querySelectorAll('#afiliaSliderDots .fo-dot');
        dots.forEach(function(d, i) {
            if (i === currentSlide) d.classList.add('active');
            else d.classList.remove('active');
        });
    };

    // Alias para compatibilidad
    window.moverVideoAliado = window.moverSlideAliados;
    window.setAliadoIndex = window.setSlideAliados;

    window.cambiarPasoAfiliacion = function(step) {
        for (var i = 1; i <= 3; i++) {
            var tab = document.getElementById('tabStep' + i);
            var slide = document.getElementById('stepSlide' + i);
            if (tab) {
                if (i === step) tab.classList.add('active');
                else tab.classList.remove('active');
            }
            if (slide) {
                if (i === step) slide.classList.add('active');
                else slide.classList.remove('active');
            }
        }
    };
})();
</script>
