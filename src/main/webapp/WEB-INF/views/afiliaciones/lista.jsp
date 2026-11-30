<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="afiliaciones" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<!-- Estilos Avanzados para el Sistema de Gestión de Comercios y Negocios Afiliados -->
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
        text-decoration: none;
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
    .status-pill.pending {
        background: #fef3c7;
        color: #b45309;
    }
    .doc-mini-badge {
        font-size: 10.5px;
        padding: 3px 7px;
        border-radius: 6px;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 4px;
    }
    .doc-mini-badge.ready {
        background: #ecfdf5;
        color: #065f46;
        border: 1px solid #a7f3d0;
    }
    .doc-mini-badge.missing {
        background: #f8fafc;
        color: #94a3b8;
        border: 1px dashed #cbd5e1;
    }
</style>

<div class="page-header d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
    <div>
        <h3 class="page-title mb-1">Módulo de Afilia tu Negocio & Gestión Comercial</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Afilia tu Negocio</li>
            </ol>
        </nav>
    </div>
    
    <!-- Pestañas de Navegación del Módulo -->
    <div class="d-flex align-items-center gap-2 flex-wrap">
        <button type="button" class="delivery-tab-btn active" id="btnTabNegocios">
            <i class="fa-solid fa-store"></i>
            <span>Negocios Registrados (${totalNegocios})</span>
        </button>
        <a href="${ctx}/cliente#business-portal" target="_blank" class="delivery-tab-btn" title="Ir al Portal de Tiendas">
            <i class="fa-solid fa-arrow-up-right-from-square"></i>
            <span>Portal de Tiendas</span>
        </a>
        <a href="${ctx}/cliente#afiliar-negocio" target="_blank" class="delivery-tab-btn" title="Formulario de Afiliación">
            <i class="fa-solid fa-circle-plus text-primary"></i>
            <span>Afiliar Nueva Tienda</span>
        </a>
    </div>
</div>

<!-- =======================================================================
     SECCIÓN 1: MÉTRICAS RESUMEN DE NEGOCIOS AFILIADOS
     ======================================================================= -->
<div class="row g-3 mb-4">
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
            <div class="d-flex align-items-center gap-3">
                <div class="rounded-circle d-flex align-items-center justify-content-center text-white" style="width: 48px; height: 48px; font-size: 20px; background: #0052ff;">
                    <i class="fa-solid fa-store"></i>
                </div>
                <div>
                    <span class="text-muted small fw-semibold d-block">Total Negocios Afiliados</span>
                    <h4 class="fw-bold text-dark mb-0">${totalNegocios}</h4>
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
                    <span class="text-muted small fw-semibold d-block">Tiendas Activas</span>
                    <h4 class="fw-bold text-success mb-0">${totalActivos} Activos</h4>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
            <div class="d-flex align-items-center gap-3">
                <div class="rounded-circle d-flex align-items-center justify-content-center text-white" style="width: 48px; height: 48px; font-size: 20px; background: #f59e0b;">
                    <i class="fa-solid fa-file-shield"></i>
                </div>
                <div>
                    <span class="text-muted small fw-semibold d-block">Verificación de Requisitos</span>
                    <h4 class="fw-bold text-dark mb-0">${totalRequisitosCompletos} Listos</h4>
                </div>
            </div>
        </div>
    </div>
    <div class="col-12 col-sm-6 col-xl-3">
        <div class="card border-0 shadow-sm rounded-4 p-3 bg-white h-100">
            <div class="d-flex align-items-center gap-3">
                <div class="rounded-circle d-flex align-items-center justify-content-center text-white" style="width: 48px; height: 48px; font-size: 20px; background: #6366f1;">
                    <i class="fa-solid fa-location-dot"></i>
                </div>
                <div>
                    <span class="text-muted small fw-semibold d-block">Cobertura Comercial</span>
                    <h4 class="fw-bold text-dark mb-0">Huancayo & Delivery</h4>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- =======================================================================
     SECCIÓN 2: TABLA DE NEGOCIOS AFILIADOS CON DATATABLES
     ======================================================================= -->
<div class="table-card mb-4">
    <div class="table-header d-flex justify-content-between align-items-center flex-wrap gap-2">
        <span class="card-header-tabla">
            <i class="fa-solid fa-store text-primary me-2"></i>Lista Oficial de Negocios Afiliados
        </span>
        <span class="text-muted small">Información de tiendas, propietarios, contacto WhatsApp, RUC y documentación legal</span>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaAfiliacionesAdmin">
            <thead>
            <tr>
                <th style="width: 70px;">N°</th>
                <th>Tienda / Categoría</th>
                <th>Propietario / Contacto</th>
                <th>Teléfono / WhatsApp</th>
                <th>RUC / Razón Social</th>
                <th>Fecha Registro</th>
                <th>Documentos & Requisitos</th>
                <th>Estado</th>
                <th class="text-end" style="width: 150px;">Ficha Técnica</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${not empty negocios}">
                    <c:forEach var="n" items="${negocios}">
                        <tr>
                            <td>
                                <span class="badge bg-primary text-white px-2 py-1 fw-bold fs-6 shadow-sm" style="border-radius: 8px;">
                                    #<c:out value="${n.idAfiliacion}" />
                                </span>
                            </td>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <c:choose>
                                        <c:when test="${not empty n.logoUrl}">
                                            <img src="${n.logoUrl}" class="rounded-circle shadow-sm border" width="38" height="38" style="object-fit: cover;" onerror="this.onerror=null;this.src='${ctx}/assets/images/users/avatar-1.jpg';">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="rounded-circle d-flex align-items-center justify-content-center bg-dark text-white fw-bold shadow-sm" style="width: 38px; height: 38px; font-size: 13px; text-transform: uppercase;">
                                                ${fn:substring(n.nombreTienda, 0, 2)}
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                    <div>
                                        <strong style="color: #0f172a; font-size: 14.5px;"><c:out value="${n.nombreTienda}" /></strong>
                                        <span class="badge bg-primary-subtle text-primary border border-primary-subtle d-block mt-1" style="font-size: 10.5px; width: fit-content;">
                                            <i class="fa-solid fa-utensils me-1"></i><c:out value="${n.categoria}" />
                                        </span>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <div>
                                    <strong class="text-dark d-block" style="font-size: 13.5px;"><c:out value="${n.nombreCompleto}" /></strong>
                                    <span class="text-muted small"><i class="fa-solid fa-envelope text-primary me-1"></i><c:out value="${n.email}" /></span>
                                </div>
                            </td>
                            <td>
                                <div class="d-flex align-items-center gap-1">
                                    <a href="${n.whatsAppLink}" target="_blank" class="btn btn-sm btn-success d-inline-flex align-items-center gap-1.5 px-2.5 py-1 rounded-pill shadow-sm text-white fw-semibold" style="font-size: 12px; background: #25D366; border-color: #25D366;" title="Abrir chat en WhatsApp Web">
                                        <i class="fa-brands fa-whatsapp fs-6"></i>
                                        <span><c:out value="${n.telefono}" /></span>
                                    </a>
                                </div>
                            </td>
                            <td>
                                <div>
                                    <span class="badge bg-light text-dark border px-2 py-1 fw-bold">
                                        <i class="fa-solid fa-id-card text-primary me-1"></i><c:out value="${n.ruc}" />
                                    </span>
                                    <c:if test="${not empty n.razonSocial}">
                                        <small class="d-block text-muted mt-1 text-truncate" style="max-width: 170px;" title="${n.razonSocial}">
                                            <c:out value="${n.razonSocial}" />
                                        </small>
                                    </c:if>
                                </div>
                            </td>
                            <td>
                                <div>
                                    <span class="fw-semibold text-dark d-block" style="font-size: 13px;">
                                        <i class="fa-regular fa-calendar-check text-primary me-1"></i><c:out value="${n.fechaFormateada}" />
                                    </span>
                                    <span class="badge bg-light text-muted border px-1.5 py-0.5" style="font-size: 11px;">
                                        <i class="fa-regular fa-clock me-1"></i><c:out value="${n.horaFormateada}" />
                                    </span>
                                </div>
                            </td>
                            <td>
                                <div class="d-flex flex-wrap gap-1" style="max-width: 220px;">
                                    <span class="doc-mini-badge ${n.tieneRucCompleto() ? 'ready' : 'missing'}" title="RUC 11 Dígitos">
                                        <i class="fa-solid ${n.tieneRucCompleto() ? 'fa-check' : 'fa-xmark'}"></i> RUC
                                    </span>
                                    <span class="doc-mini-badge ${n.tieneRedes() ? 'ready' : 'missing'}" title="Redes Sociales (Facebook / Instagram)">
                                        <i class="fa-solid ${n.tieneRedes() ? 'fa-check' : 'fa-xmark'}"></i> Redes
                                    </span>
                                    <span class="doc-mini-badge ${n.tieneFachada() ? 'ready' : 'missing'}" title="Foto de Fachada">
                                        <i class="fa-solid ${n.tieneFachada() ? 'fa-check' : 'fa-xmark'}"></i> Fachada
                                    </span>
                                    <span class="doc-mini-badge ${n.tieneDni() ? 'ready' : 'missing'}" title="DNI del Representante">
                                        <i class="fa-solid ${n.tieneDni() ? 'fa-check' : 'fa-xmark'}"></i> DNI
                                    </span>
                                    <span class="doc-mini-badge ${n.tieneContrato() ? 'ready' : 'missing'}" title="Contrato de Delivery Firmado">
                                        <i class="fa-solid ${n.tieneContrato() ? 'fa-check' : 'fa-xmark'}"></i> Contrato
                                    </span>
                                </div>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${fn:toLowerCase(n.estado) == 'activo'}">
                                        <span class="status-pill online">
                                            <i class="fa-solid fa-circle" style="font-size: 7px;"></i> Activo
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-pill pending">
                                            <i class="fa-solid fa-clock" style="font-size: 8px;"></i> <c:out value="${n.estado}" />
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-outline-primary fw-bold d-inline-flex align-items-center gap-1 px-3 py-1 rounded-pill shadow-sm" 
                                        onclick='abrirFichaNegocio(${n.toJson()});' title="Ver Ficha Comercial y Documentos">
                                    <i class="fa-solid fa-circle-info"></i><span>Más información</span>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="9" class="text-center py-5 text-muted">
                            <i class="fa-solid fa-store fa-3x mb-3 d-block opacity-25"></i>
                            <h6 class="fw-bold text-dark">No hay negocios registrados aún</h6>
                            <p class="small text-muted mb-0">Cuando un establecimiento se registre desde "Afilia tu negocio", aparecerá listado aquí automáticamente.</p>
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>

<!-- =======================================================================
     MODAL: FICHA TÉCNICA Y DOCUMENTACIÓN DEL COMERCIO AFILIADO
     ======================================================================= -->
<div class="modal fade" id="modalFichaNegocio" tabindex="-1" aria-labelledby="modalFichaNegocioLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header border-bottom px-4 py-3 bg-light rounded-top-4">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center text-white" style="width: 44px; height: 44px; font-size: 18px; background: #0052ff;">
                        <i class="fa-solid fa-store"></i>
                    </div>
                    <div>
                        <h5 class="modal-title fw-bold text-dark mb-0" id="modalFichaNegocioLabel">
                            Ficha de Comercio: <span id="modalFichaTiendaNombre" class="text-primary">-</span>
                        </h5>
                        <small class="text-muted">Registro Oficial en Fastorder Central • <span id="modalFichaFecha">-</span></small>
                    </div>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body px-4 py-3">
                <div class="row g-3">
                    
                    <!-- Tarjeta: Datos del Propietario / Representante -->
                    <div class="col-12 col-md-6">
                        <div class="p-3 rounded-4 bg-light h-100 border">
                            <h6 class="fw-bold text-dark mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-user-tie text-primary"></i>Representante Legal
                            </h6>
                            <div class="mb-2">
                                <span class="text-muted small d-block">Nombre del Propietario:</span>
                                <strong id="modalFichaPropietario" class="text-dark">-</strong>
                            </div>
                            <div class="mb-2">
                                <span class="text-muted small d-block">Correo Electrónico:</span>
                                <span id="modalFichaEmail" class="text-dark fw-semibold">-</span>
                            </div>
                            <div class="mb-2">
                                <span class="text-muted small d-block">Teléfono / WhatsApp:</span>
                                <div class="d-flex align-items-center gap-2 mt-1">
                                    <strong id="modalFichaTelefono" class="text-dark">-</strong>
                                    <a id="modalFichaWhatsAppBtn" href="#" target="_blank" class="btn btn-xs btn-success px-2 py-0.5 rounded-pill text-white fw-bold" style="font-size: 11px;">
                                        <i class="fa-brands fa-whatsapp me-1"></i>Escribir
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Tarjeta: Datos Fiscales y Dirección -->
                    <div class="col-12 col-md-6">
                        <div class="p-3 rounded-4 bg-light h-100 border">
                            <h6 class="fw-bold text-dark mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-building text-primary"></i>Datos Comerciales & SUNAT
                            </h6>
                            <div class="mb-2">
                                <span class="text-muted small d-block">RUC:</span>
                                <span class="badge bg-dark text-white px-2 py-1 fs-6" id="modalFichaRuc">-</span>
                            </div>
                            <div class="mb-2">
                                <span class="text-muted small d-block">Razón Social:</span>
                                <strong id="modalFichaRazonSocial" class="text-dark">-</strong>
                            </div>
                            <div class="mb-2">
                                <span class="text-muted small d-block">Dirección del Local:</span>
                                <span id="modalFichaDireccion" class="text-dark fw-semibold">-</span>
                            </div>
                            <div class="mb-2">
                                <span class="text-muted small d-block">Dirección Fiscal:</span>
                                <span id="modalFichaDireccionFiscal" class="text-dark fw-semibold">-</span>
                            </div>
                        </div>
                    </div>

                    <!-- Redes Sociales y Presencia Digital -->
                    <div class="col-12">
                        <div class="p-3 rounded-4 bg-white border">
                            <h6 class="fw-bold text-dark mb-2 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-share-nodes text-primary"></i>Redes Sociales Oficiales
                            </h6>
                            <div class="row g-2">
                                <div class="col-12 col-md-6">
                                    <div class="d-flex align-items-center gap-2 p-2 rounded-3 bg-light">
                                        <i class="fa-brands fa-facebook text-primary fs-4"></i>
                                        <div class="text-truncate">
                                            <span class="small text-muted d-block">Facebook:</span>
                                            <a id="modalFichaFacebook" href="#" target="_blank" class="small fw-semibold text-truncate d-block">No registrado</a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-12 col-md-6">
                                    <div class="d-flex align-items-center gap-2 p-2 rounded-3 bg-light">
                                        <i class="fa-brands fa-instagram text-danger fs-4"></i>
                                        <div class="text-truncate">
                                            <span class="small text-muted d-block">Instagram:</span>
                                            <a id="modalFichaInstagram" href="#" target="_blank" class="small fw-semibold text-truncate d-block">No registrado</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Documentación y Archivos Adjuntos -->
                    <div class="col-12">
                        <div class="p-3 rounded-4 bg-white border">
                            <h6 class="fw-bold text-dark mb-3 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-folder-open text-primary"></i>Documentos & Archivos Subidos
                            </h6>
                            <div class="row g-2 text-center" id="modalFichaDocumentosContainer">
                                <div class="col-6 col-sm-3">
                                    <div class="p-2 border rounded-3 bg-light">
                                        <i class="fa-solid fa-image text-primary fs-4 d-block mb-1"></i>
                                        <span class="small fw-semibold d-block">Fachada Local</span>
                                        <a id="modalDocFachada" href="#" target="_blank" class="btn btn-xs btn-outline-primary mt-1 px-2 py-0.5 rounded-pill" style="font-size: 11px;">Ver foto</a>
                                    </div>
                                </div>
                                <div class="col-6 col-sm-3">
                                    <div class="p-2 border rounded-3 bg-light">
                                        <i class="fa-solid fa-id-card text-success fs-4 d-block mb-1"></i>
                                        <span class="small fw-semibold d-block">DNI Anverso</span>
                                        <a id="modalDocDniAnverso" href="#" target="_blank" class="btn btn-xs btn-outline-primary mt-1 px-2 py-0.5 rounded-pill" style="font-size: 11px;">Ver frente</a>
                                    </div>
                                </div>
                                <div class="col-6 col-sm-3">
                                    <div class="p-2 border rounded-3 bg-light">
                                        <i class="fa-solid fa-id-card text-success fs-4 d-block mb-1"></i>
                                        <span class="small fw-semibold d-block">DNI Reverso</span>
                                        <a id="modalDocDniReverso" href="#" target="_blank" class="btn btn-xs btn-outline-primary mt-1 px-2 py-0.5 rounded-pill" style="font-size: 11px;">Ver reverso</a>
                                    </div>
                                </div>
                                <div class="col-6 col-sm-3">
                                    <div class="p-2 border rounded-3 bg-light">
                                        <i class="fa-solid fa-file-pdf text-danger fs-4 d-block mb-1"></i>
                                        <span class="small fw-semibold d-block">Contrato PDF</span>
                                        <a id="modalDocContrato" href="#" target="_blank" class="btn btn-xs btn-outline-danger mt-1 px-2 py-0.5 rounded-pill" style="font-size: 11px;">Ver contrato</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Control de Estado Administrativo -->
                    <div class="col-12">
                        <div class="p-3 rounded-4 bg-primary-subtle border border-primary-subtle">
                            <h6 class="fw-bold text-dark mb-2 d-flex align-items-center gap-2">
                                <i class="fa-solid fa-sliders text-primary"></i>Aprobación y Estado Comercial
                            </h6>
                            <div class="d-flex align-items-center gap-3 flex-wrap">
                                <div class="flex-grow-1" style="min-width: 200px;">
                                    <select class="form-select form-select-sm fw-bold" id="modalFichaEstadoSelect">
                                        <option value="Activo">Activo (Habilitado para vender por Fastorder)</option>
                                        <option value="Pendiente">Pendiente (En revisión de documentación)</option>
                                        <option value="Rechazado">Rechazado (Requisitos no conformes)</option>
                                    </select>
                                </div>
                                <button type="button" class="btn btn-sm btn-primary fw-bold px-3 py-1.5 rounded-pill shadow-sm" onclick="guardarEstadoNegocio()">
                                    <i class="fa-solid fa-floppy-disk me-1"></i>Actualizar Estado
                                </button>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
            <div class="modal-footer border-top px-4 py-2 bg-light rounded-bottom-4">
                <button type="button" class="btn btn-sm btn-secondary fw-semibold px-4 rounded-pill" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<script>
    var negocioSeleccionadoId = null;

    function inicializarTablaAfiliaciones() {
        if ($.fn.DataTable.isDataTable("#tablaAfiliacionesAdmin")) {
            $("#tablaAfiliacionesAdmin").DataTable().destroy();
        }
        $("#tablaAfiliacionesAdmin").DataTable({
            language: DATATABLES_ES,
            pageLength: 10,
            lengthMenu: [10, 25, 50],
            responsive: true,
            autoWidth: false,
            order: [[0, "desc"]],
            columnDefs: [
                { orderable: false, targets: [8] }
            ]
        });
    }

    function abrirFichaNegocio(data) {
        if (!data) return;
        negocioSeleccionadoId = data.id;

        document.getElementById('modalFichaTiendaNombre').innerText = data.nombreTienda || 'Tienda';
        document.getElementById('modalFichaFecha').innerText = "Registrado el " + (data.fecha || 'Hoy') + " a las " + (data.hora || '');
        
        document.getElementById('modalFichaPropietario').innerText = data.nombreCompleto || (data.nombre + ' ' + (data.apellido || ''));
        document.getElementById('modalFichaEmail').innerText = data.email || '-';
        document.getElementById('modalFichaTelefono').innerText = data.telefono || '-';

        // WhatsApp direct link
        var waBtn = document.getElementById('modalFichaWhatsAppBtn');
        if (data.telefono) {
            var digits = data.telefono.replace(/\D/g, '');
            if (digits.length === 9) digits = '51' + digits;
            waBtn.href = 'https://wa.me/' + digits + '?text=' + encodeURIComponent('Hola ' + data.nombre + ', te saludamos de Fastorder Central respecto a tu tienda ' + data.nombreTienda + '.');
            waBtn.style.display = 'inline-flex';
        } else {
            waBtn.style.display = 'none';
        }

        document.getElementById('modalFichaRuc').innerText = data.ruc || 'Sin RUC';
        document.getElementById('modalFichaRazonSocial').innerText = data.razonSocial || data.nombreTienda || '-';
        document.getElementById('modalFichaDireccion').innerText = data.direccion || 'Huancayo';
        document.getElementById('modalFichaDireccionFiscal').innerText = data.direccionFiscal || data.direccion || '-';

        // Redes
        var fbLink = document.getElementById('modalFichaFacebook');
        if (data.facebookUrl) {
            fbLink.href = data.facebookUrl;
            fbLink.innerText = data.facebookUrl;
        } else {
            fbLink.href = '#';
            fbLink.innerText = 'No registrado';
        }

        var igLink = document.getElementById('modalFichaInstagram');
        if (data.instagramUrl) {
            igLink.href = data.instagramUrl;
            igLink.innerText = data.instagramUrl;
        } else {
            igLink.href = '#';
            igLink.innerText = 'No registrado';
        }

        // Documentos
        configurarBotonDoc('modalDocFachada', data.fachadaUrl);
        configurarBotonDoc('modalDocDniAnverso', data.dniAnversoUrl);
        configurarBotonDoc('modalDocDniReverso', data.dniReversoUrl);
        configurarBotonDoc('modalDocContrato', data.contratoUrl);

        // Estado
        var sel = document.getElementById('modalFichaEstadoSelect');
        if (sel) {
            sel.value = data.estado || 'Activo';
        }

        var modal = new bootstrap.Modal(document.getElementById('modalFichaNegocio'));
        modal.show();
    }

    function configurarBotonDoc(idBtn, url) {
        var btn = document.getElementById(idBtn);
        if (!btn) return;
        if (url && url.trim().length > 0) {
            btn.href = url;
            btn.classList.remove('disabled', 'opacity-50');
            btn.innerText = 'Ver archivo';
        } else {
            btn.href = '#';
            btn.classList.add('disabled', 'opacity-50');
            btn.innerText = 'Pendiente';
        }
    }

    function guardarEstadoNegocio() {
        if (!negocioSeleccionadoId) return;
        var nuevoEstado = document.getElementById('modalFichaEstadoSelect').value;

        var params = new URLSearchParams();
        params.append('accion', 'cambiarEstado');
        params.append('id', negocioSeleccionadoId);
        params.append('estado', nuevoEstado);

        fetch('${ctx}/afiliaciones', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: params.toString()
        })
        .then(function(r) { return r.json(); })
        .then(function(res) {
            if (res.ok) {
                alert('¡Estado comercial actualizado exitosamente a: ' + nuevoEstado + '!');
                window.location.reload();
            } else {
                alert('No se pudo actualizar: ' + (res.mensaje || 'Error desconocido'));
            }
        })
        .catch(function(e) {
            alert('Error al contactar con el servidor: ' + e.message);
        });
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", inicializarTablaAfiliaciones);
    } else {
        inicializarTablaAfiliaciones();
    }
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
