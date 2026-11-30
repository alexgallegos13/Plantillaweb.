<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     SECCIÓN NUESTRA MISIÓN: ¡TU SATISFACCIÓN! (ESTILO LLAMAFOOD)
     ======================================================================= -->
<section class="fo-mision-section" id="mision-satisfaccion">

    <!-- Vector de fondo ondulado #f8f8f8 idéntico a Llamafood (Vector_4.png) -->
    <img src="${ctx}/assets/images/Vector_4.png" alt="" class="fo-mision-vector-bg" aria-hidden="true" />

    <!-- Pizza flotante lateral con efecto idéntico a la hamburguesa (pitza.png) -->
    <div class="fo-mision-pizza-wrapper" aria-hidden="true">
        <img src="${ctx}/assets/images/pitza.png" alt="Pizza flotante" class="fo-mision-pizza-img" />
    </div>

    <div class="fo-mision-container">
        
        <!-- Columna Izquierda: Driver (solo imagen) -->
        <div class="fo-mision-driver-col">
            <!-- Imagen del Muchacho / Repartidor -->
            <img src="${ctx}/assets/images/!Encuentra%20m%C3%A1s%20de%20lo%20que%20necesitas!/muchacho.png?v=20261121_muchacho" alt="Repartidor Fastorder" class="fo-mision-driver-img" />
        </div>

        <!-- Columna Derecha: Información y Botón Hazte Driver -->
        <div class="fo-mision-content-col">
            
            <h2 class="fo-mision-heading">
                Nuestra misión:<br>
                <span class="fo-mision-heading-sub">¡tu satisfacción!</span>
            </h2>

            <p class="fo-mision-desc">
                Los pedidos son entregados por jóvenes comprometidos. Distínguelos por su cercanía de servicio y los uniformes distintivos, completamente biosegurados.
            </p>

            <div class="fo-mision-action">
                <a href="javascript:void(0);" onclick="abrirModalInfoDriver();" class="fo-mision-cta-btn" title="Hazte driver">
                    Hazte driver
                </a>
            </div>

        </div>

    </div>

</section>
