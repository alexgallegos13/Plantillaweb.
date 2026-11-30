<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="usuarios" />
<c:set var="esNuevo" value="${usuario.idUsuario == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="mb-0">Usuarios</h3>
    <button type="button" class="btn btn-primary" id="btnNuevoUsuario"
            data-bs-toggle="modal" data-bs-target="#modalUsuario">
        <i class="fa-solid fa-plus me-1"></i>Nuevo
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-header bg-white d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span class="card-header-tabla"><i class="fa-solid fa-list me-2"></i>Lista de usuarios</span>
        <form method="get" action="${ctx}/usuarios" class="d-flex gap-2">
            <input type="text" name="buscar" class="form-control form-control-sm" style="width: 260px;"
                   placeholder="Buscar por nombre, apellido, DNI o usuario" value="${fn:escapeXml(buscar)}">
            <button type="submit" class="btn btn-sm btn-outline-secondary"><i class="fa-solid fa-magnifying-glass"></i></button>
        </form>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla">
            <thead>
            <tr>
                <th>N°</th>
                <th>Nombres</th>
                <th>Apellidos</th>
                <th>DNI</th>
                <th>Usuario</th>
                <th>Rol</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="u" items="${usuarios}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${u.nombres}" /></td>
                    <td><c:out value="${u.apellidos}" /></td>
                    <td><c:out value="${u.dni}" /></td>
                    <td><c:out value="${u.usuario}" /></td>
                    <td><c:out value="${u.nombreRol}" /></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-sm btn-primary rounded-2 btn-editar-usuario"
                                data-bs-toggle="modal" data-bs-target="#modalUsuario"
                                data-id-usuario="${u.idUsuario}"
                                data-nombres="${fn:escapeXml(u.nombres)}"
                                data-apellidos="${fn:escapeXml(u.apellidos)}"
                                data-dni="${u.dni}"
                                data-usuario="${fn:escapeXml(u.usuario)}"
                                data-email="${fn:escapeXml(u.email)}"
                                data-id-rol="${u.idRol}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/usuarios" class="d-inline"
                              data-confirmar="¿Eliminar a ${fn:escapeXml(u.nombreCompleto)}?">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${u.idUsuario}">
                            <button type="submit" class="btn btn-sm btn-outline-danger rounded-2">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty usuarios}">
                <tr>
                    <td colspan="7" class="text-center text-muted py-4">No hay registros</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<c:if test="${totalPaginas > 1}">
    <nav class="mt-3">
        <ul class="pagination justify-content-center">
            <c:forEach begin="1" end="${totalPaginas}" var="n">
                <li class="page-item ${n == pagina ? 'active' : ''}">
                    <a class="page-link" href="${ctx}/usuarios?buscar=${fn:escapeXml(buscar)}&pagina=${n}">${n}</a>
                </li>
            </c:forEach>
        </ul>
    </nav>
</c:if>

<%-- Un solo modal para crear y editar. Se llena con JS: al hacer clic en "Nuevo" queda vacío,
     al hacer clic en "Editar" se copian los data-* del botón a los campos del formulario. --%>
<div class="modal fade" id="modalUsuario" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${ctx}/usuarios" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalUsuarioTitulo">${esNuevo ? 'Nuevo usuario' : 'Editar usuario'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="idUsuario" value="${usuario.idUsuario}">

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label" for="nombres">Nombres</label>
                            <input type="text" class="form-control" id="nombres" name="nombres"
                                   value="${fn:escapeXml(usuario.nombres)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="apellidos">Apellidos</label>
                            <input type="text" class="form-control" id="apellidos" name="apellidos"
                                   value="${fn:escapeXml(usuario.apellidos)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8" pattern="\d{8}"
                                   value="${fn:escapeXml(usuario.dni)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="idRol">Rol</label>
                            <select class="form-select" id="idRol" name="idRol" required>
                                <option value="">Selecciona...</option>
                                <c:forEach var="r" items="${roles}">
                                    <option value="${r.idRol}" ${r.idRol == usuario.idRol ? 'selected' : ''}>
                                        <c:out value="${r.nombre}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="usuario">Usuario</label>
                            <input type="text" class="form-control" id="usuario" name="usuario"
                                   value="${fn:escapeXml(usuario.usuario)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="email">Correo electrónico</label>
                            <input type="email" class="form-control" id="email" name="email"
                                   value="${fn:escapeXml(usuario.email)}">
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="password">
                                Contraseña
                                <small id="passwordAyuda" class="text-muted ${esNuevo ? 'd-none' : ''}">
                                    (dejar vacío para no cambiarla)
                                </small>
                            </label>
                            <input type="password" class="form-control" id="password" name="password"
                                   ${esNuevo ? 'required' : ''}>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk me-1"></i>Guardar</button>
                </div>
            </form>
        </div>
    </div>
</div>

<c:if test="${abrirModal}">
    <span class="d-none" data-modal-autoabrir="modalUsuario"></span>
</c:if>

<script>
    // Título y campo "contraseña" del modal cambian según Nuevo vs Editar.
    // Los valores de los otros campos los pone el manejador genérico de app.js (data-* -> [name]).
    (function () {
        var tituloEl = document.getElementById("modalUsuarioTitulo");
        var passwordEl = document.getElementById("password");
        var passwordAyudaEl = document.getElementById("passwordAyuda");

        document.getElementById("btnNuevoUsuario").addEventListener("click", function () {
            tituloEl.textContent = "Nuevo usuario";
            passwordEl.setAttribute("required", "required");
            passwordAyudaEl.classList.add("d-none");
        });

        document.querySelectorAll(".btn-editar-usuario").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar usuario";
                passwordEl.removeAttribute("required");
                passwordAyudaEl.classList.remove("d-none");
            });
        });
    })();
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
