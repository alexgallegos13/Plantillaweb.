<%-- Login: no usa menu.jspf porque todavía no hay sesión iniciada. --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<div class="pagina-login px-3">
    <div class="card shadow-sm" style="width: 100%; max-width: 380px;">
        <div class="card-body p-4">
            <h4 class="text-center fw-bold mb-1">Plantilla Web</h4>
            <p class="text-center text-muted mb-4">Ingresa con tu usuario y contraseña</p>

            <form method="post" action="${ctx}/login" data-cargando novalidate>
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                <div class="mb-3">
                    <label class="form-label" for="usuario">Usuario</label>
                    <input type="text" class="form-control" id="usuario" name="usuario" required autofocus>
                </div>
                <div class="mb-4">
                    <label class="form-label" for="password">Contraseña</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>

                <button type="submit" class="btn btn-primary w-100">Ingresar</button>
            </form>
        </div>
    </div>
</div>

<c:if test="${not empty sessionScope.flashMsg}">
    <div id="flash" data-tipo="${sessionScope.flashTipo}" data-msg="${fn:escapeXml(sessionScope.flashMsg)}"></div>
    <c:remove var="flashMsg" scope="session" />
    <c:remove var="flashTipo" scope="session" />
</c:if>

<script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${ctx}/assets/libs/sweetalert2/sweetalert2.all.min.js"></script>
<script src="${ctx}/assets/js/app.js"></script>
</body>
</html>
