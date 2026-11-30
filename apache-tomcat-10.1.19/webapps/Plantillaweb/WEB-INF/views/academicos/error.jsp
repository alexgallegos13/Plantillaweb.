<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="${modulo == 'Estudiantes' ? 'estudiantes' : 'administrativos'}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">${fn:escapeXml(modulo)}</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">${fn:escapeXml(modulo)}</li>
            </ol>
        </nav>
    </div>
</div>
<div class="alert alert-danger" role="alert">
    <h5 class="alert-heading">No se pudo cargar el módulo ${fn:escapeXml(modulo)}</h5>
    <p>Comprueba que las tablas <code>dbo.estudiante</code> y <code>dbo.administrativo</code> existan en <code>PlantillaWeb</code>.</p>
    <p class="mb-2">Desde la carpeta del proyecto, ejecuta la migración en el contenedor SQL:</p>
    <pre class="mb-2"><code>docker cp database/academicos.sql plantillaweb-mssql:/tmp/academicos.sql
docker exec -it plantillaweb-mssql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -i /tmp/academicos.sql</code></pre>
    <p class="mb-0">Ingresa la contraseña de <code>sa</code> y vuelve a cargar el módulo.</p>
</div>
<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
