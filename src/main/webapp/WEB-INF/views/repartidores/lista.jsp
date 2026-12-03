<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="repartidores" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<!-- Estilos Avanzados para el Sistema de Delivery Inteligente -->
<style>
    .delivery-tab-btn {
        padding: 10px 20px;
        font-weight: 700;
        font-size: 14px;
        border-radius: 999px;
        border: 1px solid #e2e8f0;
        background: #ffffff;
        color: #475569;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
        cursor: pointer;
    }
    .delivery-tab-btn:hover {
        background: #f8fafc;
        color: #0f172a;
    }
    .delivery-tab-btn.active {
        background: #03081F;
        color: #ffffff;
        border-color: #03081F;
        box-shadow: 0 4px 14px rgba(3, 8, 31, 0.25);
    }
    .dispatch-order-card {
        background: #ffffff;
        border: 1px solid #e2e8f0;
        border-radius: 20px;
        padding: 18px 20px;
        margin-bottom: 14px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.03);
        transition: all 0.2s ease;
    }
    .dispatch-order-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 24px rgba(0,0,0,0.07);
        border-color: #cbd5e1;
    }
    .status-pill {
        font-size: 11px;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        padding: 4px 10px;
        border-radius: 999px;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }
    .status-pill.online {
        background: #dcfce7;
        color: #15803d;
    }
    .status-pill.offline {
        background: #f1f5f9;
        color: #64748b;
    }
</style>

<div class="page-header d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
    <div>
        <h3 class="page-title mb-1">Módulo de Repartidores & Delivery Inteligente</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Repartidores</li>
            </ol>
        </nav>
    </div>
    
    <!-- Pestañas de Navegación del Módulo -->
    <div class="d-flex align-items-center gap-2">
        <button type="button" class="delivery-tab-btn active" id="btnTabRepartidores" onclick="cambiarVistaModulo('repartidores')">
            <i class="fa-solid fa-users"></i>
            <span>Repartidores Registrados (${totalRepartidores})</span>
        </button>
        <button type="button" class="delivery-tab-btn" id="btnTabLogistica" onclick="cambiarVistaModulo('logistica')">
            <i class="fa-solid fa-route"></i>
            <span>Despacho y Asignación de Pedidos (${not empty pedidosDelivery ? pedidosDelivery.size() : '0'})</span>
        </button>
    </div>
</div>

<!-- =======================================================================
     SECCIÓN 1: LISTADO DE REPARTIDORES REGISTRADOS (DATOS, CORREO, FECHA, FICHA)
     ======================================================================= -->
<div id="vistaRepartidoresRegistrados">
    
    <!-- Métricas Resumen de Repartidores -->
    <div class="row g-3 mb-4">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center bg-primary text-white" style="width: 48px; height: 48px; font-size: 20px;">
                        <i class="fa-solid fa-users"></i>
                    </div>
                    <div>
                        <span class="text-muted small fw-semibold d-block">Total Repartidores</span>
                        <h4 class="fw-bold text-dark mb-0">${totalRepartidores}</h4>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center bg-success text-white" style="width: 48px; height: 48px; font-size: 20px;">
                        <i class="fa-solid fa-circle-check"></i>
                    </div>
                    <div>
                        <span class="text-muted small fw-semibold d-block">Conexión Flexible</span>
                        <h4 class="fw-bold text-success mb-0" id="txtRepartidoresConectados">${totalConectados != null ? totalConectados : 0} Conectado(s)</h4>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center bg-warning text-dark" style="width: 48px; height: 48px; font-size: 20px;">
                        <i class="fa-solid fa-motorcycle"></i>
                    </div>
                    <div>
                        <span class="text-muted small fw-semibold d-block">Flota Huancayo</span>
                        <h4 class="fw-bold text-dark mb-0">Moto y Bicicleta</h4>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center text-white" style="width: 48px; height: 48px; font-size: 20px; background: #6366f1;">
                        <i class="fa-solid fa-bolt"></i>
                    </div>
                    <div>
                        <span class="text-muted small fw-semibold d-block">Algoritmo Asignación</span>
                        <h4 class="fw-bold text-dark mb-0">Optimizado IA</h4>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Tabla de Repartidores Registrados con DataTables -->
    <div class="table-card mb-4">
        <div class="table-header d-flex justify-content-between align-items-center flex-wrap gap-2">
            <span class="card-header-tabla">
                <i class="fa-solid fa-motorcycle text-primary me-2"></i>Lista Oficial de Repartidores
            </span>
            <span class="text-muted small">Información de contacto, vehículos y documentación legal</span>
        </div>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaRepartidoresAdmin">
                <thead>
                <tr>
                    <th style="width: 70px;">N°</th>
                    <th>Repartidor</th>
                    <th>Correo Electrónico</th>
                    <th>Teléfono</th>
                    <th>Fecha de Registro</th>
                    <th>Hora</th>
                    <th>Vehículo</th>
                    <th>Conexión</th>
                    <th>Estado</th>
                    <th class="text-end" style="width: 150px;">Ficha Técnica</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${not empty repartidores}">
                        <c:forEach var="r" items="${repartidores}">
                            <tr>
                                <td>
                                    <span class="badge bg-primary text-white px-2 py-1 fw-bold fs-6 shadow-sm" style="border-radius: 8px;">
                                        #<c:out value="${r.idPostulacion}" />
                                    </span>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-circle d-flex align-items-center justify-content-center bg-dark text-white fw-bold shadow-sm" style="width: 38px; height: 38px; font-size: 13px;">
                                            ${fn:substring(r.nombres, 0, 1)}${fn:substring(r.apellidos, 0, 1)}
                                        </div>
                                        <div>
                                            <strong style="color: #0f172a; font-size: 14px;"><c:out value="${r.nombreCompleto}" /></strong>
                                            <span class="badge bg-success-subtle text-success border border-success-subtle d-block mt-1" style="font-size: 10.5px; width: fit-content;">Doble Rol: Cliente & Repartidor</span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="fw-semibold text-dark"><i class="fa-solid fa-envelope text-primary me-1"></i><c:out value="${r.email}" /></span>
                                </td>
                                <td>
                                    <span class="text-dark fw-semibold"><i class="fa-solid fa-phone text-success me-1"></i><c:out value="${r.telefono}" /></span>
                                </td>
                                <td>
                                    <div class="fw-semibold text-dark">
                                        <i class="fa-regular fa-calendar-check text-primary me-1"></i><c:out value="${r.fechaFormateada}" />
                                    </div>
                                </td>
                                <td>
                                    <span class="badge bg-light text-dark border px-2 py-1">
                                        <i class="fa-regular fa-clock text-primary me-1"></i><c:out value="${r.horaFormateada}" />
                                    </span>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center gap-1">
                                        <c:choose>
                                            <c:when test="${fn:containsIgnoreCase(r.tipoVehiculo, 'moto')}">
                                                <span class="badge bg-warning-subtle text-dark border border-warning-subtle py-1 px-2">
                                                    <i class="fa-solid fa-motorcycle text-warning me-1"></i>Moto propia
                                                    <c:if test="${not empty r.tarjetaPropiedadPlaca}">
                                                        <strong>(${r.tarjetaPropiedadPlaca})</strong>
                                                    </c:if>
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success-subtle text-success border border-success-subtle py-1 px-2">
                                                    <i class="fa-solid fa-bicycle text-success me-1"></i>Bicicleta propia
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </td>
                                <td>
                                    <c:set var="repEmailKey" value="${not empty r.email ? r.email.trim().toLowerCase() : ''}" />
                                    <c:set var="estaConectado" value="${estadosConexion[repEmailKey] == true}" />
                                    <span class="status-pill ${estaConectado ? 'online' : 'offline'}" id="statusPill_${r.idPostulacion}" data-rep-email="${repEmailKey}"
                                          style="${estaConectado ? '' : 'background:#fef2f2;color:#dc2626;border:1px solid #fecaca;'}">
                                        <i class="fa-solid fa-circle" style="font-size: 7px;"></i> ${estaConectado ? 'Conectado' : 'Desconectado'}
                                    </span>
                                </td>
                                <td>
                                    <span class="badge bg-success text-white py-1 px-2" style="font-size: 11.5px;">
                                        <i class="fa-solid fa-circle-check me-1"></i>Aprobado
                                    </span>
                                </td>
                                <td class="text-end">
                                    <button type="button" class="btn btn-sm btn-outline-primary fw-bold d-inline-flex align-items-center gap-1 px-3 py-1 rounded-pill shadow-sm" 
                                            onclick='abrirFichaRepartidor(${r.toJson()});' title="Ver Ficha Completa">
                                        <i class="fa-solid fa-circle-info"></i><span>Más información</span>
                                    </button>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="10" class="text-center py-5 text-muted">
                                <i class="fa-solid fa-motorcycle fa-3x mb-3 d-block opacity-25"></i>
                                <h6 class="fw-bold text-dark">No hay repartidores registrados</h6>
                                <p class="small text-muted mb-0">Cuando un usuario se registre desde "Reparte con nosotros", aparecerá en esta lista iniciando con el #1.</p>
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Sección de Solicitudes de Retiro (Pagos Yape) -->
    <div class="card border-0 shadow-sm mt-4" style="border-radius: 18px; overflow: hidden;">
        <div class="card-header bg-white border-bottom py-3 px-4 d-flex justify-content-between align-items-center flex-wrap gap-2">
            <h5 class="mb-0 fw-bold text-dark">
                <i class="fa-solid fa-wallet text-success me-2"></i>Solicitudes de Retiro (Pagos Yape a Repartidores)
            </h5>
            <div class="d-flex align-items-center gap-2">
                <button type="button" id="btnRecargarSolicitudes" class="btn btn-sm btn-outline-primary rounded-pill px-3 fw-bold" onclick="recargarSolicitudesRetiro(true);" title="Actualizar en tiempo real">
                    <i class="fa-solid fa-rotate" id="iconRecargarSolicitudes"></i> Actualizar
                </button>
                <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 rounded-pill fw-bold">
                    Tarifa: S/ 5.00 / entrega
                </span>
            </div>
        </div>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="bg-light">
                    <tr>
                        <th class="ps-4">Repartidor</th>
                        <th>Número Yape</th>
                        <th>Monto</th>
                        <th>Fecha y Hora</th>
                        <th>Estado</th>
                        <th class="text-end pe-4">Acción</th>
                    </tr>
                </thead>
                <tbody id="tbodySolicitudesRetiro">
                <c:choose>
                    <c:when test="${not empty solicitudesRetiro}">
                        <c:forEach var="sol" items="${solicitudesRetiro}">
                            <tr>
                                <td class="ps-4">
                                    <div class="fw-bold text-dark">${sol.nombre}</div>
                                    <div class="small text-muted">${sol.email}</div>
                                </td>
                                <td><span class="badge bg-light text-dark border px-2 py-1 fw-bold"><i class="fa-solid fa-mobile-screen me-1 text-primary"></i>${sol.telefonoYape}</span></td>
                                <td class="fw-bold text-success fs-6">S/ ${sol.monto}</td>
                                <td class="small text-muted">
                                    <div><i class="fa-regular fa-clock me-1"></i>Sol: ${sol.fechaSolicitud}</div>
                                    <c:if test="${not empty sol.fechaPago}">
                                        <div class="text-success"><i class="fa-solid fa-check me-1"></i>Pag: ${sol.fechaPago}</div>
                                    </c:if>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${sol.estado == 'PAGADO'}">
                                            <span class="badge bg-success text-white px-2 py-1"><i class="fa-solid fa-check me-1"></i>PAGADO</span>
                                            <c:if test="${not empty sol.codigoOperacion}">
                                                <div class="small text-muted mt-1">Op: ${sol.codigoOperacion}</div>
                                            </c:if>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-warning text-dark px-2 py-1"><i class="fa-solid fa-clock me-1"></i>PENDIENTE</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-end pe-4">
                                    <c:if test="${sol.estado == 'PENDIENTE'}">
                                        <button type="button" class="btn btn-sm btn-success rounded-pill px-3 fw-bold" onclick="abrirModalPagoYape(${sol.id}, '${sol.nombre}', '${sol.telefonoYape}', ${sol.monto});">
                                            <i class="fa-solid fa-check-double me-1"></i> Marcar Pagado
                                        </button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="6" class="text-center py-4 text-muted">No hay solicitudes de retiro pendientes.</td>
                        </tr>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Modal Emergente Confirmar Pago Yape -->
    <div class="modal fade" id="modalConfirmarPagoYape" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 18px;">
                <div class="modal-header border-bottom">
                    <h5 class="modal-title fw-bold"><i class="fa-solid fa-money-bill-transfer text-success me-2"></i>Confirmar Pago Yape</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="pagoYapeSolId">
                    <div class="p-3 rounded-3 bg-light border mb-3">
                        <div class="small text-muted">Repartidor: <strong id="pagoYapeNombre" class="text-dark"></strong></div>
                        <div class="small text-muted">Número Yape: <strong id="pagoYapeTel" class="text-primary"></strong></div>
                        <div class="fs-5 fw-bold text-success mt-1">Monto a pagar: S/ <span id="pagoYapeMonto"></span></div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold small">N° de operación Yape (opcional)</label>
                        <input type="text" class="form-control" id="pagoYapeCodigoOp" placeholder="Ej. 00123456">
                    </div>
                    <button type="button" class="btn btn-success w-100 rounded-pill fw-bold py-2" onclick="confirmarPagoYape();">
                        <i class="fa-solid fa-check-double me-1"></i> Confirmar y Notificar al Repartidor
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
    function abrirModalPagoYape(id, nombre, tel, monto) {
        document.getElementById('pagoYapeSolId').value = id;
        document.getElementById('pagoYapeNombre').textContent = nombre;
        document.getElementById('pagoYapeTel').textContent = tel;
        document.getElementById('pagoYapeMonto').textContent = Number(monto).toFixed(2);
        document.getElementById('pagoYapeCodigoOp').value = '';
        new bootstrap.Modal(document.getElementById('modalConfirmarPagoYape')).show();
    }
    function confirmarPagoYape() {
        var id = document.getElementById('pagoYapeSolId').value;
        var op = document.getElementById('pagoYapeCodigoOp').value.trim();
        var token = '${sessionScope.csrf}';
        fetch('${pageContext.request.contextPath}/repartidores', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8',
                'X-CSRF-TOKEN': token
            },
            body: 'accion=marcarPagado&id=' + id + '&codigoOperacion=' + encodeURIComponent(op) + '&_csrf=' + encodeURIComponent(token)
        })
        .then(function(r) { return r.json(); })
        .then(function(data) {
            var m = bootstrap.Modal.getInstance(document.getElementById('modalConfirmarPagoYape'));
            if (m) m.hide();
            recargarSolicitudesRetiro(true);
        });
    }
    function recargarSolicitudesRetiro(animar) {
        var icon = document.getElementById('iconRecargarSolicitudes');
        if (animar && icon) icon.classList.add('fa-spin');
        recargarEstadosConexion();
        fetch('${pageContext.request.contextPath}/repartidores?formato=solicitudesJson')
        .then(function(r) { return r.json(); })
        .then(function(list) {
            var tbody = document.getElementById('tbodySolicitudesRetiro');
            if (!tbody) return;
            if (!list || list.length === 0) {
                tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-muted">No hay solicitudes de retiro pendientes.</td></tr>';
                return;
            }
            tbody.innerHTML = list.map(function(s) {
                var estadoHtml = s.estado === 'PAGADO'
                    ? '<span class="badge bg-success text-white px-2 py-1"><i class="fa-solid fa-check me-1"></i>PAGADO</span>' + (s.codigoOperacion ? '<div class="small text-muted mt-1">Op: ' + s.codigoOperacion + '</div>' : '')
                    : '<span class="badge bg-warning text-dark px-2 py-1"><i class="fa-solid fa-clock me-1"></i>PENDIENTE</span>';
                var fechaHtml = '<div><i class="fa-regular fa-clock me-1"></i>Sol: ' + s.fechaSolicitud + '</div>' + (s.fechaPago ? '<div class="text-success"><i class="fa-solid fa-check me-1"></i>Pag: ' + s.fechaPago + '</div>' : '');
                var btnHtml = s.estado === 'PENDIENTE'
                    ? '<button type="button" class="btn btn-sm btn-success rounded-pill px-3 fw-bold" onclick="abrirModalPagoYape(' + s.id + ', \'' + s.nombre.replace(/'/g, "\\'") + '\', \'' + s.telefonoYape + '\', ' + s.monto + ');"><i class="fa-solid fa-check-double me-1"></i> Marcar Pagado</button>'
                    : '';
                return '<tr>'
                    + '<td class="ps-4"><div class="fw-bold text-dark">' + s.nombre + '</div><div class="small text-muted">' + s.email + '</div></td>'
                    + '<td><span class="badge bg-light text-dark border px-2 py-1 fw-bold"><i class="fa-solid fa-mobile-screen me-1 text-primary"></i>' + s.telefonoYape + '</span></td>'
                    + '<td class="fw-bold text-success fs-6">S/ ' + Number(s.monto).toFixed(2) + '</td>'
                    + '<td class="small text-muted">' + fechaHtml + '</td>'
                    + '<td>' + estadoHtml + '</td>'
                    + '<td class="text-end pe-4">' + btnHtml + '</td>'
                    + '</tr>';
            }).join('');
        })
        .finally(function() {
            if (icon) setTimeout(function() { icon.classList.remove('fa-spin'); }, 400);
        });
    }
    function recargarEstadosConexion() {
        fetch('${pageContext.request.contextPath}/repartidores?formato=estadosConexionJson')
        .then(function(r) { return r.json(); })
        .then(function(map) {
            var pills = document.querySelectorAll('[data-rep-email]');
            var conectadosCount = 0;
            pills.forEach(function(pill) {
                var email = pill.getAttribute('data-rep-email') || '';
                var on = map[email] === true;
                if (on) {
                    conectadosCount++;
                    pill.className = 'status-pill online';
                    pill.removeAttribute('style');
                    pill.innerHTML = '<i class="fa-solid fa-circle" style="font-size: 7px;"></i> Conectado';
                } else {
                    pill.className = 'status-pill offline';
                    pill.setAttribute('style', 'background:#fef2f2;color:#dc2626;border:1px solid #fecaca;');
                    pill.innerHTML = '<i class="fa-solid fa-circle" style="font-size: 7px;"></i> Desconectado';
                }
            });
            var cntEl = document.getElementById('txtRepartidoresConectados');
            if (cntEl) cntEl.textContent = conectadosCount + ' Conectado(s)';
        })
        .catch(function() {});
    }
    setInterval(function() { recargarSolicitudesRetiro(false); recargarEstadosConexion(); }, 6000);
    </script>

</div>

<!-- =======================================================================
     SECCIÓN 2: LOGÍSTICA DE DELIVERY & ALGORITMOS (TIPO RAPPI)
     ======================================================================= -->
<div id="vistaLogisticaDelivery" style="display: none;">
    
    <!-- Barra informativa de Algoritmos y Reglas Logísticas -->
    <div class="row g-3 mb-4">
        <div class="col-12 col-md-4">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-start gap-3">
                    <div class="p-2 rounded-3 bg-primary-subtle text-primary fs-5">
                        <i class="fa-solid fa-network-wired"></i>
                    </div>
                    <div>
                        <h6 class="fw-bold text-dark mb-1">API de Asignación Inteligente</h6>
                        <p class="small text-muted mb-0">Calcula la cercanía de los repartidores al restaurante, su tipo de transporte (moto vs. bici) y la carga de trabajo en milisegundos.</p>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-12 col-md-4">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-start gap-3">
                    <div class="p-2 rounded-3 bg-success-subtle text-success fs-5">
                        <i class="fa-solid fa-map-location-dot"></i>
                    </div>
                    <div>
                        <h6 class="fw-bold text-dark mb-1">Google Maps Platform & ETA</h6>
                        <p class="small text-muted mb-0">Rutas dinámicas considerando tráfico en Huancayo y cálculo de distancia real entre restaurante y cliente.</p>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-12 col-md-4">
            <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
                <div class="d-flex align-items-start gap-3">
                    <div class="p-2 rounded-3 bg-warning-subtle text-dark fs-5">
                        <i class="fa-solid fa-shield-halved"></i>
                    </div>
                    <div>
                        <h6 class="fw-bold text-dark mb-1">Código PIN de Verificación</h6>
                        <p class="small text-muted mb-0">Garantía antifraude: el cliente recibe un código de 4 dígitos que el repartidor debe ingresar para completar la entrega.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Lista de Pedidos en Despacho / Delivery Real -->
    <div class="card border-0 shadow-sm rounded-4 bg-white p-4 mb-4">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
            <div>
                <h5 class="fw-bold text-dark mb-1"><i class="fa-solid fa-motorcycle text-primary me-2"></i>Pedidos Activos en Despacho & Ruta</h5>
                <p class="text-muted small mb-0">Pedidos de restaurantes, Pedidos Dobles y Rappi Favores sincronizados con la Base de Datos</p>
            </div>
            <span class="badge bg-light text-dark border px-3 py-2 fw-semibold">
                <i class="fa-solid fa-circle text-success me-1" style="font-size: 8px;"></i>Sincronización en Tiempo Real
            </span>
        </div>

        <div class="row g-3">
            <c:forEach var="p" items="${pedidosDelivery}">
                <div class="col-12 col-lg-6 col-xl-4">
                    <div class="dispatch-order-card h-100 d-flex flex-direction-column justify-content-between">
                        <div>
                            <!-- Header de la tarjeta del pedido -->
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <div>
                                    <span class="badge bg-dark text-white px-2 py-1 fw-bold fs-6" style="border-radius: 8px;">${p.numero}</span>
                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle ms-1">${p.tipoServicio}</span>
                                </div>
                                <span class="badge ${p.estado == 'entregado' ? 'bg-success' : (p.estado == 'camino' ? 'bg-primary' : 'bg-warning text-dark')} px-2 py-1">
                                    <i class="fa-solid fa-circle me-1" style="font-size: 7px;"></i>${p.estado}
                                </span>
                            </div>

                            <!-- Origen / Restaurante -->
                            <div class="mb-2 p-2 rounded-3 bg-light">
                                <small class="text-muted d-block fw-bold text-uppercase" style="font-size: 10.5px;">Punto de Recojo (Restaurante)</small>
                                <strong class="text-dark d-block"><i class="fa-solid fa-store text-primary me-1"></i>${p.restauranteNombre}</strong>
                            </div>

                            <!-- Destino / Cliente -->
                            <div class="mb-2 p-2 rounded-3" style="background: #eff6ff;">
                                <small class="text-muted d-block fw-bold text-uppercase" style="font-size: 10.5px;">Punto de Entrega (Cliente)</small>
                                <strong class="text-dark d-block"><i class="fa-solid fa-user text-primary me-1"></i>${p.cliente}</strong>
                                <small class="text-muted d-block"><i class="fa-solid fa-location-dot text-danger me-1"></i>${p.ubicacion}</small>
                            </div>

                            <!-- Productos -->
                            <p class="text-dark small mb-3"><strong>Detalle:</strong> ${p.productosResumen}</p>
                        </div>

                        <!-- Métricas de Pago, Distancia y Código PIN -->
                        <div class="border-top pt-3">
                            <div class="row g-2 text-center mb-3">
                                <div class="col-4">
                                    <div class="p-1 rounded bg-light">
                                        <small class="text-muted d-block" style="font-size: 10.5px;">Distancia</small>
                                        <strong class="text-dark">${p.distanciaKm} km</strong>
                                    </div>
                                </div>
                                <div class="col-4">
                                    <div class="p-1 rounded bg-light">
                                        <small class="text-muted d-block" style="font-size: 10.5px;">Ganancia Rep.</small>
                                        <strong class="text-success">S/ ${p.gananciaRepartidor}</strong>
                                    </div>
                                </div>
                                <div class="col-4">
                                    <div class="p-1 rounded bg-primary-subtle text-primary border border-primary-subtle">
                                        <small class="d-block" style="font-size: 10.5px;">Código PIN</small>
                                        <strong>${p.codigoEntrega}</strong>
                                    </div>
                                </div>
                            </div>

                            <!-- Acciones de Gestión de Entrega -->
                            <div class="d-flex gap-2">
                                <c:choose>
                                    <c:when test="${p.estado == 'listo'}">
                                        <button type="button" class="btn btn-sm btn-primary w-100 fw-bold" onclick="marcarPedidoEnCamino(${p.id})">
                                            <i class="fa-solid fa-motorcycle me-1"></i>Aceptar y Asignar
                                        </button>
                                    </c:when>
                                    <c:when test="${p.estado == 'camino'}">
                                        <button type="button" class="btn btn-sm btn-success w-100 fw-bold" onclick="solicitarCodigoParaEntregar(${p.id}, '${p.codigoEntrega}')">
                                            <i class="fa-solid fa-check-double me-1"></i>Verificar Código PIN
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <button type="button" class="btn btn-sm btn-outline-success w-100 fw-bold" disabled>
                                            <i class="fa-solid fa-circle-check me-1"></i>Entrega Completada
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

</div>

<!-- Modal para ver Ficha Completa del Repartidor -->
<div class="modal fade" id="modalFichaRepartidor" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 20px; overflow: hidden;">
            <div class="modal-header text-white" style="background: #03081F; padding: 20px 26px;">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center bg-white text-dark fw-bold" style="width: 44px; height: 44px; font-size: 18px;">
                        <i class="fa-solid fa-id-card text-primary"></i>
                    </div>
                    <div>
                        <h5 class="modal-title fw-bold mb-0 text-white">Repartidor #<span id="modalFichaId">-</span> · <span id="modalFichaNombre">Ficha</span></h5>
                        <small class="text-white-50">Fastorder Pe · Expediente Oficial de Postulación</small>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body p-4" style="background: #f8fafc; font-family: 'Plus Jakarta Sans', sans-serif;">
                
                <!-- Status Badge -->
                <div class="alert alert-success d-flex align-items-center justify-content-between p-3 mb-4 rounded-3 border-0 shadow-sm" style="background: #ecfdf5; color: #065f46;">
                    <div class="d-flex align-items-center gap-2">
                        <i class="fa-solid fa-circle-check fs-5 text-success"></i>
                        <div>
                            <strong class="d-block" style="font-size: 14px;">Postulación Aprobada · Doble Rol Activo</strong>
                            <span style="font-size: 12.5px;">Esta cuenta cuenta con permisos completos como <strong>Cliente</strong> y <strong>Repartidor</strong> en Fastorder Pe.</span>
                        </div>
                    </div>
                    <span class="badge bg-success px-3 py-2" id="modalFichaFecha">Fecha y Hora</span>
                </div>

                <div class="row g-3">
                    <!-- Sección 1: Datos Personales -->
                    <div class="col-12">
                        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white">
                            <h6 class="fw-bold text-dark border-bottom pb-2 mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-user text-primary"></i>1. Datos Personales y Mayoría de Edad
                            </h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Nombre Completo</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaNombreCompleto">-</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Correo Electrónico (Google)</label>
                                    <p class="fw-bold mb-0 text-primary" id="modalFichaEmail">-</p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Teléfono WhatsApp</label>
                                    <div class="d-flex align-items-center gap-2">
                                        <p class="fw-bold mb-0 text-dark" id="modalFichaTelefono">-</p>
                                        <span id="badgeOperadorFicha" class="d-inline-flex align-items-center justify-content-center" style="display: none !important; border-radius: 9999px; transition: all 0.25s ease;"></span>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Edad</label>
                                    <p class="fw-bold mb-0 text-dark"><span id="modalFichaEdad">-</span> años</p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Documento de Identidad</label>
                                    <p class="fw-bold mb-0 text-dark"><span id="modalFichaTipoDoc">DNI</span>: <span id="modalFichaNumDoc">-</span></p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Sección 2: Vehículo y Documentos -->
                    <div class="col-12">
                        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white">
                            <h6 class="fw-bold text-dark border-bottom pb-2 mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-motorcycle text-primary"></i>2. Vehículo y Documentación Legal
                            </h6>
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Tipo de Vehículo</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaVehiculo">-</p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Licencia de Conducir</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaLicencia">-</p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">SOAT Vigente</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaSoat">-</p>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label text-muted small mb-1">Tarjeta de Propiedad / Placa</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaPlaca">-</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Sección 3: Datos de Pago -->
                    <div class="col-12">
                        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white">
                            <h6 class="fw-bold text-dark border-bottom pb-2 mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-money-bill-transfer text-primary"></i>3. Datos Financieros para Cobro de Ganancias
                            </h6>
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Banco Registrado</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaBanco">-</p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Cuenta Bancaria</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaCuentaBancaria">-</p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Número Yape / Plin</label>
                                    <p class="fw-bold mb-0 text-success" id="modalFichaYape">-</p>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label text-muted small mb-1">Método de Pago Preferido</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaMetodoPago">Yape / Plin</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
            <div class="modal-footer bg-white border-0 py-3">
                <button type="button" class="btn btn-secondary px-4 rounded-pill" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<script>
    function cambiarVistaModulo(vista) {
        var vRep = document.getElementById('vistaRepartidoresRegistrados');
        var vLog = document.getElementById('vistaLogisticaDelivery');
        var bRep = document.getElementById('btnTabRepartidores');
        var bLog = document.getElementById('btnTabLogistica');

        if (vista === 'logistica') {
            vRep.style.display = 'none';
            vLog.style.display = 'block';
            bRep.classList.remove('active');
            bLog.classList.add('active');
        } else {
            vRep.style.display = 'block';
            vLog.style.display = 'none';
            bRep.classList.add('active');
            bLog.classList.remove('active');
        }
    }

    function inicializarTablaRepartidores() {
        if ($.fn.DataTable.isDataTable("#tablaRepartidoresAdmin")) {
            $("#tablaRepartidoresAdmin").DataTable().destroy();
        }
        $("#tablaRepartidoresAdmin").DataTable({
            language: DATATABLES_ES,
            pageLength: 10,
            lengthMenu: [10, 25, 50],
            responsive: true,
            autoWidth: false,
            order: [[0, "asc"]],
            columnDefs: [
                { orderable: false, targets: [9] }
            ]
        });
    }

    function renderizarBadgeOperador(celular, elementId) {
        var el = document.getElementById(elementId);
        if (!el) return;
        var cel = (celular || '').replace(/\D/g, '');
        if (cel.length !== 9 || !cel.startsWith('9')) {
            el.style.display = 'none';
            el.innerHTML = '';
            return;
        }
        var pref = parseInt(cel.substring(0, 3), 10);
        var operador = "Bitel";
        var logoHtml = '<img src="${ctx}/assets/images/bitel-edited.svg" alt="Bitel" style="height: 14px; max-width: 58px; object-fit: contain; filter: drop-shadow(0 1px 1px rgba(0,0,0,0.1));">';
        var bgRgb = "rgb(255, 235, 59)";
        var borderRgb = "rgb(253, 216, 53)";
        var shadowRgb = "rgba(255, 235, 59, 0.45)";

        if ((pref >= 986 && pref <= 989) || (pref >= 991 && pref <= 994) || (pref >= 940 && pref <= 944) || pref === 997 || pref === 987) {
            operador = "Claro";
            logoHtml = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 298.15 106.95" style="height: 14px; width: auto; filter: drop-shadow(0 1px 1px rgba(0,0,0,0.1));"><path d="M219.01 0h13.41v35.01h-13.41zM35.94 35.01c16.56 0 30.5 11.2 34.67 26.43H55.9c-3.55-7.45-11.16-12.59-19.96-12.59-12.21 0-22.1 9.89-22.1 22.1s9.9 22.1 22.1 22.1c8.8 0 16.41-5.15 19.96-12.6h14.71c-4.17 15.24-18.11 26.43-34.67 26.43C16.09 106.89 0 90.8 0 70.95s16.09-35.94 35.94-35.94m184.29 13.8c16.06 0 29.07 13.01 29.07 29.07s-13.01 29.07-29.07 29.07-29.07-13.01-29.07-29.07 13.01-29.07 29.07-29.07m0 44.37c8.45 0 15.3-6.85 15.3-15.3s-6.85-15.3-15.3-15.3-15.3 6.85-15.3 15.3 6.85 15.3 15.3 15.3M77.88 106.89V34.97H91.8v71.92zM133.64 79c-.92.58-1.85 1.05-2.8 1.43-.92.34-2.19.66-3.82.97l-3.26.61c-3.06.54-5.25 1.21-6.57 1.99-2.24 1.32-3.36 3.38-3.36 6.16q0 3.72 2.04 5.4c1.39 1.09 3.07 1.63 5.04 1.63 3.12 0 5.99-.92 8.61-2.75 2.65-1.83 4.02-5.18 4.13-10.03v-5.4Zm-8.81-6.77c2.68-.34 4.6-.76 5.76-1.27 2.07-.88 3.1-2.26 3.11-4.13 0-2.27-.8-3.84-2.39-4.69q-2.34-1.32-6.93-1.32c-3.43 0-5.86.85-7.28 2.55-1.02 1.26-1.7 2.95-2.04 5.09h-14.01c.31-4.85 1.66-8.84 4.07-11.97 3.84-4.89 10.42-7.33 19.76-7.33 6.08 0 11.48 1.21 16.2 3.62q7.08 3.615 7.08 13.65l-.06 40.47h-13.87l-.02-5.65s-6.49 5.65-18.07 5.65c-5.03 0-8.09-.94-11.39-3.79-3.26-2.89-4.89-6.61-4.89-11.87q0-10.245 7.89-14.82c2.89-1.66 6.52-2.85 12.13-3.57l4.94-.61Zm46.67 34.66h-13.92V51.67l13.33-.02v7.27c2.7-3.63 6.97-6.98 9.95-8.18a24.3 24.3 0 0 1 5.35-1.45c1.43-.21 3.72-.19 3.72-.19l.03 14.01-2.55-.17-1.71-.05c-5.79 0-10.63 4.21-12.6 7.94-1.1 2.11-1.66 5.37-1.66 9.79l.05 26.27Zm91.6-30.91V62.51h35.04v13.47zm16.34-70.12 9.58 9.58-34.36 34.36-9.58-9.58z" fill="#ffffff" fill-rule="evenodd"/></svg>';
            bgRgb = "rgb(228, 4, 20)";
            borderRgb = "rgb(198, 3, 17)";
            shadowRgb = "rgba(228, 4, 20, 0.4)";
        } else if ((pref >= 995 && pref <= 999) || (pref >= 980 && pref <= 981) || pref === 985 || (pref >= 971 && pref <= 975) || pref === 990) {
            operador = "Movistar";
            logoHtml = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" style="height: 15px; width: auto; filter: drop-shadow(0 1px 1px rgba(0,0,0,0.1));"><path d="M4.512 5.187c-1.113.018-3.165.567-4.102 4.401-.409 1.67-.567 3.413-.217 5.485.322 1.912.893 3.562 1.278 4.471.132.314.339.64.498.842.456.579 1.217.542 1.536.384.348-.172.748-.586.605-1.534-.07-.458-.272-1.127-.386-1.499-.349-1.141-.814-2.518-.854-3.5-.054-1.311.463-1.483.806-1.56.576-.126 1.06.508 1.52 1.303.548.949 1.488 2.63 2.255 3.915.692 1.16 1.97 2.401 4.02 2.316 2.091-.087 3.633-.886 4.427-3.402.594-1.882.999-3.289 1.651-4.729.75-1.657 1.75-2.543 2.592-2.272.782.25.977 1.016.986 2.14.009.996-.107 2.093-.196 2.898-.032.293-.09.881-.066 1.207.047.643.325 1.284 1.046 1.386.77.109 1.387-.506 1.633-1.25.098-.293.18-.742.225-1.06.226-1.608.284-2.689.183-4.333-.12-1.924-.495-3.678-1.152-5.196-.627-1.452-1.635-2.382-2.927-2.464-1.43-.091-3.072.86-3.934 2.704-.793 1.7-1.428 3.444-1.814 4.336-.39.903-.965 1.459-1.847 1.552-1.08.114-2.01-.67-2.692-1.79-.593-.975-1.77-2.832-2.4-3.456-.592-.584-1.267-1.317-2.674-1.295z" fill="#ffffff"></path></svg>';
            bgRgb = "rgb(1, 157, 244)";
            borderRgb = "rgb(1, 140, 220)";
            shadowRgb = "rgba(1, 157, 244, 0.4)";
        } else if ((pref >= 982 && pref <= 984) || (pref >= 945 && pref <= 949) || (pref >= 960 && pref <= 963)) {
            operador = "Entel";
            logoHtml = '<img src="${ctx}/assets/images/logo-entel-header.png" alt="Entel" style="height: 14px; max-width: 58px; object-fit: contain; filter: brightness(0) invert(1);">';
            bgRgb = "rgb(0, 47, 108)";
            borderRgb = "rgb(0, 36, 84)";
            shadowRgb = "rgba(0, 47, 108, 0.4)";
        }

        el.style.display = 'inline-flex';
        el.style.alignItems = 'center';
        el.style.justifyContent = 'center';
        el.style.background = bgRgb;
        el.style.border = '1px solid ' + borderRgb;
        el.style.boxShadow = '0 3px 8px ' + shadowRgb;
        el.style.padding = '4px 10px';
        el.style.borderRadius = '9999px';
        el.title = 'Operador detectado: ' + operador;
        el.innerHTML = logoHtml;
    }

    function abrirFichaRepartidor(data) {
        if (!data) return;
        document.getElementById('modalFichaId').innerText = data.idPostulacion || '1';
        document.getElementById('modalFichaNombre').innerText = data.nombreCompleto || (data.nombres + " " + data.apellidos);
        document.getElementById('modalFichaNombreCompleto').innerText = data.nombreCompleto || (data.nombres + " " + data.apellidos);
        document.getElementById('modalFichaEmail').innerText = data.email || "-";
        document.getElementById('modalFichaTelefono').innerText = data.telefono || "-";
        renderizarBadgeOperador(data.telefono, 'badgeOperadorFicha');
        document.getElementById('modalFichaEdad').innerText = data.edad || "-";
        document.getElementById('modalFichaTipoDoc').innerText = data.tipoDocumento || "DNI";
        document.getElementById('modalFichaNumDoc').innerText = data.numeroDocumento || "-";
        document.getElementById('modalFichaVehiculo').innerText = data.tipoVehiculo || "-";
        document.getElementById('modalFichaLicencia').innerText = data.licenciaConducir || (data.tipoVehiculo === 'Bicicleta' ? 'No requerida (Bicicleta)' : '-');
        document.getElementById('modalFichaSoat').innerText = data.soatVigente || (data.tipoVehiculo === 'Bicicleta' ? 'No requerida (Bicicleta)' : '-');
        document.getElementById('modalFichaPlaca').innerText = data.tarjetaPropiedadPlaca || (data.tipoVehiculo === 'Bicicleta' ? 'No aplica (Bicicleta)' : '-');
        document.getElementById('modalFichaBanco').innerText = data.bancoNombre || "-";
        document.getElementById('modalFichaCuentaBancaria').innerText = data.cuentaBancaria || "-";
        document.getElementById('modalFichaYape').innerText = data.numeroYapePlin || data.telefono || "-";
        document.getElementById('modalFichaMetodoPago').innerText = data.metodoPagoPreferido || "Yape / Plin";
        
        var fechaStr = data.fecha ? (data.fecha + " " + (data.hora || "")) : (data.fechaRegistro || "Hoy");
        document.getElementById('modalFichaFecha').innerText = "Registrado: " + fechaStr;

        var modal = new bootstrap.Modal(document.getElementById('modalFichaRepartidor'));
        modal.show();
    }

    function marcarPedidoEnCamino(idPedido) {
        if (!confirm('¿Deseas asignar y despachar este pedido con el algoritmo automático al repartidor más cercano?')) return;
        
        var params = new URLSearchParams();
        params.append('accion', 'cambiarEstado');
        params.append('id', idPedido);
        params.append('nuevoEstado', 'camino');
        params.append('nuevoEstadoPago', 'Pagado');
        params.append('nuevoMetodoPago', 'Yape');

        fetch('${ctx}/repartidor', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: params.toString()
        })
        .then(function(r) { return r.json(); })
        .then(function(res) {
            if (res.ok) {
                alert('¡Pedido asignado exitosamente al repartidor!');
                window.location.reload();
            } else {
                alert('No se pudo actualizar: ' + (res.mensaje || 'Error desconocido'));
            }
        })
        .catch(function(e) {
            alert('Error al contactar al servidor: ' + e.message);
        });
    }

    function solicitarCodigoParaEntregar(idPedido, codigoCorrecto) {
        var cod = prompt('Ingresa el CÓDIGO PIN DE 4 DÍGITOS proporcionado por el cliente para completar la entrega:\n(Código de prueba: ' + codigoCorrecto + ')');
        if (!cod) return;

        var params = new URLSearchParams();
        params.append('accion', 'cambiarEstado');
        params.append('id', idPedido);
        params.append('nuevoEstado', 'entregado');
        params.append('codigoEntrega', cod);

        fetch('${ctx}/repartidor', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: params.toString()
        })
        .then(function(r) { return r.json(); })
        .then(function(res) {
            if (res.ok) {
                alert('¡Entrega completada y verificada exitosamente!');
                window.location.reload();
            } else {
                alert(res.mensaje || 'Código inválido');
            }
        })
        .catch(function(e) {
            alert('Error al contactar al servidor: ' + e.message);
        });
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", inicializarTablaRepartidores);
    } else {
        inicializarTablaRepartidores();
    }
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
