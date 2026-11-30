<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="estudiantes" />
<c:set var="esNuevo" value="${estudiante.idEstudiante == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Estudiantes</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Estudiantes</li>
            </ol>
        </nav>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-list text-primary me-2"></i>Lista de estudiantes</span>
        <button type="button" class="btn btn-primary" id="btnNuevoEstudiante"
                data-bs-toggle="modal" data-bs-target="#modalEstudiante">
            <i class="fa-solid fa-plus me-1"></i>Nuevo
        </button>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaEstudiantes">
            <thead>
            <tr>
                <th>N°</th><th>Nombres</th><th>Apellidos</th><th>DNI</th>
                <th>Matrícula</th><th>Carrera</th><th>Estado</th><th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="e" items="${estudiantes}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${e.nombres}" /></td>
                    <td><c:out value="${e.apellidos}" /></td>
                    <td><c:out value="${e.dni}" /></td>
                    <td><c:out value="${e.codigoMatricula}" /></td>
                    <td><c:out value="${e.carrera}" /></td>
                    <td><span class="badge badge-success">Activo</span></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-estudiante"
                                data-bs-toggle="modal" data-bs-target="#modalEstudiante"
                                data-id-estudiante="${e.idEstudiante}"
                                data-nombres="${fn:escapeXml(e.nombres)}"
                                data-apellidos="${fn:escapeXml(e.apellidos)}"
                                data-dni="${fn:escapeXml(e.dni)}"
                                data-codigo-matricula="${fn:escapeXml(e.codigoMatricula)}"
                                data-carrera="${fn:escapeXml(e.carrera)}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/estudiantes" class="d-inline"
                              data-confirmar="¿Desactivar a ${fn:escapeXml(e.nombreCompleto)}?"
                              data-confirmar-tipo="peligro">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${e.idEstudiante}">
                            <button type="submit" class="btn btn-accion btn-accion-danger" aria-label="Desactivar">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty estudiantes}">
                <tr><td colspan="8">
                    <div class="empty-state">
                        <i class="fa-solid fa-graduation-cap"></i>
                        <span class="empty-state-titulo">No hay registros</span>
                        <span class="empty-state-texto">Todavía no existen estudiantes registrados.</span>
                    </div>
                </td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalEstudiante" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${ctx}/estudiantes" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalEstudianteTitulo">${esNuevo ? 'Nuevo estudiante' : 'Editar estudiante'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="idEstudiante" value="${estudiante.idEstudiante}">
                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="nombres">Nombres</label>
                            <input type="text" class="form-control" id="nombres" name="nombres" maxlength="100"
                                   value="${fn:escapeXml(estudiante.nombres)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="apellidos">Apellidos</label>
                            <input type="text" class="form-control" id="apellidos" name="apellidos" maxlength="100"
                                   value="${fn:escapeXml(estudiante.apellidos)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8" pattern="\d{8}"
                                   value="${fn:escapeXml(estudiante.dni)}" inputmode="numeric" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="codigoMatricula">Código de matrícula</label>
                            <input type="text" class="form-control" id="codigoMatricula" name="codigoMatricula"
                                   maxlength="20" value="${fn:escapeXml(estudiante.codigoMatricula)}" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="carrera">Carrera</label>
                            <input type="text" class="form-control" id="carrera" name="carrera" maxlength="100"
                                   value="${fn:escapeXml(estudiante.carrera)}" required>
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

<c:if test="${abrirModal}"><span class="d-none" data-modal-autoabrir="modalEstudiante"></span></c:if>
<script>
    (function () {
        var titulo = document.getElementById("modalEstudianteTitulo");
        document.getElementById("btnNuevoEstudiante").addEventListener("click", function () {
            titulo.textContent = "Nuevo estudiante";
        });
        document.querySelectorAll(".btn-editar-estudiante").forEach(function (boton) {
            boton.addEventListener("click", function () {
                titulo.textContent = "Editar estudiante";
            });
        });
    })();
</script>
<c:if test="${not empty estudiantes}">
    <script>
        function inicializarTablaEstudiantes() {
            $("#tablaEstudiantes").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [{ orderable: false, targets: [0, 7] }]
            });
        }
        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaEstudiantes);
        } else {
            inicializarTablaEstudiantes();
        }
    </script>
</c:if>
<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
