<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     VISTA: COURIER CORPORATIVO (CLON EXACTO PDF - ESTILO FASTORDER AZUL)
     ======================================================================= -->
<div class="fo-corp-page-wrapper">

    <!-- 1. HERO SECTION -->
    <section class="fo-corp-hero">
        <div class="fo-corp-container">
            <div class="fo-corp-hero-grid">
                
                <!-- Columna Izquierda: Texto y CTA -->
                <div class="fo-corp-hero-content">
                    <h1 class="fo-corp-hero-title">
                        Servicio de entrega inteligente para restaurantes y negocios
                    </h1>
                    <p class="fo-corp-hero-subtitle">
                        Potencia tus restaurantes con entregas el mismo día. Nos adaptamos a tu demanda.
                    </p>
                    <div class="fo-corp-hero-actions">
                        <button type="button" class="fo-corp-btn-primary" onclick="scrollHaciaContactoCorp();">
                            <span>Habla con nuestro equipo</span>
                            <i class="fa-solid fa-arrow-right"></i>
                        </button>
                    </div>
                </div>

                <!-- Columna Derecha: Imagen Driver -->
                <div class="fo-corp-hero-image-wrap">
                    <img src="${ctx}/assets/images/Courier%20Corporativo/crespodelivery.png?v=20261121_crespo" alt="Fastorder Driver Courier" class="fo-corp-hero-img">
                </div>

            </div>
        </div>
    </section>

    <!-- 2. PILLS / BADGES STRIP (4 BENEFICIOS EN AZUL) -->
    <section class="fo-corp-strip-section">
        <div class="fo-corp-container">
            <div class="fo-corp-strip-grid">
                <div class="fo-corp-strip-card">
                    <div class="fo-corp-strip-icon"><i class="fa-solid fa-circle-check"></i></div>
                    <span class="fo-corp-strip-text">Entrega a tus clientes en 30 minutos o menos.</span>
                </div>
                <div class="fo-corp-strip-card">
                    <div class="fo-corp-strip-icon"><i class="fa-solid fa-circle-check"></i></div>
                    <span class="fo-corp-strip-text">Configura tipos de transporte.</span>
                </div>
                <div class="fo-corp-strip-card">
                    <div class="fo-corp-strip-icon"><i class="fa-solid fa-circle-check"></i></div>
                    <span class="fo-corp-strip-text">Facturación mensual.</span>
                </div>
                <div class="fo-corp-strip-card">
                    <div class="fo-corp-strip-icon"><i class="fa-solid fa-circle-check"></i></div>
                    <span class="fo-corp-strip-text">Integración con tu sistema vía API.</span>
                </div>
            </div>
        </div>
    </section>

    <!-- 3. SECCIÓN COBERTURA (MAPA + CIUDADES EN AZUL) -->
    <section class="fo-corp-coverage-section">
        <div class="fo-corp-container">
            <div class="fo-corp-coverage-card">
                
                <div class="fo-corp-coverage-header">
                    <h2 class="fo-corp-coverage-title">Cobertura</h2>
                    <p class="fo-corp-coverage-subtitle">Tenemos operación en las principales ciudades del país</p>
                </div>

                <div class="fo-corp-coverage-grid">
                    
                    <!-- Lado Izquierdo: Mapa de Perú con departamentos resaltados en Azul -->
                    <div class="fo-corp-map-wrap">
                        <div class="fo-corp-map-frame">
                            <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/mapa_peru_azul.png?v=20261121_blueMap" alt="Mapa Cobertura Fastorder Perú" class="fo-corp-map-img">
                        </div>
                        <p class="fo-corp-map-hint">
                            <i class="fa-solid fa-hand-pointer" style="margin-right: 6px; color: #0050FF;"></i>
                            Pasa el cursor sobre un departamento para ver si tenemos cobertura
                        </p>
                    </div>

                    <!-- Lado Derecho: Lista de 21 Ciudades en Grid -->
                    <div class="fo-corp-cities-grid">
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Arequipa</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Piura</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Trujillo</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Chiclayo</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Huancayo</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Huacho</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Huaral</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Chimbote</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Nuevo Chimbote</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Barranca</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Huánuco</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Chosica</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Chaclacayo</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Huaraz</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Ayacucho</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Iquitos</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Pucallpa</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Tarapoto</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Cusco</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Moquegua</span></div>
                        <div class="fo-corp-city-pill"><i class="fa-solid fa-location-dot"></i><span>Tacna</span></div>
                    </div>

                </div>

            </div>
        </div>
    </section>

    <!-- 4. CARACTERÍSTICAS Y VENTAJAS (BLOQUES ALTERNADOS DEL PDF) -->
    <section class="fo-corp-features-showcase">
        <div class="fo-corp-container">
            
            <!-- Bloque 1: Servicio de calidad garantizada -->
            <div class="fo-corp-feature-row">
                <div class="fo-corp-feature-text">
                    <h3 class="fo-corp-feature-title">Servicio de calidad garantizada</h3>
                    <p class="fo-corp-feature-desc">
                        Drivers responsables y profesionales, recorrido monitoreado, organización y puntualidad.
                    </p>
                </div>
                <div class="fo-corp-feature-visual">
                    <img src="${ctx}/assets/images/Courier%20Corporativo/feature_1_transparent.png?v=20261123_t1" alt="Servicio de calidad garantizada" class="fo-corp-feature-img">
                </div>
            </div>

            <!-- Bloque 2: Seguimiento del envío (Invertido) -->
            <div class="fo-corp-feature-row reverse">
                <div class="fo-corp-feature-text">
                    <h3 class="fo-corp-feature-title">Seguimiento del envío</h3>
                    <p class="fo-corp-feature-desc">
                        Sigue el recorrido de tu producto por todo el camino hasta su destino final ¡y en tiempo real!
                    </p>
                </div>
                <div class="fo-corp-feature-visual">
                    <img src="${ctx}/assets/images/Courier%20Corporativo/feature_2_transparent.png?v=20261123_t2" alt="Seguimiento del envío" class="fo-corp-feature-img">
                </div>
            </div>

            <!-- Bloque 3: Flota amplia y especializada -->
            <div class="fo-corp-feature-row">
                <div class="fo-corp-feature-text">
                    <h3 class="fo-corp-feature-title">Flota amplia y especializada</h3>
                    <p class="fo-corp-feature-desc">
                        Contamos con más de 1000 drivers profesionales y especializados para hacer de cada entrega una experiencia segura y satisfactoria. Además de seguir un estricto protocolo de bioseguridad.
                    </p>
                </div>
                <div class="fo-corp-feature-visual">
                    <img src="${ctx}/assets/images/Courier%20Corporativo/feature_3_transparent.png?v=20261123_t3" alt="Flota amplia y especializada" class="fo-corp-feature-img">
                </div>
            </div>

            <!-- Bloque 4: Seguro del producto cubierto (Invertido) -->
            <div class="fo-corp-feature-row reverse">
                <div class="fo-corp-feature-text">
                    <h3 class="fo-corp-feature-title">Seguro del producto cubierto</h3>
                    <p class="fo-corp-feature-desc">
                        Tu producto viaja seguro con Fastorder, pero si algo llegar a ocurrir, la solución también va por nuestra cuenta.
                    </p>
                </div>
                <div class="fo-corp-feature-visual">
                    <img src="${ctx}/assets/images/Courier%20Corporativo/feature_4_transparent.png?v=20261123_t4" alt="Seguro del producto cubierto" class="fo-corp-feature-img">
                </div>
            </div>

        </div>
    </section>

    <!-- 5. TARJETA CTA FINAL: ¿LISTO PARA IMPULSAR TU NEGOCIO? -->
    <section class="fo-corp-cta-section" id="contacto-corp">
        <div class="fo-corp-container">
            <div class="fo-corp-cta-card">
                
                <h2 class="fo-corp-cta-title">¿Listo para impulsar tu negocio?</h2>
                <p class="fo-corp-cta-desc">
                    Únete a cientos de empresas que confían en Fastorder para sus entregas. Obtén un delivery ágil, profesional y completamente integrado con tu operación.
                </p>

                <!-- Tarjeta de Contacto / Correo Electrónico -->
                <div class="fo-corp-email-box" onclick="window.location.href='mailto:hola@fastorder.pe';" title="Enviar correo">
                    <div class="fo-corp-email-icon">
                        <i class="fa-regular fa-envelope"></i>
                    </div>
                    <div class="fo-corp-email-content">
                        <span class="fo-corp-email-label">CORREO ELECTRÓNICO</span>
                        <span class="fo-corp-email-val">hola@fastorder.pe</span>
                    </div>
                </div>

                <!-- 3 Checkpoints de Confianza -->
                <div class="fo-corp-guarantees-grid">
                    <div class="fo-corp-guarantee-item">
                        <i class="fa-solid fa-check"></i>
                        <span>Respuesta en menos de 24 horas</span>
                    </div>
                    <div class="fo-corp-guarantee-item">
                        <i class="fa-solid fa-check"></i>
                        <span>Asesoría personalizada gratuita</span>
                    </div>
                    <div class="fo-corp-guarantee-item">
                        <i class="fa-solid fa-check"></i>
                        <span>Sin compromisos ni costos ocultos</span>
                    </div>
                </div>

            </div>
        </div>
    </section>

</div>

<script>
function scrollHaciaContactoCorp() {
    var el = document.getElementById('contacto-corp');
    if (el) {
        el.scrollIntoView({ behavior: 'smooth' });
    }
}
</script>
