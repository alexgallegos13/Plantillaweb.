<%-- Login: no usa menu.jspf porque todavía no hay sesión iniciada. --%>
<%@ include file="/WEB-INF/views/layout/head.jspf" %>

<main class="login-screen">
    <section class="login-container" aria-labelledby="login-title">
        <div class="login-top-bar"></div>
        <div class="login-content">
            <header class="login-header">
                <img class="login-logo" src="${ctx}/assets/images/users/rapi.svg" alt="Logo FastOrder">
                <div class="login-brand-copy">
                    <div class="brand-subtitle">FASTORDER</div>
                    <h1 class="brand-title" id="login-title">BIENVENIDO DE NUEVO</h1>
                </div>
            </header>

            <p class="login-desc">Inicia sesión para guardar tus favoritos, repetir pedidos y seguir tu entrega en tiempo real.</p>

            <form method="post" action="${ctx}/login" class="login-form" data-cargando novalidate>
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">

                <label class="login-field">
                    <span class="input-label">CORREO ELECTRÓNICO</span>
                    <input type="text" name="usuario" class="input-field" placeholder="tu@correo.com"
                           required autocomplete="username" autofocus>
                </label>

                <label class="login-field">
                    <span class="input-label">CONTRASEÑA</span>
                    <span class="password-group">
                        <input type="password" name="password" id="passwordField" class="input-field"
                               placeholder="Mínimo 6 caracteres" required autocomplete="current-password">
                        <button type="button" class="btn-toggle-pwd" id="togglePassword"
                                aria-label="Mostrar contraseña" aria-pressed="false">VER</button>
                    </span>
                </label>

                <button type="submit" class="btn-submit">ENTRAR A FASTORDER</button>
            </form>

            <p class="login-help">Ingresa con tu usuario o correo y la contraseña de tu cuenta.</p>
        </div>
    </section>
</main>

<script>
    (function () {
        var password = document.getElementById("passwordField");
        var toggle = document.getElementById("togglePassword");
        toggle.addEventListener("click", function () {
            var visible = password.type === "password";
            password.type = visible ? "text" : "password";
            toggle.textContent = visible ? "OCULTAR" : "VER";
            toggle.setAttribute("aria-label", visible ? "Ocultar contraseña" : "Mostrar contraseña");
            toggle.setAttribute("aria-pressed", visible ? "true" : "false");
        });
    })();
</script>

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
