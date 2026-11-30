<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="productos" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title d-flex align-items-center">
            <svg fill="currentColor" class="text-primary me-2" style="width: 26px; height: 26px; vertical-align: middle;" version="1.1" id="Layer_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 512 512" xml:space="preserve"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"> <g> <g> <rect x="71.876" y="368.25" width="160.107" height="15.664"></rect> </g> </g> <g> <g> <rect x="71.876" y="344.232" width="64.045" height="15.664"></rect> </g> </g> <g> <g> <polygon points="171.754,320.217 159.934,337.946 148.115,320.217 71.876,320.217 71.876,335.881 139.733,335.881 159.934,366.184 180.137,335.881 231.983,335.881 231.983,320.217 "></polygon> </g> </g> <g> <g> <rect x="183.947" y="344.232" width="48.032" height="15.664"></rect> </g> </g> <g> <g> <path d="M151.929,208.141c-48.461,0-87.886,39.425-87.886,87.886v15.837h175.773v-15.837 C239.815,247.566,200.39,208.141,151.929,208.141z M224.153,296.201h-0.001H79.708v-0.173c0-39.824,32.398-72.222,72.222-72.222 s72.222,32.398,72.222,72.222V296.201z"></path> </g> </g> <g> <g> <rect x="304.205" y="239.993" width="15.664" height="40.027"></rect> </g> </g> <g> <g> <rect x="328.223" y="223.974" width="15.664" height="56.037"></rect> </g> </g> <g> <g> <rect x="352.241" y="215.975" width="15.664" height="88.063"></rect> </g> </g> <g> <g> <rect x="376.259" y="215.975" width="15.664" height="88.063"></rect> </g> </g> <g> <g> <rect x="400.267" y="215.975" width="15.664" height="88.063"></rect> </g> </g> <g> <g> <rect x="424.285" y="223.974" width="15.664" height="56.037"></rect> </g> </g> <g> <g> <rect x="448.303" y="239.993" width="15.664" height="40.027"></rect> </g> </g> <g> <g> <rect x="336.055" y="400.267" width="96.062" height="15.664"></rect> </g> </g> <g> <g> <rect x="376.259" y="175.948" width="15.664" height="24.016"></rect> </g> </g> <g> <g> <path d="M457.159,424.287L471.972,320.6v-32.405h-47.685v7.832c0,8.924-7.26,16.184-16.184,16.184h-48.032 c-8.924,0-16.184-7.26-16.184-16.184v-7.832h-47.686V320.6l14.813,103.687h-47.181V175.946h-15.664v248.341h-8.353v-32.022H64.044 v32.022H0v39.68h512v-39.68H457.159z M311.863,303.859h0.001h17.333c3.499,13.787,16.014,24.016,30.874,24.016h48.032 c14.86,0,27.375-10.229,30.874-24.016h17.332v15.627l-14.972,104.8H326.835l-14.972-104.8V303.859z M79.708,407.93h144.444v16.358 H79.708V407.93z M496.336,448.303H15.664v-8.352h480.672V448.303z"></path> </g> </g> <g> <g> <path d="M375.908,152.103v-24.017h-111.73v24.017h-32.195v15.664h176.12v-15.664H375.908z M279.842,152.103v-8.353h80.401v8.353 H279.842z"></path> </g> </g> <g> <g> <polygon points="312.211,48.033 312.211,119.908 327.875,119.908 327.875,63.697 368.076,63.697 368.076,48.033 "></polygon> </g> </g> <g> <g> <rect x="272.01" y="400.267" width="24.016" height="15.664"></rect> </g> </g> </g></svg>
            Platos y Bebidas
        </h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Platos y Bebidas</li>
            </ol>
        </nav>
    </div>
</div>

<section class="productos-resumen" aria-label="Resumen de la carta">
    <article class="producto-indicador">
        <span class="producto-indicador-icono"><i class="fa-solid fa-bowl-food"></i></span>
        <div><span class="producto-indicador-label">Platos y Bebidas activos</span>
            <strong><c:out value="${resumen.totalProductos}" /></strong></div>
    </article>
    <article class="producto-indicador">
        <span class="producto-indicador-icono producto-icono-warning"><i class="fa-solid fa-triangle-exclamation"></i></span>
        <div><span class="producto-indicador-label">Stock bajo</span>
            <strong><c:out value="${resumen.stockBajo}" /></strong></div>
    </article>
    <article class="producto-indicador">
        <span class="producto-indicador-icono producto-icono-danger"><i class="fa-solid fa-fire"></i></span>
        <div><span class="producto-indicador-label">Agotados</span>
            <strong><c:out value="${resumen.agotados}" /></strong></div>
    </article>
    <article class="producto-indicador">
        <span class="producto-indicador-icono producto-icono-success"><i class="fa-solid fa-store"></i></span>
        <div><span class="producto-indicador-label">Publicados en Carta</span>
            <strong>En Vivo</strong></div>
    </article>
</section>

<div class="table-card shadow-sm border-0" style="border-radius: 18px; overflow: hidden; background: #ffffff; box-shadow: 0 4px 20px rgba(0,0,0,0.05) !important;">
    <div class="table-header d-flex flex-wrap align-items-center justify-content-between p-3 px-4" style="background: #ffffff; border-bottom: 1px solid #f1f5f9;">
        <div class="d-flex align-items-center gap-2">
            <span class="card-header-tabla mb-0 fs-5 fw-bold text-dark d-flex align-items-center">
                <i class="fa-solid fa-list-check me-2 text-primary"></i>Catálogo de la Carta
                <span class="badge bg-primary-subtle text-primary ms-2 px-2.5 py-1 rounded-pill" style="font-size: 12px; font-weight: 700;">Clientes</span>
            </span>
        </div>
        <div class="d-flex align-items-center gap-2">
            <button type="button" class="btn btn-primary d-inline-flex align-items-center gap-2 shadow-sm" id="btnNuevoProducto"
                    data-bs-toggle="modal" data-bs-target="#modalProducto"
                    style="border-radius: 12px; font-weight: 700; padding: 9px 18px; font-size: 13.5px; transition: all 0.2s ease;">
                <i class="fa-solid fa-plus"></i>
                <span>Publicar Plato o Bebida</span>
            </button>
        </div>
    </div>

    <!-- Barra de Pestañas / Filtro de Restaurantes -->
    <div class="p-3 px-4 border-bottom" style="background: #f8fafc;">
        <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
            <div class="d-flex align-items-center gap-2 flex-wrap" id="filtrosRestaurantesTabs">
                <button type="button" class="btn btn-filter-rest active" data-restaurante="todos" style="border-radius: 50px; font-weight: 700; font-size: 13px; padding: 8px 18px; transition: all 0.25s ease;">
                    <i class="fa-solid fa-utensils me-1.5"></i>Todos los Restaurantes
                </button>
                <button type="button" class="btn btn-filter-rest" data-restaurante="mcdonalds" style="border-radius: 50px; font-weight: 700; font-size: 13px; padding: 8px 18px; transition: all 0.25s ease;">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's" style="width: 22px; height: 22px; object-fit: contain; vertical-align: middle; margin-right: 6px;">McDonald's
                </button>
                <button type="button" class="btn btn-filter-rest" data-restaurante="burgerking" style="border-radius: 50px; font-weight: 700; font-size: 13px; padding: 8px 18px; transition: all 0.25s ease;">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King" style="width: 22px; height: 22px; object-fit: contain; vertical-align: middle; margin-right: 6px;">Burger King
                </button>
                <button type="button" class="btn btn-filter-rest" data-restaurante="starbucks" style="border-radius: 50px; font-weight: 700; font-size: 13px; padding: 8px 18px; transition: all 0.25s ease;">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks" style="width: 22px; height: 22px; object-fit: contain; vertical-align: middle; margin-right: 6px;">Starbucks
                </button>
                <button type="button" class="btn btn-filter-rest" data-restaurante="dominos" style="border-radius: 50px; font-weight: 700; font-size: 13px; padding: 8px 18px; transition: all 0.25s ease;">
                    <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's" style="width: 22px; height: 22px; object-fit: contain; vertical-align: middle; margin-right: 6px;">Domino's Pizza
                </button>
            </div>
            <div class="d-flex align-items-center gap-2 flex-wrap" id="filtrosPillsCont">
                <div class="btn-group p-1 bg-white border rounded-pill shadow-xs" role="group">
                    <button type="button" class="btn btn-sm btn-filter-estado active rounded-pill px-3 py-1" data-estado="todos" style="font-size: 12px; font-weight: 700;">Todos</button>
                    <button type="button" class="btn btn-sm btn-filter-estado rounded-pill px-3 py-1" data-estado="en_carta" style="font-size: 12px; font-weight: 700;"><i class="fa-solid fa-circle-check text-success me-1"></i>En Carta</button>
                    <button type="button" class="btn btn-sm btn-filter-estado rounded-pill px-3 py-1" data-estado="quitado" style="font-size: 12px; font-weight: 700;"><i class="fa-solid fa-eye-slash text-muted me-1"></i>Quitados</button>
                </div>
                <div class="btn-group p-1 bg-white border rounded-pill shadow-xs" role="group">
                    <button type="button" class="btn btn-sm btn-filter-tipo active rounded-pill px-3 py-1" data-tipo="todos" style="font-size: 12px; font-weight: 700;">Todos</button>
                    <button type="button" class="btn btn-sm btn-filter-tipo rounded-pill px-3 py-1" data-tipo="plato" style="font-size: 12px; font-weight: 700;"><i class="fa-solid fa-bowl-food me-1 text-primary"></i>Comidas</button>
                    <button type="button" class="btn btn-sm btn-filter-tipo rounded-pill px-3 py-1" data-tipo="bebida" style="font-size: 12px; font-weight: 700;"><i class="fa-solid fa-wine-glass me-1 text-info"></i>Bebidas</button>
                </div>
            </div>
        </div>
    </div>
    <div class="table-responsive p-2">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaProductos" style="border-collapse: separate; border-spacing: 0;">
            <thead>
            <tr style="background: #f8fafc;">
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Restaurante</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Tipo</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Foto</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Nombre y Características</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Precio (S/)</th>
                <th style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Estado</th>
                <th class="text-end" style="padding: 14px 16px; font-weight: 800; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; color: #475569; border-top: none; border-bottom: 2px solid #e2e8f0;">Acciones</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${productos}">
                <tr data-rest="${p.restaurante}" data-cat="${p.categoria}" data-estado="${p.estado ? 'en_carta' : 'quitado'}" style="${!p.estado ? 'background-color: #fafafa; opacity: 0.8;' : ''}">
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${p.restaurante == 'mcdonalds'}">
                                <span class="badge d-inline-flex align-items-center gap-2 shadow-xs" style="background: #FFF9E6; color: #da291c; border: 1.5px solid #FFC72C; font-weight: 800; font-size: 12px; padding: 7px 12px; border-radius: 10px;">
                                    <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's" style="width: 22px; height: 22px; object-fit: contain;">
                                    <span>McDonald's</span>
                                </span>
                            </c:when>
                            <c:when test="${p.restaurante == 'burgerking'}">
                                <span class="badge d-inline-flex align-items-center gap-2 shadow-xs" style="background: #FFF1E8; color: #D62300; border: 1.5px solid #ff6b1e; font-weight: 800; font-size: 12px; padding: 7px 12px; border-radius: 10px;">
                                    <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King" style="width: 22px; height: 22px; object-fit: contain;">
                                    <span>Burger King</span>
                                </span>
                            </c:when>
                            <c:when test="${p.restaurante == 'starbucks'}">
                                <span class="badge d-inline-flex align-items-center gap-2 shadow-xs" style="background: #E8F5E9; color: #006241; border: 1.5px solid #006241; font-weight: 800; font-size: 12px; padding: 7px 12px; border-radius: 10px;">
                                    <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks" style="width: 22px; height: 22px; object-fit: contain;">
                                    <span>Starbucks</span>
                                </span>
                            </c:when>
                            <c:when test="${p.restaurante == 'dominos'}">
                                <span class="badge d-inline-flex align-items-center gap-2 shadow-xs" style="background: #EBF5FB; color: #006491; border: 1.5px solid #006491; font-weight: 800; font-size: 12px; padding: 7px 12px; border-radius: 10px;">
                                    <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's" style="width: 22px; height: 22px; object-fit: contain;">
                                    <span>Domino's</span>
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-secondary text-white" style="font-weight: 700; font-size: 11px; padding: 7px 12px; border-radius: 10px;">
                                    <c:out value="${p.restaurante}" />
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${p.categoria == 'Bebidas'}">
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd; font-size: 12px; font-weight: 700; padding: 6px 11px; border-radius: 8px;">
                                    <i class="fa-solid fa-wine-glass"></i> Bebida
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #ede9fe; color: #6d28d9; border: 1px solid #ddd6fe; font-size: 12px; font-weight: 700; padding: 6px 11px; border-radius: 8px;">
                                    <i class="fa-solid fa-bowl-food"></i> Plato
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${not empty p.imagen}">
                                <div style="width: 52px; height: 52px; border-radius: 12px; overflow: hidden; border: 1.5px solid #e2e8f0; background: #ffffff; box-shadow: 0 3px 8px rgba(0,0,0,0.06); display: flex; align-items: center; justify-content: center;">
                                    <img src="${p.imagen}" alt="Foto" style="width: 100%; height: 100%; object-fit: cover; ${!p.estado ? 'filter: grayscale(80%);' : ''}">
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div style="width: 52px; height: 52px; border-radius: 12px; background: #f1f5f9; display: flex; align-items: center; justify-content: center; color: #94a3b8; font-size: 20px; border: 1.5px solid #e2e8f0;">
                                    <i class="fa-solid fa-utensils"></i>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="padding: 14px 16px;">
                        <div>
                            <strong style="font-size: 15px; font-weight: 700; color: ${p.estado ? '#0f172a' : '#64748b'};"><c:out value="${p.nombre}" /></strong>
                            <c:if test="${not empty p.descripcion}">
                                <small class="d-block text-muted" style="font-size: 12.5px; margin-top: 3px; line-height: 1.4;"><c:out value="${p.descripcion}" /></small>
                            </c:if>
                        </div>
                    </td>
                    <td style="padding: 14px 16px;">
                        <span class="d-inline-block px-2.5 py-1 rounded-3" style="background: ${p.estado ? '#ecfdf5' : '#f1f5f9'}; border: 1px solid ${p.estado ? '#a7f3d0' : '#e2e8f0'};">
                            <strong style="color: ${p.estado ? '#059669' : '#94a3b8'}; font-size: 15.5px; font-weight: 800;">S/ <c:out value="${p.precioVenta}" /></strong>
                        </span>
                    </td>
                    <td style="padding: 14px 16px;">
                        <c:choose>
                            <c:when test="${p.estado}">
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <i class="fa-solid fa-circle-check"></i> En Carta
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge d-inline-flex align-items-center gap-1.5" style="background: #f1f5f9; color: #64748b; border: 1px solid #cbd5e1; font-size: 12px; font-weight: 700; padding: 6px 12px; border-radius: 8px;">
                                    <i class="fa-solid fa-eye-slash"></i> Quitado
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end text-nowrap" style="padding: 14px 16px;">
                        <div class="d-inline-flex align-items-center gap-1">
                            <c:choose>
                                <c:when test="${p.estado}">
                                    <!-- 1. Quitar de la vista del cliente (Ocultar) -->
                                    <form method="post" action="${ctx}/productos" class="d-inline"
                                          data-confirmar="¿Quitar de la carta de clientes a '${fn:escapeXml(p.nombre)}'?"
                                          data-confirmar-tipo="advertencia">
                                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                        <input type="hidden" name="accion" value="eliminar">
                                        <input type="hidden" name="id" value="${p.id}">
                                        <button type="submit" class="btn btn-sm d-inline-flex align-items-center gap-1" title="Quitar de la vista de los clientes" style="background: #fffbeb; color: #b45309; border: 1.5px solid #fde68a; border-radius: 9px; font-weight: 700; font-size: 12px; padding: 6px 11px; transition: all 0.2s ease;">
                                            <i class="fa-solid fa-eye-slash"></i>
                                            <span>Quitar de carta</span>
                                        </button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <!-- 1b. Reactivar / Volver a poner en carta -->
                                    <form method="post" action="${ctx}/productos" class="d-inline"
                                          data-confirmar="¿Volver a publicar en la carta a '${fn:escapeXml(p.nombre)}'?"
                                          data-confirmar-tipo="informacion">
                                        <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                        <input type="hidden" name="accion" value="restaurar">
                                        <input type="hidden" name="id" value="${p.id}">
                                        <button type="submit" class="btn btn-sm d-inline-flex align-items-center gap-1" title="Volver a publicar en carta de clientes" style="background: #ecfdf5; color: #047857; border: 1.5px solid #a7f3d0; border-radius: 9px; font-weight: 700; font-size: 12px; padding: 6px 11px; transition: all 0.2s ease;">
                                            <i class="fa-solid fa-arrow-rotate-left"></i>
                                            <span>Poner en carta</span>
                                        </button>
                                    </form>
                                </c:otherwise>
                            </c:choose>

                            <!-- 2. Eliminar por completo (Cliente + Base de datos) -->
                            <form method="post" action="${ctx}/productos" class="d-inline"
                                  data-confirmar="¿ELIMINAR DEFINITIVAMENTE '${fn:escapeXml(p.nombre)}'? Se borrará tanto para los clientes como de la base de datos de forma permanente."
                                  data-confirmar-tipo="peligro">
                                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                                <input type="hidden" name="accion" value="eliminar_permanente">
                                <input type="hidden" name="id" value="${p.id}">
                                <button type="submit" class="btn btn-sm d-inline-flex align-items-center gap-1" title="Eliminar definitivamente de la BD y carta" style="background: #fef2f2; color: #dc2626; border: 1.5px solid #fecaca; border-radius: 9px; font-weight: 700; font-size: 12px; padding: 6px 11px; transition: all 0.2s ease;">
                                    <i class="fa-solid fa-trash-can"></i>
                                    <span>Eliminar BD</span>
                                </button>
                            </form>

                            <!-- 3. Editar plato o bebida -->
                            <button type="button" class="btn btn-sm d-inline-flex align-items-center justify-content-center btn-editar-producto shadow-xs"
                                    title="Editar plato o bebida" data-bs-toggle="modal" data-bs-target="#modalProducto"
                                    data-id="${p.id}" data-codigo="${fn:escapeXml(p.codigo)}"
                                    data-nombre="${fn:escapeXml(p.nombre)}" data-descripcion="${fn:escapeXml(p.descripcion)}"
                                    data-categoria="${fn:escapeXml(p.categoria)}"
                                    data-restaurante="${fn:escapeXml(p.restaurante)}"
                                    data-imagen="${fn:escapeXml(p.imagen)}"
                                    data-unidad-medida="${fn:escapeXml(p.unidadMedida)}"
                                    data-precio-compra="${p.precioCompra}" data-precio-venta="${p.precioVenta}"
                                    data-stock="${p.stock}" data-stock-minimo="${p.stockMinimo}"
                                    style="background: #eff6ff; color: #2563eb; border: 1.5px solid #bfdbfe; border-radius: 9px; width: 34px; height: 34px; padding: 0; transition: all 0.2s ease;">
                                <i class="fa-solid fa-pen-to-square"></i>
                            </button>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty productos}">
                <tr><td colspan="7">
                    <div class="empty-state p-5 text-center">
                        <i class="fa-solid fa-bowl-food fs-1 text-muted mb-3"></i>
                        <h5 class="empty-state-titulo fw-bold text-dark">No hay platos ni bebidas registrados</h5>
                        <p class="empty-state-texto text-muted mb-0">Registra tu primer plato o bebida para que aparezca en la carta pública del cliente.</p>
                    </div>
                </td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalProducto" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content" style="border-radius: 16px; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.15);">
            <form method="post" action="${ctx}/productos" enctype="multipart/form-data" autocomplete="off" data-cargando novalidate>
                <div class="modal-header" style="background: #f8fafc; border-bottom: 1px solid #e2e8f0; padding: 18px 24px;">
                    <h5 class="modal-title" id="modalProductoTitulo" style="font-weight: 800; color: #0f172a;">
                        <i class="fa-solid fa-utensils text-primary me-2"></i>Publicar en la Carta
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body" style="padding: 24px;">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" id="prodId" value="${producto.id}">
                    <input type="hidden" name="codigo" id="codigo" value="${fn:escapeXml(producto.codigo)}">
                    <input type="hidden" name="unidadMedida" id="unidadMedida" value="${empty producto.unidadMedida ? 'Porción' : fn:escapeXml(producto.unidadMedida)}">
                    <input type="hidden" name="stock" id="stock" value="${producto.stock != null ? producto.stock : 100}">
                    <input type="hidden" name="stockMinimo" id="stockMinimo" value="${producto.stockMinimo != null ? producto.stockMinimo : 5}">
                    <input type="hidden" name="precioCompra" id="precioCompra" value="${producto.precioCompra != null ? producto.precioCompra : 0}">
                    
                    <div class="row g-3">
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="restaurante" style="font-weight: 700;">
                                <i class="fa-solid fa-store text-primary me-1"></i> Restaurante
                            </label>
                            <select class="form-select" id="restaurante" name="restaurante" required style="border-radius: 10px; font-weight: 600;">
                                <option value="mcdonalds" ${producto.restaurante == 'mcdonalds' ? 'selected' : ''}>🍔 McDonald's</option>
                                <option value="burgerking" ${producto.restaurante == 'burgerking' ? 'selected' : ''}>👑 Burger King</option>
                                <option value="starbucks" ${producto.restaurante == 'starbucks' ? 'selected' : ''}>☕ Starbucks</option>
                                <option value="dominos" ${producto.restaurante == 'dominos' ? 'selected' : ''}>🍕 Domino's Pizza</option>
                            </select>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="categoria" style="font-weight: 700;">
                                <i class="fa-solid fa-layer-group text-primary me-1"></i> Categoría
                            </label>
                            <select class="form-select" id="categoria" name="categoria" required style="border-radius: 10px; font-weight: 600;">
                                <option value="Platos" ${producto.categoria == 'Platos' ? 'selected' : ''}>🍲 Plato / Combo</option>
                                <option value="Bebidas" ${producto.categoria == 'Bebidas' ? 'selected' : ''}>🥤 Bebida / Café</option>
                            </select>
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="nombre" style="font-weight: 700;">
                                <i class="fa-solid fa-utensils text-primary me-1"></i> Nombre del Plato o Bebida
                            </label>
                            <input class="form-control" id="nombre" name="nombre" maxlength="150" required
                                   placeholder="Ej. Whopper Clásica / Big Mac"
                                   value="${fn:escapeXml(producto.nombre)}" style="border-radius: 10px; font-weight: 600;">
                        </div>

                        <!-- Subida de Imagen desde Archivo Local -->
                        <div class="col-12">
                            <label class="form-label" style="font-weight: 700; display: flex; align-items: center; justify-content: space-between;">
                                <span><i class="fa-solid fa-cloud-arrow-up text-primary me-1"></i> Cargar Imagen</span>
                                <span class="badge bg-light text-muted" style="font-size: 11px; font-weight: 600;">Soporta archivos de más de 100 MB</span>
                            </label>
                            
                            <div class="card p-3" style="background: #f8fafc; border: 2px dashed #0000fd; border-radius: 12px; text-align: center;">
                                <label for="archivoImagen" class="btn btn-outline-primary px-4 py-2" style="border-radius: 10px; font-weight: 700; background: #fff; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                                    <i class="fa-solid fa-arrow-up-from-bracket"></i>
                                    <span>Cargar Imagen</span>
                                    <span class="badge bg-primary ms-1" id="lblTamanoArchivo" style="display: none;">0 MB</span>
                                </label>
                                <input type="file" id="archivoImagen" name="archivoImagen" accept="image/*" class="d-none">
                                <input type="hidden" id="imagen" name="imagen" value="${fn:escapeXml(producto.imagen)}">
                                <small class="text-muted d-block mt-2" id="nombreArchivoSeleccionado" style="font-size: 12.5px;">Haz clic en <strong>Cargar Imagen</strong> para elegir una foto desde tu equipo</small>
                                
                                <div id="previewContenedor" class="mt-3 text-center" style="display: none;">
                                    <img id="imgPreview" src="" alt="Vista Previa" style="max-height: 140px; border-radius: 10px; border: 1.5px solid #cbd5e1; object-fit: cover; box-shadow: 0 4px 10px rgba(0,0,0,0.08);">
                                </div>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label" for="descripcion" style="font-weight: 700;">
                                <i class="fa-solid fa-align-left text-primary me-1"></i> Descripción / Características
                            </label>
                            <textarea class="form-control" id="descripcion" name="descripcion" maxlength="255" rows="3"
                                   placeholder="Describe los ingredientes, guarniciones y porción..." style="border-radius: 10px;">${fn:escapeXml(producto.descripcion)}</textarea>
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="precioVenta" style="font-weight: 700;">
                                <i class="fa-solid fa-tag text-primary me-1"></i> Precio (S/)
                            </label>
                            <div class="input-group">
                                <span class="input-group-text" style="font-weight: 800; background: #f1f5f9;">S/</span>
                                <input type="number" class="form-control" id="precioVenta" name="precioVenta"
                                       min="0.50" max="9999.99" step="0.50" required placeholder="0.00"
                                       value="${producto.precioVenta}" style="font-weight: 800; font-size: 18px; color: #16a34a;">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer" style="background: #f8fafc; border-top: 1px solid #e2e8f0; padding: 16px 24px;">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal" style="border-radius: 10px; font-weight: 600;">Cancelar</button>
                    <button type="submit" class="btn btn-primary" style="border-radius: 10px; font-weight: 700; background: #0000fd; border-color: #0000fd; padding: 8px 22px;">
                        <i class="fa-solid fa-cloud-arrow-up me-1"></i>Publicar en la Carta
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<c:if test="${abrirModal}">
    <span class="d-none" data-modal-autoabrir="modalProducto"></span>
</c:if>

<script>
    (function () {
        var titulo = document.getElementById("modalProductoTitulo");
        var form = document.querySelector("#modalProducto form");
        var inpId = document.getElementById("prodId");
        var inpCodigo = document.getElementById("codigo");
        var inpNombre = document.getElementById("nombre");
        var inpDesc = document.getElementById("descripcion");
        var inpCat = document.getElementById("categoria");
        var inpRest = document.getElementById("restaurante");
        var inpPrecio = document.getElementById("precioVenta");
        var inpUnidad = document.getElementById("unidadMedida");
        var inpImg = document.getElementById("imagen");
        var inpFile = document.getElementById("archivoImagen");
        var lblFile = document.getElementById("nombreArchivoSeleccionado");
        var lblSize = document.getElementById("lblTamanoArchivo");
        var prevCont = document.getElementById("previewContenedor");
        var imgPrev = document.getElementById("imgPreview");
        var inpStock = document.getElementById("stock");
        var inpStockMin = document.getElementById("stockMinimo");

        if (inpFile) {
            inpFile.addEventListener("change", function () {
                if (this.files && this.files[0]) {
                    var f = this.files[0];
                    var mb = (f.size / (1024 * 1024)).toFixed(1);
                    lblFile.textContent = "📄 " + f.name + " (" + mb + " MB)";
                    lblSize.textContent = mb + " MB";
                    lblSize.style.display = "inline-block";

                    var reader = new FileReader();
                    reader.onload = function (e) {
                        imgPrev.src = e.target.result;
                        prevCont.style.display = "block";
                    };
                    reader.readAsDataURL(f);
                } else {
                    lblFile.textContent = "Ningún archivo seleccionado aún";
                    lblSize.style.display = "none";
                    prevCont.style.display = "none";
                }
            });
        }

        if (inpImg) {
            inpImg.addEventListener("input", function () {
                if (this.value.trim().length > 5) {
                    imgPrev.src = this.value.trim();
                    prevCont.style.display = "block";
                }
            });
        }

        document.getElementById("btnNuevoProducto").addEventListener("click", function () {
            titulo.innerHTML = '<i class="fa-solid fa-utensils text-primary me-2"></i>Publicar Plato o Bebida';
            if (inpId) inpId.value = "";
            if (inpCodigo) inpCodigo.value = "";
            if (inpNombre) inpNombre.value = "";
            if (inpDesc) inpDesc.value = "";
            if (inpCat) inpCat.value = "Platos";
            if (inpRest) inpRest.value = "mcdonalds";
            if (inpPrecio) inpPrecio.value = "";
            if (inpUnidad) inpUnidad.value = "Porción";
            if (inpImg) inpImg.value = "";
            if (inpFile) inpFile.value = "";
            if (lblFile) lblFile.textContent = "Ningún archivo seleccionado aún";
            if (lblSize) lblSize.style.display = "none";
            if (prevCont) prevCont.style.display = "none";
            if (inpStock) inpStock.value = "50";
            if (inpStockMin) inpStockMin.value = "5";
        });

        document.querySelectorAll(".btn-editar-producto").forEach(function (boton) {
            boton.addEventListener("click", function () {
                titulo.innerHTML = '<i class="fa-solid fa-pen-to-square text-primary me-2"></i>Editar en la Carta';
                var d = boton.dataset;
                if (inpId) inpId.value = d.id || "";
                if (inpCodigo) inpCodigo.value = d.codigo || "";
                if (inpNombre) inpNombre.value = d.nombre || "";
                if (inpDesc) inpDesc.value = d.descripcion || "";
                if (inpCat) inpCat.value = d.categoria || "Platos";
                if (inpRest) inpRest.value = d.restaurante || "mcdonalds";
                if (inpPrecio) inpPrecio.value = d.precioVenta || "";
                if (inpUnidad) inpUnidad.value = d.unidadMedida || "Porción";
                if (inpImg) inpImg.value = d.imagen || "";
                if (inpFile) inpFile.value = "";
                if (lblFile) lblFile.textContent = "Ningún archivo seleccionado aún";
                if (lblSize) lblSize.style.display = "none";
                if (d.imagen && d.imagen.trim().length > 0) {
                    imgPrev.src = d.imagen;
                    prevCont.style.display = "block";
                } else {
                    prevCont.style.display = "none";
                }
                if (inpStock) inpStock.value = d.stock || "50";
                if (inpStockMin) inpStockMin.value = d.stockMinimo || "5";
            });
        });
    })();
</script>

<c:if test="${not empty productos}">
    <script>
        function inicializarTablaProductos() {
            var tabla = $("#tablaProductos").DataTable({
                language: DATATABLES_ES,
                pageLength: 25,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [2, 6] },
                    { responsivePriority: 1, targets: [0, 3, 4, 6] },
                    { responsivePriority: 2, targets: 1 },
                    { responsivePriority: 3, targets: 5 }
                ]
            });

            var filtroRestActual = "todos";
            var filtroTipoActual = "todos";
            var filtroEstadoActual = "todos";

            // Custom filter de DataTables para filtrar exactamente por restaurante, tipo y estado
            $.fn.dataTable.ext.search.push(function (settings, data, dataIndex) {
                if (settings.nTable.id !== "tablaProductos") {
                    return true;
                }
                var rowNode = tabla.row(dataIndex).node();
                if (!rowNode) return true;

                var rowRest = (rowNode.getAttribute("data-rest") || "").toLowerCase().trim();
                var rowCat = (rowNode.getAttribute("data-cat") || "").toLowerCase().trim();
                var rowEstado = (rowNode.getAttribute("data-estado") || "").toLowerCase().trim();

                // Filtro Estado (Todos vs En Carta vs Quitado)
                if (filtroEstadoActual !== "todos" && rowEstado !== filtroEstadoActual) {
                    return false;
                }

                // Filtro Restaurante
                if (filtroRestActual !== "todos" && rowRest !== filtroRestActual) {
                    return false;
                }

                // Filtro Tipo (Platos vs Bebidas)
                if (filtroTipoActual === "bebida") {
                    if (rowCat !== "bebidas" && rowCat !== "bebida") {
                        return false;
                    }
                } else if (filtroTipoActual === "plato") {
                    if (rowCat === "bebidas" || rowCat === "bebida") {
                        return false;
                    }
                }

                return true;
            });

            // Estilos para los botones activos
            var estiloActivoRest = {
                todos: "background: #2563eb; color: #ffffff; border: 1.5px solid #2563eb; box-shadow: 0 4px 10px rgba(37,99,235,0.25);",
                mcdonalds: "background: #FFC72C; color: #da291c; border: 1.5px solid #da291c; box-shadow: 0 4px 10px rgba(218,41,28,0.25);",
                burgerking: "background: #ff6b1e; color: #ffffff; border: 1.5px solid #D62300; box-shadow: 0 4px 10px rgba(255,107,30,0.25);",
                starbucks: "background: #006241; color: #ffffff; border: 1.5px solid #004d34; box-shadow: 0 4px 10px rgba(0,98,65,0.25);",
                dominos: "background: #006491; color: #ffffff; border: 1.5px solid #004d70; box-shadow: 0 4px 10px rgba(0,100,145,0.25);"
            };

            function actualizarEstiloRestaurantes() {
                $(".btn-filter-rest").each(function () {
                    var r = $(this).data("restaurante");
                    if (r === filtroRestActual) {
                        $(this).addClass("active").attr("style", (estiloActivoRest[r] || estiloActivoRest.todos) + " border-radius: 20px; font-weight: 700; padding: 6px 14px; transition: all 0.2s ease;");
                    } else {
                        $(this).removeClass("active").attr("style", "background: #ffffff; color: #475569; border: 1.5px solid #cbd5e1; border-radius: 20px; font-weight: 700; padding: 6px 14px; transition: all 0.2s ease;");
                    }
                });
            }

            actualizarEstiloRestaurantes();

            $(".btn-filter-rest").on("click", function () {
                filtroRestActual = $(this).data("restaurante");
                actualizarEstiloRestaurantes();
                tabla.draw();
            });

            $(".btn-filter-tipo").on("click", function () {
                $(".btn-filter-tipo").removeClass("active btn-primary text-white").addClass("btn-outline-secondary");
                $(this).addClass("active btn-primary text-white").removeClass("btn-outline-secondary");
                filtroTipoActual = $(this).data("tipo");
                tabla.draw();
            });

            $(".btn-filter-estado").on("click", function () {
                $(".btn-filter-estado").removeClass("active btn-primary text-white").addClass("btn-outline-secondary");
                $(this).addClass("active btn-primary text-white").removeClass("btn-outline-secondary");
                filtroEstadoActual = $(this).data("estado");
                tabla.draw();
            });
        }
        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaProductos);
        } else {
            inicializarTablaProductos();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
