<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="pedidos" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<section class="pedidos-modulo" aria-labelledby="pedidos-titulo">
    <header class="pedidos-encabezado">
        <div>
            <h1 id="pedidos-titulo">Comandas de cocina</h1>
            <p>Mamita María · anota qué pidieron, cuántos platos y para qué hora</p>
        </div>
        <button class="pedidos-boton-nuevo" type="button" data-bs-toggle="modal" data-bs-target="#modalPedido">
            <i class="fa-solid fa-plus" aria-hidden="true"></i>
            Nuevo pedido manual
        </button>
    </header>

    <nav class="pedidos-filtros" aria-label="Filtrar pedidos">
        <button class="pedidos-filtro activo" type="button" data-filtro="todos" aria-pressed="true">
            Todos <span data-conteo="todos">10</span>
        </button>
        <button class="pedidos-filtro" type="button" data-filtro="espera" aria-pressed="false">
            En espera <span data-conteo="espera">3</span>
        </button>
        <button class="pedidos-filtro" type="button" data-filtro="preparando" aria-pressed="false">
            En cocina <span data-conteo="preparando">4</span>
        </button>
        <button class="pedidos-filtro" type="button" data-filtro="listo" aria-pressed="false">
            Listos <span data-conteo="listo">3</span>
        </button>
    </nav>

    <div class="pedidos-lista" id="pedidosLista" aria-live="polite">
        <article class="pedido-fila" data-estado="preparando">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#042</span> Don Lucho</p>
                <small>Muebles Libertad N° 120</small>
            </div>
            <div class="pedido-producto">
                <p>1x Chaufa con Broaster</p>
                <small class="pedido-nota">"sin ensalada, bastante ají"</small>
            </div>
            <div class="pedido-hora">
                <span>Hora: 12:45 PM</span>
                <small class="pedido-tiempo pedido-tiempo-alerta">Faltan 8 min</small>
            </div>
            <span class="pedido-estado">Preparando</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="listo">Marcar listo</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #042">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="espera">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#043</span> Casera Rosa</p>
                <small>Puesto 14</small>
            </div>
            <div class="pedido-producto"><p>2x Tallarín con Broaster</p></div>
            <div class="pedido-hora">
                <span>Hora: 1:00 PM</span>
                <small class="pedido-tiempo">Faltan 23 min</small>
            </div>
            <span class="pedido-estado">En espera</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="cocina">A cocina</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #043">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="espera">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#049</span> Casero · pedido por anotar</p>
                <small>Pedido para recoger</small>
            </div>
            <div class="pedido-producto">
                <p>3x Pollo broaster + 2x Puré de papa</p>
                <small class="pedido-nota">5 platos · pedido variado</small>
            </div>
            <div class="pedido-hora">
                <span>Hora: en 1 h 30 min</span>
                <small class="pedido-tiempo">Programado</small>
            </div>
            <span class="pedido-estado">En espera</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="cocina">A cocina</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #049">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="listo">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#041</span> Taller El Mueble</p>
                <small>Zona de muebles</small>
            </div>
            <div class="pedido-producto"><p>1x Pescado Frito</p></div>
            <div class="pedido-hora">
                <span>Hora: 12:30 PM</span>
                <small class="pedido-tiempo pedido-tiempo-atrasado">Atrasado 7 min</small>
            </div>
            <span class="pedido-estado">Listo</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="entregar">Entregar</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #041">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="espera">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#044</span> Juan Carlos</p>
                <small>Av. Libertad 215</small>
            </div>
            <div class="pedido-producto"><p>1x Pollo Broaster Solo</p></div>
            <div class="pedido-hora">
                <span>Hora: 1:15 PM</span>
                <small class="pedido-tiempo">Faltan 38 min</small>
            </div>
            <span class="pedido-estado">En espera</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="cocina">A cocina</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #044">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="preparando">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#045</span> María del Pilar</p>
                <small>Galería Ica, local 8</small>
            </div>
            <div class="pedido-producto"><p>1x Chaufa Especial</p></div>
            <div class="pedido-hora">
                <span>Hora: 1:20 PM</span>
                <small class="pedido-tiempo">Faltan 43 min</small>
            </div>
            <span class="pedido-estado">Preparando</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="listo">Marcar listo</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #045">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="preparando">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#046</span> Bodega San José</p>
                <small>Jr. Ica 340</small>
            </div>
            <div class="pedido-producto">
                <p>2x Pollo Broaster</p>
                <small class="pedido-nota">"una porción sin papas"</small>
            </div>
            <div class="pedido-hora">
                <span>Hora: 1:25 PM</span>
                <small class="pedido-tiempo">Faltan 48 min</small>
            </div>
            <span class="pedido-estado">Preparando</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="listo">Marcar listo</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #046">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="espera">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#047</span> César Ramos</p>
                <small>Puesto 22</small>
            </div>
            <div class="pedido-producto"><p>1x Tallarín Saltado</p></div>
            <div class="pedido-hora">
                <span>Hora: 1:30 PM</span>
                <small class="pedido-tiempo">Faltan 53 min</small>
            </div>
            <span class="pedido-estado">En espera</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="cocina">A cocina</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #047">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="listo">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#039</span> Mueblería Central</p>
                <small>Libertad N° 88</small>
            </div>
            <div class="pedido-producto"><p>3x Chaufa con Broaster</p></div>
            <div class="pedido-hora">
                <span>Hora: 12:40 PM</span>
                <small class="pedido-tiempo pedido-tiempo-atrasado">Faltan 3 min</small>
            </div>
            <span class="pedido-estado">Listo</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="entregar">Entregar</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #039">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="listo">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#040</span> Ferretería López</p>
                <small>Zona de muebles</small>
            </div>
            <div class="pedido-producto"><p>1x Pescado Frito + 1x Chaufa</p></div>
            <div class="pedido-hora">
                <span>Hora: 12:50 PM</span>
                <small class="pedido-tiempo pedido-tiempo-alerta">Faltan 13 min</small>
            </div>
            <span class="pedido-estado">Listo</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="entregar">Entregar</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #040">...</button>
            </div>
        </article>
        <article class="pedido-fila" data-estado="preparando">
            <div class="pedido-cliente">
                <p><span class="pedido-numero">#048</span> Rosa Huamán</p>
                <small>Mercado, puesto 31</small>
            </div>
            <div class="pedido-producto"><p>2x Tallarín con Broaster</p></div>
            <div class="pedido-hora">
                <span>Hora: 1:35 PM</span>
                <small class="pedido-tiempo">Faltan 58 min</small>
            </div>
            <span class="pedido-estado">Preparando</span>
            <div class="pedido-acciones">
                <button class="pedido-accion-principal" type="button" data-accion="listo">Marcar listo</button>
                <button class="pedido-accion-mas" type="button" aria-label="Ver detalle de pedido #048">...</button>
            </div>
        </article>
    </div>
</section>

<div class="modal fade pedidos-modal" id="modalPedido" tabindex="-1" aria-labelledby="modalPedidoTitulo" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <form class="modal-content" id="formPedido">
            <div class="modal-header">
                <h2 class="modal-title fs-5" id="modalPedidoTitulo">Nuevo pedido manual</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body">
                <p class="pedidos-modal-aviso">Registro de muestra: no se guarda en la base de datos todavía.</p>
                <label class="form-label" for="pedidoCliente">Cliente</label>
                <input class="form-control mb-3" id="pedidoCliente" name="cliente" maxlength="80" placeholder="Ej. Casero, Rosa..." required>
                <label class="form-label" for="pedidoUbicacion">Dirección o ubicación</label>
                <input class="form-control mb-3" id="pedidoUbicacion" name="ubicacion" maxlength="120" placeholder="Dirección, puesto o punto de recojo" required>
                <label class="form-label" for="pedidoProducto">Pedido</label>
                <textarea class="form-control mb-3" id="pedidoProducto" name="producto" maxlength="300" rows="3" placeholder="3 pollo broaster y 2 puré de papa" required></textarea>
                <label class="form-label" for="pedidoHora">Hora o plazo solicitado</label>
                <input class="form-control" id="pedidoHora" name="hora" maxlength="60" placeholder="Ej. en 1 hora y media, 1:30 p. m." required>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="submit" class="btn btn-primary">Agregar pedido</button>
            </div>
        </form>
    </div>
</div>

<script>
    (function () {
        var lista = document.getElementById("pedidosLista");
        var filtros = document.querySelectorAll(".pedidos-filtro");
        var conteos = document.querySelectorAll("[data-conteo]");
        var siguienteId = 49;

        function actualizarConteos() {
            var totales = { todos: lista.querySelectorAll(".pedido-fila").length, espera: 0, preparando: 0, listo: 0 };
            lista.querySelectorAll(".pedido-fila").forEach(function (fila) {
                totales[fila.dataset.estado] += 1;
            });
            conteos.forEach(function (elemento) {
                elemento.textContent = totales[elemento.dataset.conteo];
            });
        }

        function filtrar(estado) {
            lista.querySelectorAll(".pedido-fila").forEach(function (fila) {
                fila.hidden = estado !== "todos" && fila.dataset.estado !== estado;
            });
        }

        function establecerEstado(fila, estado) {
            fila.dataset.estado = estado;
            var etiqueta = fila.querySelector(".pedido-estado");
            var boton = fila.querySelector("[data-accion]");
            etiqueta.textContent = estado === "espera" ? "En espera" : estado === "preparando" ? "Preparando" : "Listo";
            boton.dataset.accion = estado === "espera" ? "cocina" : estado === "preparando" ? "listo" : "entregar";
            boton.textContent = estado === "espera" ? "A cocina" : estado === "preparando" ? "Marcar listo" : "Entregar";
            actualizarConteos();
            var activo = document.querySelector(".pedidos-filtro.activo");
            if (activo) {
                filtrar(activo.dataset.filtro);
            }
        }

        filtros.forEach(function (boton) {
            boton.addEventListener("click", function () {
                filtros.forEach(function (filtro) {
                    var activo = filtro === boton;
                    filtro.classList.toggle("activo", activo);
                    filtro.setAttribute("aria-pressed", activo ? "true" : "false");
                });
                filtrar(boton.dataset.filtro);
            });
        });

        lista.addEventListener("click", function (evento) {
            var boton = evento.target.closest("[data-accion]");
            if (!boton) {
                var filaDetalle = evento.target.closest(".pedido-fila");
                if (filaDetalle && evento.target.closest(".pedido-accion-mas")) {
                    window.alert(filaDetalle.querySelector(".pedido-cliente p").textContent.trim()
                        + "\n" + filaDetalle.querySelector(".pedido-producto p").textContent.trim()
                        + "\n" + filaDetalle.querySelector(".pedido-cliente small").textContent.trim());
                }
                return;
            }
            var fila = boton.closest(".pedido-fila");
            if (boton.dataset.accion === "cocina") {
                establecerEstado(fila, "preparando");
            } else if (boton.dataset.accion === "listo") {
                establecerEstado(fila, "listo");
            } else {
                fila.remove();
                actualizarConteos();
            }
        });

        document.getElementById("formPedido").addEventListener("submit", function (evento) {
            evento.preventDefault();
            var formulario = evento.currentTarget;
            if (!formulario.reportValidity()) {
                return;
            }
            var datos = new FormData(formulario);
            var fila = document.createElement("article");
            fila.className = "pedido-fila";
            fila.dataset.estado = "espera";
            var cliente = document.createElement("div");
            cliente.className = "pedido-cliente";
            var nombre = document.createElement("p");
            var numero = document.createElement("span");
            numero.className = "pedido-numero";
            numero.textContent = "#" + String(siguienteId++).padStart(3, "0");
            nombre.append(numero, document.createTextNode(" " + datos.get("cliente")));
            var ubicacion = document.createElement("small");
            ubicacion.textContent = datos.get("ubicacion");
            cliente.append(nombre, ubicacion);

            var producto = document.createElement("div");
            producto.className = "pedido-producto";
            var nombreProducto = document.createElement("p");
            nombreProducto.textContent = datos.get("producto");
            producto.append(nombreProducto);

            var hora = document.createElement("div");
            hora.className = "pedido-hora";
            var horaActual = document.createElement("span");
            horaActual.textContent = "Hora solicitada: " + datos.get("hora");
            var espera = document.createElement("small");
            espera.className = "pedido-tiempo";
            espera.textContent = "Nuevo pedido";
            hora.append(horaActual, espera);

            var estado = document.createElement("span");
            estado.className = "pedido-estado";
            estado.textContent = "En espera";

            var acciones = document.createElement("div");
            acciones.className = "pedido-acciones";
            var avanzar = document.createElement("button");
            avanzar.className = "pedido-accion-principal";
            avanzar.type = "button";
            avanzar.dataset.accion = "cocina";
            avanzar.textContent = "A cocina";
            var mas = document.createElement("button");
            mas.className = "pedido-accion-mas";
            mas.type = "button";
            mas.textContent = "...";
            mas.setAttribute("aria-label", "Ver detalle del nuevo pedido");
            acciones.append(avanzar, mas);
            fila.append(cliente, producto, hora, estado, acciones);
            lista.prepend(fila);
            formulario.reset();
            actualizarConteos();
            filtros[0].click();
            bootstrap.Modal.getOrCreateInstance(document.getElementById("modalPedido")).hide();
        });

        actualizarConteos();
    })();
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
