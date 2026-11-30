<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="administrativos" />
<c:set var="esNuevo" value="${administrativo.idAdministrativo == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Administrativos</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Administrativos</li>
            </ol>
        </nav>
    </div>
</div>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-list text-primary me-2"></i>Personal administrativo</span>
        <button type="button" class="btn btn-primary" id="btnNuevoAdministrativo"
                data-bs-toggle="modal" data-bs-target="#modalAdministrativo">
            <i class="fa-solid fa-plus me-1"></i>Nuevo
        </button>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaAdministrativos">
            <thead>
            <tr>
                <th>N°</th><th>Nombres</th><th>Apellidos</th><th>DNI</th>
                <th>Cargo</th><th>Área</th><th>Estado</th><th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="a" items="${administrativos}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${a.nombres}" /></td>
                    <td><c:out value="${a.apellidos}" /></td>
                    <td><c:out value="${a.dni}" /></td>
                    <td><c:out value="${a.cargo}" /></td>
                    <td><c:out value="${a.area}" /></td>
                    <td><span class="badge badge-success">Activo</span></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-administrativo"
                                data-bs-toggle="modal" data-bs-target="#modalAdministrativo"
                                data-id-administrativo="${a.idAdministrativo}"
                                data-nombres="${fn:escapeXml(a.nombres)}"
                                data-apellidos="${fn:escapeXml(a.apellidos)}"
                                data-dni="${fn:escapeXml(a.dni)}"
                                data-cargo="${fn:escapeXml(a.cargo)}"
                                data-area="${fn:escapeXml(a.area)}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/administrativos" class="d-inline"
                              data-confirmar="¿Desactivar a ${fn:escapeXml(a.nombreCompleto)}?"
                              data-confirmar-tipo="peligro">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${a.idAdministrativo}">
                            <button type="submit" class="btn btn-accion btn-accion-danger" aria-label="Desactivar">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty administrativos}">
                <tr><td colspan="8">
                    <div class="empty-state">
                        <i class="fa-solid fa-people-group"></i>
                        <span class="empty-state-titulo">No hay registros</span>
                        <span class="empty-state-texto">Todavía no existe personal administrativo registrado.</span>
                    </div>
                </td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalAdministrativo" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${ctx}/administrativos" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalAdministrativoTitulo">${esNuevo ? 'Nuevo administrativo' : 'Editar administrativo'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="idAdministrativo" value="${administrativo.idAdministrativo}">
                    <div class="row g-3">
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="nombres">Nombres</label>
                            <input type="text" class="form-control" id="nombres" name="nombres" maxlength="100"
                                   value="${fn:escapeXml(administrativo.nombres)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="apellidos">Apellidos</label>
                            <input type="text" class="form-control" id="apellidos" name="apellidos" maxlength="100"
                                   value="${fn:escapeXml(administrativo.apellidos)}" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8" pattern="\d{8}"
                                   value="${fn:escapeXml(administrativo.dni)}" inputmode="numeric" required>
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="cargo">Cargo</label>
                            <input type="text" class="form-control" id="cargo" name="cargo" maxlength="100"
                                   value="${fn:escapeXml(administrativo.cargo)}" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="area">Área</label>
                            <input type="text" class="form-control" id="area" name="area" maxlength="100"
                                   value="${fn:escapeXml(administrativo.area)}" required>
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

<c:if test="${abrirModal}"><span class="d-none" data-modal-autoabrir="modalAdministrativo"></span></c:if>
<script>
    (function () {
        var titulo = document.getElementById("modalAdministrativoTitulo");
        document.getElementById("btnNuevoAdministrativo").addEventListener("click", function () {
            titulo.textContent = "Nuevo administrativo";
        });
        document.querySelectorAll(".btn-editar-administrativo").forEach(function (boton) {
            boton.addEventListener("click", function () {
                titulo.textContent = "Editar administrativo";
            });
        });
    })();
</script>
<c:if test="${not empty administrativos}">
    <script>
        function inicializarTablaAdministrativos() {
            $("#tablaAdministrativos").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [{ orderable: false, targets: [0, 7] }]
            });
        }
        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaAdministrativos);
        } else {
            inicializarTablaAdministrativos();
        }
    </script>
</c:if>
<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
