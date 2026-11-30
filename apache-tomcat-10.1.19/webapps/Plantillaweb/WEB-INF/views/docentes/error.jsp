<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="docentes" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Docentes</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Docentes</li>
            </ol>
        </nav>
    </div>
</div>

<div class="alert alert-danger" role="alert">
    <h5 class="alert-heading">No se pudo cargar el módulo Docentes</h5>
    <p>La tabla <code>dbo.docente</code> no existe en la base <code>PlantillaWeb</code> del contenedor SQL Server.</p>
    <p class="mb-2">En Terminal, desde la carpeta del proyecto, copia y ejecuta la migración en el contenedor publicado en el puerto 1433:</p>
    <pre class="mb-2"><code>docker cp database/docentes.sql plantillaweb-mssql:/tmp/docentes.sql
docker exec -it plantillaweb-mssql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -i /tmp/docentes.sql</code></pre>
    <p class="mb-0">Escribe la contraseña <code>sa</code> que configuraste al crear el contenedor (no la contraseña de <code>plantilla_app</code>). Luego recarga esta página.</p>
</div>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
