<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="dashboard" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<h3 class="mb-4">Dashboard</h3>

<div class="row g-3">
    <div class="col-6 col-md-4 col-xl-3">
        <div class="card shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="d-inline-flex align-items-center justify-content-center rounded-circle bg-primary-subtle text-primary flex-shrink-0"
                      style="width: 48px; height: 48px;">
                    <i class="fa-solid fa-users fs-4"></i>
                </span>
                <div>
                    <div class="text-muted small">Usuarios activos</div>
                    <div class="fs-4 fw-bold"><c:out value="${totalUsuarios}" /></div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-6 col-md-4 col-xl-3">
        <div class="card shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <span class="d-inline-flex align-items-center justify-content-center rounded-circle bg-success-subtle text-success flex-shrink-0"
                      style="width: 48px; height: 48px;">
                    <i class="fa-solid fa-shield-halved fs-4"></i>
                </span>
                <div>
                    <div class="text-muted small">Roles</div>
                    <div class="fs-4 fw-bold"><c:out value="${totalRoles}" /></div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
