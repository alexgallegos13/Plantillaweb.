<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f2f8ff">
    <title>Sazón de María | Carta de hoy</title>
    <link rel="stylesheet" href="${ctx}/assets/libs/fontawesome/css/all.min.css">
    <link rel="stylesheet" href="${ctx}/assets/css/cliente.css">
</head>
<body>

<main class="cliente">
    <nav class="cliente-nav" aria-label="Navegación principal">
        <a class="marca" href="#inicio" aria-label="Sazón de María, inicio">
            <span class="marca-icono"><i class="fa-solid fa-bowl-food" aria-hidden="true"></i></span>
            <span><strong>Sazón de María</strong><small>Hecho con cariño</small></span>
        </a>
        <div class="nav-enlaces">
            <a href="#menu">La carta</a>
            <a href="#nosotros">Nuestra cocina</a>
        </div>
        <div class="nav-acciones">
            <a class="btn-sesion" href="${ctx}/login"><i class="fa-regular fa-user" aria-hidden="true"></i> Mi cuenta</a>
            <a class="btn-carrito" href="#carrito" aria-label="Ir al carrito">
                <i class="fa-solid fa-bag-shopping" aria-hidden="true"></i>
                <span>Mi pedido</span><b id="contadorNav">0</b>
            </a>
        </div>
    </nav>

    <section class="hero" id="inicio">
        <div class="hero-contenido">
            <span class="etiqueta"><i class="fa-solid fa-sun" aria-hidden="true"></i> SABOR CASERO, TODOS LOS DÍAS</span>
            <h1>Hoy se come<br><em>rico y en familia.</em></h1>
            <p>Platos recién preparados con ese sabor de casa que siempre provoca. Elige tu favorito y nosotros nos encargamos del resto.</p>
            <div class="hero-acciones">
                <a class="btn-principal" href="#menu">Ver la carta <i class="fa-solid fa-arrow-down" aria-hidden="true"></i></a>
                <a class="btn-google" href="${ctx}/login"><span class="google-g" aria-hidden="true">G</span> Entrar a mi cuenta</a>
            </div>
            <div class="hero-confianza">
                <span><i class="fa-solid fa-circle-check" aria-hidden="true"></i> Preparado al momento</span>
                <span><i class="fa-solid fa-heart" aria-hidden="true"></i> Receta de casa</span>
            </div>
        </div>
        <div class="hero-visual" aria-label="Plato casero de pollo broaster con papas y ensalada">
            <div class="hero-sello"><strong>100%</strong><span>sabor<br>casero</span></div>
            <div class="plato-foto">
                <div class="plato-centro">
                    <span class="plato-emoji" aria-hidden="true">🍗</span>
                    <span class="plato-acompanamiento" aria-hidden="true">🥔 🥗</span>
                </div>
            </div>
            <div class="hero-tarjeta"><span class="hero-estrellas">★★★★★</span><strong>Como hecho en casa</strong><small>Con cariño, de María para ti</small></div>
        </div>
    </section>

    <section class="beneficios" id="nosotros" aria-label="Lo mejor de nuestra cocina">
        <article><span class="beneficio-icono"><i class="fa-solid fa-kitchen-set" aria-hidden="true"></i></span><div><strong>Recién preparado</strong><small>Cocinamos cada pedido con dedicación.</small></div></article>
        <article><span class="beneficio-icono"><i class="fa-solid fa-leaf" aria-hidden="true"></i></span><div><strong>Ingredientes frescos</strong><small>El sabor empieza con buenos ingredientes.</small></div></article>
        <article><span class="beneficio-icono"><i class="fa-solid fa-motorcycle" aria-hidden="true"></i></span><div><strong>Hecho para ti</strong><small>Coordina tu pedido y hora de entrega.</small></div></article>
    </section>

    <section class="menu-seccion" id="menu">
        <div class="menu-encabezado">
            <div><span class="etiqueta">LA CARTA DE HOY</span><h2>¿Qué se te antoja?</h2><p>Elige algo rico. La disponibilidad puede cambiar durante el día.</p></div>
            <span class="disponibilidad"><i class="fa-solid fa-circle" aria-hidden="true"></i> Cocina abierta hoy</span>
        </div>

        <div class="contenido-pedidos">
            <div class="platos-grid">
                <article class="plato-card">
                    <div class="plato-imagen broaster" aria-hidden="true"><span>🍗</span><small>FAVORITO DE CASA</small></div>
                    <div class="plato-info"><div class="plato-titulo"><h3>Pollo broaster</h3><strong>S/ 18</strong></div><p>Pollo crocante, papitas doradas y ensalada fresca.</p><div class="plato-pie"><span class="stock"><i class="fa-solid fa-circle" aria-hidden="true"></i> 12 porciones</span><button class="agregar" type="button" data-nombre="Pollo broaster" data-precio="18"><i class="fa-solid fa-plus" aria-hidden="true"></i> Agregar</button></div></div>
                </article>
                <article class="plato-card">
                    <div class="plato-imagen chaufa" aria-hidden="true"><span>🍚</span><small>RECIÉN HECHO</small></div>
                    <div class="plato-info"><div class="plato-titulo"><h3>Chaufa con broaster</h3><strong>S/ 20</strong></div><p>Arroz chaufa de la casa con pollo bien crocante.</p><div class="plato-pie"><span class="stock"><i class="fa-solid fa-circle" aria-hidden="true"></i> 8 porciones</span><button class="agregar" type="button" data-nombre="Chaufa con broaster" data-precio="20"><i class="fa-solid fa-plus" aria-hidden="true"></i> Agregar</button></div></div>
                </article>
                <article class="plato-card">
                    <div class="plato-imagen pure" aria-hidden="true"><span>🥔</span><small>SUAVE Y CASERO</small></div>
                    <div class="plato-info"><div class="plato-titulo"><h3>Puré de papa</h3><strong>S/ 8</strong></div><p>Porción generosa, cremosa y preparada en casa.</p><div class="plato-pie"><span class="stock"><i class="fa-solid fa-circle" aria-hidden="true"></i> 10 porciones</span><button class="agregar" type="button" data-nombre="Puré de papa" data-precio="8"><i class="fa-solid fa-plus" aria-hidden="true"></i> Agregar</button></div></div>
                </article>
                <article class="plato-card">
                    <div class="plato-imagen aji" aria-hidden="true"><span>🍲</span><small>RECETA DE MARÍA</small></div>
                    <div class="plato-info"><div class="plato-titulo"><h3>Ají de gallina</h3><strong>S/ 16</strong></div><p>Clásico peruano, con su arroz y un toque de cariño.</p><div class="plato-pie"><span class="stock"><i class="fa-solid fa-circle" aria-hidden="true"></i> 6 porciones</span><button class="agregar" type="button" data-nombre="Ají de gallina" data-precio="16"><i class="fa-solid fa-plus" aria-hidden="true"></i> Agregar</button></div></div>
                </article>
            </div>

            <aside class="carrito" id="carrito" aria-labelledby="carritoTitulo">
                <div class="carrito-titulo"><span class="carrito-icono"><i class="fa-solid fa-bag-shopping" aria-hidden="true"></i></span><div><h2 id="carritoTitulo">Tu pedido</h2><small>Lo rico está a un paso</small></div></div>
                <div class="carrito-items" id="itemsCarrito"><div class="carrito-vacio"><span aria-hidden="true">🛍️</span><strong>Tu carrito está esperando</strong><small>Agrega un plato de la carta para empezar.</small></div></div>
                <div class="carrito-resumen"><div><span>Subtotal</span><strong id="subtotal">S/ 0.00</strong></div><div class="total"><span>Total</span><strong id="totalCarrito">S/ 0.00</strong></div></div>
                <label for="horaEntrega">¿Para qué hora lo necesitas?</label>
                <input id="horaEntrega" type="text" placeholder="Ej. en 1 hora y media">
                <button type="button" class="btn-yape" id="pagarYape"><i class="fa-solid fa-mobile-screen-button" aria-hidden="true"></i> Continuar con Yape</button>
                <p class="nota-pago"><i class="fa-solid fa-lock" aria-hidden="true"></i> Confirmaremos tu pedido antes de prepararlo.</p>
            </aside>
        </div>
    </section>

    <footer class="cliente-footer"><a class="marca" href="#inicio"><span class="marca-icono"><i class="fa-solid fa-bowl-food" aria-hidden="true"></i></span><span><strong>Sazón de María</strong><small>Hecho con cariño</small></span></a><span>Comida casera que reúne. <i class="fa-solid fa-heart" aria-hidden="true"></i></span></footer>
</main>

<script>
    (function () {
        var carrito = new Map();
        var lista = document.getElementById("itemsCarrito");
        var total = document.getElementById("totalCarrito");
        var subtotal = document.getElementById("subtotal");
        var contador = document.getElementById("contadorNav");

        function dibujarCarrito() {
            lista.replaceChildren();
            var unidades = 0;
            var importe = 0;
            carrito.forEach(function (item, nombre) {
                unidades += item.cantidad;
                importe += item.cantidad * item.precio;
                var fila = document.createElement("div");
                fila.className = "carrito-fila";
                var datos = document.createElement("div");
                var titulo = document.createElement("strong");
                titulo.textContent = nombre;
                var precio = document.createElement("small");
                precio.textContent = "S/ " + item.precio.toFixed(2);
                datos.append(titulo, precio);
                var controles = document.createElement("div");
                controles.className = "cantidad";
                var menos = document.createElement("button");
                menos.type = "button";
                menos.textContent = "−";
                menos.setAttribute("aria-label", "Quitar una porción de " + nombre);
                menos.addEventListener("click", function () {
                    item.cantidad -= 1;
                    if (item.cantidad === 0) carrito.delete(nombre);
                    dibujarCarrito();
                });
                var cantidad = document.createElement("span");
                cantidad.textContent = String(item.cantidad);
                var mas = document.createElement("button");
                mas.type = "button";
                mas.textContent = "+";
                mas.setAttribute("aria-label", "Agregar una porción de " + nombre);
                mas.addEventListener("click", function () {
                    item.cantidad += 1;
                    dibujarCarrito();
                });
                controles.append(menos, cantidad, mas);
                fila.append(datos, controles);
                lista.append(fila);
            });

            if (unidades === 0) {
                var vacio = document.createElement("div");
                vacio.className = "carrito-vacio";
                vacio.innerHTML = "<span aria-hidden=\"true\">🛍️</span><strong>Tu carrito está esperando</strong><small>Agrega un plato de la carta para empezar.</small>";
                lista.append(vacio);
            }
            contador.textContent = String(unidades);
            subtotal.textContent = "S/ " + importe.toFixed(2);
            total.textContent = "S/ " + importe.toFixed(2);
        }

        document.querySelectorAll(".agregar").forEach(function (boton) {
            boton.addEventListener("click", function () {
                var nombre = boton.dataset.nombre;
                var item = carrito.get(nombre) || { precio: Number(boton.dataset.precio), cantidad: 0 };
                item.cantidad += 1;
                carrito.set(nombre, item);
                dibujarCarrito();
            });
        });
        document.getElementById("pagarYape").addEventListener("click", function () {
            if (carrito.size === 0) {
                window.alert("Agrega al menos un plato a tu pedido.");
                return;
            }
            window.alert("El pedido y el pago con Yape todavía no están conectados. No se ha enviado ni cobrado tu pedido.");
        });
    })();
</script>
</body>
</html>
