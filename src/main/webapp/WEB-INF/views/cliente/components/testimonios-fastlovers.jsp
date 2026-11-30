<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- =======================================================================
     SECCIÓN TESTIMONIOS (FASTLOVERS EN TODO EL PERÚ - CLON EXACTO LLAMAFOOD)
     ======================================================================= -->
<section class="fo-testi-section" id="testimonios-fastlovers">
    <div class="fo-testi-container">
        
        <!-- Título Centrado -->
        <div class="fo-testi-header">
            <h2 class="fo-testi-heading">¡Cada vez más Fastlovers en todo el Perú!</h2>
        </div>

        <!-- Contenedor del Carrusel de Testimonios -->
        <div class="fo-testi-carousel-wrapper">
            
            <!-- Flecha Izquierda -->
            <button class="fo-testi-nav-btn prev" type="button" aria-label="Testimonio anterior" onclick="scrollTestimonios(-1);">
                <i class="fa-solid fa-arrow-left"></i>
            </button>

            <!-- Track de Testimonios Desplazable -->
            <div class="fo-testi-track" id="foTestiTrack">
                
                <!-- Testimonio 1 -->
                <div class="fo-testi-card">
                    <!-- Avatar con Foto Real -->
                    <div class="fo-testi-avatar-box">
                        <img src="https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&w=300&q=80" alt="Kevin Jair Carrillo Palomino" class="fo-testi-avatar-img">
                    </div>
                    <!-- Icono de comillas azul en el borde izquierdo -->
                    <div class="fo-testi-quote-mark" style="color: #0050FF !important;" aria-hidden="true">
                        <i class="fa-solid fa-quote-left"></i>
                    </div>
                    <!-- Párrafo -->
                    <p class="fo-testi-feedback">
                        5 estrellas por el servicio que brindan... Y por los aliados estratégicos que tienen en los restaurantes...! Aunque sería bueno que también esté KFC o Pizza Hut.
                    </p>
                    <!-- Autor y Calificación -->
                    <div class="fo-testi-author-info">
                        <h4 class="fo-testi-name">Kevin Jair Carrillo Palomino</h4>
                        <div class="fo-testi-stars">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                        </div>
                    </div>
                </div>

                <!-- Testimonio 2 -->
                <div class="fo-testi-card">
                    <!-- Avatar con Foto Real -->
                    <div class="fo-testi-avatar-box">
                        <img src="https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=300&q=80" alt="Brian Arnold Solis Rivera" class="fo-testi-avatar-img">
                    </div>
                    <!-- Icono de comillas azul -->
                    <div class="fo-testi-quote-mark" style="color: #0050FF !important;" aria-hidden="true">
                        <i class="fa-solid fa-quote-left"></i>
                    </div>
                    <!-- Párrafo -->
                    <p class="fo-testi-feedback">
                        Muy buena app para delivery, hay de todo y también la opción de pedir lo que sea... prácticamente un aliado que lo compra por tí. 😋🥳
                    </p>
                    <!-- Autor y Calificación -->
                    <div class="fo-testi-author-info">
                        <h4 class="fo-testi-name">Brian Arnold Solis Rivera</h4>
                        <div class="fo-testi-stars">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                        </div>
                    </div>
                </div>

                <!-- Testimonio 3 -->
                <div class="fo-testi-card">
                    <!-- Avatar con Foto Real -->
                    <div class="fo-testi-avatar-box">
                        <img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=300&q=80" alt="Pamela Mairely Nolasco Blas" class="fo-testi-avatar-img">
                    </div>
                    <!-- Icono de comillas azul -->
                    <div class="fo-testi-quote-mark" style="color: #0050FF !important;" aria-hidden="true">
                        <i class="fa-solid fa-quote-left"></i>
                    </div>
                    <!-- Párrafo -->
                    <p class="fo-testi-feedback">
                        Llega súper rápido cualquier pedido.
                    </p>
                    <!-- Autor y Calificación -->
                    <div class="fo-testi-author-info">
                        <h4 class="fo-testi-name">Pamela Mairely Nolasco Blas</h4>
                        <div class="fo-testi-stars">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                        </div>
                    </div>
                </div>

                <!-- Testimonio 4 -->
                <div class="fo-testi-card">
                    <!-- Avatar con Foto Real -->
                    <div class="fo-testi-avatar-box">
                        <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80" alt="Carlos Eduardo Mendoza Ruiz" class="fo-testi-avatar-img">
                    </div>
                    <!-- Icono de comillas azul -->
                    <div class="fo-testi-quote-mark" style="color: #0050FF !important;" aria-hidden="true">
                        <i class="fa-solid fa-quote-left"></i>
                    </div>
                    <!-- Párrafo -->
                    <p class="fo-testi-feedback">
                        Excelente variedad de restaurantes y el seguimiento en tiempo real funciona perfecto. ¡100% recomendado!
                    </p>
                    <!-- Autor y Calificación -->
                    <div class="fo-testi-author-info">
                        <h4 class="fo-testi-name">Carlos Eduardo Mendoza Ruiz</h4>
                        <div class="fo-testi-stars">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Flecha Derecha -->
            <button class="fo-testi-nav-btn next" type="button" aria-label="Testimonio siguiente" onclick="scrollTestimonios(1);">
                <i class="fa-solid fa-arrow-right"></i>
            </button>

        </div>

        <!-- Paginación de Puntos -->
        <div class="fo-testi-dots" id="foTestiDots" aria-hidden="true">
            <span class="fo-dot active" onclick="irATestimonio(0);" title="Página 1"></span>
            <span class="fo-dot" onclick="irATestimonio(1);" title="Página 2"></span>
            <span class="fo-dot" onclick="irATestimonio(2);" title="Página 3"></span>
            <span class="fo-dot" onclick="irATestimonio(3);" title="Página 4"></span>
        </div>

    </div>
</section>

<script>
function scrollTestimonios(direction) {
    var track = document.getElementById('foTestiTrack');
    if (!track) return;
    var cardWidth = track.querySelector('.fo-testi-card') ? track.querySelector('.fo-testi-card').offsetWidth + 32 : 380;
    track.scrollBy({ left: direction * cardWidth, behavior: 'smooth' });
}

function irATestimonio(index) {
    var track = document.getElementById('foTestiTrack');
    if (!track) return;
    var cards = track.querySelectorAll('.fo-testi-card');
    if (cards[index]) {
        cards[index].scrollIntoView({ behavior: 'smooth', block: 'nearest', inline: 'start' });
    }
}

(function() {
    var track = document.getElementById('foTestiTrack');
    if (!track) return;
    var dots = document.querySelectorAll('#foTestiDots .fo-dot');
    track.addEventListener('scroll', function() {
        var card = track.querySelector('.fo-testi-card');
        var cardWidth = card ? card.offsetWidth + 32 : 380;
        var activeIndex = Math.min(dots.length - 1, Math.max(0, Math.round(track.scrollLeft / cardWidth)));
        dots.forEach(function(dot, idx) {
            if (idx === activeIndex) {
                dot.classList.add('active');
            } else {
                dot.classList.remove('active');
            }
        });
    }, { passive: true });
})();
</script>
