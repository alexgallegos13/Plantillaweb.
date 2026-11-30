<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="usuarios" />
<c:set var="esNuevo" value="${usuario.idUsuario == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
    <div>
        <h3 class="page-title d-flex align-items-center mb-1" style="font-size: 26px; font-weight: 800; color: #0f172a; letter-spacing: -0.5px;">
            <span class="d-inline-flex align-items-center justify-content-center me-2.5" style="width: 44px; height: 44px; border-radius: 14px; background: linear-gradient(135deg, #0052FF 0%, #3B82F6 100%); color: #ffffff; box-shadow: 0 6px 16px rgba(0, 82, 255, 0.28);">
                <span class="material-symbols-rounded" style="font-size: 26px;">manage_accounts</span>
            </span>
            Gestión de Usuarios
        </h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0" style="font-size: 13px;">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard" class="text-decoration-none fw-semibold" style="color: #64748b;"><i class="fa-solid fa-house me-1"></i>Inicio</a></li>
                <li class="breadcrumb-item active fw-bold text-primary" aria-current="page">Usuarios del Sistema</li>
            </ol>
        </nav>
    </div>
    <div class="d-flex align-items-center gap-2">
        <button type="button" class="btn btn-primary d-inline-flex align-items-center gap-2 shadow-sm" id="btnNuevoUsuario"
                data-bs-toggle="modal" data-bs-target="#modalUsuario"
                style="border-radius: 12px; font-weight: 700; padding: 10px 20px; font-size: 14px; transition: all 0.2s ease;">
            <span class="material-symbols-rounded" style="font-size: 20px;">person_add</span>
            <span>Nuevo Usuario</span>
        </button>
    </div>
</div>

<div class="table-card shadow-sm border-0" style="border-radius: 18px; overflow: hidden; background: #ffffff; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
    <div class="table-header d-flex flex-wrap align-items-center justify-content-between p-3 px-4" style="background: #ffffff; border-bottom: 1px solid #f1f5f9;">
        <span class="card-header-tabla mb-0 fs-5 fw-bold text-dark d-flex align-items-center">
            <span class="material-symbols-rounded text-primary me-2" style="font-size: 24px;">group</span>
            Lista de Usuarios Registrados
            <span class="badge bg-primary-subtle text-primary ms-2 px-2.5 py-1 rounded-pill" style="font-size: 12px; font-weight: 700;">${fn:length(usuarios)} usuarios</span>
        </span>
    </div>
    <div class="table-responsive p-2">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaUsuarios" style="border-collapse: separate; border-spacing: 0;">
            <thead>
            <tr style="background: #f8fafc;">
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0; width: 60px;">N°</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0; width: 70px;">Foto</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Nombres y Apellidos</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">DNI</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Usuario / Correo</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Rol</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Estado</th>
                <th class="text-end" style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="u" items="${usuarios}" varStatus="fila">
                <tr style="${!u.estado ? 'background-color: #fafafa; opacity: 0.78;' : ''}">
                    <td style="padding: 14px 16px;">
                        <span class="badge bg-light text-dark fw-bold px-2 py-1" style="border: 1px solid #e2e8f0; border-radius: 6px;">#${fila.index + 1}</span>
                    </td>
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${not empty u.foto and (fn:startsWith(u.foto, 'http') or fn:startsWith(u.foto, '/'))}">
                                <img src="${u.foto}" class="rounded-circle shadow-xs"
                                     width="42" height="42" style="object-fit: cover; border: 2px solid #ffffff; box-shadow: 0 2px 6px rgba(0,0,0,0.1);" alt="Foto"
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div class="rounded-circle align-items-center justify-content-center shadow-xs"
                                     style="display: none; width: 42px; height: 42px; background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%); color: #ffffff; font-weight: 800; font-size: 15px;">
                                    ${not empty u.nombres ? fn:toUpperCase(fn:substring(u.nombres, 0, 1)) : 'U'}
                                </div>
                            </c:when>
                            <c:when test="${not empty u.foto}">
                                <img src="${ctx}/assets/images/usuarios/${u.foto}" class="rounded-circle shadow-xs"
                                     width="42" height="42" style="object-fit: cover; border: 2px solid #ffffff; box-shadow: 0 2px 6px rgba(0,0,0,0.1);" alt="Foto"
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div class="rounded-circle align-items-center justify-content-center shadow-xs"
                                     style="display: none; width: 42px; height: 42px; background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%); color: #ffffff; font-weight: 800; font-size: 15px;">
                                    ${not empty u.nombres ? fn:toUpperCase(fn:substring(u.nombres, 0, 1)) : 'U'}
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="rounded-circle d-flex align-items-center justify-content-center shadow-xs"
                                     style="width: 42px; height: 42px; background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%); color: #1d4ed8; font-weight: 800; font-size: 15px; border: 1.5px solid #bfdbfe;">
                                    ${not empty u.nombres ? fn:toUpperCase(fn:substring(u.nombres, 0, 1)) : (not empty u.usuario ? fn:toUpperCase(fn:substring(u.usuario, 0, 1)) : 'U')}
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="padding: 14px 16px;">
                        <div>
                            <strong style="font-size: 15px; font-weight: 700; color: #0f172a;"><c:out value="${u.nombres}" /> <c:out value="${u.apellidos}" /></strong>
                            <small class="d-block text-muted" style="font-size: 12px; margin-top: 2px;">
                                <c:choose>
                                    <c:when test="${u.esRepartidor}">
                                        <span class="badge bg-success-subtle text-success border border-success-subtle" style="font-size: 10.5px;"><i class="fa-solid fa-motorcycle me-1"></i>Repartidor Habilitado</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted"><i class="fa-regular fa-user me-1"></i>Cuenta de Usuario</span>
                                    </c:otherwise>
                                </c:choose>
                            </small>
                        </div>
                    </td>
                    <td style="padding: 14px 16px;">
                        <span class="fw-semibold text-dark" style="font-size: 13.5px;"><c:out value="${u.dni}" /></span>
                    </td>
                    <td style="padding: 14px 16px;">
                        <div>
                            <strong class="text-dark" style="font-size: 13.5px;"><c:out value="${u.usuario}" /></strong>
                            <c:if test="${not empty u.email}">
                                <small class="d-block text-muted" style="font-size: 12px;"><i class="fa-regular fa-envelope me-1"></i><c:out value="${u.email}" /></small>
                            </c:if>
                        </div>
                    </td>
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${u.nombreRol == 'Administrador'}">
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #ede9fe; color: #6d28d9; border: 1px solid #ddd6fe; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <span class="material-symbols-rounded" style="font-size: 16px;">shield_person</span> Administrador
                                </span>
                            </c:when>
                            <c:when test="${u.nombreRol == 'Cocina'}">
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #fef3c7; color: #b45309; border: 1px solid #fde68a; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <span class="material-symbols-rounded" style="font-size: 16px;">soup_kitchen</span> Cocina
                                </span>
                            </c:when>
                            <c:when test="${u.nombreRol == 'Cajero'}">
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <span class="material-symbols-rounded" style="font-size: 16px;">point_of_sale</span> Cajero
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #f1f5f9; color: #475569; border: 1px solid #e2e8f0; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <span class="material-symbols-rounded" style="font-size: 16px;">person</span> <c:out value="${u.nombreRol}" />
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${u.estado}">
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <i class="fa-solid fa-circle-check"></i> Activo
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #fee2e2; color: #b91c1c; border: 1px solid #fecaca; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <i class="fa-solid fa-circle-xmark"></i> Inactivo
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end text-nowrap" style="padding: 14px 16px;">
                        <div class="d-inline-flex align-items-center gap-1.5">
                            <button type="button" class="btn btn-sm d-inline-flex align-items-center justify-content-center btn-editar-usuario shadow-xs"
                                    data-bs-toggle="modal" data-bs-target="#modalUsuario"
                                    data-id-usuario="${u.idUsuario}"
                                    data-nombres="${fn:escapeXml(u.nombres)}"
                                    data-apellidos="${fn:escapeXml(u.apellidos)}"
                                    data-dni="${u.dni}"
                                    data-usuario="${fn:escapeXml(u.usuario)}"
                                    data-email="${fn:escapeXml(u.email)}"
                                    data-id-rol="${u.idRol}"
                                    data-estado="${u.estado ? 1 : 0}"
                                    data-foto-url="${not empty u.foto ? ctx.concat('/assets/images/usuarios/').concat(u.foto) : ''}"
                                    title="Editar usuario"
                                    style="background: #eff6ff; color: #2563eb; border: 1.5px solid #bfdbfe; border-radius: 9px; width: 34px; height: 34px; padding: 0; transition: all 0.2s ease;">
                                <i class="fa-solid fa-pen-to-square"></i>
                            </button>
                            <c:choose>
                                <c:when test="${u.estado}">
                                    <form method="post" action="${ctx}/usuarios" class="d-inline"
                                          data-confirmar="¿Desactivar a ${fn:escapeXml(u.nombreCompleto)}?"
                                          data-confirmar-tipo="advertencia">
                                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                        <input type="hidden" name="accion" value="eliminar">
                                        <input type="hidden" name="id" value="${u.idUsuario}">
                                        <button type="submit" class="btn btn-sm d-inline-flex align-items-center justify-content-center shadow-xs" title="Desactivar cuenta"
                                                style="background: #fffbeb; color: #b45309; border: 1.5px solid #fde68a; border-radius: 9px; width: 34px; height: 34px; padding: 0; transition: all 0.2s ease;">
                                            <i class="fa-solid fa-ban"></i>
                                        </button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <form method="post" action="${ctx}/usuarios" class="d-inline"
                                          data-confirmar="¿Eliminar definitivamente a ${fn:escapeXml(u.nombreCompleto)}? Esta acción no se puede deshacer."
                                          data-confirmar-tipo="peligro">
                                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                        <input type="hidden" name="accion" value="eliminar">
                                        <input type="hidden" name="id" value="${u.idUsuario}">
                                        <button type="submit" class="btn btn-sm d-inline-flex align-items-center justify-content-center shadow-xs" title="Eliminar definitivamente"
                                                style="background: #fef2f2; color: #dc2626; border: 1.5px solid #fecaca; border-radius: 9px; width: 34px; height: 34px; padding: 0; transition: all 0.2s ease;">
                                            <i class="fa-solid fa-trash"></i>
                                        </button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty usuarios}">
                <tr>
                    <td colspan="8">
                        <div class="empty-state p-5 text-center">
                            <span class="material-symbols-rounded text-muted fs-1 mb-2">person_off</span>
                            <h5 class="empty-state-titulo fw-bold text-dark">No hay registros</h5>
                            <p class="empty-state-texto text-muted mb-0">Todavía no existen usuarios registrados.</p>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<%-- Un solo modal para crear y editar. Se llena con JS: al hacer clic en "Nuevo" queda vacío,
     al hacer clic en "Editar" se copian los data-* del botón a los campos del formulario. --%>
<div class="modal fade" id="modalUsuario" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <%-- autocomplete="off": este mismo modal se reusa para Nuevo y Editar. Sin esto, el
                 navegador "recuerda" lo ultimo que se escribio en cada campo (nombres, DNI,
                 usuario, correo) y lo vuelve a mostrar solo al abrir "Nuevo", aunque el server
                 haya mandado el formulario vacio. --%>
            <form method="post" action="${ctx}/usuarios" enctype="multipart/form-data" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalUsuarioTitulo">${esNuevo ? 'Nuevo usuario' : 'Editar usuario'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="idUsuario" value="${usuario.idUsuario}">

                    <div class="row g-3">
                        <div class="col-12">
                            <label class="form-label" for="foto">Foto de perfil</label>
                            <div class="d-flex align-items-center gap-3">
                                <img id="fotoPreview" src="" class="rounded-circle d-none" width="56" height="56" alt="Foto actual">
                                <input type="file" class="form-control" id="foto" name="foto"
                                       accept="image/png, image/jpeg, image/gif, image/webp">
                            </div>
                            <small class="text-muted">Opcional. JPG, PNG, GIF o WEBP, hasta 2 MB.</small>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="nombres">Nombres</label>
                            <input type="text" class="form-control" id="nombres" name="nombres"
                                   value="${fn:escapeXml(usuario.nombres)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="apellidos">Apellidos</label>
                            <input type="text" class="form-control" id="apellidos" name="apellidos"
                                   value="${fn:escapeXml(usuario.apellidos)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8" pattern="\d{8}"
                                   value="${fn:escapeXml(usuario.dni)}" required>
                        </div>
                        <div class="col-12 col-md-6">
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
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="usuario">Usuario</label>
                            <input type="text" class="form-control" id="usuario" name="usuario" autocomplete="off"
                                   value="${fn:escapeXml(usuario.usuario)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="email">Correo electrónico</label>
                            <input type="email" class="form-control" id="email" name="email"
                                   value="${fn:escapeXml(usuario.email)}">
                        </div>
                        <div class="col-12 col-md-6 ${esNuevo ? 'd-none' : ''}" id="estadoWrapper">
                            <label class="form-label" for="estado">Estado</label>
                            <select class="form-select" id="estado" name="estado">
                                <option value="1" ${(esNuevo || usuario.estado) ? 'selected' : ''}>Activo</option>
                                <option value="0" ${(!esNuevo && !usuario.estado) ? 'selected' : ''}>Inactivo</option>
                            </select>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="password">
                                Contraseña
                                <small id="passwordAyuda" class="text-muted ${esNuevo ? 'd-none' : ''}">
                                    (dejar vacío para no cambiarla)
                                </small>
                            </label>
                            <input type="password" class="form-control" id="password" name="password"
                                   autocomplete="new-password" ${esNuevo ? 'required' : ''}>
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
        var estadoWrapperEl = document.getElementById("estadoWrapper");
        var estadoEl = document.getElementById("estado");
        var fotoPreviewEl = document.getElementById("fotoPreview");

        document.getElementById("btnNuevoUsuario").addEventListener("click", function () {
            tituloEl.textContent = "Nuevo usuario";
            passwordEl.setAttribute("required", "required");
            passwordAyudaEl.classList.add("d-none");
            estadoWrapperEl.classList.add("d-none");
            estadoEl.value = "1";
            fotoPreviewEl.classList.add("d-none");
            fotoPreviewEl.src = "";
        });

        document.querySelectorAll(".btn-editar-usuario").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar usuario";
                passwordEl.removeAttribute("required");
                passwordAyudaEl.classList.remove("d-none");
                estadoWrapperEl.classList.remove("d-none");
                if (boton.dataset.fotoUrl) {
                    fotoPreviewEl.src = boton.dataset.fotoUrl;
                    fotoPreviewEl.classList.remove("d-none");
                } else {
                    fotoPreviewEl.classList.add("d-none");
                    fotoPreviewEl.src = "";
                }
            });
        });
    })();
</script>

<%-- DataTables: el servidor ahora trae el listado completo (ver UsuarioServlet), asi que
     el buscador, el orden y el paginado de esta tabla los resuelve DataTables en el navegador. --%>
<c:if test="${not empty usuarios}">
    <script>
        // DOMContentLoaded diferido: en la carga normal de la pagina, jQuery/DataTables (que
        // este bloque llegan cargados mas abajo, en scripts.jspf) todavia no existen cuando el
        // parser llega aca, asi que hay que esperar a que termine de cargar todo. Pero si esta
        // pagina llega por navegacion sin recarga (ver assets/js/navegacion-spa.js), el bloque
        // se re-ejecuta con el documento ya "complete" y las librerias ya cargadas desde la
        // primera carga real: ahi DOMContentLoaded no vuelve a disparar nunca (es un evento de
        // una sola vez), asi que hay que llamar la funcion directo.
        function inicializarTablaUsuarios() {
            if ($.fn.DataTable.isDataTable("#tablaUsuarios")) {
                $("#tablaUsuarios").DataTable().destroy();
            }
            $("#tablaUsuarios").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [0, 1, 7] },
                    { responsivePriority: 1, targets: 2 },
                    { responsivePriority: 1, targets: 7 },
                    { responsivePriority: 2, targets: 6 },
                    { responsivePriority: 3, targets: 3 },
                    { responsivePriority: 4, targets: 4 },
                    { responsivePriority: 5, targets: 5 },
                    { responsivePriority: 6, targets: 0 },
                    { responsivePriority: 7, targets: 1 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaUsuarios);
        } else {
            inicializarTablaUsuarios();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
