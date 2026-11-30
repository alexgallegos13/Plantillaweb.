<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     SECCIÓN DE CATEGORÍAS (ESTILO LLAMAFOOD - 8 TARJETAS 3D PREMIUM)
     ======================================================================= -->
<section class="fo-categories-section">
    <!-- Fondo decorativo con silueta curva orgánica en #f7f7f7 (Estilo Llamafood) -->
    <div class="fo-categories-bg-curve" aria-hidden="true">
        <svg viewBox="0 0 1440 900" preserveAspectRatio="none" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M 0,260 C 240,180 500,320 780,470 C 1040,600 1280,640 1440,600 L 1440,900 L 0,900 Z" fill="#f7f7f7" />
        </svg>
    </div>

    <div class="fo-categories-container">
        
        <!-- Título Principal -->
        <h2 class="fo-categories-heading">¡Encuentra más de lo que necesitas!</h2>

        <!-- Grid de 8 Categorías (4 columnas x 2 filas) -->
        <div class="fo-categories-grid">
            
            <!-- 1. Restaurantes (Naranja #FF5C28) - Imagen 2 (Hamburguesa 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-restaurantes" title="Restaurantes">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(2).png" alt="Restaurantes" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Restaurantes</span>
            </a>

            <!-- 2. Supermercados (Ámbar Dorado #F7AC26) - Imagen 1 (Canasta 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-supermercados" title="Supermercados">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(1).png" alt="Supermercados" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Supermercados</span>
            </a>

            <!-- 3. Licores (Turquesa #26C6B2) - Imagen 3 (Botella 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-licores" title="Licores">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(3).png" alt="Licores" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Licores</span>
            </a>

            <!-- 4. Regalos (Azul Celeste #79A4FA) - Imagen 4 (Caja de Regalo 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-regalos" title="Regalos">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(4).png" alt="Regalos" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Regalos</span>
            </a>

            <!-- 5. Farmacias (Verde Lima #9CD63A) - Imagen 5 (Pastillas 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-farmacias" title="Farmacias">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(5).png" alt="Farmacias" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Farmacias</span>
            </a>

            <!-- 6. Ferreterías (Azul Cobalto #3C85D7) - Imagen 6 (Herramientas 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-ferreterias" title="Ferreterías">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(6).png" alt="Ferreterías" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Ferreterías</span>
            </a>

            <!-- 7. Librerías (Rosa Coral #FF7088) - Imagen 7 (Libros 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-librerias" title="Librerías">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(7).png" alt="Librerías" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Librerías</span>
            </a>

            <!-- 8. Más categorías (Púrpura Lavanda #B485EC) - Imagen 8 (Más 3D) -->
            <a href="#carta" class="fo-cat-card fo-card-mas" title="Más categorías">
                <div class="fo-cat-media">
                    <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/runonweb-remover%20(8).png" alt="Más categorías" class="fo-cat-3d-img">
                </div>
                <span class="fo-cat-title">Más categorías</span>
            </a>

        </div>

        <!-- Botón Inferior: Descubre las tiendas -->
        <div class="fo-categories-btn-wrapper">
            <a href="#carta" class="fo-categories-cta-btn">
                Descubre las tiendas
            </a>
        </div>

    </div>
</section>
