/**
 * Fastorder Brand Interactions & Typewriter Effect
 */
(function initFastorderTypewriter() {
    function start() {
        const target = document.getElementById('foTypewriterTarget');
        if (!target) return;

        const phrases = [
            "Fastorder es la plataforma digital que te permite explorar menús, personalizar cada ingrediente y ordenar en segundos desde tu móvil o kiosko de autoservicio, sin hacer filas.",
            "Tu comida favorita sin esperas y al instante: escanea el QR en tu mesa o pide desde cualquier dispositivo.",
            "Personalización total: ajusta cada receta a tu gusto, agrega extras y elige salsas en tiempo real.",
            "Seguimiento en vivo segundo a segundo: observa el avance de tu orden desde cocina hasta tu mesa."
        ];

        let phraseIdx = 0;
        let charIdx = 0;
        let isDeleting = false;
        const typeSpeed = 28;      // ms por letra al escribir
        const deleteSpeed = 14;    // ms por letra al borrar
        const pauseEnd = 4200;     // Pausa de lectura frase completa (4.2s)
        const pauseStart = 450;    // Pausa antes de la siguiente frase

        function tick() {
            const current = phrases[phraseIdx];

            if (isDeleting) {
                charIdx--;
                target.textContent = current.substring(0, charIdx);
            } else {
                charIdx++;
                target.textContent = current.substring(0, charIdx);
            }

            let delay = isDeleting ? deleteSpeed : typeSpeed;

            if (!isDeleting && charIdx === current.length) {
                delay = pauseEnd;
                isDeleting = true;
            } else if (isDeleting && charIdx === 0) {
                isDeleting = false;
                phraseIdx = (phraseIdx + 1) % phrases.length;
                delay = pauseStart;
            }

            setTimeout(tick, delay);
        }

        tick();
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', start);
    } else {
        start();
    }
})();
