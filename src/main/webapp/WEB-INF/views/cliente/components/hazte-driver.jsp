<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <c:set var="ctx" value="${pageContext.request.contextPath}" />

        <!-- =======================================================================
     VISTA: HAZTE DRIVER (CLON EXACTO LLAMAFOOD #f48623)
     ======================================================================= -->
        <div class="fo-driver-page-wrapper">

    <!-- 1. HERO CON FONDO AZUL PURO #004bf2, DRIVER ANCLADO Y CURVA ONDULADA INTEGRADA -->
    <section class="fo-llama-hero-section">
        <div class="fo-llama-hero-container">
            <div class="fo-llama-hero-content container">
                <!-- Columna Izquierda: Título -->
                <div class="fo-llama-hero-heading">
                    <h1 class="fo-llama-hero-title">
                        Drivers con<br>compromiso y pasión
                    </h1>
                </div>

                <!-- Imagen Driver Transparente (Anclada a bottom: 0, detrás de la curva blanca z-index: 2) -->
                <img src="${ctx}/assets/images/Hazte%20driver/mujerdeli.png?v=20261129_mujerdeli_v1" alt="Driver Fastorder" class="fo-llama-hero-driver-img">
            </div>

            <!-- Curva blanca exacta inferior (Capa-vector-baja-4.png) con z-index: 3 (pasa por encima de la base del driver) -->
            <img src="${ctx}/assets/images/Hazte%20driver/Capa-vector-baja-4.png" alt="" class="fo-llama-hero-bottom-curve">
        </div>
    </section>

            <!-- 2. SECCIÓN: SACA PROVECHO A TU TIEMPO + 4 BENEFICIOS (GRANDE) -->
            <section class="fo-driver-benefits-section" style="padding-top: 70px; padding-bottom: 110px;">
                <div class="fo-driver-container" style="max-width: 1360px;">

                    <div class="fo-driver-benefits-header" style="max-width: 1050px; margin-bottom: 80px;">
                        <h2 class="fo-driver-benefits-title"
                            style="font-size: clamp(38px, 4.8vw, 56px); font-weight: 900; margin-bottom: 22px;">
                            Saca provecho a tu tiempo y reparte felicidad
                        </h2>
                        <p class="fo-driver-benefits-subtitle"
                            style="font-size: 21px; line-height: 1.6; color: #475569;">
                            Si eres responsable, atento con el público y tienes una moto, bicicleta o auto, postula y
                            disfruta de grandes beneficios.
                        </p>
                    </div>

                    <!-- 4 Badges de Beneficios con Imágenes Grandes Sobresalientes (Sin círculos) -->
                    <div class="fo-driver-benefits-grid">

                        <div class="fo-driver-benefit-card">
                            <div class="fo-driver-benefit-img-top">
                                <img src="${ctx}/assets/images/Hazte%20driver/reloj.png"
                                    alt="Flexibilidad en los horarios" class="fo-driver-benefit-3d-img">
                            </div>
                            <span class="fo-driver-benefit-text">Flexibilidad en los horarios</span>
                        </div>

                        <div class="fo-driver-benefit-card">
                            <div class="fo-driver-benefit-img-top">
                                <img src="${ctx}/assets/images/Hazte%20driver/mano%20con%20billete.png"
                                    alt="Mejores comisiones por servicio" class="fo-driver-benefit-3d-img">
                            </div>
                            <span class="fo-driver-benefit-text">Mejores comisiones por servicio</span>
                        </div>

                        <div class="fo-driver-benefit-card">
                            <div class="fo-driver-benefit-img-top">
                                <img src="${ctx}/assets/images/Hazte%20driver/coete.png"
                                    alt="Capacitaciones constantes para mejora personal"
                                    class="fo-driver-benefit-3d-img">
                            </div>
                            <span class="fo-driver-benefit-text">Capacitaciones constantes para mejora personal</span>
                        </div>

                        <div class="fo-driver-benefit-card">
                            <div class="fo-driver-benefit-img-top">
                                <img src="${ctx}/assets/images/Hazte%20driver/apunte.png"
                                    alt="Posibilidad de entrar a la planilla de la empresa"
                                    class="fo-driver-benefit-3d-img">
                            </div>
                            <span class="fo-driver-benefit-text">Posibilidad de entrar a la planilla de la
                                empresa</span>
                        </div>

                    </div>

                </div>
            </section>

            <!-- 3. SECCIÓN: FOTO EQUIPO CON CURVAS EXACTAS DE LLAMAFOOD -->
            <section class="fo-driver-team-section" data-img-slot="equipo-drivers-parque">
                <img src="${ctx}/assets/images/Hazte%20driver/overlay-top.png?v=20261129_llama"
                    alt="" class="fo-driver-team-overlay-top">

                <div class="fo-driver-team-image-wrap">
                    <img src="${ctx}/assets/images/Hazte%20driver/Gemini_Generated_Image_bxbmtsbxbmtsbxbm.jpeg?v=20261129_bxbm_exact"
                        alt="Equipo de Drivers Fastorder" class="fo-driver-team-img">
                </div>

                <img src="${ctx}/assets/images/Hazte%20driver/overlay-bottom.png?v=20261129_llama"
                    alt="" class="fo-driver-team-overlay-bottom">
            </section>

            <!-- 4. SECCIÓN COMBINADA: REQUISITOS (MOCHILA) + ÚNETE A LA FLOTA (MOTO) CON CURVA AZUL DEGRADADO -->
            <section class="fo-driver-join-up-section">
                <!-- Vector Curva Azul con Degradado -->
                <img src="${ctx}/assets/images/Hazte%20driver/vector-full-w.svg?v=20261129_bluegrad"
                    alt="" class="fo-driver-join-vector">

                <div class="fo-driver-container">
                    
                    <!-- Fila 1: Requisitos a la izquierda + Mochila Térmica a la derecha -->
                    <div class="fo-driver-join-content fo-driver-join-content--reqs">
                        <div class="fo-driver-reqs-col">
                            <h2 class="fo-driver-reqs-title">
                                Esto es todo lo que necesitas<br>para ser un driver de Fastorder
                            </h2>

                            <ul class="fo-driver-reqs-list">
                                <li class="fo-driver-req-item">
                                    <div class="fo-driver-req-icon">
                                        <i class="fa-solid fa-check"></i>
                                    </div>
                                    <span class="fo-driver-req-text">Documentos de tu vehículo</span>
                                </li>
                                <li class="fo-driver-req-item">
                                    <div class="fo-driver-req-icon">
                                        <i class="fa-solid fa-check"></i>
                                    </div>
                                    <span class="fo-driver-req-text">SOAT</span>
                                </li>
                                <li class="fo-driver-req-item">
                                    <div class="fo-driver-req-icon">
                                        <i class="fa-solid fa-check"></i>
                                    </div>
                                    <span class="fo-driver-req-text">Licencia de conducir</span>
                                </li>
                                <li class="fo-driver-req-item">
                                    <div class="fo-driver-req-icon">
                                        <i class="fa-solid fa-check"></i>
                                    </div>
                                    <span class="fo-driver-req-text">Antecedentes penales</span>
                                </li>
                                <li class="fo-driver-req-item">
                                    <div class="fo-driver-req-icon">
                                        <i class="fa-solid fa-check"></i>
                                    </div>
                                    <span class="fo-driver-req-text">Una gran actitud con los clientes</span>
                                </li>
                            </ul>
                        </div>

                        <!-- Mochila Térmica (Arriba sobre la curva) -->
                        <div class="fo-driver-backpack-wrap">
                            <img src="${ctx}/assets/images/Hazte%20driver/mochila.png?v=20261129_mochila3"
                                alt="Mochila Térmica Fastorder" class="fo-driver-backpack-img">
                        </div>
                    </div>

                    <!-- Fila 2: Conductor en Moto a la izquierda + Postulación a la derecha -->
                    <div class="fo-driver-join-content fo-driver-join-content--moto" id="seccionFlotaDriver">
                        <!-- Conductor en Moto (Abajo sobre la curva naranja) -->
                        <div class="fo-driver-moto-wrap">
                            <img src="${ctx}/assets/images/Hazte%20driver/moto.png?v=20261129_moto3"
                                alt="Driver en Moto Fastorder" class="fo-driver-moto-img">
                        </div>

                        <div class="fo-driver-join-cta-col">
                            <h2 class="fo-driver-join-cta-title">
                                ¿Quieres formar parte de<br>nuestra flota?
                            </h2>
                            <p class="fo-driver-join-cta-desc">
                                Postular es muy fácil. Simplemente descarga nuestra<br>App para drivers y sigue los pasos
                            </p>

                            <div class="fo-driver-join-cta-actions">
                                <button type="button" class="fo-driver-empezar-btn"
                                    onclick="abrirModalRegistroRepartidor();" title="Empezar postulación a la flota">
                                    <span>Empezar</span>
                                </button>
                            </div>
                        </div>
                    </div>

                </div>
            </section>

        </div>