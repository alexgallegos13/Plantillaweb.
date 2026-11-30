<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="dashboard" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
    <div>
        <h3 class="page-title d-flex align-items-center mb-1" style="font-size: 26px; font-weight: 800; color: #0f172a; letter-spacing: -0.5px;">
            <span class="d-inline-flex align-items-center justify-content-center me-2.5" style="width: 44px; height: 44px; border-radius: 14px; background: linear-gradient(135deg, #0052FF 0%, #3B82F6 100%); color: #ffffff; box-shadow: 0 6px 16px rgba(0, 82, 255, 0.28);">
                <span class="material-symbols-rounded" style="font-size: 26px;">dashboard</span>
            </span>
            Panel de Control (Dashboard)
        </h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0" style="font-size: 13px;">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard" class="text-decoration-none fw-semibold" style="color: #64748b;"><i class="fa-solid fa-house me-1"></i>Inicio</a></li>
                <li class="breadcrumb-item active fw-bold text-primary" aria-current="page">Dashboard General</li>
            </ol>
        </nav>
    </div>
    <div class="d-flex align-items-center gap-2">
        <span class="badge d-inline-flex align-items-center gap-2 px-3 py-2 rounded-pill shadow-xs" style="background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0; font-size: 13px; font-weight: 700;">
            <span class="spinner-grow spinner-grow-sm text-success" role="status" style="width: 9px; height: 9px;"></span>
            Sistema en Línea
        </span>
    </div>
</div>

<!-- Tarjetas Resumen de Operaciones: Estilo Ejecutivo Moderno con Material Symbols -->
<div class="row g-3 mb-4">
    <!-- 1. Total de Pedidos -->
    <div class="col-12 col-sm-6 col-xl">
        <a href="${ctx}/cajero" class="text-decoration-none">
            <div class="card h-100 border-0 shadow-sm card-indicador-hover" style="border-radius: 20px; background: #ffffff; transition: all 0.25s ease; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
                <div class="card-body p-3.5 d-flex align-items-center gap-3">
                    <div class="rounded-4 d-flex align-items-center justify-content-center flex-shrink-0" style="width: 58px; height: 58px; background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%); color: #1d4ed8; border: 1px solid #bfdbfe;">
                        <span class="material-symbols-rounded" style="font-size: 30px;">shopping_bag</span>
                    </div>
                    <div>
                        <span class="text-muted d-block fw-semibold" style="font-size: 12.5px; text-transform: uppercase; letter-spacing: 0.5px;">Total de Pedidos</span>
                        <strong style="font-size: 26px; font-weight: 800; color: #0f172a; line-height: 1.1;"><c:out value="${totalPedidos}" /></strong>
                    </div>
                </div>
            </div>
        </a>
    </div>

    <!-- 2. Usuarios Activos -->
    <div class="col-12 col-sm-6 col-xl">
        <a href="${ctx}/usuarios" class="text-decoration-none">
            <div class="card h-100 border-0 shadow-sm card-indicador-hover" style="border-radius: 20px; background: #ffffff; transition: all 0.25s ease; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
                <div class="card-body p-3.5 d-flex align-items-center gap-3">
                    <div class="rounded-4 d-flex align-items-center justify-content-center flex-shrink-0" style="width: 58px; height: 58px; background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%); color: #15803d; border: 1px solid #bbf7d0;">
                        <span class="material-symbols-rounded" style="font-size: 30px;">group</span>
                    </div>
                    <div>
                        <span class="text-muted d-block fw-semibold" style="font-size: 12.5px; text-transform: uppercase; letter-spacing: 0.5px;">Usuarios Activos</span>
                        <strong style="font-size: 26px; font-weight: 800; color: #0f172a; line-height: 1.1;"><c:out value="${totalUsuarios}" /></strong>
                    </div>
                </div>
            </div>
        </a>
    </div>

    <!-- 3. En Cocina -->
    <div class="col-12 col-sm-6 col-xl">
        <a href="${ctx}/pedidos" class="text-decoration-none">
            <div class="card h-100 border-0 shadow-sm card-indicador-hover" style="border-radius: 20px; background: #ffffff; transition: all 0.25s ease; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
                <div class="card-body p-3.5 d-flex align-items-center gap-3">
                    <div class="rounded-4 d-flex align-items-center justify-content-center flex-shrink-0" style="width: 58px; height: 58px; background: linear-gradient(135deg, #fffbeb 0%, #fef3c7 100%); color: #b45309; border: 1px solid #fde68a;">
                        <span class="material-symbols-rounded" style="font-size: 30px;">soup_kitchen</span>
                    </div>
                    <div>
                        <span class="text-muted d-block fw-semibold" style="font-size: 12.5px; text-transform: uppercase; letter-spacing: 0.5px;">En Cocina</span>
                        <strong style="font-size: 26px; font-weight: 800; color: #0f172a; line-height: 1.1;">
                            <c:set var="enCocina" value="0" />
                            <c:forEach var="p" items="${pedidos}">
                                <c:if test="${p.estado == 'espera' || p.estado == 'preparando'}">
                                    <c:set var="enCocina" value="${enCocina + 1}" />
                                </c:if>
                            </c:forEach>
                            ${enCocina}
                        </strong>
                    </div>
                </div>
            </div>
        </a>
    </div>

    <!-- 4. En Despacho / Delivery -->
    <div class="col-12 col-sm-6 col-xl">
        <a href="${ctx}/repartidores" class="text-decoration-none">
            <div class="card h-100 border-0 shadow-sm card-indicador-hover" style="border-radius: 20px; background: #ffffff; transition: all 0.25s ease; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
                <div class="card-body p-3.5 d-flex align-items-center gap-3">
                    <div class="rounded-4 d-flex align-items-center justify-content-center flex-shrink-0" style="width: 58px; height: 58px; background: linear-gradient(135deg, #faf5ff 0%, #f3e8ff 100%); color: #7e22ce; border: 1px solid #e9d5ff;">
                        <span class="material-symbols-rounded" style="font-size: 30px;">two_wheeler</span>
                    </div>
                    <div>
                        <span class="text-muted d-block fw-semibold" style="font-size: 12.5px; text-transform: uppercase; letter-spacing: 0.5px;">En Despacho / Delivery</span>
                        <strong style="font-size: 26px; font-weight: 800; color: #0f172a; line-height: 1.1;">
                            <c:set var="enDespacho" value="0" />
                            <c:forEach var="p" items="${pedidos}">
                                <c:if test="${p.estado == 'listo' || p.estado == 'camino' || p.estado == 'recogido'}">
                                    <c:set var="enDespacho" value="${enDespacho + 1}" />
                                </c:if>
                            </c:forEach>
                            ${enDespacho}
                        </strong>
                    </div>
                </div>
            </div>
        </a>
    </div>

    <!-- 5. Repartidores Fastorder Pe -->
    <div class="col-12 col-sm-6 col-xl">
        <a href="${ctx}/repartidores" class="text-decoration-none">
            <div class="card h-100 border-0 shadow-sm card-indicador-hover" style="border-radius: 20px; background: #ffffff; transition: all 0.25s ease; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
                <div class="card-body p-3.5 d-flex align-items-center gap-3">
                    <div class="rounded-4 d-flex align-items-center justify-content-center flex-shrink-0" style="width: 58px; height: 58px; background: linear-gradient(135deg, #e0f2fe 0%, #bae6fd 100%); color: #0284c7; border: 1px solid #7dd3fc;">
                        <span class="material-symbols-rounded" style="font-size: 30px;">badge</span>
                    </div>
                    <div>
                        <span class="text-muted d-block fw-semibold" style="font-size: 12.5px; text-transform: uppercase; letter-spacing: 0.5px;">Repartidores Fastorder</span>
                        <strong style="font-size: 26px; font-weight: 800; color: #0f172a; line-height: 1.1;"><c:out value="${totalRepartidoresPostulados}" /></strong>
                    </div>
                </div>
            </div>
        </a>
    </div>
</div>

<!-- Estilos rápidos para el hover de las tarjetas del Dashboard -->
<style>
    .card-indicador-hover:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 28px rgba(0, 82, 255, 0.12) !important;
        border: 1px solid #bfdbfe !important;
    }
</style>

<!-- =======================================================================
     SECCIÓN DE TABLAS OCULTA
     ======================================================================= -->
<div style="display: none;">
<div class="table-card mb-4">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-receipt text-primary me-2"></i>Pedidos de Clientes</span>
        <a href="${ctx}/cliente" target="_blank" class="btn btn-primary">
            <i class="fa-solid fa-arrow-up-right-from-square me-1"></i>Ver Carta Online
        </a>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaPedidosDashboard">
            <thead>
            <tr>
                <th>N°</th>
                <th>Foto</th>
                <th>Cliente</th>
                <th>Correo</th>
                <th>Dirección de Entrega</th>
                <th>Fecha y Hora</th>
                <th>Total (S/)</th>
                <th>Estado</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${pedidos}" varStatus="fila">
                <tr>
                    <td><strong><c:out value="${p.numero}" /></strong></td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty p.fotoCliente and fn:startsWith(p.fotoCliente, 'http')}">
                                <img src="${p.fotoCliente}" class="rounded-circle"
                                     width="36" height="36" style="object-fit: cover;" alt="Foto de ${fn:escapeXml(p.cliente)}"
                                     onerror="this.onerror=null;this.src='${ctx}/assets/images/users/avatar-1.jpg';">
                            </c:when>
                            <c:when test="${not empty p.fotoCliente}">
                                <img src="${ctx}/assets/images/usuarios/${p.fotoCliente}" class="rounded-circle"
                                     width="36" height="36" style="object-fit: cover;" alt="Foto de ${fn:escapeXml(p.cliente)}"
                                     onerror="this.onerror=null;this.src='${ctx}/assets/images/users/avatar-1.jpg';">
                            </c:when>
                            <c:otherwise>
                                <div class="rounded-circle d-flex align-items-center justify-content-center"
                                     style="width: 36px; height: 36px; background: #e0e7ff; color: #4338ca; font-weight: 800; font-size: 13px;">
                                    ${not empty p.cliente ? fn:substring(p.cliente, 0, 1) : 'C'}
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <strong style="color: #0f172a;"><c:out value="${p.cliente}" /></strong>
                        <c:if test="${not empty p.telefono}">
                            <small class="d-block text-muted"><i class="fa-brands fa-whatsapp text-success me-1"></i>${p.telefono}</small>
                        </c:if>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty p.emailCliente}">
                                <span class="text-muted"><c:out value="${p.emailCliente}" /></span>
                            </c:when>
                            <c:otherwise>
                                <span class="text-muted" style="font-style: italic;">Sin correo</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="max-width: 260px; font-size: 13px;">
                        <c:out value="${p.ubicacion}" />
                    </td>
                    <td style="white-space: nowrap; font-size: 13px;">
                        <i class="fa-regular fa-clock text-muted me-1"></i>${p.fechaHoraTexto}
                    </td>
                    <td>
                        <strong class="text-primary" style="font-size: 14px;">S/ ${p.total}</strong>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${p.estado == 'pago_pendiente' || p.estado == 'espera'}">
                                <span class="badge badge-warning" style="background:#fef3c7; color:#b45309; border: 1px solid #fde68a;">
                                    <i class="fa-solid fa-hourglass-start me-1"></i>Pendiente
                                </span>
                            </c:when>
                            <c:when test="${p.estado == 'preparando'}">
                                <span class="badge badge-info" style="background:#dbeafe; color:#1d4ed8; border: 1px solid #bfdbfe;">
                                    <i class="fa-solid fa-fire me-1"></i>En Cocina
                                </span>
                            </c:when>
                            <c:when test="${p.estado == 'listo' || p.estado == 'camino' || p.estado == 'recogido'}">
                                <span class="badge badge-primary" style="background:#e0e7ff; color:#4338ca; border: 1px solid #c7d2fe;">
                                    <i class="fa-solid fa-motorcycle me-1"></i>En despacho
                                </span>
                            </c:when>
                            <c:when test="${p.estado == 'entregado'}">
                                <span class="badge badge-success" style="background:#dcfce7; color:#15803d; border: 1px solid #bbf7d0;">
                                    <i class="fa-solid fa-check-double me-1"></i>Completado
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-secondary"><c:out value="${p.estado}" /></span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end">
                        <a href="${ctx}/cajero" class="btn btn-accion btn-accion-primary" title="Ver en Cajero">
                            <i class="fa-solid fa-receipt"></i>
                        </a>
                        <a href="${ctx}/pedidos" class="btn btn-accion btn-accion-secondary" title="Ver en Cocina">
                            <i class="fa-solid fa-utensils"></i>
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Tabla de Repartidores Registrados / Fichas de Postulación (Fastorder Pe) -->
<div class="table-card mb-4 shadow-sm border-0" id="seccionRepartidoresDashboard" style="border-radius: 18px; overflow: hidden; background: #ffffff; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
    <div class="table-header d-flex justify-content-between align-items-center flex-wrap gap-2 p-3 px-4" style="background: #ffffff; border-bottom: 1px solid #f1f5f9;">
        <span class="card-header-tabla fs-5 fw-bold text-dark d-flex align-items-center">
            <i class="fa-solid fa-motorcycle text-primary me-2"></i>Repartidores Registrados
            <span class="badge bg-primary-subtle text-primary ms-2 px-2.5 py-1 rounded-pill" style="font-size: 12px; font-weight: 700;">${totalRepartidoresPostulados} postulaciones</span>
        </span>
        <span class="text-muted small">Fichas técnicas y cumplimiento de requisitos para delivery</span>
    </div>
    <div class="table-responsive p-2">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaRepartidoresDashboard">
            <thead>
            <tr>
                <th style="width: 75px;">N°</th>
                <th>Repartidor</th>
                <th>Correo Electrónico</th>
                <th>Fecha de Registro</th>
                <th>Hora</th>
                <th>Vehículo</th>
                <th>Estado</th>
                <th class="text-end" style="width: 160px;">Acciones</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${not empty postulacionesRepartidor}">
                    <c:forEach var="r" items="${postulacionesRepartidor}">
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
                                <div>
                                    <span class="fw-semibold text-dark"><i class="fa-solid fa-envelope text-primary me-1"></i><c:out value="${r.email}" /></span>
                                </div>
                                <small class="text-muted"><i class="fa-solid fa-phone text-success me-1"></i><c:out value="${r.telefono}" /></small>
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
                                <span class="badge bg-success text-white py-1 px-2" style="font-size: 11px;">
                                    <i class="fa-solid fa-circle-check me-1"></i>Aprobado
                                </span>
                            </td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-outline-primary fw-bold d-inline-flex align-items-center gap-1 px-3 py-1 rounded-pill shadow-sm" 
                                        onclick='abrirFichaRepartidor(${r.toJson()});' title="Ver Más Información">
                                    <i class="fa-solid fa-circle-info"></i><span>Más información</span>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="8" class="text-center py-5 text-muted">
                            <i class="fa-solid fa-motorcycle fa-3x mb-3 d-block opacity-25"></i>
                            <h6 class="fw-bold text-dark">No hay repartidores registrados</h6>
                            <p class="small text-muted mb-0">Cuando un usuario se registre desde "Reparte con nosotros", aparecerá aquí automáticamente iniciando con el #1.</p>
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
</div> <!-- Fin de sección ocultada -->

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
                                    <label class="form-label text-muted small mb-1">Teléfono / WhatsApp</label>
                                    <div class="d-flex align-items-center gap-2">
                                        <p class="fw-bold mb-0 text-dark" id="modalFichaTelefono">-</p>
                                        <span id="badgeOperadorFicha" class="d-inline-flex align-items-center justify-content-center" style="display: none !important; border-radius: 9999px; transition: all 0.25s ease;"></span>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Edad Declarada</label>
                                    <p class="fw-bold mb-0 text-dark"><span id="modalFichaEdad">-</span> años <span class="badge bg-success-subtle text-success small ms-1">(Mínimo 18 años cumplidos)</span></p>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label text-muted small mb-1">Documento Vigente</label>
                                    <p class="fw-bold mb-0 text-dark"><span id="modalFichaTipoDoc">-</span>: <span id="modalFichaNumDoc">-</span></p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Sección 2: Transporte y Documentos Vehiculares -->
                    <div class="col-12">
                        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white">
                            <h6 class="fw-bold text-dark border-bottom pb-2 mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-motorcycle text-primary"></i>2. Vehículo y Documentos Operativos
                            </h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Tipo de Vehículo</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaVehiculo">-</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Tarjeta de Propiedad / Placa</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaPlaca">-</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Licencia de Conducir (MTC)</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaLicencia">No requerida (Bicicleta)</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">SOAT Vigente (APESEG)</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaSoat">No requerida (Bicicleta)</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Sección 3: Datos de Cobro y Ganancias -->
                    <div class="col-12">
                        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white">
                            <h6 class="fw-bold text-dark border-bottom pb-2 mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-wallet text-primary"></i>3. Método de Cobro y Ganancias Semanales
                            </h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Método de Pago Preferido</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaMetodoPago">Yape / Plin</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Número de Celular (Yape / Plin)</label>
                                    <p class="fw-bold mb-0 text-primary fs-6" id="modalFichaYape">-</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Banco Personal</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaBanco">-</p>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small mb-1">Cuenta Bancaria / CCI</label>
                                    <p class="fw-bold mb-0 text-dark" id="modalFichaCuentaBancaria">-</p>
                                </div>
                                <div class="col-12">
                                    <div class="p-2 rounded-3 bg-light border d-flex align-items-center gap-2 text-muted small">
                                        <i class="fa-solid fa-shield-halved text-success"></i>
                                        <span>Inscripción y validación de documentos confirmada en app <strong>PeyaRider</strong>.</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

            </div>
            <div class="modal-footer bg-white border-top p-3 d-flex justify-content-between">
                <span class="text-muted small">Fastorder Pe · Sistema Oficial de Repartidores</span>
                <button type="button" class="btn btn-secondary px-4 fw-bold" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<script>
    function inicializarTablasDashboard() {
        if ($.fn.DataTable.isDataTable("#tablaPedidosDashboard")) {
            $("#tablaPedidosDashboard").DataTable().destroy();
        }
        $("#tablaPedidosDashboard").DataTable({
            language: DATATABLES_ES,
            pageLength: 10,
            lengthMenu: [10, 25, 50, 100],
            responsive: true,
            autoWidth: false,
            order: [[0, "desc"]],
            columnDefs: [
                { orderable: false, targets: [1, 8] }
            ]
        });

        if ($.fn.DataTable.isDataTable("#tablaRepartidoresDashboard")) {
            $("#tablaRepartidoresDashboard").DataTable().destroy();
        }
        $("#tablaRepartidoresDashboard").DataTable({
            language: DATATABLES_ES,
            pageLength: 10,
            lengthMenu: [10, 25, 50],
            responsive: true,
            autoWidth: false,
            order: [[0, "asc"]],
            columnDefs: [
                { orderable: false, targets: [7] }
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

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", function() {
            inicializarTablasDashboard();
            verificarScrollHash();
        });
    } else {
        inicializarTablasDashboard();
        verificarScrollHash();
    }

    function verificarScrollHash() {
        if (window.location.hash) {
            var target = document.querySelector(window.location.hash);
            if (target) {
                setTimeout(function() {
                    target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                    target.style.transition = 'box-shadow 0.4s ease, border-color 0.4s ease';
                    target.style.boxShadow = '0 0 0 3px rgba(0, 82, 255, 0.35)';
                    setTimeout(function() {
                        target.style.boxShadow = '';
                    }, 2500);
                }, 200);
            }
        }
    }
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
