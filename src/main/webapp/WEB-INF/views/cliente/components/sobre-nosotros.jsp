<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     VISTA: SOBRE NOSOTROS (CLON EXACTO PDF - ESTILO FASTORDER AZUL)
     ======================================================================= -->
<div class="fo-about-page-wrapper">

    <!-- 1. HERO SECTION (BANNER AZUL GRADIENTE CON TÍTULO Y CTA) -->
    <section class="fo-about-hero-section">
        <div class="fo-about-container">
            <div class="fo-about-hero-card">
                
                <!-- Arte / Imagen de fondo integrada a la derecha -->
                <div class="fo-about-hero-bg-cover">
                    <img src="${ctx}/assets/images/Sobre%20Nosotros/Gemini_Generated_Image_g8j5uvg8j5uvg8j5.jpeg" alt="Fastorder Sobre Nosotros" class="fo-about-hero-bg-img">
                </div>

                <div class="fo-about-hero-grid">
                    
                    <!-- Columna: Título, Subtítulo y Botón -->
                    <div class="fo-about-hero-content">
                        <h1 class="fo-about-hero-title">
                            Servicio de entrega inteligente para restaurantes y negocios
                        </h1>
                        <p class="fo-about-hero-subtitle">
                            Potencia tus restaurantes con entregas el mismo día bajo demanda.
                        </p>
                        <div class="fo-about-hero-actions">
                            <button type="button" class="fo-about-hero-btn" onclick="abrirModalInfoNegocio();">
                                <span>Habla con nuestro equipo</span>
                                <i class="fa-solid fa-arrow-right"></i>
                            </button>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </section>

    <!-- 2. SECCIÓN: LA APP DE ENVÍOS PERUCHA DE CORAZÓN -->
    <section class="fo-about-story-section">
        <div class="fo-about-container">
            <div class="fo-about-story-grid">
                
                <!-- Columna Izquierda: Imagen Feliz -->
                <div class="fo-about-story-visual" data-img-slot="foto-feliz">
                    <img src="${ctx}/assets/images/Sobre%20Nosotros/feliz.png?v=20261123_feliz" alt="Cliente Feliz Fastorder" class="fo-about-story-img">
                </div>

                <!-- Columna Derecha: Contenido Texto -->
                <div class="fo-about-story-text">
                    <h2 class="fo-about-story-title">La app de envíos perucha de corazón</h2>
                    <h3 class="fo-about-story-badge">Fastorder, la plataforma de Delivery 100% peruana.</h3>
                    <p class="fo-about-story-desc">
                        Iniciamos con el objetivo de ofrecerte un servicio diferenciado en cada entrega. Contamos con una plataforma tecnológica de última generación que nos da el soporte que necesitas. Autorizados por MINSA, tu seguridad es la nuestra.
                    </p>
                </div>

            </div>
        </div>
    </section>

    <!-- 3. SECCIÓN ONDAS / WAVE: NÚMEROS QUE DEMUESTRAN EXPERIENCIA (EN AZUL FASTORDER) -->
    <section class="fo-about-stats-wave">
        <!-- Foto de fondo semitransparente -->
        <div class="fo-about-stats-bg-photo">
            <img src="${ctx}/assets/images/Sobre%20Nosotros/Gemini_Generated_Image_txleg4txleg4txle.jpeg" alt="Fondo Estadísticas Fastorder">
        </div>
        <div class="fo-about-stats-overlay"></div>

        <!-- SVG Onda Superior (Corta en blanco como Llamafood) -->
        <div class="fo-about-wave-top">
            <svg viewBox="0 0 1440 180" fill="none" preserveAspectRatio="none">
                <path d="M0,0 L1440,0 L1440,30 C1200,90 980,165 720,165 C480,165 260,50 0,85 Z" fill="#ffffff"></path>
            </svg>
        </div>

        <div class="fo-about-stats-inner">
            <div class="fo-about-container">
                <div class="fo-about-stats-grid">
                    
                    <!-- Título Izquierda -->
                    <div class="fo-about-stats-heading">
                        <h2>Números que demuestran experiencia</h2>
                    </div>

                    <!-- 3 Tarjetas de Métricas -->
                    <div class="fo-about-stats-cards">
                        <div class="fo-about-stat-card">
                            <span class="fo-about-stat-num">+3</span>
                            <span class="fo-about-stat-label">Años de presencia en el mercado</span>
                        </div>

                        <div class="fo-about-stat-card">
                            <span class="fo-about-stat-num">+16,000</span>
                            <span class="fo-about-stat-label">Negocios afiliados</span>
                        </div>

                        <div class="fo-about-stat-card">
                            <span class="fo-about-stat-num">+800,000</span>
                            <span class="fo-about-stat-label">Usuarios activos</span>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <!-- SVG Onda Inferior (Corta en blanco como Llamafood) -->
        <div class="fo-about-wave-bottom">
            <svg viewBox="0 0 1440 180" fill="none" preserveAspectRatio="none">
                <path d="M0,180 L1440,180 L1440,105 C1200,55 980,40 760,70 C520,110 320,170 0,75 Z" fill="#ffffff"></path>
            </svg>
        </div>
    </section>

    <!-- 4. SECCIÓN: LA APP DE ENVÍOS QUE LLEGA A DÓNDE TÚ ESTÁS (MAPA + 21 CIUDADES) -->
    <section class="fo-about-coverage-section">
        <div class="fo-about-container">
            
            <div class="fo-about-coverage-header">
                <div class="fo-about-brand-icon">
                    <img src="${ctx}/assets/images/fastorder_logo.svg" alt="Fastorder">
                </div>
                <h2 class="fo-about-coverage-title">La app de envíos que llega a dónde tú estás.</h2>
                <p class="fo-about-coverage-subtitle">
                    Tenemos presencia en <strong style="color: #0050FF;">22 ciudades</strong> y seguimos creciendo.
                </p>

                <!-- Badges de descarga -->
                <div class="fo-about-store-badges">
                    <a href="https://play.google.com" target="_blank" rel="noopener noreferrer" class="fo-about-store-btn">
                        <i class="fa-brands fa-google-play"></i>
                        <div class="fo-about-store-text">
                            <span class="fo-store-mini">DISPONIBLE EN</span>
                            <span class="fo-store-name">Google Play</span>
                        </div>
                    </a>
                    <a href="https://apple.com" target="_blank" rel="noopener noreferrer" class="fo-about-store-btn">
                        <i class="fa-brands fa-apple"></i>
                        <div class="fo-about-store-text">
                            <span class="fo-store-mini">DISPONIBLE EN</span>
                            <span class="fo-store-name">App Store</span>
                        </div>
                    </a>
                </div>
            </div>

            <!-- Mapa del Perú (Izquierda) + Cuadrícula de Ciudades con Fotos (Derecha) -->
            <div class="fo-about-coverage-body">
                <div class="fo-about-coverage-map-wrap" data-img-slot="mapa-peru">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/mapa_peru_azul.png?v=20261121_aboutMap" alt="Mapa Cobertura Perú Fastorder" class="fo-about-map-img">
                </div>

                <div class="fo-about-cities-grid">
                    <!-- Fila 1 -->
                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/arequipa.jpg?v=20261121_hd" alt="Arequipa" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Arequipa</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huancayo.jpg?v=20261121_hd" alt="Huancayo" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Huancayo</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huanuco.jpg?v=20261121_hd" alt="Huánuco" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Huánuco</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huacho.jpg?v=20261121_hd" alt="Huacho" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Huacho</span>
                    </div>

                    <!-- Fila 2 -->
                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/ayacucho.jpg?v=20261121_hd" alt="Ayacucho" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Ayacucho</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huaraz.jpg?v=20261121_hd" alt="Huaraz" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Huaraz</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/tumbes.jpg?v=20261121_hd" alt="Tumbes" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Tumbes</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/tarapoto.jpg?v=20261121_hd" alt="Tarapoto" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Tarapoto</span>
                    </div>

                    <!-- Fila 3 -->
                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/chincha.jpg?v=20261121_hd" alt="Chincha" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Chincha</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/canete.jpg?v=20261121_hd" alt="Cañete" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Cañete</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/cusco.jpg?v=20261121_hd" alt="Cusco" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Cusco</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/moquegua.jpg?v=20261121_hd" alt="Moquegua" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Moquegua</span>
                    </div>

                    <!-- Fila 4 -->
                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/tacna.jpg?v=20261121_hd" alt="Tacna" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Tacna</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/chimbote.jpg?v=20261121_hd" alt="Chimbote" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Chimbote</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/nuevo_chimbote.jpg?v=20261121_hd" alt="Nuevo Chimbote" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Nuevo Chimbote</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huaral.jpg?v=20261121_hd" alt="Huaral" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Huaral</span>
                    </div>

                    <!-- Fila 5 -->
                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huacho.jpg?v=20261121_hd" alt="Barranca" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Barranca</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huancayo.jpg?v=20261121_hd" alt="Chosica" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Chosica</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/huanuco.jpg?v=20261121_hd" alt="Chaclacayo" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Chaclacayo</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/tarapoto.jpg?v=20261121_hd" alt="Iquitos" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Iquitos</span>
                    </div>

                    <!-- Fila 6 -->
                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/ayacucho.jpg?v=20261121_hd" alt="Pucallpa" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Pucallpa</span>
                    </div>

                    <div class="fo-about-city-card">
                        <div class="fo-about-city-thumb">
                            <img src="${ctx}/assets/images/ciudades/cusco.jpg?v=20261121_hd" alt="Juliaca" loading="lazy">
                        </div>
                        <span class="fo-about-city-title">Juliaca</span>
                    </div>

                </div>
            </div>

        </div>
    </section>

    <!-- 5. SECCIÓN: WAVE BANNER DECORATIVO CON IMAGEN 1362x1437px -->
    <section class="fo-about-wave-section">
        <!-- SVG Vector Wave de Fondo -->
        <div class="fo-about-wave-bg">
            <svg xmlns="http://www.w3.org/2000/svg" width="100%" height="100%" viewBox="0 0 1920 1198" fill="none" preserveAspectRatio="none">
                <path d="M-7.5 570C130 645.833 455.3 759.3 656.5 606.5C908 415.5 974 251.5 1453.5 260.5C1824.31 267.46 1920.37 101.489 1923.5 9.26949V0C1923.61 2.99533 1923.61 6.08854 1923.5 9.26949V1164C1852 1094.33 1564.6 991.4 987 1137C409.4 1282.6 83.3333 1133 -7.5 1040V570Z" fill="url(#paint0_linear_about)"></path>
                <defs>
                    <linearGradient id="paint0_linear_about" x1="958.04" y1="0" x2="958.04" y2="858.233" gradientUnits="userSpaceOnUse">
                        <stop stop-color="#F7F7F7"></stop>
                        <stop offset="1" stop-color="#F9F9F9"></stop>
                    </linearGradient>
                </defs>
            </svg>
        </div>
        
        <!-- Contenido: Chica a la izquierda + Texto & Botón Azul a la derecha -->
        <div class="fo-about-wave-container">
            <img src="${ctx}/assets/images/Sobre%20Nosotros/Gemini_Generated_Image_srlpmgsrlpmgsrlp.png?v=20261129_hd_rgb" 
                 alt="Driver Fastorder" 
                 class="fo-about-wave-img">

            <div class="fo-about-wave-text-box">
                <h2 class="fo-about-wave-title">Drivers comprometidos y especializados</h2>
                <p class="fo-about-wave-desc">
                    Nuestro diferencial es el compromiso entre empresa y repartidores. Por eso, nos enfocamos en capacitarte para que puedas brindar un trato personalizado, un servicio impecable usando uniformes 100% bioseguros.
                </p>
                <button type="button" class="fo-about-wave-btn" onclick="irAFlotaDriver();">
                    <span>Hazte driver</span>
                </button>
            </div>
        </div>
    </section>

    <!-- 8. SECCIÓN CTA: ¿LISTO PARA IMPULSAR TU NEGOCIO? (AZUL FASTORDER GRADIENTE) -->
    <section class="fo-about-cta-section">
        <div class="fo-about-container">
            <div class="fo-about-cta-card">
                <h2 class="fo-about-cta-title">¿Listo para impulsar tu negocio?</h2>
                <p class="fo-about-cta-subtitle">
                    Únete a cientos de empresas que confían en Fastorder para sus entregas. Obtén un delivery ágil, profesional y completamente integrado con tu operación.
                </p>

                <!-- Box Email Contacto -->
                <div class="fo-about-email-box">
                    <i class="fa-regular fa-envelope"></i>
                    <div>
                        <span class="fo-about-email-label">CORREO ELECTRÓNICO</span>
                        <a href="mailto:hola@fastorder.pe" class="fo-about-email-val">hola@fastorder.pe</a>
                    </div>
                </div>

                <!-- 3 Puntos de Garantía -->
                <div class="fo-about-guarantees-grid">
                    <div class="fo-about-guarantee-item">
                        <i class="fa-solid fa-check"></i>
                        <span>Respuesta en menos de 24 horas</span>
                    </div>
                    <div class="fo-about-guarantee-item">
                        <i class="fa-solid fa-check"></i>
                        <span>Asesoría personalizada gratuita</span>
                    </div>
                    <div class="fo-about-guarantee-item">
                        <i class="fa-solid fa-check"></i>
                        <span>Sin compromisos ni costos ocultos</span>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- 9. SECCIÓN FINAL APP: PEDIR ES MUCHO MÁS (IDÉNTICO A INICIO) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 75px 0 35px; overflow-x: hidden;">
        <div style="background: #ececeb; border-radius: 24px; position: relative; overflow: visible; display: flex; align-items: stretch; justify-content: space-between; width: 1645px; max-width: 96vw; height: 680px; min-height: 680px; padding: 0; box-shadow: 0 8px 30px rgba(0,0,0,0.03); box-sizing: border-box; flex-shrink: 0;" id="appBannerCardNosotros">
            
            <!-- Imagen Hero Fastorder Experience que sobrepasa arriba y ocupa todo abajo/izquierda -->
            <div style="width: clamp(520px, 48vw, 820px); height: 100%; flex-shrink: 0; position: relative; z-index: 2; display: flex; align-items: flex-end; justify-content: flex-start;" id="appBannerPersonasContainerNosotros">
                <img src="${ctx}/assets/images/platos/hero/runonweb-remover.png?v=20261121_heroBigFull" alt="Pedir es mucho más" style="position: absolute; bottom: 0; left: 0; height: calc(100% + 75px); width: auto; max-width: none; object-fit: contain; object-position: bottom left; display: block; filter: drop-shadow(0 20px 40px rgba(0,0,0,0.12)); transition: transform 0.4s ease;" onmouseover="this.style.transform='scale(1.02)';" onmouseout="this.style.transform='scale(1)';">
            </div>

            <!-- Contenido de texto y botones a la derecha con padding equilibrado -->
            <div style="flex: 1; max-width: 760px; padding: clamp(24px, 3.5vw, 44px) clamp(24px, 4vw, 56px) clamp(24px, 3.5vw, 44px) 10px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; z-index: 2; position: relative;">
                
                <!-- Título Principal: Pedir con Fastorder es más -->
                <div style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(36px, 4.4vw, 60px); font-weight: 900; color: #03081F; line-height: 1.08; letter-spacing: -0.03em; margin-bottom: 20px; display: flex; align-items: center; flex-wrap: wrap;">
                    <span>Pedir</span><span style="display: inline-flex; align-items: center; justify-content: center; background: #03081F; color: #ffffff; border-radius: 6px; padding: 2px 7px; margin: 0 6px; font-size: 0.44em; font-weight: 900; line-height: 1.1; vertical-align: middle;"><span style="letter-spacing: -0.02em; font-family: 'Plus Jakarta Sans', sans-serif;">es</span></span><span>mucho más</span>
                </div>

                <!-- Cápsula / Píldora en color #d4d4d4 -->
                <div style="background: #d4d4d4; border-radius: 999px; padding: 12px 36px 14px 32px; margin-bottom: 24px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); display: inline-flex; align-items: center; white-space: nowrap; max-width: 100%;">
                    <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(22px, 2.6vw, 34px); font-weight: 800; color: #03081F; text-decoration: underline; text-underline-offset: 6px; margin-right: 12px;">
                        Personalizado
                    </span>
                    <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(22px, 2.6vw, 34px); font-weight: 800; color: #03081F;">
                        &amp; al Instante
                    </span>
                </div>

                <!-- Subtítulo descriptivo informando llegada a iOS y Android -->
                <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 22px; font-weight: 700; color: #0f172a; line-height: 1.4; margin: 0 0 8px 0;">
                    Muy pronto disponible para <span style="color: #03081F; font-weight: 800;">iOS</span> y <span style="color: #03081F; font-weight: 800;">Android</span>.
                </p>
                <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 500; color: #64748b; line-height: 1.5; margin: 0 0 28px 0;">
                    Estamos ultimando los detalles para que puedas pedir tus platos favoritos en segundos desde cualquier smartphone.
                </p>

                <!-- Botones oficiales de tiendas App Store y Google Play en color #d4d4d4 -->
                <div style="display: flex; gap: 20px; flex-wrap: wrap; align-items: center;">
                    
                    <!-- Botón App Store con fondo #d4d4d4 -->
                    <div style="position: relative;">
                        <a href="javascript:void(0);" style="display: inline-flex; align-items: center; gap: 15px; background: #d4d4d4; color: #03081F; padding: 16px 30px; border-radius: 18px; text-decoration: none; transition: transform 0.2s ease, box-shadow 0.2s ease; box-shadow: 0 8px 22px rgba(0,0,0,0.08); cursor: default;">
                            <svg xml:space="preserve" viewBox="0 0 800 800" style="width: 40px; height: 40px; flex-shrink: 0;"><linearGradient id="appstore__a_nosotros_page" x1="400.05" x2="400.05" y1="798.772" y2="-1.228" gradientTransform="matrix(1 0 0 -1 0 798.772)" gradientUnits="userSpaceOnUse"><stop offset="0" style="stop-color:#18bffb"/><stop offset="1" style="stop-color:#2072f3"/></linearGradient><path fill="url(#appstore__a_nosotros_page)" d="M638.4 0H161.6C72.3 0 0 72.3 0 161.6v476.9C0 727.7 72.3 800 161.6 800h476.9c89.2 0 161.6-72.3 161.6-161.6V161.6C800 72.3 727.7 0 638.4 0z"/><path fill="#FFF" d="m396.6 183.8 16.2-28c10-17.5 32.3-23.4 49.8-13.4s23.4 32.3 13.4 49.8L319.9 462.4h112.9c36.6 0 57.1 43 41.2 72.8H143c-20.2 0-36.4-16.2-36.4-36.4s16.2-36.4 36.4-36.4h92.8l118.8-205.9-37.1-64.4c-10-17.5-4.1-39.6 13.4-49.8 17.5-10 39.6-4.1 49.8 13.4l15.9 28.1zM256.2 572.7l-35 60.7c-10 17.5-32.3 23.4-49.8 13.4S148 614.5 158 597l26-45c29.4-9.1 53.3-2.1 72.2 20.7zm301.4-110.1h94.7c20.2 0 36.4 16.2 36.4 36.4s-16.2 36.4-36.4 36.4h-52.6l35.5 61.6c10 17.5 4.1 39.6-13.4 49.8-17.5 10-39.6 4.1-49.8-13.4-59.8-103.7-104.7-181.3-134.5-233-30.5-52.6-8.7-105.4 12.8-123.3 23.9 41 59.6 102.9 107.3 185.5z"/></svg>
                            <div style="text-align: left; line-height: 1.15;">
                                <div style="font-size: 11.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.6px; color: #475569;">Pronto en el</div>
                                <div style="font-size: 21px; font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; color: #03081F;">App Store</div>
                            </div>
                        </a>
                    </div>

                    <!-- Botón Google Play con fondo #d4d4d4 -->
                    <div style="position: relative;">
                        <a href="javascript:void(0);" style="display: inline-flex; align-items: center; gap: 15px; background: #d4d4d4; color: #03081F; padding: 16px 30px; border-radius: 18px; text-decoration: none; transition: transform 0.2s ease, box-shadow 0.2s ease; box-shadow: 0 8px 22px rgba(0,0,0,0.08); cursor: default;">
                            <svg fill-rule="evenodd" clip-rule="evenodd" image-rendering="optimizeQuality" shape-rendering="geometricPrecision" text-rendering="geometricPrecision" viewBox="0 0 466 511.98" style="width: 36px; height: 36px; flex-shrink: 0;"><g fill-rule="nonzero"><path fill="#EA4335" d="M199.9 237.8 1.4 470.17c7.22 24.57 30.16 41.81 55.8 41.81 11.16 0 20.93-2.79 29.3-8.37l244.16-139.46L199.9 237.8z"/><path fill="#FBBC04" d="m433.91 205.1-104.65-60-111.61 110.22 113.01 108.83 104.64-58.6c18.14-9.77 30.7-29.3 30.7-50.23-1.4-20.93-13.95-40.46-32.09-50.22z"/><path fill="#34A853" d="M199.42 273.45 329.27 145.1 87.9 8.37C79.53 2.79 68.36 0 57.2 0 30.7 0 6.98 18.14 1.4 41.86l198.02 231.59z"/><path fill="#4285F4" d="M1.39 41.86C0 46.04 0 51.63 0 57.2v397.64c0 5.57 0 9.76 1.4 15.34l216.27-214.86L1.39 41.86z"/></g></svg>
                            <div style="text-align: left; line-height: 1.15;">
                                <div style="font-size: 11.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.6px; color: #475569;">Pronto en</div>
                                <div style="font-size: 21px; font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; color: #03081F;">Google Play</div>
                            </div>
                        </a>
                    </div>

                </div>

            </div>

        </div>
    </section>

</div>

<script>
(function() {
    window.irAFlotaDriver = function() {
        if (typeof cambiarVista === 'function') {
            cambiarVista('driver');
        } else {
            window.location.hash = '#driver';
        }
        setTimeout(function() {
            var flotaSection = document.getElementById('seccionFlotaDriver') || document.querySelector('.fo-driver-join-content--moto') || document.querySelector('.fo-driver-join-cta-col');
            if (flotaSection) {
                flotaSection.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        }, 250);
    };
})();
</script>
