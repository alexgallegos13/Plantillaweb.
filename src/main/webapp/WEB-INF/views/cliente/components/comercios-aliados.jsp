<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     SECCIÓN COMERCIOS ALIADOS (MARCAS / RESTAURANTES ASOCIADOS)
     ======================================================================= -->
<section class="fo-aliados-section" id="comercios-aliados">
    <div class="fo-aliados-container">
        
        <!-- Encabezado de la sección -->
        <div class="fo-aliados-header">
            <h2 class="fo-aliados-heading">¡Encuentra todo lo que quieres, necesitas y más!</h2>
            <p class="fo-aliados-subtitle">Comercios aliados con los que crecemos juntos</p>
        </div>

        <!-- Contenedor de Slides de Marcas / Comercios Aliados -->
        <div class="fo-aliados-slider-wrapper">
            
            <!-- Slide 1 (Primer Círculo / Activo): Los 4 logos principales con los que trabajamos -->
            <div class="fo-aliados-slide active" id="fo-aliados-slide-0">
                <div class="fo-aliados-grid fo-grid-4">
                    
                    <!-- 1. McDonald's -->
                    <div class="fo-aliado-card" onclick="abrirKioskRestaurante('mcdonalds');" style="cursor: pointer;" title="McDonald's - Kiosko de Autoservicio">
                        <div class="fo-aliado-logo-box">
                            <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's" class="fo-aliado-brand-img">
                        </div>
                    </div>

                    <!-- 2. Burger King -->
                    <div class="fo-aliado-card" onclick="abrirKioskRestaurante('burgerking');" style="cursor: pointer;" title="Burger King - Kiosko Digital">
                        <div class="fo-aliado-logo-box">
                            <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King" class="fo-aliado-brand-img">
                        </div>
                    </div>

                    <!-- 3. Starbucks -->
                    <div class="fo-aliado-card" onclick="abrirKioskRestaurante('starbucks');" style="cursor: pointer;" title="Starbucks - Café y Bebidas">
                        <div class="fo-aliado-logo-box">
                            <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks" class="fo-aliado-brand-img">
                        </div>
                    </div>

                    <!-- 4. Domino's Pizza -->
                    <div class="fo-aliado-card" onclick="abrirKioskRestaurante('dominos');" style="cursor: pointer;" title="Domino's Pizza - Kiosko Digital">
                        <div class="fo-aliado-logo-box">
                            <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's Pizza" class="fo-aliado-brand-img">
                        </div>
                    </div>

                </div>
            </div>

            <!-- Slide 2 (Segundo Círculo) -->
            <div class="fo-aliados-slide" id="fo-aliados-slide-1" style="display: none;">
                <div class="fo-aliados-grid fo-grid-4">
                    <div class="fo-aliado-card" title="Bembos">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-bembos">BEMBOS</span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="China Wok">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-chinawok">
                                <span class="fo-brand-txt">CHINA</span>
                                <span class="fo-brand-txt-wok">WOK</span>
                                <span class="fo-brand-line"></span>
                            </span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Popeyes">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-popeyes">POPEYES</span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Toto's Pizza">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-totos">
                                <span class="fo-brand-totos-badge">
                                    <span class="fo-brand-txt">TOTO'S</span>
                                    <span class="fo-brand-sub">PIZZA</span>
                                </span>
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Slide 3 (Tercer Círculo) -->
            <div class="fo-aliados-slide" id="fo-aliados-slide-2" style="display: none;">
                <div class="fo-aliados-grid fo-grid-4">
                    <div class="fo-aliado-card" title="KFC">
                        <div class="fo-aliado-logo-box">
                            <span style="font-family: 'Arial Black', Impact, sans-serif; font-weight: 900; font-size: 26px; color: #a3080c; letter-spacing: 2px;">KFC</span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Pizza Hut">
                        <div class="fo-aliado-logo-box">
                            <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-weight: 850; font-size: 20px; color: #d12026; letter-spacing: 1px;">PIZZA HUT</span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Dunkin'">
                        <div class="fo-aliado-logo-box">
                            <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-weight: 850; font-size: 20px; color: #ea138c;">DUNKIN'</span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Subway">
                        <div class="fo-aliado-logo-box">
                            <span style="font-family: 'Arial Black', sans-serif; font-weight: 900; font-size: 22px; color: #028940; letter-spacing: 1px;">SUBWAY</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Slide 4 (Cuarto Círculo) -->
            <div class="fo-aliados-slide" id="fo-aliados-slide-3" style="display: none;">
                <div class="fo-aliados-grid fo-grid-4">
                    <div class="fo-aliado-card" title="El Chaparral">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-chaparral">
                                <i class="fa-solid fa-hat-cowboy fo-brand-ico"></i>
                                <span class="fo-brand-txt">EL CHAPARRAL</span>
                                <small class="fo-brand-sub">POLLOS A LA BRASA</small>
                            </span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Cafetería Ache Cuba">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-ache">
                                <small class="fo-brand-sub">cafetería</small>
                                <span class="fo-brand-txt">Achè <i class="fa-solid fa-mug-hot"></i></span>
                                <span class="fo-brand-badge">cuba</span>
                            </span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="La Estrella Café Gourmet">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-estrella">
                                <span class="fo-brand-txt">La <i class="fa-solid fa-star"></i> strella</span>
                                <small class="fo-brand-sub">café gourmet</small>
                            </span>
                        </div>
                    </div>
                    <div class="fo-aliado-card" title="Tinajas Chicken & Grill">
                        <div class="fo-aliado-logo-box">
                            <span class="fo-brand-tinajas">
                                <span class="fo-brand-txt">TINAJAS</span>
                                <small class="fo-brand-sub">Chicken & Grill</small>
                            </span>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <!-- Paginación de Puntos Interactivos -->
        <div class="fo-aliados-dots" aria-label="Navegación de comercios aliados">
            <span class="fo-dot active" onclick="cambiarSlideAliados(0);" title="Página 1: Principales"></span>
            <span class="fo-dot" onclick="cambiarSlideAliados(1);" title="Página 2"></span>
            <span class="fo-dot" onclick="cambiarSlideAliados(2);" title="Página 3"></span>
            <span class="fo-dot" onclick="cambiarSlideAliados(3);" title="Página 4"></span>
        </div>

        <!-- Botón CTA Afilia tu negocio -->
        <div class="fo-aliados-action">
            <a href="javascript:void(0);" onclick="abrirModalInfoNegocio();" class="fo-aliados-cta-btn" title="Afilia tu negocio">
                Afilia tu negocio
            </a>
        </div>

    </div>
</section>

<script>
function cambiarSlideAliados(index) {
    var slides = document.querySelectorAll('.fo-aliados-slide');
    var dots = document.querySelectorAll('.fo-aliados-dots .fo-dot');
    slides.forEach(function(s, i) {
        if (i === index) {
            s.style.display = 'block';
            s.classList.add('active');
        } else {
            s.style.display = 'none';
            s.classList.remove('active');
        }
    });
    dots.forEach(function(d, i) {
        if (i === index) {
            d.classList.add('active');
        } else {
            d.classList.remove('active');
        }
    });
}
</script>
