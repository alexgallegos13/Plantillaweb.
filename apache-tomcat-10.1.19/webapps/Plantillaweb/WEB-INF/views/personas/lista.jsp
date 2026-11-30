<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="personas" />
<c:set var="esNueva" value="${persona.idPersona == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Personas</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Personas</li>
            </ol>
        </nav>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-list text-primary me-2"></i>Lista de personas</span>
        <button type="button" class="btn btn-primary" id="btnNuevaPersona"
                data-bs-toggle="modal" data-bs-target="#modalPersona">
            <i class="fa-solid fa-plus me-1"></i>Nuevo
        </button>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaPersonas">
            <thead>
            <tr>
                <th>N°</th>
                <th>Nombre</th>
                <th>Apellido</th>
                <th>DNI</th>
                <th>Teléfono</th>
                <th>Email</th>
                <th>Nacimiento</th>
                <th>Estado</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${personas}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${p.nombre}" /></td>
                    <td><c:out value="${p.apellido}" /></td>
                    <td><c:out value="${p.dni}" /></td>
                    <td><c:out value="${p.telefono}" /></td>
                    <td><c:out value="${p.email}" /></td>
                    <td><c:out value="${p.fechaNacimiento != null ? p.fechaNacimiento : '-'}" /></td>
                    <td>
                        <c:choose>
                            <c:when test="${p.estado}">
                                <span class="badge badge-success">Activo</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-danger">Inactivo</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-persona"
                                data-bs-toggle="modal" data-bs-target="#modalPersona"
                                data-id-persona="${p.idPersona}"
                                data-nombre="${fn:escapeXml(p.nombre)}"
                                data-apellido="${fn:escapeXml(p.apellido)}"
                                data-dni="${p.dni}"
                                data-telefono="${fn:escapeXml(p.telefono)}"
                                data-email="${fn:escapeXml(p.email)}"
                                data-fecha-nacimiento="${p.fechaNacimiento}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/personas" class="d-inline"
                              data-confirmar="¿Eliminar a ${fn:escapeXml(p.nombreCompleto)}?"
                              data-confirmar-tipo="peligro">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${p.idPersona}">
                            <button type="submit" class="btn btn-accion btn-accion-danger">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty personas}">
                <tr>
                    <td colspan="7">
                        <div class="empty-state">
                            <i class="fa-solid fa-address-book"></i>
                            <span class="empty-state-titulo">No hay registros</span>
                            <span class="empty-state-texto">Todavía no existen personas registradas.</span>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<%-- Un solo modal para crear y editar, igual que en usuarios/lista.jsp --%>
<div class="modal fade" id="modalPersona" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <%-- autocomplete="off": mismo motivo que en usuarios/lista.jsp, este modal se reusa
                 para Nueva y Editar, y sin esto el navegador reaparece con lo ultimo escrito. --%>
            <form method="post" action="${ctx}/personas" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalPersonaTitulo">${esNueva ? 'Nueva persona' : 'Editar persona'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="idPersona" value="${persona.idPersona}">

                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="nombre">Nombre</label>
                            <input type="text" class="form-control" id="nombre" name="nombre"
                                   value="${fn:escapeXml(persona.nombre)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="apellido">Apellido</label>
                            <input type="text" class="form-control" id="apellido" name="apellido"
                                   value="${fn:escapeXml(persona.apellido)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8" pattern="\d{8}"
                                   value="${fn:escapeXml(persona.dni)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="telefono">Teléfono</label>
                            <input type="text" class="form-control" id="telefono" name="telefono"
                                   value="${fn:escapeXml(persona.telefono)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="email">Correo electrónico</label>
                            <input type="email" class="form-control" id="email" name="email"
                                   value="${fn:escapeXml(persona.email)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="fechaNacimiento">Fecha de nacimiento</label>
                            <input type="date" class="form-control" id="fechaNacimiento" name="fechaNacimiento"
                                   value="${persona.fechaNacimiento}">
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
    <span class="d-none" data-modal-autoabrir="modalPersona"></span>
</c:if>

<script>
    (function () {
        var tituloEl = document.getElementById("modalPersonaTitulo");

        document.getElementById("btnNuevaPersona").addEventListener("click", function () {
            tituloEl.textContent = "Nueva persona";
        });

        document.querySelectorAll(".btn-editar-persona").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar persona";
            });
        });
    })();
</script>

<%-- DataTables: el servidor ahora trae el listado completo (ver PersonaServlet), asi que
     el buscador, el orden y el paginado de esta tabla los resuelve DataTables en el navegador. --%>
<c:if test="${not empty personas}">
    <script>
        // Ver el comentario equivalente en usuarios/lista.jsp: DOMContentLoaded es necesario en
        // la carga normal (jQuery/DataTables cargan mas abajo), pero no vuelve a disparar si
        // esta pagina llega por navegacion sin recarga, asi que ahi se llama directo.
        function inicializarTablaPersonas() {
            $("#tablaPersonas").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                dom: "<'row'<'col-sm-12 col-md-6'l><'col-sm-12 col-md-6 d-flex justify-content-end align-items-center'fB>>" +
                     "<'row'<'col-sm-12'tr>>" +
                     "<'row'<'col-sm-12 col-md-5'i><'col-sm-12 col-md-7'p>>",
                buttons: [
                    {
                        extend: 'excelHtml5',
                        text: '<i class="fa-solid fa-file-excel"></i> Excel',
                        className: 'btn btn-sm btn-success ms-2',
                        exportOptions: { columns: [0, 1, 2, 3, 4, 5, 6, 7] }
                    },
                    {
                        extend: 'pdfHtml5',
                        text: '<i class="fa-solid fa-file-pdf"></i> PDF',
                        className: 'btn btn-sm btn-danger ms-1',
                        exportOptions: { columns: [0, 1, 2, 3, 4, 5, 6, 7] }
                    }
                ],
                columnDefs: [
                    { orderable: false, targets: [0, 8] },
                    { responsivePriority: 1, targets: 1 },
                    { responsivePriority: 1, targets: 8 },
                    { responsivePriority: 2, targets: 2 },
                    { responsivePriority: 3, targets: 4 },
                    { responsivePriority: 4, targets: 3 },
                    { responsivePriority: 5, targets: 5 },
                    { responsivePriority: 6, targets: 6 },
                    { responsivePriority: 7, targets: 7 },
                    { responsivePriority: 8, targets: 0 }
                ]
            });
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaPersonas);
        } else {
            inicializarTablaPersonas();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
