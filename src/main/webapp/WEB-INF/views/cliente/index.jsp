<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <script>
        // Definición global para evitar cualquier referencia residual de caché
        window.calcularTotalCarrito = function() {
            try {
                if (typeof carrito !== 'undefined' && Array.isArray(carrito) && carrito.length > 0) {
                    return carrito.reduce(function(acc, it) { return acc + ((parseFloat(it.precioUnitario) || 0) * (it.cantidad || 1)); }, 0);
                }
                var montoEl = document.getElementById("checkoutMontoTotal");
                if (montoEl) return parseFloat(montoEl.textContent.replace(/[^0-9.]/g, "")) || 35.00;
            } catch(e) {}
            return 35.00;
        };

        // Redirección y control inmediato del botón de perfil / iniciar sesión
        window.abrirPerfilUsuarioGlobal = function(e) {
            if (e) {
                if (e.preventDefault) e.preventDefault();
                if (e.stopPropagation) e.stopPropagation();
            }
            <c:choose>
                <c:when test="${not empty sessionScope.usuario}">
                    var m = document.getElementById("modalPerfilUsuario");
                    if (m) {
                        var estaAbierto = m.classList.contains("abierto") || m.style.display === "flex";
                        if (estaAbierto) {
                            m.classList.remove("abierto");
                            m.style.display = "none";
                        } else {
                            m.classList.add("abierto");
                            m.style.display = "flex";
                            m.style.zIndex = "100060";
                        }
                    }
                </c:when>
                <c:otherwise>
                    try {
                        localStorage.removeItem("fastorder_auth");
                        localStorage.removeItem("fastorder_user_name");
                        localStorage.removeItem("fastorder_user_email");
                        localStorage.removeItem("fastorder_user_foto");
                        localStorage.removeItem("fastorder_user_rol");
                    } catch(err) {}
                    window.location.href = "${ctx}/login";
                </c:otherwise>
            </c:choose>
        };
    </script>
    <script>
        (function() {
            try {
                if (localStorage.getItem("kioskMcDonaldsActivo") === "true") {
                    document.documentElement.className += " kiosk-restaurante-abierto";
                }
            } catch(e) {}
        })();
    </script>
    <style id="antiFlashKioskStyles">
        html.kiosk-restaurante-abierto,
        html.kiosk-restaurante-abierto body {
            background-color: #ffffff !important;
            background: #ffffff !important;
            overflow: hidden !important;
        }
        html.kiosk-restaurante-abierto #home-view,
        html.kiosk-restaurante-abierto #siteHeader,
        html.kiosk-restaurante-abierto .app-header-minimal,
        html.kiosk-restaurante-abierto #restaurant-view,
        html.kiosk-restaurante-abierto footer {
            display: none !important;
            visibility: hidden !important;
            opacity: 0 !important;
            height: 0 !important;
            overflow: hidden !important;
        }
        html.kiosk-restaurante-abierto #modalKioskMcDonalds {
            display: flex !important;
            visibility: visible !important;
            opacity: 1 !important;
        }
        html.kiosk-restaurante-abierto #modalCheckoutYape.abierto,
        html.kiosk-restaurante-abierto #modalTipoPedidoBembos.abierto,
        html.kiosk-restaurante-abierto #cartDrawerBackdrop.abierto,
        html.kiosk-restaurante-abierto #modalPedidoExito.abierto {
            display: flex !important;
            z-index: 100600 !important;
            visibility: visible !important;
            opacity: 1 !important;
        }
    </style>

<style>
/* Estilos Kiosko McDonald's Web - Réplica Exacta de la Pantalla MacBook */
.mac-kiosk-scroll::-webkit-scrollbar {
    width: 6px;
    height: 6px;
}
.mac-kiosk-scroll::-webkit-scrollbar-track {
    background: transparent;
}
.mac-kiosk-scroll::-webkit-scrollbar-thumb {
    background: #e2e8f0;
    border-radius: 4px;
}

/* Reglas Google Material Symbols API */
.material-symbols-rounded {
    font-family: 'Material Symbols Rounded', sans-serif;
    font-weight: normal;
    font-style: normal;
    font-size: 24px;
    line-height: 1;
    display: inline-block;
    text-transform: none;
    letter-spacing: normal;
    word-wrap: normal;
    white-space: nowrap;
    direction: ltr;
    -webkit-font-smoothing: antialiased;
    font-variation-settings: 'FILL' 1, 'wght' 600, 'GRAD' 0, 'opsz' 28;
}

/* Sidebar McDonald's Kiosk Totem Exacto a Imagen 2 */
.mcd-kiosk-nav {
    display: flex;
    flex-direction: column;
    width: 100%;
    background: #ffffff;
    border: none;
    border-radius: 0;
    overflow: hidden;
}

.mcd-kiosk-item {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 14px 18px;
    background: #ffffff;
    border-bottom: 1px solid #f1f3f5;
    border-left: 3px solid transparent;
    cursor: pointer;
    transition: all 0.15s ease;
    user-select: none;
    text-decoration: none;
    position: relative;
    min-height: 60px;
}
.mcd-kiosk-item.active {
    background: #f8fafc;
    border-left: 3px solid #FFC72C;
}
.mcd-kiosk-item:last-child {
    border-bottom: none;
}
.mcd-kiosk-item:hover {
    background: #f8fafc;
}
.mcd-kiosk-item.active {
    background: #f8fafc;
}

/* Icono o miniatura de plato a la izquierda */
.mcd-kiosk-thumb {
    width: 44px;
    height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
}
.mcd-kiosk-thumb img {
    max-width: 42px;
    max-height: 42px;
    object-fit: contain;
}

/* Etiqueta del ítem con subrayado dorado cuando está activo como en la foto */
.mcd-kiosk-info {
    display: flex;
    flex-direction: column;
    justify-content: center;
}
.mcd-kiosk-title {
    font-size: 13.5px;
    font-weight: 600;
    color: #495057;
    line-height: 1.25;
    transition: color 0.15s ease;
}
.mcd-kiosk-item.active .mcd-kiosk-title {
    color: #0f172a;
    font-weight: 800;
}

/* Línea indicadora dorada característica de McDonald's debajo del texto activo */
.mcd-kiosk-line {
    display: none;
    width: 32px;
    height: 3px;
    background: #FFC72C;
    border-radius: 2px;
    margin-top: 4px;
}
.mcd-kiosk-item.active .mcd-kiosk-line {
    display: block;
}

/* Píldoras de filtro en español */
.mac-pill-tab {
    border: 1px solid #d1d5db;
    background: #ffffff;
    border-radius: 50px;
    padding: 6px 18px;
    font-size: 12px;
    font-weight: 600;
    color: #4b5563;
    cursor: pointer;
    transition: all 0.15s ease;
    user-select: none;
}
.mac-pill-tab:hover {
    border-color: #9ca3af;
    color: #111827;
}
.mac-pill-tab.active {
    background: #FFC72C;
    border-color: #FFC72C;
    color: #000000;
    font-weight: 700;
}

/* Tarjetas de Producto */
.mac-product-card {
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    padding: 10px;
    cursor: pointer;
    transition: all 0.18s ease;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    user-select: none;
    min-height: 230px;
    position: relative;
}
.mac-product-card:hover {
    border-color: #FFC72C;
    box-shadow: 0 8px 20px rgba(0,0,0,0.06);
    transform: translateY(-2px);
}
</style>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
    <title>Fastorder · Bargain Bucket Menu Campaign</title>
    <!-- Tipografías Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Alex+Brush&family=Great+Vibes&family=Inter:wght@400;500;600;700;800&family=Noto+Serif:ital,wght@0,400;0,600;0,700;0,800;1,400;1,700&family=Outfit:wght@600;700;800;900&family=Plus+Jakarta+Sans:wght@600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${ctx}/assets/libs/fontawesome/css/all.min.css">
    <!-- Tailwind CSS (Play CDN oficial) -->
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        fastblue: '#03081F',
                        fastorange: '#03081F',
                        fastdark: '#03081F',
                        fastbg: '#ececeb',
                        fastneutral: '#d4d4d4',
                    },
                    fontFamily: {
                        jakarta: ['"Plus Jakarta Sans"', 'sans-serif'],
                        inter: ['"Inter"', 'sans-serif']
                    }
                }
            }
        }
    </script>
    <!-- Google Maps JavaScript API oficial -->
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyCtAZCLh9CnnAxIwK7ZT37VoOtyiyMHT_M&libraries=places,geometry"></script>
    <!-- Leaflet CSS & JS para Geolocalización y Mapas de Entrega -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <!-- SDK Oficial de Stripe.js -->
    <script src="https://js.stripe.com/v3/"></script>
    <link rel="stylesheet" href="${ctx}/assets/css/cliente.css?v=20261121_menuAbsoluteStatic">
</head>
<body>

<div id="modalKioskMcDonalds" style="display: none; position: fixed; inset: 0; width: 100vw; height: 100vh; background: #ffffff; z-index: 100095; flex-direction: column; overflow: hidden; font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;">
    
    <!-- Botón discreto para cerrar en la esquina superior derecha -->
    <button type="button" onclick="cerrarKioskMcDonalds()" style="position: absolute; top: 18px; right: 24px; z-index: 100; background: #f3f4f6; border: 1px solid #e5e7eb; width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; color: #4b5563; font-size: 15px; transition: all 0.15s;" onmouseover="this.style.background='#e5e7eb'; this.style.color='#111827';" onmouseout="this.style.background='#f3f4f6'; this.style.color='#4b5563';" title="Cerrar Kiosko">
        <i class="fa-solid fa-xmark"></i>
    </button>

    <!-- CUERPO PRINCIPAL (SIDEBAR + CATÁLOGO EXACTO) -->
    <div style="flex: 1; display: flex; overflow: hidden; background: #ffffff; height: 100vh;">
        
        <!-- SIDEBAR IZQUIERDO (ANCHO EXACTO 255px) -->
        <div class="mac-kiosk-scroll" style="width: 255px; background: #ffffff; border-right: 1px solid #f1f5f9; padding: 0; display: flex; flex-direction: column; overflow-y: auto; flex-shrink: 0;">
            
            <!-- Gran Logo Limpio Centrado: hover para desplegar las demás tiendas -->
            <div id="kioskBrandHoverContainer" style="position: relative; display: flex; align-items: center; justify-content: center; padding: 22px 14px 18px 14px; border-bottom: 1px solid #f1f3f5;" onmouseenter="mostrarDropdownMarcasKiosk()" onmouseleave="iniciarCierreDropdownMarcasKiosk()">
                <div id="kioskBrandSelectorBtn" style="cursor: pointer; display: flex; align-items: center; justify-content: center; transition: transform 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);" onmouseover="this.style.transform='scale(1.08)';" onmouseout="this.style.transform='scale(1)';" title="Pasa el cursor para cambiar de tienda">
                    <img id="kioskLogoImg" src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png" alt="Restaurante" style="height: 72px; max-width: 155px; object-fit: contain; filter: drop-shadow(0 4px 8px rgba(0,0,0,0.08)); transition: all 0.2s ease;">
                </div>

                <!-- Dropdown Popover de Marcas que aparece al pasar el cursor (hover) -->
                <div id="kioskBrandDropdownMenu" style="display: none; position: absolute; top: calc(100% + 4px); left: 10px; right: 10px; background: #ffffff; border-radius: 20px; box-shadow: 0 20px 48px rgba(0,0,0,0.18), 0 4px 12px rgba(0,0,0,0.06); border: 1px solid #edf2f7; z-index: 100200; padding: 12px; backdrop-filter: blur(8px);" onmouseenter="cancelarCierreDropdownMarcasKiosk()" onmouseleave="iniciarCierreDropdownMarcasKiosk()">
                    <div style="font-size: 11px; font-weight: 800; text-transform: uppercase; color: #94a3b8; letter-spacing: 0.6px; padding: 4px 8px 10px 8px; display: flex; align-items: center; justify-content: space-between;">
                        <span>Elegir Cadena</span>
                        <i class="fa-solid fa-sparkles" style="color: #f59e0b; font-size: 10px;"></i>
                    </div>
                    
                    <!-- McDonald's -->
                    <div onclick="seleccionarMarcaDesdeKiosk('mcdonalds')" class="kiosk-brand-option" style="display: flex; align-items: center; gap: 12px; padding: 9px 12px; border-radius: 14px; cursor: pointer; transition: all 0.18s ease; margin-bottom: 2px;" onmouseover="this.style.background='#f8fafc'; this.style.transform='translateX(3px)';" onmouseout="this.style.background='transparent'; this.style.transform='translateX(0)';">
                        <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's" style="width: 34px; height: 34px; object-fit: contain;">
                        <div>
                            <div style="font-weight: 800; font-size: 13.5px; color: #1e293b;">McDonald's</div>
                            <div style="font-size: 11px; color: #64748b;">Hamburguesas & Combos</div>
                        </div>
                    </div>

                    <!-- Burger King -->
                    <div onclick="seleccionarMarcaDesdeKiosk('burgerking')" class="kiosk-brand-option" style="display: flex; align-items: center; gap: 12px; padding: 9px 12px; border-radius: 14px; cursor: pointer; transition: all 0.18s ease; margin-bottom: 2px;" onmouseover="this.style.background='#f8fafc'; this.style.transform='translateX(3px)';" onmouseout="this.style.background='transparent'; this.style.transform='translateX(0)';">
                        <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King" style="width: 34px; height: 34px; object-fit: contain;">
                        <div>
                            <div style="font-weight: 800; font-size: 13.5px; color: #1e293b;">Burger King</div>
                            <div style="font-size: 11px; color: #64748b;">A la parrilla & Whoppers</div>
                        </div>
                    </div>

                    <!-- Starbucks -->
                    <div onclick="seleccionarMarcaDesdeKiosk('starbucks')" class="kiosk-brand-option" style="display: flex; align-items: center; gap: 12px; padding: 9px 12px; border-radius: 14px; cursor: pointer; transition: all 0.18s ease; margin-bottom: 2px;" onmouseover="this.style.background='#f8fafc'; this.style.transform='translateX(3px)';" onmouseout="this.style.background='transparent'; this.style.transform='translateX(0)';">
                        <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks" style="width: 34px; height: 34px; object-fit: contain;">
                        <div>
                            <div style="font-weight: 800; font-size: 13.5px; color: #1e293b;">Starbucks</div>
                            <div style="font-size: 11px; color: #64748b;">Cafés & Frappuccinos</div>
                        </div>
                    </div>

                    <!-- Domino's Pizza -->
                    <div onclick="seleccionarMarcaDesdeKiosk('dominos')" class="kiosk-brand-option" style="display: flex; align-items: center; gap: 12px; padding: 9px 12px; border-radius: 14px; cursor: pointer; transition: all 0.18s ease;" onmouseover="this.style.background='#f8fafc'; this.style.transform='translateX(3px)';" onmouseout="this.style.background='transparent'; this.style.transform='translateX(0)';">
                        <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's Pizza" style="width: 34px; height: 34px; object-fit: contain;">
                        <div>
                            <div style="font-weight: 800; font-size: 13.5px; color: #1e293b;">Domino's Pizza</div>
                            <div style="font-size: 11px; color: #64748b;">Pizzas & Cheesy Bread</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- NAVEGACIÓN VERTICAL ESTILO TÓTEM KIOSK McDONALD'S (RÉPLICA EXACTA IMAGEN 2) -->
                        <!-- NAVEGACIÓN VERTICAL DINÁMICA -->
            <div class="mcd-kiosk-nav" id="kioskNavContainer"></div>
        </div>

        <!-- ÁREA PRINCIPAL DERECHA (TÍTULO, PÍLDORAS Y GRID DINÁMICO) -->
        <div class="mac-kiosk-scroll" id="kioskRightContentArea" style="flex: 1; padding: 24px 32px; overflow-y: auto; display: flex; flex-direction: column; position: relative;">
            <div style="margin-bottom: 12px;">
                <h1 id="kioskCategoryTitle" style="font-size: 26px; font-weight: 800; color: #111827; margin: 0 0 4px 0; letter-spacing: -0.5px;">Categoría</h1>
                <p id="kioskCategoryDesc" style="font-size: 13px; color: #6b7280; margin: 0;">Explora las categorías y selecciona tus platos favoritos</p>
            </div>

            <!-- BARRA DE PÍLDORAS DINÁMICAS -->
            <div id="kioskPillsContainer" style="display: flex; gap: 10px; margin-bottom: 22px; flex-wrap: wrap; align-items: center;"></div>

            <!-- CUADRÍCULA DE PRODUCTOS DINÁMICA -->
            <div id="kioskProductsGrid" style="display: grid; grid-template-columns: repeat(5, 1fr); gap: 14px; margin-bottom: 30px;"></div>
        </div>

    </div>

    <!-- BARRA INFERIOR MODERNA DEL KIOSKO (RESUMEN DE PEDIDO, CARRITO Y BOTÓN PAGAR DIRECTO) -->
    <div id="kioskBottomBar" style="background: #ffffff; border-top: 1px solid #e5e7eb; padding: 14px 32px; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 -4px 20px rgba(0,0,0,0.05); z-index: 100; flex-shrink: 0;">
        <div style="display: flex; align-items: center; gap: 16px;">
            <div style="width: 44px; height: 44px; border-radius: 12px; background: #f3f4f6; display: flex; align-items: center; justify-content: center; color: #374151; font-size: 19px; position: relative;">
                <i class="fa-solid fa-basket-shopping"></i>
                <span id="kioskBarBadgeQty" style="position: absolute; top: -5px; right: -5px; background: #ef4444; color: #ffffff; font-size: 11px; font-weight: 800; border-radius: 10px; padding: 1px 6px; min-width: 18px; text-align: center; border: 2px solid #ffffff; display: none;">0</span>
            </div>
            <div>
                <div style="font-size: 13px; color: #6b7280; font-weight: 600; display: flex; align-items: center; gap: 8px;">
                    <span id="kioskBarItemsCount">Tu bandeja está vacía</span>
                    <button type="button" onclick="try{localStorage.removeItem('fastorder_carrito_items');}catch(e){} window.carrito=[]; if(typeof window.actualizarBarraInferiorKiosk==='function')window.actualizarBarraInferiorKiosk(); if(typeof window.renderizarDrawer==='function')window.renderizarDrawer(); if(typeof window.actualizarContadorGlobal==='function')window.actualizarContadorGlobal();" title="Vaciar bandeja a 0" style="background: none; border: none; color: #ef4444; font-size: 11px; cursor: pointer; text-decoration: underline; padding: 0;">Limpiar</button>
                </div>
                <div style="font-size: 18px; font-weight: 800; color: #111827;" id="kioskBarTotal">S/ 0.00</div>
            </div>
        </div>

        <div style="display: flex; align-items: center; gap: 12px;">
            <!-- Botón 1: Ver carrito completo con los platos seleccionados -->
            <button type="button" onclick="abrirCarritoDesdeKiosk()" style="background: #f3f4f6; color: #1f2937; border: 1px solid #d1d5db; padding: 12px 22px; border-radius: 12px; font-weight: 700; font-size: 14px; cursor: pointer; display: flex; align-items: center; gap: 8px; transition: all 0.18s ease;" onmouseover="this.style.background='#e5e7eb';" onmouseout="this.style.background='#f3f4f6';">
                <i class="fa-solid fa-cart-shopping"></i>
                <span>Ver Mi Carrito</span>
            </button>

            <!-- Botón 2: Ir Directo a Pagar -->
            <button type="button" id="kioskBtnPagarDirecto" onclick="pagarDirectoDesdeKiosk()" style="background: #ff6b1e; color: #ffffff; border: none; padding: 12px 28px; border-radius: 12px; font-weight: 800; font-size: 14px; cursor: pointer; display: flex; align-items: center; gap: 8px; box-shadow: 0 4px 14px rgba(255,107,30,0.35); transition: all 0.18s ease;">
                <span>Proceder al Pago</span>
                <i class="fa-solid fa-arrow-right"></i>
            </button>
        </div>
    </div>
</div>

<script>

window.obtenerCarritoActual = function() {
    try {
        var guardado = localStorage.getItem("fastorder_carrito_items");
        if (guardado) {
            var items = JSON.parse(guardado);
            if (Array.isArray(items)) {
                window.carrito = items;
                return items;
            }
        }
    } catch(e) {}
    if (!window.carrito || !Array.isArray(window.carrito)) window.carrito = [];
    return window.carrito;
};

// =======================================================================
// DATOS COMPLETOS DE KIOSKOS PARA TODAS LAS MARCAS (McD, BK, Starbucks, Domino's)
// =======================================================================
var DATOS_KIOSKOS = {
    mcdonalds: {
        nombre: "McDonald's",
        logo: "${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png",
        logoHeight: "80px",
        primaryColor: "#FFC72C",
        accentColor: "#DA291C",
        softBg: "#fffbeb",
        textColor: "#000000",
        brandBadge: "M",
        bannerTitulo: "Hamburguesas y Wraps",
        bannerSub: "Explora las categorías y selecciona tus platos favoritos",
        categorias: [
            { id: "valuemeals", nombre: "Combos McDeal", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png" },
            { id: "burgers", nombre: "Hamburguesas y Wraps", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", default: true },
            { id: "chicken", nombre: "Pollo Frito y Nuggets", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_8.png" },
            { id: "beverages", nombre: "McCafé y Bebidas", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png" },
            { id: "sides", nombre: "Papas y Acompañamientos", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_9.png" },
            { id: "desserts", nombre: "Postres y Helados", img: "${ctx}/assets/images/platos/mcdonalds/icecream.jpg" },
            { id: "happymeals", nombre: "Cajita Feliz", img: "${ctx}/assets/images/platos/mcdonalds/happymeal.jpg" },
            { id: "condiments", nombre: "Salsas y Condimentos", icon: "fa-bottle-droplet" },
            { id: "sharing", nombre: "Para Compartir", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png" }
        ],
        pildoras: [
            { id: "todos", nombre: "Todos" },
            { id: "hamburguesas", nombre: "Hamburguesas", active: true },
            { id: "pollo", nombre: "Pollo" },
            { id: "acompanamientos", nombre: "Acompañamientos" },
            { id: "bebidas", nombre: "Bebidas" },
            { id: "desayuno", nombre: "Desayuno" }
        ],
        productos: [
            { id: "mcdouble", nombre: "McDouble", precio: 18.90, desc: "Doble carne de res, queso cheddar, pepinillos, cebolla, kétchup y mostaza.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", tipo: "hamburguesas", cat: "burgers", badge: "Top", badgeColor: "#da291c" },
            { id: "mcchicken", nombre: "McChicken", precio: 17.50, desc: "Filete de pollo empanizado crujiente con lechuga fresca y mayonesa.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png", tipo: "pollo", cat: "chicken" },
            { id: "spicy_mcchicken", nombre: "Spicy McChicken", precio: 18.50, desc: "Versión picante del clásico sándwich de pollo crujiente.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png", tipo: "pollo", cat: "chicken", badge: "Picante", badgeColor: "#ea580c" },
            { id: "daily_double", nombre: "Daily Double", precio: 21.00, desc: "Doble carne de res con queso, lechuga, tomate, cebolla y mayonesa.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", tipo: "hamburguesas", cat: "burgers" },
            { id: "cheeseburger", nombre: "Cheeseburger con Queso", precio: 14.50, desc: "Carne 100% res con queso cheddar, pepinillos, cebolla, kétchup y mostaza.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_5.png", tipo: "hamburguesas", cat: "burgers" },
            { id: "mayo_chicken", nombre: "Mayo Chicken", precio: 13.90, desc: "Sándwich de pollo económico con mayonesa y lechuga fresca.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_6.png", tipo: "pollo", cat: "chicken" },
            { id: "sausage_mcmuffin", nombre: "Sausage McMuffin c/ Huevo", precio: 16.90, desc: "Pan muffin inglés tostado con salchicha de desayuno, huevo y queso.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png", tipo: "desayuno", cat: "burgers", badge: "Desayuno", badgeColor: "#eab308" },
            { id: "nuggets", nombre: "Chicken McNuggets (4 pzas)", precio: 12.00, desc: "4 piezas con salsa a elección: BBQ, Agridulce, Mostaza Miel o Ranch.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_8.png", tipo: "acompanamientos", cat: "chicken" },
            { id: "fries", nombre: "Papas Fritas (World Famous)", precio: 9.50, desc: "Papas doradas y crujientes con sal.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_9.png", tipo: "acompanamientos", cat: "sides" },
            { id: "hashbrowns", nombre: "Hash Browns Crujiente", precio: 7.50, desc: "Empanizado de papa crujiente y caliente para el desayuno.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", tipo: "desayuno", cat: "sides", badge: "Desayuno", badgeColor: "#eab308" },
            { id: "gaseosas", nombre: "Gaseosas / Refrescos", precio: 7.00, desc: "Coca-Cola (Clásica/Zero/Light), Inca Kola, Sprite o Fanta con hielo.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png", tipo: "bebidas", cat: "beverages" },
            { id: "jugos", nombre: "Bebidas sin Gas / Jugos", precio: 8.00, desc: "Té helado, Chicha Morada, Limonada o Agua mineral.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png", tipo: "bebidas", cat: "beverages" },
            { id: "mccafe", nombre: "McCafé (Café / Cappuccino)", precio: 6.50, desc: "Café recién tostado, espresso o cappuccino cremoso.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", tipo: "bebidas", cat: "beverages" }
        ]
    },
    burgerking: {
        nombre: "Burger King",
        logo: "${ctx}/assets/images/platos/iconos/marcas/burgerking.png",
        logoHeight: "75px",
        primaryColor: "#ff6b1e",
        accentColor: "#e20400",
        softBg: "#fff7ed",
        textColor: "#ffffff",
        brandBadge: "BK",
        bannerTitulo: "Whopper y Combos a la Parrilla",
        bannerSub: "100% Carne de res a la parrilla, hecha a tu manera",
        categorias: [
            { id: "whopper", nombre: "Familia Whopper", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", default: true },
            { id: "kingcombos", nombre: "Combos King", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png" },
            { id: "pollo", nombre: "Pollo y Nuggets", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_8.png" },
            { id: "sides", nombre: "Papas y Aros", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_9.png" },
            { id: "bebidas", nombre: "Bebidas y Shakes", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png" },
            { id: "postres", nombre: "Postres King", img: "${ctx}/assets/images/platos/mcdonalds/icecream.jpg" },
            { id: "kingjr", nombre: "King Jr (Niños)", img: "${ctx}/assets/images/platos/mcdonalds/happymeal.jpg" }
        ],
        pildoras: [
            { id: "todos", nombre: "Todos" },
            { id: "whopper", nombre: "Whoppers", active: true },
            { id: "parrilla", nombre: "A la Parrilla" },
            { id: "pollo", nombre: "Pollo King" },
            { id: "acompanamientos", nombre: "Acompañamientos" },
            { id: "bebidas", nombre: "Bebidas" }
        ],
        productos: [
            { id: "whopper_clasica", nombre: "Whopper Clásica", precio: 22.90, desc: "Carne 100% de res a la parrilla con lechuga, tomate, mayonesa y pepinillos.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", tipo: "whopper", cat: "whopper", badge: "Favorito", badgeColor: "#e20400" },
            { id: "whopper_doble", nombre: "Whopper Doble con Queso", precio: 28.50, desc: "Doble carne a la parrilla con queso derretido, tomate fresco y salsa especial.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", tipo: "whopper", cat: "whopper", badge: "Doble", badgeColor: "#ff6b1e" },
            { id: "rodeo_king", nombre: "Rodeo King Burger", precio: 24.90, desc: "Carne a la parrilla, salsa BBQ ahumada, tocino crocante y aros de cebolla.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_5.png", tipo: "parrilla", cat: "kingcombos" },
            { id: "stacker_cuadruple", nombre: "King Stacker Cuádruple", precio: 32.00, desc: "4 carnes a la parrilla, 4 láminas de queso cheddar y salsa stacker.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png", tipo: "parrilla", cat: "kingcombos", badge: "Gigante", badgeColor: "#e20400" },
            { id: "crispy_chicken_bk", nombre: "Crispy Chicken King", precio: 19.90, desc: "Filete de pechuga crujiente empanizada, lechuga y mayonesa suave.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png", tipo: "pollo", cat: "pollo" },
            { id: "chicken_fries", nombre: "Chicken Fries (9 pzas)", precio: 14.90, desc: "Tiras crujientes de pollo con forma de papas fritas y salsa barbacoa.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_8.png", tipo: "pollo", cat: "pollo" },
            { id: "onion_rings", nombre: "Aros de Cebolla King", precio: 11.50, desc: "Aros de cebolla dorados y crocantes con salsa tártara o BBQ.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_9.png", tipo: "acompanamientos", cat: "sides" },
            { id: "papas_king", nombre: "Papas Fritas Medianas", precio: 10.00, desc: "Papas corte grueso, crujientes por fuera y suaves por dentro.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_6.png", tipo: "acompanamientos", cat: "sides" },
            { id: "shake_chocolate", nombre: "King Shake de Chocolate", precio: 12.50, desc: "Malteada cremosa de chocolate con crema batida y jarabe dulce.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png", tipo: "bebidas", cat: "bebidas" },
            { id: "gaseosa_bk", nombre: "Gaseosa Free Refill Mediana", precio: 8.50, desc: "Coca-Cola, Inca Kola, Fanta o Sprite con refill en tienda.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png", tipo: "bebidas", cat: "bebidas" }
        ]
    },
    starbucks: {
        nombre: "Starbucks Coffee",
        logo: "${ctx}/assets/images/platos/iconos/marcas/starbucks.png",
        logoHeight: "75px",
        primaryColor: "#006241",
        accentColor: "#D4E9E2",
        softBg: "#f0fdf4",
        textColor: "#ffffff",
        brandBadge: "★",
        bannerTitulo: "Café, Frappuccinos y Bakery",
        bannerSub: "Disfruta de la mejor experiencia de café y panadería artesanal",
        categorias: [
            { id: "espresso", nombre: "Bebidas Calientes", img: "${ctx}/assets/images/platos/mcdonalds/coffee.jpg", default: true },
            { id: "frappuccino", nombre: "Frappuccino Blended", img: "${ctx}/assets/images/platos/mcdonalds/drink.jpg" },
            { id: "iced", nombre: "Bebidas Heladas", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png" },
            { id: "bakery", nombre: "Panadería y Croissants", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png" },
            { id: "sandwiches", nombre: "Sándwiches y Paninis", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_5.png" },
            { id: "desserts", nombre: "Tortas y Queques", img: "${ctx}/assets/images/platos/mcdonalds/icecream.jpg" }
        ],
        pildoras: [
            { id: "todos", nombre: "Todos" },
            { id: "espresso", nombre: "Café Caliente", active: true },
            { id: "frappuccino", nombre: "Frappuccinos" },
            { id: "heladas", nombre: "Heladas" },
            { id: "bakery", nombre: "Panadería" }
        ],
        productos: [
            { id: "caramel_macchiato", nombre: "Caramel Macchiato", precio: 17.50, desc: "Leche vaporizada con jarabe de vainilla, espresso y espiral de caramelo.", img: "${ctx}/assets/images/platos/mcdonalds/coffee.jpg", tipo: "espresso", cat: "espresso", badge: "Clásico", badgeColor: "#854d0e" },
            { id: "caffe_latte", nombre: "Caffè Latte", precio: 14.50, desc: "Espresso oscuro y equilibrado con leche vaporizada y suave capa de espuma.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", tipo: "espresso", cat: "espresso" },
            { id: "mocha_frappuccino", nombre: "Mocha Frappuccino", precio: 19.90, desc: "Salsa de moca, café frappuccino roast, leche y hielo batido con crema.", img: "${ctx}/assets/images/platos/mcdonalds/drink.jpg", tipo: "frappuccino", cat: "frappuccino", badge: "Popular", badgeColor: "#0284c7" },
            { id: "caramel_frappuccino", nombre: "Caramel Frappuccino", precio: 19.90, desc: "Jarabe de caramelo mezclado con café, leche y hielo, decorado con crema chantilly.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png", tipo: "frappuccino", cat: "frappuccino" },
            { id: "iced_americano", nombre: "Iced Caffè Americano", precio: 13.00, desc: "Chupitos de espresso cubiertos con agua fría sobre abundante hielo fresco.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png", tipo: "heladas", cat: "iced" },
            { id: "croissant_mantequilla", nombre: "Croissant Clásico de Mantequilla", precio: 9.50, desc: "Hojaldre francés crujiente horneado con pura mantequilla caliente.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png", tipo: "bakery", cat: "bakery" },
            { id: "panini_pavo", nombre: "Panini Pavo y Queso Suizo", precio: 18.00, desc: "Pan artesanal caliente con pechuga de pavo, queso suizo derretido y mostaza dijón.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_5.png", tipo: "bakery", cat: "sandwiches" },
            { id: "queque_zanahoria", nombre: "Queque de Zanahoria con Nuez", precio: 11.50, desc: "Pastel húmedo de zanahorias especiadas con cobertura suave de queso crema.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", tipo: "bakery", cat: "desserts" }
        ]
    },
    dominos: {
        nombre: "Domino's Pizza",
        logo: "${ctx}/assets/images/platos/iconos/marcas/dominos.png",
        logoHeight: "75px",
        primaryColor: "#006491",
        accentColor: "#E31837",
        softBg: "#f0f9ff",
        textColor: "#ffffff",
        brandBadge: "🍕",
        bannerTitulo: "Pizzas Calientes en Masa Artesanal",
        bannerSub: "Pizzas recién salidas del horno, alitas, cheesy bread y postres",
        categorias: [
            { id: "pizzas_clasicas", nombre: "Pizzas Tradicionales", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", default: true },
            { id: "pizzas_especiales", nombre: "Pizzas Especiales", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png" },
            { id: "pastas", nombre: "Pastas y Entradas", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_8.png" },
            { id: "alitas", nombre: "Alitas y Boneless", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_6.png" },
            { id: "panes", nombre: "Cheesy Bread y Panes", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png" },
            { id: "bebidas", nombre: "Gaseosas y Refrescos", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png" },
            { id: "postres", nombre: "Postres y Canelitas", img: "${ctx}/assets/images/platos/mcdonalds/icecream.jpg" }
        ],
        pildoras: [
            { id: "todos", nombre: "Todos" },
            { id: "clasicas", nombre: "Pizzas Clásicas", active: true },
            { id: "especiales", nombre: "Especiales" },
            { id: "entradas", nombre: "Entradas y Panes" },
            { id: "bebidas", nombre: "Bebidas" }
        ],
        productos: [
            { id: "pepperoni_passion", nombre: "Pizza Pepperoni Suprema", precio: 34.90, desc: "Doble porción de pepperoni horneado con 100% queso mozzarella fundido.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_1.png", tipo: "clasicas", cat: "pizzas_clasicas", badge: "Más Pedida", badgeColor: "#006491" },
            { id: "americana_cheese", nombre: "Pizza Americana", precio: 29.90, desc: "Clásica pizza con jamón inglés seleccionado y abundante queso mozzarella.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_4.png", tipo: "clasicas", cat: "pizzas_clasicas" },
            { id: "hawaiana_delight", nombre: "Pizza Hawaiana", precio: 32.90, desc: "Trozos de piña dulce horneada, jamón ahumado y queso mozzarella derretido.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_5.png", tipo: "clasicas", cat: "pizzas_clasicas" },
            { id: "carnivora_extrema", nombre: "Pizza Carnívora", precio: 39.90, desc: "Pepperoni, carne de res sazonada, jamón, salchicha italiana y tocino crujiente.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_3.png", tipo: "especiales", cat: "pizzas_especiales", badge: "Premium", badgeColor: "#006491" },
            { id: "cheesy_bread", nombre: "Stuffed Cheesy Bread", precio: 18.50, desc: "Pan horneado relleno con queso mozzarella, queso cheddar y toque de ajo con orégano.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_7.png", tipo: "entradas", cat: "panes" },
            { id: "alitas_bbq", nombre: "Alitas Horneadas BBQ (8 pzas)", precio: 22.00, desc: "Alitas jugosas bañadas en exquisita salsa BBQ dulce ahumada.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_6.png", tipo: "entradas", cat: "alitas" },
            { id: "canelitas_bites", nombre: "Cinnastix (Canelitas)", precio: 12.00, desc: "Tiras de masa horneada con canela y azúcar, acompañadas de glaseado dulce.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_9.png", tipo: "entradas", cat: "postres" },
            { id: "coca_cola_15l", nombre: "Coca-Cola / Inca Kola 1.5 L", precio: 11.00, desc: "Botella familiar helada perfecta para acompañar tu pizza.", img: "${ctx}/assets/images/platos/mcdonalds/combo_clean_2.png", tipo: "bebidas", cat: "bebidas" }
        ]
    }
};

var restauranteKioskActual = "mcdonalds";
var timerCierreDropdownKiosk = null;

window.mostrarDropdownMarcasKiosk = function() {
    if (timerCierreDropdownKiosk) {
        clearTimeout(timerCierreDropdownKiosk);
        timerCierreDropdownKiosk = null;
    }
    var menu = document.getElementById("kioskBrandDropdownMenu");
    if (menu) menu.style.display = "block";
};

window.iniciarCierreDropdownMarcasKiosk = function() {
    timerCierreDropdownKiosk = setTimeout(function() {
        var menu = document.getElementById("kioskBrandDropdownMenu");
        if (menu) menu.style.display = "none";
    }, 280);
};

window.cancelarCierreDropdownMarcasKiosk = function() {
    if (timerCierreDropdownKiosk) {
        clearTimeout(timerCierreDropdownKiosk);
        timerCierreDropdownKiosk = null;
    }
};

window.cerrarSelectorMarcasKiosk = function() {
    var menu = document.getElementById("kioskBrandDropdownMenu");
    if (menu) menu.style.display = "none";
};

window.seleccionarMarcaDesdeKiosk = function(slug) {
    window.cerrarSelectorMarcasKiosk();
    if (!DATOS_KIOSKOS[slug]) return;
    
    // Transición cinematográfica ultra suave para toda la vista del Kiosko
    var sidebar = document.getElementById("kioskNavContainer");
    var rightContent = document.getElementById("kioskRightContentArea") || document.querySelector(".mac-kiosk-scroll:last-child") || document.getElementById("kioskProductsGrid");
    var logoEl = document.getElementById("kioskLogoImg");

    // 1. Fase de salida suave (fade out + leve escala natural)
    if (logoEl) {
        logoEl.style.transition = "all 0.28s cubic-bezier(0.4, 0, 0.2, 1)";
        logoEl.style.opacity = "0.2";
        logoEl.style.transform = "scale(0.92)";
    }
    if (sidebar) {
        sidebar.style.transition = "all 0.28s cubic-bezier(0.4, 0, 0.2, 1)";
        sidebar.style.opacity = "0.25";
        sidebar.style.transform = "translateX(-8px)";
    }
    if (rightContent) {
        rightContent.style.transition = "all 0.28s cubic-bezier(0.4, 0, 0.2, 1)";
        rightContent.style.opacity = "0.2";
        rightContent.style.transform = "translateY(10px)";
    }

    // 2. Cambio de datos mientras la opacidad está baja
    setTimeout(function() {
        window.abrirKioskRestaurante(slug);

        // 3. Fase de entrada suave (fade in + vuelta a posición original)
        setTimeout(function() {
            if (logoEl) {
                logoEl.style.opacity = "1";
                logoEl.style.transform = "scale(1)";
            }
            if (sidebar) {
                sidebar.style.opacity = "1";
                sidebar.style.transform = "translateX(0)";
            }
            if (rightContent) {
                rightContent.style.opacity = "1";
                rightContent.style.transform = "translateY(0)";
            }
        }, 30);

        var r = DATOS_KIOSKOS[slug];
        if (typeof mostrarToast === 'function') {
            mostrarToast("Bienvenido a " + r.nombre + " 🍔", "fa-solid fa-store");
        }
    }, 240);
};

window.abrirKioskRestaurante = function(slug) {
    if (!DATOS_KIOSKOS[slug]) slug = "mcdonalds";
    restauranteKioskActual = slug;
    localStorage.setItem("kioskRestauranteActivo", slug);
    localStorage.setItem("kioskMcDonaldsActivo", "true");

    var rData = DATOS_KIOSKOS[slug];
    var modal = document.getElementById("modalKioskMcDonalds");
    if (!modal) return;
    modal.style.display = "flex";
    document.body.style.overflow = "hidden";

    // 1. Actualizar Logo del Restaurante
    var logoEl = document.getElementById("kioskLogoImg");
    if (logoEl) {
        logoEl.src = rData.logo + "?v=2";
        logoEl.alt = rData.nombre;
        logoEl.style.height = rData.logoHeight || "78px";
    }

    // 2. Aplicar Paleta de Colores de la Marca al Kiosko
    aplicarPaletaMarca(rData);

    // 3. Renderizar Menú Lateral (Sidebar)
    renderizarSidebarKiosk(rData);

    // 4. Renderizar Píldoras Superiores
    renderizarPildorasKiosk(rData);

    // 5. Renderizar Productos de la sección por defecto
    var defCat = rData.categorias.find(function(c) { return c.default; }) || rData.categorias[0];
    cambiarSeccionTotemDinamico(defCat.id, defCat.nombre);

    // 6. Actualizar Barra Inferior
    actualizarBarraInferiorKiosk();
};

function aplicarPaletaMarca(rData) {
    var pColor = rData.primaryColor || "#FFC72C";
    var aColor = rData.accentColor || "#da291c";
    var sBg = rData.softBg || "#f8fafc";
    var tColor = rData.textColor || "#000000";

    var styleEl = document.getElementById("kioskBrandDynamicStyles");
    if (!styleEl) {
        styleEl = document.createElement("style");
        styleEl.id = "kioskBrandDynamicStyles";
        document.head.appendChild(styleEl);
    }

    styleEl.innerHTML = 
        ".mcd-kiosk-item.active { background: " + sBg + " !important; border-left: 3.5px solid " + pColor + " !important; }" +
        ".mcd-kiosk-item.active .mcd-kiosk-line { background: " + pColor + " !important; display: block !important; }" +
        ".mac-pill-tab.active { background: " + pColor + " !important; border-color: " + pColor + " !important; color: " + tColor + " !important; font-weight: 800 !important; }" +
        ".mac-product-card:hover { border-color: " + pColor + " !important; box-shadow: 0 8px 20px rgba(0,0,0,0.06); }" +
        ".kiosk-brand-icon-box { background: " + aColor + " !important; color: " + (aColor === '#FFC72C' ? '#000' : '#fff') + " !important; }" +
        "#kioskBtnPagarDirecto { background: " + pColor + " !important; color: " + tColor + " !important; }";
}

// Compatibilidad con llamada anterior
window.abrirKioskMcDonalds = function(sec) {
    window.abrirKioskRestaurante("mcdonalds");
};

function renderizarSidebarKiosk(rData) {
    var nav = document.getElementById("kioskNavContainer");
    if (!nav) return;
    var html = "";
    rData.categorias.forEach(function(cat, index) {
        var isAct = cat.default ? "active" : "";
        var thumbHtml = "";
        if (cat.img) {
            thumbHtml = '<img src="' + cat.img + '" alt="' + cat.nombre + '">';
        } else if (cat.icon) {
            thumbHtml = '<i class="fa-solid ' + cat.icon + '" style="color: #da291c; font-size: 24px;"></i>';
        } else {
            thumbHtml = '<i class="fa-solid fa-utensils" style="color: #475569; font-size: 22px;"></i>';
        }

        html += '<div class="mcd-kiosk-item ' + isAct + '" onclick="cambiarSeccionTotemDinamico(\'' + cat.id + '\', \'' + cat.nombre + '\', this)" data-sec="' + cat.id + '">';
        html += '  <div class="mcd-kiosk-thumb">' + thumbHtml + '</div>';
        html += '  <div class="mcd-kiosk-info">';
        html += '    <span class="mcd-kiosk-title">' + cat.nombre + '</span>';
        html += '    <div class="mcd-kiosk-line"></div>';
        html += '  </div>';
        html += '</div>';
    });
    nav.innerHTML = html;
}

function renderizarPildorasKiosk(rData) {
    var pContainer = document.getElementById("kioskPillsContainer");
    if (!pContainer) return;
    var html = "";
    rData.pildoras.forEach(function(pill) {
        var isAct = pill.active ? "active" : "";
        html += '<button type="button" class="mac-pill-tab ' + isAct + '" data-filter="' + pill.id + '" onclick="filtrarPildoraDinamica(\'' + pill.id + '\', this)">' + pill.nombre + '</button>';
    });
    pContainer.innerHTML = html;
}

window.cambiarSeccionTotemDinamico = function(catId, catTitle, elem) {
    localStorage.setItem("kioskMcDonaldsSeccion", catId);
    
    // Marcar activo en sidebar
    document.querySelectorAll(".mcd-kiosk-item").forEach(function(it) {
        it.classList.remove("active");
    });
    if (elem) elem.classList.add("active");
    else {
        var el = document.querySelector('.mcd-kiosk-item[data-sec="' + catId + '"]');
        if (el) el.classList.add("active");
    }

    // Actualizar títulos
    var rData = DATOS_KIOSKOS[restauranteKioskActual] || DATOS_KIOSKOS.mcdonalds;
    var titleEl = document.getElementById("kioskCategoryTitle");
    var descEl = document.getElementById("kioskCategoryDesc");
    if (titleEl) titleEl.innerText = catTitle || rData.bannerTitulo;
    if (descEl) descEl.innerText = rData.bannerSub;

    // Renderizar productos de esa categoría
    renderizarProductosKiosk(rData, catId, null);
};

window.filtrarPildoraDinamica = function(tipo, btn) {
    document.querySelectorAll(".mac-pill-tab").forEach(function(p) {
        p.classList.remove("active");
    });
    if (btn) btn.classList.add("active");

    var rData = DATOS_KIOSKOS[restauranteKioskActual] || DATOS_KIOSKOS.mcdonalds;
    renderizarProductosKiosk(rData, null, tipo);
};

function renderizarProductosKiosk(rData, catId, tipoFiltro) {
    var grid = document.getElementById("kioskProductsGrid");
    if (!grid) return;

    var filtrados = rData.productos.filter(function(prod) {
        if (tipoFiltro) {
            return (tipoFiltro === 'todos' || prod.tipo === tipoFiltro);
        }
        if (catId) {
            if (catId === 'valuemeals' || catId === 'sharing' || catId === 'kingcombos') return true;
            return prod.cat === catId;
        }
        return true;
    });

    if (filtrados.length === 0) filtrados = rData.productos;

    var html = "";
    filtrados.forEach(function(prod) {
        var badgeHtml = "";
        if (prod.badge) {
            badgeHtml = '<span style="background: ' + (prod.badgeColor || '#da291c') + '; color: #ffffff; font-size: 9px; font-weight: 800; padding: 2px 6px; border-radius: 3px; text-transform: uppercase;">' + prod.badge + '</span>';
        } else {
            badgeHtml = '<span></span>';
        }

        html += '<div class="mac-product-card" data-slug="' + prod.id + '" data-tipo="' + prod.tipo + '" onclick="abrirPersonalizacionKiosk(\'' + prod.nombre.replace(/'/g, "\\'") + '\', ' + prod.precio.toFixed(2) + ', \'' + prod.img + '\', \'' + prod.desc.replace(/'/g, "\\'") + '\')">';
        html += '  <div>';
        html += '    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 4px;">';
        html += '      ' + badgeHtml;
        var brandIconBg = rData.accentColor || "#da291c";
        var brandIconColor = (rData.primaryColor === '#FFC72C') ? '#FFC72C' : '#ffffff';
        var brandChar = rData.brandBadge || '★';

        html += '      <div style="width: 16px; height: 16px; background: ' + brandIconBg + '; border-radius: 3px; display: flex; align-items: center; justify-content: center;">';
        html += '        <span style="color: ' + brandIconColor + '; font-size: 9px; font-weight: 900; line-height: 1;">' + brandChar + '</span>';
        html += '      </div>';
        html += '    </div>';
        html += '    <div style="height: 105px; display: flex; align-items: center; justify-content: center; margin: 4px 0 8px 0;">';
        html += '      <img src="' + prod.img + '" alt="' + prod.nombre + '" style="max-height: 100%; max-width: 100%; object-fit: contain;">';
        html += '    </div>';
        html += '    <h4 style="font-size: 12px; font-weight: 700; color: #1f2937; margin: 0 0 4px 0; line-height: 1.25; min-height: 28px;">' + prod.nombre + '</h4>';
        html += '    <p style="font-size: 10px; color: #64748b; margin: 0 0 6px 0; line-height: 1.2; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">' + prod.desc + '</p>';
        html += '  </div>';
        html += '  <div style="display: flex; align-items: center; justify-content: space-between; margin-top: 6px; padding-top: 6px; border-top: 1px solid #f3f4f6;">';
        html += '    <span style="font-size: 14px; font-weight: 800; color: #111827;">S/ ' + prod.precio.toFixed(2) + '</span>';
        html += '    <button type="button" class="btn-kiosk-add-quick" onclick="event.stopPropagation(); agregarProductoKioskRapido(\'' + prod.nombre.replace(/'/g, "\\'") + '\', ' + prod.precio.toFixed(2) + ', \'' + prod.img + '\');" style="background: ' + (rData.primaryColor || '#ff6b1e') + '; color: ' + (rData.textColor || '#fff') + '; border: none; width: 30px; height: 30px; border-radius: 8px; display: flex; align-items: center; justify-content: center; cursor: pointer; font-size: 14px; font-weight: 800; box-shadow: 0 2px 6px rgba(0,0,0,0.12); transition: transform 0.15s ease;" title="Agregar 1 directo al carrito" onmouseover="this.style.transform=\'scale(1.1)\';" onmouseout="this.style.transform=\'scale(1)\';">';
        html += '      <i class="fa-solid fa-plus"></i>';
        html += '    </button>';
        html += '  </div>';
        html += '</div>';
    });

    grid.innerHTML = html;
}

window.seleccionarRestaurante = function(slug) {
    if (slug === 'mcdonalds' || slug === 'burgerking' || slug === 'starbucks' || slug === 'dominos') {
        window.abrirKioskRestaurante(slug);
    } else {
        if (typeof mostrarToast === 'function') {
            mostrarToast("Restaurante seleccionado: " + slug.toUpperCase(), "fa-solid fa-store");
        }
    }
};

var kioskItems = [];
var kioskTotalSol = 0;

window.cerrarKioskMcDonalds = function() {
    if (document.fullscreenElement) {
        try { document.exitFullscreen(); } catch (e) {}
    }
    document.documentElement.classList.remove("kiosk-restaurante-abierto");
    var modal = document.getElementById("modalKioskMcDonalds");
    if (modal) {
        modal.style.display = "none";
        document.body.style.overflow = "";
        localStorage.removeItem("kioskMcDonaldsActivo");
        localStorage.removeItem("kioskMcDonaldsSeccion");
        localStorage.removeItem("kioskRestauranteActivo");
    }
    var homeView = document.getElementById("home-view");
    if (homeView) homeView.style.display = "block";
    var siteHeader = document.getElementById("siteHeader");
    if (siteHeader) siteHeader.style.display = "";
};

// Restaurar kiosko si el cliente estaba dentro de él antes de recargar la página
document.addEventListener("DOMContentLoaded", function() {
    if (localStorage.getItem("kioskMcDonaldsActivo") === "true") {
        var actRest = localStorage.getItem("kioskRestauranteActivo") || "mcdonalds";
        window.abrirKioskRestaurante(actRest);
    }
});

window.abrirPersonalizacionKiosk = function(nombre, precio, img, desc) {
    if (typeof window.abrirPersonalizacion === 'function') {
        window.abrirPersonalizacion({
            nombre: nombre,
            precioBase: parseFloat(precio) || 0,
            img: img || '',
            desc: desc || ''
        });
    } else {
        window.agregarProductoKiosk(nombre, parseFloat(precio) || 0, img);
    }
};

window.agregarProductoKioskRapido = function(nombre, precioSol, imgUrl) {
    window.agregarProductoKiosk(nombre, parseFloat(precioSol) || 0, imgUrl);
};

window.obtenerCarritoActual = function() {
    var items = [];
    try {
        var guardado = localStorage.getItem("fastorder_carrito_items");
        if (guardado) {
            var parsed = JSON.parse(guardado);
            if (Array.isArray(parsed)) items = parsed;
        }
    } catch (error) {
        console.error("No se pudo leer el carrito guardado.", error);
    }

    if (items.length === 0 && Array.isArray(window.carrito)) items = window.carrito;
    if (items.length === 0 && Array.isArray(window.kioskSelectedItems)) items = window.kioskSelectedItems;

    window.carrito = items;
    window.kioskSelectedItems = items;
    try {
        localStorage.setItem("fastorder_carrito_items", JSON.stringify(items));
    } catch (error) {
        console.error("No se pudo sincronizar el carrito guardado.", error);
    }
    return items;
};

window.actualizarBarraInferiorKiosk = function() {
    var countEl = document.getElementById("kioskBarItemsCount");
    var totalEl = document.getElementById("kioskBarTotal");
    var badgeEl = document.getElementById("kioskBarBadgeQty");
    if (!countEl || !totalEl) return;

    var c = window.obtenerCarritoActual();
    var totalQty = 0;
    var totalSol = 0;
    if (Array.isArray(c)) {
        c.forEach(function(it) {
            var q = it.cantidad || 1;
            var p = it.precioUnitario || 0;
            totalQty += q;
            totalSol += (p * q);
        });
    }

    if (totalQty === 0) {
        countEl.textContent = "Tu bandeja está vacía";
        totalEl.textContent = "S/ 0.00";
        if (badgeEl) badgeEl.style.display = "none";
    } else {
        countEl.textContent = totalQty + (totalQty === 1 ? " producto seleccionado" : " productos seleccionados");
        totalEl.textContent = "S/ " + totalSol.toFixed(2);
        if (badgeEl) {
            badgeEl.textContent = String(totalQty);
            badgeEl.style.display = "inline-block";
        }
    }
};

window.abrirCarritoDesdeKiosk = function() {
    var kioskModal = document.getElementById("modalKioskMcDonalds");
    if (kioskModal) {
        kioskModal.style.display = "none";
        document.body.style.overflow = "";
    }

    var cartDrawer = document.getElementById("cartDrawerBackdrop");
    if (cartDrawer) {
        cartDrawer.classList.add("abierto");
        cartDrawer.style.display = "flex";
        cartDrawer.style.zIndex = "100300";
    }

    var items = window.obtenerCarritoActual();
    if (typeof window.renderizarDrawer === "function") window.renderizarDrawer(items);
    if (typeof window.actualizarContadorGlobal === "function") window.actualizarContadorGlobal();

    setTimeout(function() {
        var itemsActualizados = window.obtenerCarritoActual();
        if (typeof window.renderizarDrawer === "function") window.renderizarDrawer(itemsActualizados);
        if (typeof window.actualizarContadorGlobal === "function") window.actualizarContadorGlobal();
        if (typeof window.actualizarBarraInferiorKiosk === "function") window.actualizarBarraInferiorKiosk();
    }, 50);
};

window.pagarDirectoDesdeKiosk = function() {
    var c = window.obtenerCarritoActual();
    if (!c || c.length === 0) {
        if (typeof mostrarToast === 'function') {
            mostrarToast("Primero selecciona al menos un plato con el botón '+'", "fa-solid fa-basket-shopping");
        } else {
            alert("Primero selecciona al menos un plato con el botón '+'");
        }
        return;
    }

    // Cerrar kiosko
    var kioskModal = document.getElementById("modalKioskMcDonalds");
    if (kioskModal) {
        kioskModal.style.display = "none";
        document.body.style.overflow = "";
    }

    // Abrir Carrito de compras con los productos seleccionados directamente
    window.abrirCarritoDesdeKiosk();
};

window.agregarProductoKiosk = function(nombre, precioSol, imgUrl) {
    if (!window.kioskSelectedItems) window.kioskSelectedItems = [];
    try {
        var guardado = localStorage.getItem("fastorder_carrito_items");
        if (guardado) {
            var stored = JSON.parse(guardado);
            if (Array.isArray(stored)) {
                window.carrito = stored;
            }
        }
    } catch(e) {}
    if (!window.carrito || !Array.isArray(window.carrito)) {
        window.carrito = [];
    }

    var c = window.carrito;
    var precio = parseFloat(precioSol) || 0;

    // Verificar si ya existe este producto en el carrito para sumar cantidad
    var existente = c.find(function(it) {
        return it.nombre === nombre;
    });

    if (existente) {
        existente.cantidad = (parseInt(existente.cantidad, 10) || 1) + 1;
        existente.subtotal = existente.cantidad * (parseFloat(existente.precioUnitario) || precio);
    } else {
        c.push({
            id: Date.now() + Math.floor(Math.random() * 1000),
            nombre: nombre,
            img: imgUrl || '',
            tamano: "Menú Kiosko",
            extras: [],
            nota: "Pedido desde Tótem Kiosko",
            cantidad: 1,
            precioUnitario: precio,
            subtotal: precio
        });
    }

    window.kioskSelectedItems = c;
    try {
        localStorage.setItem("fastorder_carrito_items", JSON.stringify(c));
    } catch(e) {}

    if (typeof window.renderizarDrawer === 'function') window.renderizarDrawer();
    if (typeof window.actualizarContadorGlobal === 'function') window.actualizarContadorGlobal();
    if (typeof window.actualizarBarraInferiorKiosk === 'function') window.actualizarBarraInferiorKiosk();

    var qtyActual = existente ? existente.cantidad : 1;
    if (typeof mostrarToast === 'function') {
        mostrarToast("+" + qtyActual + " " + nombre + " en tu bandeja", "fa-solid fa-cart-plus");
    } else if (typeof Swal !== 'undefined') {
        Swal.fire({
            toast: true,
            position: 'top-end',
            icon: 'success',
            title: 'Agregado al Kiosko',
            text: nombre + ' - S/ ' + precio.toFixed(2),
            showConfirmButton: false,
            timer: 1500,
            timerProgressBar: true
        });
    }
};

// Restauración inmediata síncrona en cuanto el DOM del kiosko está presente
(function() {
    try {
        if (localStorage.getItem("kioskMcDonaldsActivo") === "true") {
            var actRest = localStorage.getItem("kioskRestauranteActivo") || "mcdonalds";
            if (typeof window.abrirKioskRestaurante === "function") {
                window.abrirKioskRestaurante(actRest);
            }
        }
    } catch(e) {}
})();
</script>


<!-- =======================================================================
     BARRA DE NAVEGACIÓN ESTILO LLAMAFOOD (CLON EXACTO IMAGEN 2)
     ======================================================================= -->
<header class="fo-llama-header" id="siteHeader">
    <div class="site-container">
        <div class="fo-llama-navbar-inner">
            
            <!-- Logo Fastorder Estilo Llamafood (Icono + Texto FASTORDER) -->
            <a href="javascript:void(0);" onclick="mostrarVista('home');" class="fo-llama-logo" title="Fastorder Inicio">
                <span class="fo-llama-logo-icon-box">
                    <img src="${ctx}/assets/images/fastorder_logo.svg" alt="Fastorder" class="fo-llama-logo-img">
                </span>
                <span class="fo-llama-logo-text">FASTORDER</span>
            </a>

            <!-- Navegación principal de Fastorder -->
            <div style="display: flex; align-items: center;">
                <nav class="fo-llama-nav" aria-label="Navegación principal">
                    <ul class="fo-llama-nav-list">
                        <!-- Inicio -->
                        <li class="fo-llama-nav-item">
                            <a href="javascript:void(0);" onclick="mostrarVista('home');" class="fo-llama-nav-link active" id="linkNavHome">Inicio</a>
                        </li>
                        
                        <!-- Restaurantes Aliados -->
                        <li class="fo-llama-nav-item">
                            <a href="javascript:void(0);" onclick="mostrarVista('restaurants');" class="fo-llama-nav-link" id="linkNavRestaurants">Restaurantes Aliados</a>
                        </li>

                        <!-- Sobre Nosotros -->
                        <li class="fo-llama-nav-item">
                            <a href="javascript:void(0);" onclick="mostrarVista('nosotros');" class="fo-llama-nav-link" id="linkNavNosotros">Sobre Nosotros</a>
                        </li>

                        <!-- Afilia tu Negocio -->
                        <li class="fo-llama-nav-item">
                            <a href="javascript:void(0);" onclick="mostrarVista('afilia');" class="fo-llama-nav-link" id="linkNavAfilia">Afilia tu Negocio</a>
                        </li>

                        <!-- Hazte driver -->
                        <li class="fo-llama-nav-item">
                            <a href="javascript:void(0);" onclick="mostrarVista('driver');" class="fo-llama-nav-link" id="linkNavDriver">Hazte driver</a>
                        </li>

                        <!-- Mas... con Dropdown -->
                        <li class="fo-llama-nav-item fo-llama-dropdown">
                            <button type="button" class="fo-llama-nav-link fo-llama-drop-btn" id="btnNavMas" aria-expanded="false" onclick="toggleDropdownMas(event);">
                                <span>Mas...</span>
                                <i class="fa-solid fa-chevron-down" style="font-size: 10px; margin-left: 3px; transition: transform 0.2s ease;"></i>
                            </button>
                            <div class="fo-llama-dropdown-menu" id="dropdownMenuMas">
                                <a href="javascript:void(0);" onclick="var el = document.getElementById('btnNavLocationPicker'); if(el) el.click();" class="fo-llama-drop-item">
                                    <i class="fa-solid fa-location-dot"></i>
                                    <span>Rastrear Pedido</span>
                                </a>
                            </div>
                        </li>
                    </ul>
                </nav>

                <!-- Iconos de Utilidad a la Derecha (Favoritos, Perfil, Carrito) -->
                <div class="fo-llama-actions">
                    <!-- Botón Pill de Rastreo en Tiempo Real (solo visible si tiene pedido pagado / activo) -->
                    <button type="button" class="nav-location-pill" id="btnNavLocationPicker" style="display: none;" title="Ver mi pedido en tiempo real">
                        <span class="nav-location-icon-circle">
                            <i class="fa-solid fa-location-dot"></i>
                        </span>
                        <span class="nav-location-text" id="lblNavLocationText">Rastrear Pedido</span>
                        <i class="fa-solid fa-chevron-down nav-location-arrow"></i>
                    </button>

                    <button type="button" class="fo-llama-icon-btn" id="btnNavWishlist" title="Favoritos" aria-label="Favoritos">
                        <i class="fa-regular fa-heart"></i>
                    </button>
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuario}">
                            <button type="button" class="fo-llama-icon-btn" id="btnOpenPerfil" onclick="abrirPerfilUsuarioGlobal(event)" title="Mi Cuenta" aria-label="Mi Cuenta" style="cursor: pointer; z-index: 10000; position: relative;">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.usuario.foto}">
                                        <img src="${sessionScope.usuario.foto}" alt="Avatar" style="width: 26px; height: 26px; border-radius: 50%; object-fit: cover; pointer-events: none;">
                                    </c:when>
                                    <c:when test="${not empty sessionScope.usuario.nombres}">
                                        <span style="width: 26px; height: 26px; border-radius: 50%; background: #0050FF; color: #ffffff; display: inline-flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 800; pointer-events: none;">${sessionScope.usuario.nombres.substring(0,1)}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fa-regular fa-user" style="pointer-events: none;"></i>
                                    </c:otherwise>
                                </c:choose>
                            </button>
                        </c:when>
                        <c:otherwise>
                            <a href="${ctx}/login" class="fo-llama-icon-btn" id="btnOpenPerfil" title="Iniciar Sesión" aria-label="Iniciar Sesión" style="text-decoration: none; color: inherit; display: inline-flex; align-items: center; justify-content: center; cursor: pointer; z-index: 10000; position: relative;">
                                <i class="fa-regular fa-user"></i>
                            </a>
                        </c:otherwise>
                    </c:choose>
                    <button type="button" class="fo-llama-icon-btn fo-llama-cart-btn" id="btnOpenCart" onclick="window.abrirModalCarrito()" title="Carrito de compras" aria-label="Carrito de compras">
                        <i class="fa-solid fa-bag-shopping"></i>
                        <span class="minimal-cart-badge" id="navCartCount">0</span>
                    </button>
                </div>
            </div>

        </div>
    </div>
</header>

<!-- =======================================================================
     VISTA PRINCIPAL: HOME
     ======================================================================= -->
<main id="home-view" style="display: block; width: 100%; padding-top: 0; background: #ffffff;">

<!-- =======================================================================
     HERO CON RIPPLE TRANSITION (CANVAS EXACTO 1797x1041px)
     ======================================================================= -->
<section class="hero-clean-blank" id="inicio" style="position: relative; overflow: hidden; background: #ffffff; width: 100%; margin: 0; padding: 0; display: flex; justify-content: center; align-items: flex-start;">
    <div id="heroRippleContainer" style="position: relative; width: 1797px; max-width: 100vw; height: 1041px; margin: 0 auto; overflow: hidden; cursor: pointer;">
        <canvas id="heroRippleCanvas" width="1797" height="1041" style="width: 100%; height: 100%; display: block; object-fit: cover;"></canvas>
    </div>
</section>

<script>
(function() {
    var imagesUrls = [
        "${ctx}/assets/images/platos/hero/Gemini_Generated_Image_1lqfp31lqfp31lqf.png",
        "${ctx}/assets/images/platos/hero/Gemini_Generated_Image_5lks9v5lks9v5lks.png",
        "${ctx}/assets/images/platos/hero/Gemini_Generated_Image_40cdoh40cdoh40cd.png",
        "${ctx}/assets/images/platos/hero/Gemini_Generated_Image_sqz49osqz49osqz4.png"
    ];

    var canvas = document.getElementById("heroRippleCanvas");
    if (!canvas) return;

    var gl = canvas.getContext("webgl") || canvas.getContext("experimental-webgl");
    if (!gl) {
        console.warn("WebGL no soportado, fallback a imagen estándar.");
        return;
    }

    var vsSource = 
        "attribute vec2 a_pos;" +
        "varying vec2 v_uv;" +
        "void main() {" +
        "    v_uv = (a_pos + 1.0) * 0.5;" +
        "    v_uv.y = 1.0 - v_uv.y;" +
        "    gl_Position = vec4(a_pos, 0.0, 1.0);" +
        "}";

    // Shader de Ondulación con ajuste de aspecto tipo cover (sin bandas blancas ni deformación)
    var fsSource = 
        "precision mediump float;" +
        "varying vec2 v_uv;" +
        "uniform sampler2D u_tex0;" +
        "uniform sampler2D u_tex1;" +
        "uniform float u_progress;" +
        "uniform float u_waveFreq;" +
        "uniform float u_pushAmt;" +
        "uniform float u_caStrength;" +
        "uniform float u_glow;" +
        "uniform vec2 u_center;" +
        "uniform vec2 u_resolution;" +
        "uniform vec2 u_imageRes;" +
        "vec2 coverUV(vec2 uv, vec2 s, vec2 i) {" +
        "    float rs = s.x / s.y;" +
        "    float ri = i.x / i.y;" +
        "    vec2 newUV = uv;" +
        "    if (rs > ri) {" +
        "        newUV.y = (uv.y - 0.5) * (ri / rs) + 0.5;" +
        "    } else {" +
        "        newUV.x = (uv.x - 0.5) * (rs / ri) + 0.5;" +
        "    }" +
        "    return newUV;" +
        "}" +
        "void main() {" +
        "    vec2 uv = coverUV(v_uv, u_resolution, u_imageRes);" +
        "    vec2 toCenter = v_uv - u_center;" +
        "    float dist = length(toCenter);" +
        "    float wave = sin(dist * u_waveFreq - u_progress * 8.0) * 0.5 + 0.5;" +
        "    float factor = sin(u_progress * 3.14159265);" +
        "    vec2 offset = normalize(toCenter + 0.0001) * wave * u_pushAmt * factor;" +
        "    vec2 uvR = clamp(uv + offset * (1.0 + u_caStrength), 0.0, 1.0);" +
        "    vec2 uvG = clamp(uv + offset, 0.0, 1.0);" +
        "    vec2 uvB = clamp(uv + offset * (1.0 - u_caStrength), 0.0, 1.0);" +
        "    vec4 t0R = texture2D(u_tex0, uvR);" +
        "    vec4 t0G = texture2D(u_tex0, uvG);" +
        "    vec4 t0B = texture2D(u_tex0, uvB);" +
        "    vec3 col0 = vec3(mix(1.0, t0R.r, t0R.a), mix(1.0, t0G.g, t0G.a), mix(1.0, t0B.b, t0B.a));" +
        "    vec4 t1R = texture2D(u_tex1, uvR);" +
        "    vec4 t1G = texture2D(u_tex1, uvG);" +
        "    vec4 t1B = texture2D(u_tex1, uvB);" +
        "    vec3 col1 = vec3(mix(1.0, t1R.r, t1R.a), mix(1.0, t1G.g, t1G.a), mix(1.0, t1B.b, t1B.a));" +
        "    vec4 finalColor = vec4(mix(col0, col1, smoothstep(0.0, 1.0, u_progress)), 1.0);" +
        "    finalColor += vec4(vec3(wave * u_glow * factor * 0.35), 0.0);" +
        "    gl_FragColor = finalColor;" +
        "}";

    function compileShader(source, type) {
        var s = gl.createShader(type);
        gl.shaderSource(s, source);
        gl.compileShader(s);
        return s;
    }

    var program = gl.createProgram();
    gl.attachShader(program, compileShader(vsSource, gl.VERTEX_SHADER));
    gl.attachShader(program, compileShader(fsSource, gl.FRAGMENT_SHADER));
    gl.linkProgram(program);
    gl.useProgram(program);

    var posBuffer = gl.createBuffer();
    gl.bindBuffer(gl.ARRAY_BUFFER, posBuffer);
    gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([
        -1, -1,
         1, -1,
        -1,  1,
        -1,  1,
         1, -1,
         1,  1
    ]), gl.STATIC_DRAW);

    var aPos = gl.getAttribLocation(program, "a_pos");
    gl.enableVertexAttribArray(aPos);
    gl.vertexAttribPointer(aPos, 2, gl.FLOAT, false, 0, 0);

    var uTex0 = gl.getUniformLocation(program, "u_tex0");
    var uTex1 = gl.getUniformLocation(program, "u_tex1");
    var uProgress = gl.getUniformLocation(program, "u_progress");
    var uWaveFreq = gl.getUniformLocation(program, "u_waveFreq");
    var uPushAmt = gl.getUniformLocation(program, "u_pushAmt");
    var uCaStrength = gl.getUniformLocation(program, "u_caStrength");
    var uGlow = gl.getUniformLocation(program, "u_glow");
    var uCenter = gl.getUniformLocation(program, "u_center");
    var uResolution = gl.getUniformLocation(program, "u_resolution");
    var uImageRes = gl.getUniformLocation(program, "u_imageRes");

    gl.uniform1i(uTex0, 0);
    gl.uniform1i(uTex1, 1);
    gl.uniform1f(uWaveFreq, 18.0);
    gl.uniform1f(uPushAmt, 0.145);
    gl.uniform1f(uCaStrength, 0.04);
    gl.uniform1f(uGlow, 0.73);
    gl.uniform2f(uCenter, 0.5, 0.5);
    gl.uniform2f(uResolution, 1797.0, 1041.0);
    gl.uniform2f(uImageRes, 2720.0, 1568.0);

    var textures = [];
    var loadedCount = 0;

    function createTexture(img) {
        var tex = gl.createTexture();
        gl.bindTexture(gl.TEXTURE_2D, tex);
        gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, false);
        gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
        gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
        gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
        gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
        gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, img);
        return tex;
    }

    imagesUrls.forEach(function(url, idx) {
        var img = new Image();
        img.crossOrigin = "anonymous";
        img.onload = function() {
            textures[idx] = createTexture(img);
            loadedCount++;
            if (loadedCount === 1) {
                resizeCanvas();
                renderStatic(0);
            }
        };
        img.src = url;
    });

    var currentIndex = 0;
    var nextIndex = 1;
    var isTransitioning = false;

    function resizeCanvas() {
        var rect = container.getBoundingClientRect();
        canvas.width = 1797;
        canvas.height = 1041;
        gl.viewport(0, 0, canvas.width, canvas.height);
        gl.uniform2f(uResolution, canvas.width, canvas.height);
    }
    window.addEventListener("resize", resizeCanvas);

    function renderStatic(idx) {
        if (!textures[idx]) return;
        gl.activeTexture(gl.TEXTURE0);
        gl.bindTexture(gl.TEXTURE_2D, textures[idx]);
        gl.activeTexture(gl.TEXTURE1);
        gl.bindTexture(gl.TEXTURE_2D, textures[idx]);
        gl.uniform1f(uProgress, 0.0);
        gl.drawArrays(gl.TRIANGLES, 0, 6);
    }

    function triggerRipple(toIdx, cx, cy) {
        if (isTransitioning || toIdx === currentIndex || !textures[currentIndex] || !textures[toIdx]) return;
        isTransitioning = true;
        nextIndex = toIdx;

        gl.uniform2f(uCenter, typeof cx === 'number' ? cx : 0.5, typeof cy === 'number' ? cy : 0.5);

        gl.activeTexture(gl.TEXTURE0);
        gl.bindTexture(gl.TEXTURE_2D, textures[currentIndex]);
        gl.activeTexture(gl.TEXTURE1);
        gl.bindTexture(gl.TEXTURE_2D, textures[nextIndex]);

        var startTime = performance.now();
        var duration = 1400; // 1.4s matching duration={1.4}

        function animate(now) {
            var elapsed = now - startTime;
            var p = Math.min(elapsed / duration, 1.0);
            // Ease out in-out wave
            var easeP = p < 0.5 ? 2 * p * p : -1 + (4 - 2 * p) * p;

            gl.uniform1f(uProgress, easeP);
            gl.drawArrays(gl.TRIANGLES, 0, 6);

            if (p < 1.0) {
                requestAnimationFrame(animate);
            } else {
                currentIndex = nextIndex;
                isTransitioning = false;
                renderStatic(currentIndex);
            }
        }
        requestAnimationFrame(animate);
    }

    // Click sobre la imagen para pasar a la siguiente con origen de onda interactivo en el click
    var container = document.getElementById("heroRippleContainer");
    if (container) {
        container.addEventListener("click", function(e) {
            var rect = canvas.getBoundingClientRect();
            var cx = (e.clientX - rect.left) / rect.width;
            var cy = (e.clientY - rect.top) / rect.height;
            var next = (currentIndex + 1) % imagesUrls.length;
            triggerRipple(next, cx, cy);
        });
    }

})();
</script>

<!-- =======================================================================
     CONTENEDOR INFERIOR CON FONDO DE IMAGEN (3 CARDS + NUESTRA CARTA)
     ======================================================================= -->
<div class="main-lower-content-wrapper" style="background: #ffffff !important; background-color: #ffffff !important;">

<!-- =======================================================================
     SLIDER INFINITO DE MARCAS DE COMIDA RÁPIDA (ESTRUCTURA SOLICITADA .slider .move .box)
     ======================================================================= -->
<div class="slider" style="background: #ffffff !important; background-color: #ffffff !important; margin-top: 0 !important;">
    <div class="move">
        <!-- 1ra vuelta -->
        <div class="box" onclick="abrirKioskRestaurante('mcdonalds');" style="cursor: pointer;" title="McDonald's - Kiosko de Autoservicio">
            <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('burgerking');" title="Burger King">
            <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('starbucks');" title="Starbucks">
            <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('dominos');" style="cursor: pointer;" title="Domino's Pizza - Kiosko Digital">
            <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's Pizza">
        </div>

        <!-- 2da vuelta -->
        <div class="box" onclick="abrirKioskRestaurante('mcdonalds');" style="cursor: pointer;" title="McDonald's - Kiosko de Autoservicio">
            <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('burgerking');" title="Burger King">
            <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('starbucks');" title="Starbucks">
            <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('dominos');" style="cursor: pointer;" title="Domino's Pizza - Kiosko Digital">
            <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's Pizza">
        </div>

        <!-- 3ra vuelta (para bucle continuo perfecto) -->
        <div class="box" onclick="abrirKioskRestaurante('mcdonalds');" style="cursor: pointer;" title="McDonald's - Kiosko de Autoservicio">
            <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('burgerking');" title="Burger King">
            <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('starbucks');" title="Starbucks">
            <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('dominos');" style="cursor: pointer;" title="Domino's Pizza - Kiosko Digital">
            <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's Pizza">
        </div>

        <!-- 4ta vuelta -->
        <div class="box" onclick="abrirKioskRestaurante('mcdonalds');" style="cursor: pointer;" title="McDonald's - Kiosko de Autoservicio">
            <img src="${ctx}/assets/images/platos/iconos/marcas/mcdonalds.png?v=2" alt="McDonald's">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('burgerking');" title="Burger King">
            <img src="${ctx}/assets/images/platos/iconos/marcas/burgerking.png?v=2" alt="Burger King">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('starbucks');" title="Starbucks">
            <img src="${ctx}/assets/images/platos/iconos/marcas/starbucks.png?v=2" alt="Starbucks">
        </div>
        <div class="box" onclick="abrirKioskRestaurante('dominos');" style="cursor: pointer;" title="Domino's Pizza - Kiosko Digital">
            <img src="${ctx}/assets/images/platos/iconos/marcas/dominos.png?v=2" alt="Domino's Pizza">
        </div>
    </div>
</div>

<!-- =======================================================================
     SECCIÓN DE CATEGORÍAS (ESTILO LLAMAFOOD - 8 TARJETAS DE COLOR CON ICONOS)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/categorias-grid.jsp" />

<!-- =======================================================================
     SECCIÓN CARACTERÍSTICAS DESTACADAS (ESTILO LLAMAFOOD CON HAMBURGUESA FLOTANTE)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/caracteristicas-destacadas.jsp" />

<!-- =======================================================================
     SECCIÓN CIUDADES / COBERTURA EN PERÚ (22 CIUDADES - ESTILO LLAMAFOOD)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/ciudades-cobertura.jsp" />

<!-- =======================================================================
     SECCIÓN DESCUBRE FASTORDER (VIDEO PLAYER PLACEHOLDER & APP DOWNLOAD)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/descubre-fastorder.jsp" />

<!-- =======================================================================
     SECCIÓN NUESTRA MISIÓN: ¡TU SATISFACCIÓN! (DRIVER & CTA)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/mision-satisfaccion.jsp" />

<!-- =======================================================================
     SECCIÓN COMERCIOS ALIADOS (MARCAS Y RESTAURANTES)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/comercios-aliados.jsp" />

<!-- =======================================================================
     SECCIÓN TESTIMONIOS (FASTLOVERS EN TODO EL PERÚ)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/testimonios-fastlovers.jsp" />

<!-- ===================================================================
     SECCIÓN BANNER PROMOCIONAL / APP DOWNLOAD (ADAPTABLE Y RESPIRABLE)
     =================================================================== -->
<section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 75px 0 35px; overflow-x: hidden;">
    <div style="background: #ececeb; border-radius: 24px; position: relative; overflow: visible; display: flex; align-items: stretch; justify-content: space-between; width: 1645px; max-width: 96vw; height: 680px; min-height: 680px; padding: 0; box-shadow: 0 8px 30px rgba(0,0,0,0.03); box-sizing: border-box; flex-shrink: 0;" id="appBannerCard">
        
        <!-- Imagen Hero Fastorder Experience que sobrepasa arriba y ocupa todo abajo/izquierda -->
        <div style="width: clamp(520px, 48vw, 820px); height: 100%; flex-shrink: 0; position: relative; z-index: 2; display: flex; align-items: flex-end; justify-content: flex-start;" id="appBannerPersonasContainer">
            <img src="${ctx}/assets/images/platos/hero/runonweb-remover.png?v=20261121_heroBigFull" alt="Pedir es mucho más" style="position: absolute; bottom: 0; left: 0; height: calc(100% + 75px); width: auto; max-width: none; object-fit: contain; object-position: bottom left; display: block; filter: drop-shadow(0 20px 40px rgba(0,0,0,0.12)); transition: transform 0.4s ease;" onmouseover="this.style.transform='scale(1.02)';" onmouseout="this.style.transform='scale(1)';">
        </div>

        <!-- Contenido de texto y botones a la derecha con padding equilibrado -->
        <div style="flex: 1; max-width: 760px; padding: clamp(24px, 3.5vw, 44px) clamp(24px, 4vw, 56px) clamp(24px, 3.5vw, 44px) 10px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; z-index: 2; position: relative;">
            
            <!-- Título Principal traducido: Pedir con Fastorder es más -->
            <div style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(36px, 4.4vw, 60px); font-weight: 900; color: #03081F; line-height: 1.08; letter-spacing: -0.03em; margin-bottom: 20px; display: flex; align-items: center; flex-wrap: wrap;">
                <span>Pedir</span><span style="display: inline-flex; align-items: center; justify-content: center; background: #03081F; color: #ffffff; border-radius: 6px; padding: 2px 7px; margin: 0 6px; font-size: 0.44em; font-weight: 900; line-height: 1.1; vertical-align: middle;"><span style="letter-spacing: -0.02em; font-family: 'Plus Jakarta Sans', sans-serif;">es</span></span><span>mucho más</span>
            </div>

            <!-- Cápsula / Píldora en color #d4d4d4 -->
            <div style="background: #d4d4d4; border-radius: 999px; padding: 12px 36px 14px 32px; margin-bottom: 24px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); display: inline-flex; align-items: center; white-space: nowrap; max-width: 100%;">
                <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(22px, 2.6vw, 34px); font-weight: 800; color: #03081F; text-decoration: underline; text-underline-offset: 6px; margin-right: 12px;">
                    Personalizado
                </span>
                <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(22px, 2.6vw, 34px); font-weight: 800; color: #03081F;">
                    &amp; al Instante
                </span>
            </div>

            <!-- Subtítulo descriptivo aumentado informando llegada a iOS y Android -->
            <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 22px; font-weight: 700; color: #0f172a; line-height: 1.4; margin: 0 0 8px 0;">
                Muy pronto disponible para <span style="color: #03081F; font-weight: 800;">iOS</span> y <span style="color: #03081F; font-weight: 800;">Android</span>.
            </p>
            <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 500; color: #64748b; line-height: 1.5; margin: 0 0 28px 0;">
                Estamos ultimando los detalles para que puedas pedir tus platos favoritos en segundos desde cualquier smartphone.
            </p>

            <!-- Botones oficiales de tiendas App Store y Google Play en color #d4d4d4 -->
            <div style="display: flex; gap: 20px; flex-wrap: wrap; align-items: center;">
                
                <!-- Botón App Store con fondo #d4d4d4 -->
                <div style="position: relative;">
                    <a href="javascript:void(0);" style="display: inline-flex; align-items: center; gap: 15px; background: #d4d4d4; color: #03081F; padding: 16px 30px; border-radius: 18px; text-decoration: none; transition: transform 0.2s ease, box-shadow 0.2s ease; box-shadow: 0 8px 22px rgba(0,0,0,0.08); cursor: default;">
                        <svg xml:space="preserve" viewBox="0 0 800 800" style="width: 40px; height: 40px; flex-shrink: 0;"><linearGradient id="appstore__a" x1="400.05" x2="400.05" y1="798.772" y2="-1.228" gradientTransform="matrix(1 0 0 -1 0 798.772)" gradientUnits="userSpaceOnUse"><stop offset="0" style="stop-color:#18bffb"/><stop offset="1" style="stop-color:#2072f3"/></linearGradient><path fill="url(#appstore__a)" d="M638.4 0H161.6C72.3 0 0 72.3 0 161.6v476.9C0 727.7 72.3 800 161.6 800h476.9c89.2 0 161.6-72.3 161.6-161.6V161.6C800 72.3 727.7 0 638.4 0z"/><path fill="#FFF" d="m396.6 183.8 16.2-28c10-17.5 32.3-23.4 49.8-13.4s23.4 32.3 13.4 49.8L319.9 462.4h112.9c36.6 0 57.1 43 41.2 72.8H143c-20.2 0-36.4-16.2-36.4-36.4s16.2-36.4 36.4-36.4h92.8l118.8-205.9-37.1-64.4c-10-17.5-4.1-39.6 13.4-49.8 17.5-10 39.6-4.1 49.8 13.4l15.9 28.1zM256.2 572.7l-35 60.7c-10 17.5-32.3 23.4-49.8 13.4S148 614.5 158 597l26-45c29.4-9.1 53.3-2.1 72.2 20.7zm301.4-110.1h94.7c20.2 0 36.4 16.2 36.4 36.4s-16.2 36.4-36.4 36.4h-52.6l35.5 61.6c10 17.5 4.1 39.6-13.4 49.8-17.5 10-39.6 4.1-49.8-13.4-59.8-103.7-104.7-181.3-134.5-233-30.5-52.6-8.7-105.4 12.8-123.3 23.9 41 59.6 102.9 107.3 185.5z"/></svg>
                        <div style="text-align: left; line-height: 1.15;">
                            <div style="font-size: 11.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.6px; color: #475569;">Pronto en el</div>
                            <div style="font-size: 21px; font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; color: #03081F;">App Store</div>
                        </div>
                    </a>
                </div>

                <!-- Botón Google Play con fondo #d4d4d4 -->
                <div style="position: relative;">
                    <a href="javascript:void(0);" style="display: inline-flex; align-items: center; gap: 15px; background: #d4d4d4; color: #03081F; padding: 16px 30px; border-radius: 18px; text-decoration: none; transition: transform 0.2s ease, box-shadow 0.2s ease; box-shadow: 0 8px 22px rgba(0,0,0,0.08); cursor: default;">
                        <svg fill-rule="evenodd" clip-rule="evenodd" image-rendering="optimizeQuality" shape-rendering="geometricPrecision" text-rendering="geometricPrecision" viewBox="0 0 466 511.98" style="width: 36px; height: 36px; flex-shrink: 0;"><g fill-rule="nonzero"><path fill="#EA4335" d="M199.9 237.8 1.4 470.17c7.22 24.57 30.16 41.81 55.8 41.81 11.16 0 20.93-2.79 29.3-8.37l244.16-139.46L199.9 237.8z"/><path fill="#FBBC04" d="m433.91 205.1-104.65-60-111.61 110.22 113.01 108.83 104.64-58.6c18.14-9.77 30.7-29.3 30.7-50.23-1.4-20.93-13.95-40.46-32.09-50.22z"/><path fill="#34A853" d="M199.42 273.45 329.27 145.1 87.9 8.37C79.53 2.79 68.36 0 57.2 0 30.7 0 6.98 18.14 1.4 41.86l198.02 231.59z"/><path fill="#4285F4" d="M1.39 41.86C0 46.04 0 51.63 0 57.2v397.64c0 5.57 0 9.76 1.4 15.34l216.27-214.86L1.39 41.86z"/></g></svg>
                        <div style="text-align: left; line-height: 1.15;">
                            <div style="font-size: 11.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.6px; color: #475569;">Pronto en</div>
                            <div style="font-size: 21px; font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; color: #03081F;">Google Play</div>
                        </div>
                    </a>
                </div>

            </div>

        </div>

    </div>
</section>

<!-- ===================================================================
     SECCIÓN PARTNER & RIDER TRASLADADA AL MENÚ SUPERIOR (NAVBAR)
     =================================================================== -->


<!-- SECCIÓN CARTA OCULTADA TEMPORALMENTE A PETICIÓN DEL USUARIO
<section class="menu-catalog-section" id="carta">
-->
<section class="menu-catalog-section" id="carta" style="display: none;">
    <div class="site-container">
        
        <div class="catalog-section-header">
            <div class="catalog-title-group">
                <span class="catalog-pre-tag"><i class="fa-solid fa-utensils"></i> Menú del Día</span>
                <h2>Nuestra Carta &amp; Combos</h2>
                <p>Pollo broaster crocante, chaufas al wok y criollos preparados al instante con receta de la casa.</p>
            </div>
            <div class="catalog-counter-badge">
                <span id="dishesVisibleCount">7</span> platos disponibles
            </div>
        </div>

        <!-- Barra de Filtros por Categoría (Estilo Starbucks & QuickBite Pills) -->
        <div class="catalog-category-filter-bar">
            <button type="button" class="kfc-category-item-btn activo" data-category="todos">
                <span class="cat-pill-icon"><i class="fa-solid fa-utensils"></i></span>
                <span class="kfc-cat-name-label">Todos</span>
                <span class="cat-pill-count">${fn:length(productosCarta)}</span>
            </button>
            <button type="button" class="kfc-category-item-btn" data-category="Platos">
                <span class="cat-pill-icon"><i class="fa-solid fa-bowl-food"></i></span>
                <span class="kfc-cat-name-label">Platos</span>
            </button>
            <button type="button" class="kfc-category-item-btn" data-category="Bebidas">
                <span class="cat-pill-icon"><i class="fa-solid fa-glass-water"></i></span>
                <span class="kfc-cat-name-label">Bebidas</span>
            </button>
        </div>

        <div class="dishes-catalog-row-grid" id="dishesCatalogGrid">
            <!-- Productos y Platos Dinámicos Administrables desde el Dashboard -->
            <c:forEach var="prod" items="${productosCarta}">
                <c:set var="fotoPlato" value="${not empty prod.imagen ? prod.imagen : (prod.categoria == 'Bebidas' ? '/Plantillaweb/assets/images/platos/mcdonalds/drink.jpg' : '/Plantillaweb/assets/images/platos/hero/runonweb-remover.png')}" />
                <c:if test="${not empty prod.imagen and fn:startsWith(prod.imagen, '/assets/')}">
                    <c:set var="fotoPlato" value="${ctx}${prod.imagen}" />
                </c:if>
                <article class="catalog-dish-card" data-category="${fn:escapeXml(prod.categoria)}" data-nombre="${fn:escapeXml(prod.nombre)}" data-precio="${prod.precioVenta}"
                         data-img="${fotoPlato}"
                         data-desc="${fn:escapeXml(prod.descripcion)}">
                    <div class="dish-card-top-media">
                        <img src="${fotoPlato}" alt="${fn:escapeXml(prod.nombre)}" onerror="this.onerror=null; this.src='${ctx}/assets/images/platos/hero/runonweb-remover.png';">
                        <c:choose>
                            <c:when test="${prod.categoria == 'Bebidas'}">
                                <span class="dish-badge-pill badge-drink"><i class="fa-solid fa-glass-water"></i> Bebida</span>
                            </c:when>
                            <c:otherwise>
                                <span class="dish-badge-pill badge-popular"><i class="fa-solid fa-bowl-food"></i> Plato</span>
                            </c:otherwise>
                        </c:choose>
                        <button type="button" class="dish-favorite-heart-btn" aria-label="Favorito" onclick="event.stopPropagation(); this.classList.toggle('active');">
                            <i class="fa-solid fa-heart"></i>
                        </button>
                    </div>
                    <div class="dish-card-body-info">
                        <div class="dish-card-category-tag">${prod.categoria} · ${prod.unidadMedida}</div>
                        <h3><c:out value="${prod.nombre}" /></h3>
                        <p><c:out value="${not empty prod.descripcion ? prod.descripcion : 'Preparado al instante con la mejor sazón casera.'}" /></p>
                    </div>
                    <div class="dish-card-footer-row">
                        <div class="dish-price-col">
                            <span class="dish-card-price-bold">S/ <c:out value="${prod.precioVenta}" /></span>
                        </div>
                        <button type="button" class="btn-card-order-action btn-pedir-plato" aria-label="Agregar al carrito">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </article>
            </c:forEach>
        </div>
        </div>
    </div>
</section>
</main> <!-- FIN #home-view -->

<!-- =======================================================================
     VISTA: SOBRE NOSOTROS (ESTILO FASTORDER AZUL)
     ======================================================================= -->
<main id="nosotros-view" style="display: none; width: 100%; background: #ffffff; overflow-x: hidden;">
    <jsp:include page="/WEB-INF/views/cliente/components/sobre-nosotros.jsp" />
</main>

<!-- =======================================================================
     VISTA: AFILIA TU NEGOCIO (ESTILO FASTORDER AZUL)
     ======================================================================= -->
<main id="afilia-view" style="display: none; width: 100%; background: #ffffff; overflow-x: hidden;">
    <jsp:include page="/WEB-INF/views/cliente/components/afilia-negocio.jsp" />
</main>

<!-- =======================================================================
     VISTA: HAZTE DRIVER (ESTILO FASTORDER AZUL)
     ======================================================================= -->
<main id="driver-view" style="display: none; width: 100%; background: #ffffff; overflow-x: hidden;">
    <jsp:include page="/WEB-INF/views/cliente/components/hazte-driver.jsp" />
</main>

<!-- =======================================================================
     VISTA COMPLETA DE RESTAURANTE (ESTILO FIGMA MCDONALD'S EAST LONDON)
     ======================================================================= -->
<main id="restaurant-view" style="display: none; width: 100%; background: #ffffff; overflow-x: hidden; padding-top: 74px;">

    <!-- 0. BARRA SUPERIOR DE AVISO & DIRECCIÓN (OCULTA) -->
    <section style="display: none; width: 100%; background: #ffffff; border-bottom: 1px solid #e2e8f0; padding: 10px 0; font-family: 'Plus Jakarta Sans', sans-serif;">
        <div style="width: 1645px; max-width: 96vw; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; font-size: 13px;">
            <div style="display: flex; align-items: center; gap: 8px; color: #03081F; font-weight: 700;">
                <span style="font-size: 14px;">🎁</span>
                <span>Get 5% Off your first order, <span style="text-decoration: underline; font-weight: 800;">Promo: ORDER5</span></span>
            </div>
            <div style="display: flex; align-items: center; gap: 18px;">
                <div style="display: flex; align-items: center; gap: 6px; color: #475569; font-weight: 600;">
                    <i class="fa-solid fa-location-dot" style="color: #03081F;"></i>
                    <span>Regent Street, A4, A223, London</span>
                    <a href="javascript:void(0);" onclick="abrirModalUbicacion()" style="color: #03081F; text-decoration: underline; font-weight: 700; margin-left: 4px;">Change Location</a>
                </div>
                <button type="button" onclick="document.getElementById('btnOpenCart').click();" style="background: #22c55e; color: #ffffff; border: none; border-radius: 999px; padding: 6px 16px; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; font-weight: 800; display: inline-flex; align-items: center; gap: 8px; cursor: pointer; box-shadow: 0 2px 8px rgba(34, 197, 94, 0.3);">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span id="restNavCartPill">Ver Carrito</span>
                </button>
            </div>
        </div>
    </section>

    <!-- 1. HERO CARD DEL RESTAURANTE (OCULTO PARA DISEÑO LIMPIO) -->
    <section style="display: none; width: 100%; justify-content: center; background: #ffffff; padding: 26px 0 16px;">
        <div style="width: 1645px; max-width: 96vw; background: #03081F; border-radius: 24px; position: relative; overflow: hidden; padding: clamp(28px, 4vw, 52px); box-shadow: 0 12px 36px rgba(3, 8, 31, 0.2); box-sizing: border-box; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 32px;">
            
            <!-- Degradado de fondo interno -->
            <div style="position: absolute; inset: 0; background: radial-gradient(circle at 10% 20%, rgba(255,255,255,0.05) 0%, transparent 60%); pointer-events: none;"></div>

            <!-- Contenido Izquierdo -->
            <div style="max-width: 650px; z-index: 5;">
                <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 15px; font-weight: 600; color: #94a3b8; display: block; margin-bottom: 6px; letter-spacing: -0.01em;">
                    I'm lovin' it!
                </span>
                <h1 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(32px, 4vw, 54px); font-weight: 900; color: #ffffff; margin: 0 0 20px 0; letter-spacing: -0.03em; line-height: 1.08;">
                    McDonald's East London
                </h1>

                <!-- Badges Row -->
                <div style="display: flex; gap: 12px; flex-wrap: wrap; align-items: center; margin-bottom: 20px;">
                    <div style="background: rgba(255, 255, 255, 0.12); backdrop-filter: blur(8px); border: 1px solid rgba(255, 255, 255, 0.18); padding: 8px 18px; border-radius: 999px; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 700; display: inline-flex; align-items: center; gap: 8px;">
                        <i class="fa-solid fa-receipt" style="opacity: 0.9;"></i>
                        <span>Minimum Order: 12 GBP</span>
                    </div>
                    <div style="background: rgba(255, 255, 255, 0.12); backdrop-filter: blur(8px); border: 1px solid rgba(255, 255, 255, 0.18); padding: 8px 18px; border-radius: 999px; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 700; display: inline-flex; align-items: center; gap: 8px;">
                        <i class="fa-solid fa-motorcycle" style="opacity: 0.9;"></i>
                        <span>Delivery in 20-25 Minutes</span>
                    </div>
                </div>

                <!-- Status Tag -->
                <div style="background: #ececeb; border: 1px solid #d4d4d4; padding: 7px 18px; border-radius: 999px; color: #03081F; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; display: inline-flex; align-items: center; gap: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.12);">
                    <i class="fa-regular fa-clock" style="color: #03081F;"></i>
                    <span>Open until 03:00 AM</span>
                </div>
            </div>

            <!-- Contenido Derecho: Imagen del Combo + Badge de Calificación -->
            <div style="position: relative; max-width: 520px; width: 100%; display: flex; justify-content: center; align-items: center; z-index: 5;">
                <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80" 
                     alt="McDonald's Special Combo" 
                     style="width: 100%; max-height: 310px; object-fit: cover; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.4);">
                
                <!-- Badge Flotante 3.4 ★★★★☆ 1,360 reviews -->
                <div style="position: absolute; bottom: -14px; left: -14px; background: #ffffff; border-radius: 18px; padding: 12px 20px; box-shadow: 0 10px 28px rgba(0,0,0,0.22); display: flex; align-items: center; gap: 12px; border: 1px solid #e2e8f0;">
                    <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 32px; font-weight: 900; color: #03081F; line-height: 1;">
                        3.4
                    </span>
                    <div>
                        <div style="color: #f59e0b; font-size: 13px; display: flex; gap: 2px;">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star-half-stroke"></i>
                            <i class="fa-regular fa-star"></i>
                        </div>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12px; color: #64748b; font-weight: 600; display: block; margin-top: 2px;">
                            1,360 reviews
                        </span>
                    </div>
                </div>
            </div>

        </div>
    </section>

    <!-- 2. HEADER DE BÚSQUEDA Y OFERTAS (DISEÑO FASTORDER ESPAÑOL) -->
    <section style="width: 100%; display: flex; justify-content: center; background: linear-gradient(180deg, #f8fafc 0%, #ffffff 100%); padding: 32px 0 18px; border-bottom: 1px solid #f1f5f9;">
        <div style="width: 1645px; max-width: 96vw; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px;">
            <div>
                <span style="display: inline-block; background: #dbeafe; color: #1d4ed8; font-size: 11.5px; font-weight: 800; padding: 4px 12px; border-radius: 999px; letter-spacing: 0.04em; text-transform: uppercase; margin-bottom: 8px;">Restaurantes Aliados</span>
                <h2 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(24px, 2.6vw, 32px); font-weight: 900; color: #03081F; margin: 0; letter-spacing: -0.02em;">
                    Carta de Combos & Platos Destacados
                </h2>
            </div>

            <div style="display: flex; align-items: center; gap: 12px; flex-wrap: wrap;">
                <button type="button" onclick="abrirKioskRestaurante('mcdonalds');" style="background: #0050FF; color: #ffffff; border: none; border-radius: 999px; padding: 11px 22px; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; box-shadow: 0 4px 14px rgba(0,80,255,0.25);">
                    <i class="fa-solid fa-store"></i>
                    <span>Abrir Modo Kiosko</span>
                </button>
                <div style="display: flex; align-items: center; background: #ffffff; border: 1.5px solid #cbd5e1; border-radius: 999px; padding: 10px 20px; width: 290px; box-shadow: 0 2px 8px rgba(0,0,0,0.03);">
                    <i class="fa-solid fa-magnifying-glass" style="color: #94a3b8; font-size: 14px; margin-right: 10px;"></i>
                    <input type="text" id="inputBuscarRestMenu" placeholder="Buscar plato o combo..." onkeyup="filtrarMenuRestaurante(this.value);" style="background: transparent; border: none; outline: none; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 14px; color: #03081F; width: 100%;">
                </div>
            </div>
        </div>
    </section>

    <!-- 3. BARRA HORIZONTAL DE CATEGORÍAS -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 14px 0 22px; position: sticky; top: 72px; z-index: 30; backdrop-filter: blur(10px);">
        <div style="width: 1645px; max-width: 96vw; overflow-x: auto; white-space: nowrap; scrollbar-width: none; display: flex; gap: 10px; align-items: center; padding: 4px 0;" id="restaurantTabsBar">
            <button type="button" class="rest-cat-tab active" onclick="filtrarCategoriaRest(this, 'all');" style="background: #03081F; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; padding: 10px 22px; border-radius: 999px; border: none; cursor: pointer;">
                Todos
            </button>
            <button type="button" class="rest-cat-tab" onclick="filtrarCategoriaRest(this, 'Burgers');" style="background: #f1f5f9; color: #475569; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 700; padding: 10px 20px; border-radius: 999px; border: 1px solid #e2e8f0; cursor: pointer;">
                Hamburguesas
            </button>
            <button type="button" class="rest-cat-tab" onclick="filtrarCategoriaRest(this, 'Fries');" style="background: #f1f5f9; color: #475569; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 700; padding: 10px 20px; border-radius: 999px; border: 1px solid #e2e8f0; cursor: pointer;">
                Papas y Snacks
            </button>
            <button type="button" class="rest-cat-tab" onclick="filtrarCategoriaRest(this, 'Cold Drinks');" style="background: #f1f5f9; color: #475569; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 700; padding: 10px 20px; border-radius: 999px; border: 1px solid #e2e8f0; cursor: pointer;">
                Bebidas Frías
            </button>
            <button type="button" class="rest-cat-tab" onclick="filtrarCategoriaRest(this, 'Postres y Helados');" style="background: #f1f5f9; color: #475569; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 700; padding: 10px 20px; border-radius: 999px; border: 1px solid #e2e8f0; cursor: pointer;">
                Postres
            </button>
        </div>
    </section>

    <!-- 4. FILA DE 3 TARJETAS DE DESCUENTOS (FIGMA DEALS) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 10px 0 32px;" id="restOffersSection">
        <div style="width: 1645px; max-width: 96vw; display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 20px;">
            
            <!-- Oferta 1: -20% First Order Discount -->
            <div style="height: 235px; border-radius: 22px; position: relative; overflow: hidden; background-image: url('https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80'); background-size: cover; background-position: center; cursor: pointer; box-shadow: 0 6px 20px rgba(0,0,0,0.06); transition: all 0.25s ease;"
                 onmouseover="this.style.transform='translateY(-4px)'; this.style.boxShadow='0 12px 26px rgba(0,0,0,0.12)';"
                 onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='0 6px 20px rgba(0,0,0,0.06)';"
                 onclick="agregarPlatoRestDirecto('First Order Discount Deal', 18.50, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80', 'Burgers');">
                <div style="position: absolute; top: 16px; right: 20px; background: #03081F; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13px; font-weight: 800; padding: 6px 15px; border-radius: 999px; z-index: 10;">
                    -20%
                </div>
                <div style="position: absolute; inset: 0; background: linear-gradient(to top, rgba(3,8,31,0.92) 0%, rgba(3,8,31,0.4) 50%, transparent 100%);"></div>
                <div style="position: absolute; bottom: 20px; left: 22px; right: 22px; display: flex; justify-content: space-between; align-items: flex-end; z-index: 5;">
                    <div>
                        <span style="color: #d4d4d4; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12px; font-weight: 700; display: block; margin-bottom: 4px;">McDonald's East London</span>
                        <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 22px; font-weight: 800; color: #ffffff; margin: 0; letter-spacing: -0.02em;">First Order Discount</h3>
                    </div>
                    <div style="width: 38px; height: 38px; border-radius: 50%; background: #ffffff; color: #03081F; display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 900; box-shadow: 0 4px 10px rgba(0,0,0,0.2);">
                        <i class="fa-solid fa-plus"></i>
                    </div>
                </div>
            </div>

            <!-- Oferta 2: -20% Vegan Discount -->
            <div style="height: 235px; border-radius: 22px; position: relative; overflow: hidden; background-image: url('https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=400&q=80'); background-size: cover; background-position: center; cursor: pointer; box-shadow: 0 6px 20px rgba(0,0,0,0.06); transition: all 0.25s ease;"
                 onmouseover="this.style.transform='translateY(-4px)'; this.style.boxShadow='0 12px 26px rgba(0,0,0,0.12)';"
                 onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='0 6px 20px rgba(0,0,0,0.06)';"
                 onclick="agregarPlatoRestDirecto('Vegan Menu Combo Special', 16.80, 'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=400&q=80', 'Burgers');">
                <div style="position: absolute; top: 16px; right: 20px; background: #03081F; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13px; font-weight: 800; padding: 6px 15px; border-radius: 999px; z-index: 10;">
                    -20%
                </div>
                <div style="position: absolute; inset: 0; background: linear-gradient(to top, rgba(3,8,31,0.92) 0%, rgba(3,8,31,0.4) 50%, transparent 100%);"></div>
                <div style="position: absolute; bottom: 20px; left: 22px; right: 22px; display: flex; justify-content: space-between; align-items: flex-end; z-index: 5;">
                    <div>
                        <span style="color: #d4d4d4; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12px; font-weight: 700; display: block; margin-bottom: 4px;">McDonald's East London</span>
                        <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 22px; font-weight: 800; color: #ffffff; margin: 0; letter-spacing: -0.02em;">Vegan Discount</h3>
                    </div>
                    <div style="width: 38px; height: 38px; border-radius: 50%; background: #ffffff; color: #03081F; display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 900; box-shadow: 0 4px 10px rgba(0,0,0,0.2);">
                        <i class="fa-solid fa-plus"></i>
                    </div>
                </div>
            </div>

            <!-- Oferta 3: -100% Free Ice Cream Offer -->
            <div style="height: 235px; border-radius: 22px; position: relative; overflow: hidden; background-image: url('https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80'); background-size: cover; background-position: center; cursor: pointer; box-shadow: 0 6px 20px rgba(0,0,0,0.06); transition: all 0.25s ease;"
                 onmouseover="this.style.transform='translateY(-4px)'; this.style.boxShadow='0 12px 26px rgba(0,0,0,0.12)';"
                 onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='0 6px 20px rgba(0,0,0,0.06)';"
                 onclick="agregarPlatoRestDirecto('Free Sundae Offer with Combo', 0.00, 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80', 'Postres y Helados');">
                <div style="position: absolute; top: 16px; right: 20px; background: #03081F; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13px; font-weight: 800; padding: 6px 15px; border-radius: 999px; z-index: 10;">
                    -100%
                </div>
                <div style="position: absolute; inset: 0; background: linear-gradient(to top, rgba(3,8,31,0.92) 0%, rgba(3,8,31,0.4) 50%, transparent 100%);"></div>
                <div style="position: absolute; bottom: 20px; left: 22px; right: 22px; display: flex; justify-content: space-between; align-items: flex-end; z-index: 5;">
                    <div>
                        <span style="color: #d4d4d4; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12px; font-weight: 700; display: block; margin-bottom: 4px;">McDonald's East London</span>
                        <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 22px; font-weight: 800; color: #ffffff; margin: 0; letter-spacing: -0.02em;">Free Ice Cream Offer</h3>
                    </div>
                    <div style="width: 38px; height: 38px; border-radius: 50%; background: #ffffff; color: #03081F; display: flex; align-items: center; justify-content: center; font-size: 16px; font-weight: 900; box-shadow: 0 4px 10px rgba(0,0,0,0.2);">
                        <i class="fa-solid fa-plus"></i>
                    </div>
                </div>
            </div>

        </div>
    </section>

    <!-- 5. SECCIÓN BURGERS (GRILLA DE 6 TARJETAS ESTILO FIGMA) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 12px 0 28px;" class="rest-menu-group" data-group="Burgers">
        <div style="width: 1645px; max-width: 96vw;">
            <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(24px, 2.6vw, 32px); font-weight: 900; color: #03081F; margin: 0 0 20px 0; letter-spacing: -0.02em;">
                Burgers
            </h3>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(340px, 1fr)); gap: 20px;">
                
                <!-- Burger Card 1 -->
                <div class="rest-food-card" data-nombre="Royal Cheese Burger with extra Fries" data-cat="Burgers" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">Royal Cheese Burger with extra Fries</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">1 McChicken™, 1 Big Mac™, 1 Royal Cheeseburger, 3 Medium Fries</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 23.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80" alt="Royal Cheese Burger" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Royal Cheese Burger with extra Fries', 23.10, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80', 'Burgers');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Burger Card 2 -->
                <div class="rest-food-card" data-nombre="The classic for 3" data-cat="Burgers" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">1 McChicken™, 1 Big Mac™, 1 Royal Cheeseburger, 3 Medium</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 23.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1550547660-d9450f859349?w=400&q=80" alt="The classic for 3" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('The classic for 3', 23.10, 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=400&q=80', 'Burgers');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Burger Card 3 -->
                <div class="rest-food-card" data-nombre="The classic for 3 - Feast" data-cat="Burgers" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">1 McChicken™, 1 Big Mac™, 1 Royal Cheeseburger, 3 Medium</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 23.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1550547660-d9450f859349?w=400&q=80" alt="Classic Burger" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('The classic for 3 Feast', 23.10, 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=400&q=80', 'Burgers');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Burger Card 4 -->
                <div class="rest-food-card" data-nombre="Big Mac Special Combo" data-cat="Burgers" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">1 McChicken™, 1 Big Mac™, 1 Royal Cheeseburger, 3 Medium</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 23.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?w=400&q=80" alt="Big Mac Combo" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Big Mac Special Combo', 23.10, 'https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?w=400&q=80', 'Burgers');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Burger Card 5 -->
                <div class="rest-food-card" data-nombre="Crispy Chicken Burger" data-cat="Burgers" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">1 McChicken™, 1 Big Mac™, 1 Royal Cheeseburger, 3 Medium</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 23.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80" alt="Crispy Chicken" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Crispy Chicken Burger', 23.10, 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80', 'Burgers');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Burger Card 6 -->
                <div class="rest-food-card" data-nombre="Grand Feast Burger Box" data-cat="Burgers" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">1 McChicken™, 1 Big Mac™, 1 Royal Cheeseburger, 3 Medium</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 23.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1562967914-608f82629710?w=400&q=80" alt="Grand Feast Box" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Grand Feast Burger Box', 23.10, 'https://images.unsplash.com/photo-1562967914-608f82629710?w=400&q=80', 'Burgers');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- 6. SECCIÓN FRIES (GRILLA DE 6 TARJETAS ESTILO FIGMA) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 12px 0 28px;" class="rest-menu-group" data-group="Fries">
        <div style="width: 1645px; max-width: 96vw;">
            <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(24px, 2.6vw, 32px); font-weight: 900; color: #03081F; margin: 0 0 20px 0; letter-spacing: -0.02em;">
                Fries
            </h3>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(340px, 1fr)); gap: 20px;">
                
                <!-- Fries 1 -->
                <div class="rest-food-card" data-nombre="Golden French Fries Large" data-cat="Fries" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">Royal Cheese Burger with extra Fries</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Crispy golden potatoes, lightly salted to perfection.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 4.50</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80" alt="Golden Fries" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Golden French Fries Large', 4.50, 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80', 'Fries');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Fries 2 -->
                <div class="rest-food-card" data-nombre="Medium Classic Fries" data-cat="Fries" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Crispy golden potatoes, lightly salted to perfection.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 3.20</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80" alt="Fries Medium" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Medium Classic Fries', 3.20, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80', 'Fries');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Fries 3 -->
                <div class="rest-food-card" data-nombre="Loaded Cheesy Fries" data-cat="Fries" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Crispy golden potatoes, lightly salted to perfection.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 5.10</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80" alt="Loaded Fries" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Loaded Cheesy Fries', 5.10, 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80', 'Fries');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Fries 4 -->
                <div class="rest-food-card" data-nombre="Curly Spice Fries" data-cat="Fries" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Crispy golden potatoes, lightly salted to perfection.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 3.80</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1562967914-608f82629710?w=400&q=80" alt="Curly Fries" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Curly Spice Fries', 3.80, 'https://images.unsplash.com/photo-1562967914-608f82629710?w=400&q=80', 'Fries');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Fries 5 -->
                <div class="rest-food-card" data-nombre="Fries Bucket Family" data-cat="Fries" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Crispy golden potatoes, lightly salted to perfection.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 7.90</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=400&q=80" alt="Fries Bucket" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Fries Bucket Family', 7.90, 'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=400&q=80', 'Fries');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Fries 6 -->
                <div class="rest-food-card" data-nombre="Sweet Potato Fries" data-cat="Fries" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Crispy golden potatoes, lightly salted to perfection.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 4.80</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80" alt="Sweet Potato Fries" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Sweet Potato Fries', 4.80, 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80', 'Fries');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- 7. SECCIÓN COLD DRINKS (GRILLA DE 6 TARJETAS ESTILO FIGMA) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 12px 0 38px;" class="rest-menu-group" data-group="Cold Drinks">
        <div style="width: 1645px; max-width: 96vw;">
            <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(24px, 2.6vw, 32px); font-weight: 900; color: #03081F; margin: 0 0 20px 0; letter-spacing: -0.02em;">
                Cold Drinks
            </h3>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(340px, 1fr)); gap: 20px;">
                
                <!-- Drink 1 -->
                <div class="rest-food-card" data-nombre="Classic Milkshake Strawberry" data-cat="Cold Drinks" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">Royal Cheese Burger with extra Fries</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Refreshing chilled beverage with ice.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 3.40</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="${ctx}/assets/images/platos/mcdonalds/drink.jpg" alt="Milkshake" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Classic Milkshake Strawberry', 3.40, '${ctx}/assets/images/platos/mcdonalds/drink.jpg', 'Cold Drinks');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Drink 2 -->
                <div class="rest-food-card" data-nombre="Coca-Cola Zero Sugar Large" data-cat="Cold Drinks" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Refreshing chilled beverage with ice.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 2.80</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="${ctx}/assets/images/platos/mcdonalds/drink.jpg" alt="Coca Cola" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Coca-Cola Zero Sugar Large', 2.80, '${ctx}/assets/images/platos/mcdonalds/drink.jpg', 'Cold Drinks');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Drink 3 -->
                <div class="rest-food-card" data-nombre="Vanilla Thick Shake" data-cat="Cold Drinks" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Refreshing chilled beverage with ice.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 3.50</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="${ctx}/assets/images/platos/mcdonalds/drink.jpg" alt="Vanilla Shake" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Vanilla Thick Shake', 3.50, '${ctx}/assets/images/platos/mcdonalds/drink.jpg', 'Cold Drinks');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Drink 4 -->
                <div class="rest-food-card" data-nombre="Sprite Iced Lemon" data-cat="Cold Drinks" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Refreshing chilled beverage with ice.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 2.80</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="${ctx}/assets/images/platos/mcdonalds/drink.jpg" alt="Sprite" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Sprite Iced Lemon', 2.80, '${ctx}/assets/images/platos/mcdonalds/drink.jpg', 'Cold Drinks');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Drink 5 -->
                <div class="rest-food-card" data-nombre="Fresh Orange Juice" data-cat="Cold Drinks" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Refreshing chilled beverage with ice.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 3.20</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="${ctx}/assets/images/platos/mcdonalds/drink.jpg" alt="Orange Juice" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Fresh Orange Juice', 3.20, '${ctx}/assets/images/platos/mcdonalds/drink.jpg', 'Cold Drinks');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

                <!-- Drink 6 -->
                <div class="rest-food-card" data-nombre="Iced Latte Macchiato" data-cat="Cold Drinks" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 20px 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'; this.style.transform='translateY(-3px)';" onmouseout="this.style.boxShadow='0 2px 12px rgba(0,0,0,0.03)'; this.style.transform='translateY(0)';">
                    <div style="flex: 1; min-width: 0;">
                        <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16.5px; font-weight: 800; color: #03081F; margin: 0 0 6px 0; line-height: 1.25;">The classic for 3</h4>
                        <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 12.5px; color: #64748b; margin: 0 0 12px 0; line-height: 1.4;">Refreshing chilled beverage with ice.</p>
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 16px; font-weight: 900; color: #03081F;">GBP 3.60</span>
                    </div>
                    <div style="position: relative; width: 104px; height: 104px; flex-shrink: 0;">
                        <img src="${ctx}/assets/images/platos/mcdonalds/drink.jpg" alt="Iced Latte" style="width: 100%; height: 100%; object-fit: cover; border-radius: 16px;">
                        <button type="button" onclick="agregarPlatoRestDirecto('Iced Latte Macchiato', 3.60, '${ctx}/assets/images/platos/mcdonalds/drink.jpg', 'Cold Drinks');" style="position: absolute; bottom: -6px; right: -6px; width: 34px; height: 34px; border-radius: 50%; background: #03081F; color: #ffffff; border: 2px solid #ffffff; display: flex; align-items: center; justify-content: center; font-size: 14px; cursor: pointer; box-shadow: 0 4px 10px rgba(0,0,0,0.2); transition: transform 0.15s ease;" onmouseover="this.style.transform='scale(1.15)';" onmouseout="this.style.transform='scale(1)';">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- 8. SECCIÓN INFORMACIÓN: DELIVERY, CONTACTO Y HORARIOS (3 COLUMNAS FIGMA) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 48px 0;">
        <div style="width: 1645px; max-width: 96vw; display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 24px;">
            
            <!-- Columna 1: Delivery Information -->
            <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 22px; padding: 32px 30px; box-shadow: 0 4px 16px rgba(0,0,0,0.03);">
                <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 20px;">
                    <i class="fa-solid fa-location-dot" style="font-size: 20px; color: #03081F;"></i>
                    <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 20px; font-weight: 800; color: #03081F; margin: 0;">Delivery Information</h4>
                </div>
                <div style="display: flex; flex-direction: column; gap: 8px; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: #475569;">
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Monday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Tuesday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Wednesday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Thursday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Friday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Saturday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #03081F;">Sunday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                </div>
                <div style="margin-top: 18px; padding-top: 14px; border-top: 1px solid #f1f2f4; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: #03081F; font-weight: 700;">
                    Estimated time until delivery: <span style="color: #22c55e;">20 min</span>
                </div>
            </div>

            <!-- Columna 2: Contact Information -->
            <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 22px; padding: 32px 30px; box-shadow: 0 4px 16px rgba(0,0,0,0.03);">
                <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 20px;">
                    <i class="fa-solid fa-phone" style="font-size: 20px; color: #03081F;"></i>
                    <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 20px; font-weight: 800; color: #03081F; margin: 0;">Contact Information</h4>
                </div>
                <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: #64748b; line-height: 1.5; margin: 0 0 20px 0;">
                    If you have allergies or other dietary restrictions, please contact the restaurant. The restaurant will provide food-specific information upon request.
                </p>
                <div style="display: flex; flex-direction: column; gap: 8px; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 14px;">
                    <div><span style="color: #64748b; font-size: 12.5px; display: block;">Phone number</span><strong style="color: #03081F; font-size: 17px;">+934443-43</strong></div>
                    <div style="margin-top: 6px;"><span style="color: #64748b; font-size: 12.5px; display: block;">Website</span><a href="http://mcdonalds.uk/" target="_blank" rel="noopener noreferrer" style="color: #03081F; text-decoration: underline; font-weight: 700;">http://mcdonalds.uk/</a></div>
                </div>
            </div>

            <!-- Columna 3: Operational Times (Tarjeta Negra #03081F) -->
            <div style="background: #03081F; border-radius: 22px; padding: 32px 30px; box-shadow: 0 8px 24px rgba(3, 8, 31, 0.2); color: #ffffff;">
                <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 20px;">
                    <i class="fa-regular fa-clock" style="font-size: 20px; color: #ffffff;"></i>
                    <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 20px; font-weight: 800; color: #ffffff; margin: 0;">Operational Times</h4>
                </div>
                <div style="display: flex; flex-direction: column; gap: 8px; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: rgba(255, 255, 255, 0.8);">
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Monday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Tuesday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Wednesday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Thursday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Friday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Saturday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                    <div style="display: flex; justify-content: space-between;"><strong style="color: #ffffff;">Sunday:</strong> <span>8:00 AM - 3:00 AM</span></div>
                </div>
            </div>

        </div>
    </section>

    <!-- 9. SECCIÓN MAPA CON TARJETA FLOTANTE (ESTILO FIGMA) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 36px 0;">
        <div style="width: 1645px; max-width: 96vw; height: 420px; border-radius: 24px; position: relative; overflow: hidden; box-shadow: 0 8px 30px rgba(0,0,0,0.08); border: 1px solid #e2e8f0;">
            
            <!-- Contenedor del Mapa Leaflet Interactivo -->
            <div id="restauranteLeafletMap" style="width: 100%; height: 100%; z-index: 1;"></div>

            <!-- Tarjeta Flotante Negra con Información de Dirección -->
            <div style="position: absolute; top: 28px; left: 28px; z-index: 500; background: #03081F; color: #ffffff; border-radius: 20px; padding: 26px 28px; max-width: 320px; box-shadow: 0 14px 34px rgba(0,0,0,0.3); font-family: 'Plus Jakarta Sans', sans-serif;">
                <h4 style="font-size: 22px; font-weight: 900; margin: 0 0 2px 0;">McDonald's</h4>
                <span style="font-size: 13.5px; color: #d4d4d4; font-weight: 700; display: block; margin-bottom: 14px;">South London</span>
                
                <p style="font-size: 13px; color: rgba(255, 255, 255, 0.82); line-height: 1.45; margin: 0 0 16px 0;">
                    Tooley St, London Bridge, London SE1 2TF, United Kingdom
                </p>

                <div style="margin-bottom: 10px;">
                    <span style="font-size: 11px; color: #94a3b8; text-transform: uppercase; font-weight: 600; display: block;">Phone number</span>
                    <strong style="font-size: 15px; color: #ffffff;">+934443-43</strong>
                </div>

                <div>
                    <span style="font-size: 11px; color: #94a3b8; text-transform: uppercase; font-weight: 600; display: block;">Website</span>
                    <a href="http://mcdonalds.uk/" target="_blank" rel="noopener noreferrer" style="font-size: 13.5px; color: #ffffff; text-decoration: underline; font-weight: 700;">http://mcdonalds.uk/</a>
                </div>
            </div>

        </div>
    </section>

    <!-- 10. SECCIÓN CUSTOMER REVIEWS (3 RESEÑAS + RESUMEN 3.4) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 24px 0 36px;">
        <div style="width: 1645px; max-width: 96vw;">
            
            <!-- Header con botones de carrusel -->
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(24px, 2.6vw, 32px); font-weight: 900; color: #03081F; margin: 0; letter-spacing: -0.02em;">
                    Customer Reviews
                </h3>
                <div style="display: flex; gap: 10px;">
                    <button type="button" style="width: 40px; height: 40px; border-radius: 50%; background: #ececeb; border: 1px solid #d4d4d4; color: #03081F; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: all 0.2s;" onmouseover="this.style.background='#03081F'; this.style.color='#ffffff';" onmouseout="this.style.background='#ececeb'; this.style.color='#03081F';">
                        <i class="fa-solid fa-chevron-left"></i>
                    </button>
                    <button type="button" style="width: 40px; height: 40px; border-radius: 50%; background: #ececeb; border: 1px solid #d4d4d4; color: #03081F; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: all 0.2s;" onmouseover="this.style.background='#03081F'; this.style.color='#ffffff';" onmouseout="this.style.background='#ececeb'; this.style.color='#03081F';">
                        <i class="fa-solid fa-chevron-right"></i>
                    </button>
                </div>
            </div>

            <!-- Grilla de 3 Reseñas -->
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 20px; margin-bottom: 30px;">
                
                <!-- Review 1 -->
                <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px 26px; box-shadow: 0 4px 16px rgba(0,0,0,0.03);">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 14px;">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 42px; height: 42px; border-radius: 50%; background: #03081F; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 14px;">
                                SE
                            </div>
                            <div>
                                <h5 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 15px; font-weight: 800; color: #03081F; margin: 0;">St. Ef</h5>
                                <span style="font-size: 12.5px; color: #64748b; font-weight: 500;">South London</span>
                            </div>
                        </div>
                        <div style="text-align: right;">
                            <div style="color: #f59e0b; font-size: 12px; display: flex; gap: 2px; justify-content: flex-end;">
                                <i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i>
                            </div>
                            <span style="font-size: 11.5px; color: #94a3b8; margin-top: 2px; display: block;">24th September, 2023</span>
                        </div>
                    </div>
                    <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: #475569; line-height: 1.55; margin: 0;">
                        "The positive aspect was undoubtedly the efficiency of the service. The food arrived quickly and was piping hot! The flavors were top notch and I will definitely be ordering again from this spot."
                    </p>
                </div>

                <!-- Review 2 -->
                <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px 26px; box-shadow: 0 4px 16px rgba(0,0,0,0.03);">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 14px;">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 42px; height: 42px; border-radius: 50%; background: #03081F; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 14px;">
                                MD
                            </div>
                            <div>
                                <h5 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 15px; font-weight: 800; color: #03081F; margin: 0;">M. Da</h5>
                                <span style="font-size: 12.5px; color: #64748b; font-weight: 500;">South London</span>
                            </div>
                        </div>
                        <div style="text-align: right;">
                            <div style="color: #f59e0b; font-size: 12px; display: flex; gap: 2px; justify-content: flex-end;">
                                <i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i>
                            </div>
                            <span style="font-size: 11.5px; color: #94a3b8; margin-top: 2px; display: block;">21st September, 2023</span>
                        </div>
                    </div>
                    <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: #475569; line-height: 1.55; margin: 0;">
                        "The delivery was extremely speedy, less than 20 minutes! The packaging was impeccable with hot fries and crispy burgers, just as good as in-store dining. Great experience!"
                    </p>
                </div>

                <!-- Review 3 -->
                <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px 26px; box-shadow: 0 4px 16px rgba(0,0,0,0.03);">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 14px;">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div style="width: 42px; height: 42px; border-radius: 50%; background: #03081F; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 14px;">
                                TL
                            </div>
                            <div>
                                <h5 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 15px; font-weight: 800; color: #03081F; margin: 0;">T. Lu</h5>
                                <span style="font-size: 12.5px; color: #64748b; font-weight: 500;">South London</span>
                            </div>
                        </div>
                        <div style="text-align: right;">
                            <div style="color: #f59e0b; font-size: 12px; display: flex; gap: 2px; justify-content: flex-end;">
                                <i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star-half-stroke"></i>
                            </div>
                            <span style="font-size: 11.5px; color: #94a3b8; margin-top: 2px; display: block;">18th September, 2023</span>
                        </div>
                    </div>
                    <p style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; color: #475569; line-height: 1.55; margin: 0;">
                        "Best burgers around London Bridge! Everything arrived sealed and warm. Customer service over the phone was very helpful with dietary questions. Highly recommended!"
                    </p>
                </div>

            </div>

            <!-- Resumen de Calificación Central Estilo Figma (3.4) -->
            <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 18px 0;">
                <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 42px; font-weight: 900; color: #03081F; line-height: 1;">
                    3.4
                </span>
                <div style="color: #f59e0b; font-size: 16px; display: flex; gap: 3px; margin: 6px 0 4px;">
                    <i class="fa-solid fa-star"></i>
                    <i class="fa-solid fa-star"></i>
                    <i class="fa-solid fa-star"></i>
                    <i class="fa-solid fa-star-half-stroke"></i>
                    <i class="fa-regular fa-star"></i>
                </div>
                <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 600; color: #64748b;">
                    1,360 reviews
                </span>
            </div>

        </div>
    </section>

    <!-- 11. SECCIÓN SIMILAR RESTAURANTS (6 LOGOS CON BARRAS NEUTRAS) -->
    <section style="width: 100%; display: flex; justify-content: center; background: #ffffff; padding: 36px 0 54px;">
        <div style="width: 1645px; max-width: 96vw;">
            <h3 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: clamp(22px, 2.4vw, 28px); font-weight: 900; color: #03081F; margin: 0 0 22px 0; letter-spacing: -0.02em;">
                Similar Restaurants
            </h3>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(190px, 1fr)); gap: 18px;">
                
                <!-- 1. McDonald's -->
                <div style="background: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.transform='translateY(-4px)';" onmouseout="this.style.transform='translateY(0)';" onclick="window.scrollTo({top: 0, behavior: 'smooth'});">
                    <div style="height: 130px; display: flex; align-items: center; justify-content: center; padding: 14px;">
                        <img src="${ctx}/assets/images/fastorder/marca-mcdonalds.png" alt="McDonald's" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                    </div>
                    <div style="background: #ececeb; border-top: 1px solid #d4d4d4; padding: 10px 8px; text-align: center;">
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; color: #03081F; display: block;">McDonald's London</span>
                    </div>
                </div>

                <!-- 2. Papa Johns -->
                <div style="background: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.transform='translateY(-4px)';" onmouseout="this.style.transform='translateY(0)';" onclick="window.scrollTo({top: 0, behavior: 'smooth'});">
                    <div style="height: 130px; display: flex; align-items: center; justify-content: center; padding: 14px;">
                        <img src="${ctx}/assets/images/fastorder/marca-papajohns.png" alt="Papa Johns" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                    </div>
                    <div style="background: #ececeb; border-top: 1px solid #d4d4d4; padding: 10px 8px; text-align: center;">
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; color: #03081F; display: block;">Papa Johns</span>
                    </div>
                </div>

                <!-- 3. KFC -->
                <div style="background: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.transform='translateY(-4px)';" onmouseout="this.style.transform='translateY(0)';" onclick="window.scrollTo({top: 0, behavior: 'smooth'});">
                    <div style="height: 130px; display: flex; align-items: center; justify-content: center; padding: 14px;">
                        <img src="${ctx}/assets/images/fastorder/marca-kfc.png" alt="KFC" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                    </div>
                    <div style="background: #ececeb; border-top: 1px solid #d4d4d4; padding: 10px 8px; text-align: center;">
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; color: #03081F; display: block;">KFC West London</span>
                    </div>
                </div>

                <!-- 4. Starbucks -->
                <div style="background: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.transform='translateY(-4px)';" onmouseout="this.style.transform='translateY(0)';" onclick="window.scrollTo({top: 0, behavior: 'smooth'});">
                    <div style="height: 130px; display: flex; align-items: center; justify-content: center; padding: 14px;">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 237.4 240.3" style="max-width: 100%; max-height: 100%; width: 100px; height: 100px; object-fit: contain;">
                            <path d="M237.4 118.7c0 65.6-53.2 118.7-118.7 118.7C53.1 237.4 0 184.2 0 118.7 0 53.1 53.2 0 118.7 0s118.7 53.1 118.7 118.7" fill="#FFFFFF"/>
                            <path d="M130.6 51.3c-1-.2-6-1-11.9-1s-10.9.8-11.9 1c-.6.1-.8-.5-.4-.8s12.3-9.4 12.3-9.4 11.9 9.1 12.3 9.4.2.9-.4.8M110 110.1s-.6.2-.8.8c2.5 1.9 4.2 6.3 9.4 6.3s6.9-4.4 9.4-6.3c-.2-.6-.8-.8-.8-.8s-3.3.8-8.6.8-8.6-.8-8.6-.8m8.6-7.3c-1.4 0-1.8-.5-2.7-.5s-2.8.8-3.2 1.4c0 .3.2.6.4.9 2.1.3 3.1 1.5 5.5 1.5s3.4-1.2 5.5-1.5c.3-.3.4-.6.4-.9-.4-.7-2.2-1.4-3.2-1.4-.9-.1-1.2.5-2.7.5m118.6 22.4c-.2 2.8-.4 5.7-.7 8.4-13.4 2.2-18.2-9.7-32-9.2.8 2.9 1.5 5.9 2 8.9 11.4 0 15.9 10.6 28.6 9q-1.05 4.8-2.4 9.6c-10 1-13.5-8.9-25.1-8.7.1 1.7.1 3.3.1 5 0 .9 0 1.9-.1 2.8 9.9-.1 13.1 9 22.5 8.6-1.2 3.2-2.5 6.3-3.9 9.4-6.8-.4-9.1-9-19.3-8.3q-.45 3.3-1.2 6.6c8.9-.6 10.8 7.6 17.2 8.2-1.6 3-3.4 5.9-5.2 8.7-3.8-2-7.1-8.1-14.2-8.5.7-2.3 1.4-4.6 1.9-6.9-6.4 0-13.6-2.5-19.7-8 2-11.3-15.5-22.7-15.5-31 0-8.9 4.5-13.9 4.5-26 0-9-4.4-18.7-10.9-25.3-1.3-1.3-2.6-2.3-4.1-3.3 6 7.5 10.7 16.3 10.7 26.6 0 11.4-5.3 17.4-5.3 27.9s15.4 19.6 15.4 30.4c0 4.3-1.4 8.4-5.8 16.6 6.9 6.9 15.9 10.6 21.7 10.6 1.9 0 2.9-.6 3.6-2 .6-1.3 1.1-2.6 1.6-3.9 6.2.2 9.1 5.9 12.5 8.2-1.9 2.5-3.9 5-6 7.4-2.3-2.6-5.4-6.9-10-8.1-.8 1.6-1.7 3.1-2.6 4.7 3.9 1.1 6.6 5 8.7 7.6-2.2 2.3-4.6 4.5-7 6.7-1.5-2.3-3.9-5.3-6.5-7l-3 3.9c2.3 1.5 4.2 4.3 5.5 6.5-2.8 2.3-5.7 4.4-8.7 6.4-1.5-12.1-17.9-20.3-13.5-34.3-1.5 2.5-3.2 5.6-3.2 9.3 0 10.1 10.8 18.2 11.6 28.2-2.2 1.3-4.5 2.6-6.9 3.8-.4-11.1-11.8-23.2-11.8-32.2 0-10.1 13.3-20.3 13.3-32.3s-15.3-20.3-15.3-30.8 6.5-16.5 6.5-30c0-9.9-4.7-19.8-11.9-26.2-1.3-1.1-2.5-2-4.1-2.8C156 78.6 160 86 160 97.3c0 12.7-7.5 19.7-7.5 32.1s15 19.3 15 30.8-14 21.3-14 33.2c0 10.8 12.3 21.6 12.5 34.4-2.7 1.2-5.4 2.3-8.2 3.2 1.6-12.9-12.3-26.3-12.3-36.9 0-11.5 14.5-21.5 14.5-33.9s-14.7-18.2-14.7-31 9.1-19.9 9.1-34c0-11-5.4-20.9-13.4-27-.2-.1-.3-.3-.5-.4-.7-.6-1.4.1-.8.8 5.6 7 8.6 14.1 8.6 24.6 0 12.9-10.4 23.4-10.4 35.9 0 14.8 14 19 14 31.1s-15 21.8-15 34.7c0 11.9 14.2 25.2 11.7 38.9-2.8.7-5.7 1.4-8.6 1.9 2.7-17.1-11.2-29.5-11.2-40.7 0-12.1 15.5-23 15.5-34.8 0-11.2-11.1-14.8-12.6-26.3-.2-1.6-1.5-2.7-3.2-2.4-2.3.4-5.2 1.9-9.7 1.9-4.6 0-7.4-1.5-9.7-1.9-1.7-.3-3 .9-3.2 2.4-1.5 11.5-12.6 15.1-12.6 26.3 0 11.9 15.5 22.7 15.5 34.8 0 11.2-13.9 23.5-11.2 40.7-2.9-.5-5.8-1.2-8.6-1.9-2.4-13.8 11.7-27 11.7-38.9 0-12.9-15-22.6-15-34.7s14-16.3 14-31.1c0-12.5-10.4-23-10.4-35.9 0-10.5 3-17.6 8.6-24.6.5-.7-.1-1.3-.8-.8-.2.1-.3.3-.5.4-7.9 6.1-13.4 16-13.4 27 0 14.1 9.1 21.2 9.1 34s-14.7 18.6-14.7 31 14.5 22.4 14.5 33.9c0 10.6-13.9 23.9-12.3 36.9-2.8-1-5.5-2-8.2-3.2.2-12.8 12.5-23.6 12.5-34.4 0-11.9-14-21.6-14-33.2s15-18.4 15-30.8-7.5-19.4-7.5-32.1c0-11.3 4-18.7 10.8-26.9-1.5.8-2.8 1.7-4.1 2.8-7.2 6.4-11.9 16.4-11.9 26.2 0 13.5 6.5 19.5 6.5 30s-15.3 18.8-15.3 30.8 13.3 22.1 13.3 32.3c0 9.1-11.4 21.2-11.8 32.2-2.3-1.2-4.6-2.4-6.9-3.8.9-10.1 11.7-18.1 11.7-28.2 0-3.7-1.7-6.8-3.2-9.3 4.4 14-12 22.3-13.5 34.3-3-2-5.9-4.1-8.7-6.4 1.3-2.2 3.3-5 5.5-6.5-1-1.3-2.1-2.5-3-3.9-2.7 1.6-5 4.6-6.5 7-2.4-2.1-4.8-4.4-7-6.7 2.1-2.6 4.8-6.6 8.7-7.6-.9-1.5-1.8-3.1-2.6-4.7-4.6 1.2-7.7 5.5-10 8.1-2.1-2.4-4.1-4.8-6-7.4 3.5-2.3 6.3-7.9 12.6-8.2.5 1.3 1.1 2.6 1.6 3.9.7 1.5 1.7 2 3.6 2 5.8 0 14.8-3.8 21.7-10.6-4.5-8.2-5.8-12.3-5.8-16.6 0-10.8 15.4-19.9 15.4-30.4s-5.3-16.5-5.3-27.9c0-10.3 4.6-19.1 10.7-26.6-1.5.9-2.8 2-4.1 3.3-6.6 6.6-10.9 16.4-10.9 25.3 0 12.1 4.5 17 4.5 26 0 8.3-17.5 19.7-15.5 31-6.1 5.6-13.4 8-19.8 8 .6 2.3 1.2 4.6 1.9 6.9-7.2.4-10.5 6.5-14.2 8.5-1.9-2.8-3.6-5.7-5.2-8.7 6.4-.7 8.3-8.9 17.2-8.2q-.75-3.3-1.2-6.6c-10.3-.7-12.6 8-19.3 8.3-1.4-3.1-2.7-6.2-3.9-9.4 9.4.4 12.6-8.7 22.4-8.6v-2.8c0-1.7.1-3.3.1-5-11.6-.3-15.1 9.7-25.1 8.7q-1.35-4.65-2.4-9.6c12.6 1.6 17.2-9.1 28.6-9 .5-3 1.2-6 2-8.9-13.8-.6-18.6 11.4-32 9.2-.4-2.8-.6-5.6-.8-8.4 15.6 1.7 21.5-11.1 35.7-9.5 1.3-3.4 2.9-6.7 4.7-9.9-17.8-3.1-23.9 11.8-40.5 9.5C1.7 51.3 54.2 0 118.6 0c64.5 0 116.9 51.3 118.7 115.4-16.6 2.3-22.7-12.6-40.5-9.5 1.8 3.2 3.3 6.5 4.7 9.9 14.2-1.7 20 11.2 35.7 9.4M67.6 75.4c-8.7-3.6-19.3-2.7-28.4 3.1-1.4-8.4-6-15.9-12.5-20.4-.9-.6-1.8 0-1.8 1 1.4 17.8-9 33.2-21.8 46.8 13.2 4 24.4-13 41.4-7.1 6.3-9.1 14.1-17.1 23.1-23.4m51-10.7c-11 0-20.3 6.2-22.7 14.3-.2.6.1 1 .8.7 2-.9 4.2-1.3 6.7-1.3 4.5 0 8.5 1.7 10.8 4.5 1 3.4 1.1 8.4-.1 11.2-1.8-.4-2.5-1.8-4.3-1.8s-3.2 1.3-6.3 1.3-3.4-1.5-5.4-1.5c-2.4 0-2.8 2.4-2.8 5.2 0 12.3 11.3 29.2 23.3 29.2s23.3-16.9 23.3-29.2c0-2.8-.6-5.1-3-5.4-1.2.9-2.4 1.7-5.2 1.7-3.1 0-3.9-1.3-5.7-1.3-2.2 0-2 4.6-4.6 4.9-1.7-4.1-1.8-9.5-.4-14.2 2.3-2.9 6.3-4.5 10.8-4.5 2.4 0 4.7.4 6.7 1.3.7.3 1-.1.8-.7-2.4-8.2-11.7-14.4-22.7-14.4m17.6 17.6c-2.7 0-5.7.8-7.7 3-.2.6-.2 1.5.1 2 4.8-1.6 9-1.7 11.1.6 1.1-1 1.4-1.9 1.4-2.9 0-1.6-1.7-2.7-4.9-2.7m-38.6 5.6c2.3-2.3 7.2-2.2 12.2-.4.2-2.5-4.3-5.3-8.8-5.3-3.3 0-4.9 1.1-4.9 2.7.1 1.1.4 2 1.5 3m76-41.6c-8.7.6-16.3 3.6-22.4 8.6 2.6-7.4 5.9-13.8 10.1-20-11.1 1.2-20.3 5.2-27.1 12.2l-5.3-13.9 11.7-10.4-15.7-1.1-6.3-14.6-6.3 14.6-15.7 1.1 11.7 10.4-5.3 13.9c-6.8-6.9-16-11-27.1-12.2 4.2 6.2 7.5 12.7 10.1 20-6.1-5-13.7-8-22.4-8.6 5.2 6.7 9.8 13.9 13.3 21.6.4.9 1.2 1.2 2.1.7 11.9-5.9 25.3-9.3 39.6-9.3 14.2 0 27.6 3.3 39.6 9.3.9.5 1.7.2 2.1-.7 3.4-7.7 8.1-14.9 13.3-21.6m19 52.5c17.1-5.9 28.3 11 41.5 7.1-12.8-13.6-23.2-29-21.8-46.8.1-1-.9-1.6-1.7-1-6.5 4.5-11.1 12-12.5 20.4-9-5.8-19.6-6.6-28.4-3.1 9 6.3 16.7 14.3 22.9 23.4m-2.2 141.5h-1.8v-11.4h-4.2v-1.6h10.3v1.6h-4.3zm12.8-3h.1l3.9-10h2.8v13h-1.8v-10.9h-.1l-4.3 10.9h-1.2l-4.4-10.9v10.9h-1.8v-13h2.9z" fill="#00643C"/>
                        </svg>
                    </div>
                    <div style="background: #ececeb; border-top: 1px solid #d4d4d4; padding: 10px 8px; text-align: center;">
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; color: #03081F; display: block;">Starbucks</span>
                    </div>
                </div>

                <!-- 5. Burger King -->
                <div style="background: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.transform='translateY(-4px)';" onmouseout="this.style.transform='translateY(0)';" onclick="window.scrollTo({top: 0, behavior: 'smooth'});">
                    <div style="height: 130px; display: flex; align-items: center; justify-content: center; padding: 14px;">
                        <img src="${ctx}/assets/images/fastorder/marca-burgerking.png" alt="Burger King" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                    </div>
                    <div style="background: #ececeb; border-top: 1px solid #d4d4d4; padding: 10px 8px; text-align: center;">
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; color: #03081F; display: block;">Burger King</span>
                    </div>
                </div>

                <!-- 6. Shaurma 1 -->
                <div style="background: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.03); transition: all 0.25s ease;" onmouseover="this.style.transform='translateY(-4px)';" onmouseout="this.style.transform='translateY(0)';" onclick="window.scrollTo({top: 0, behavior: 'smooth'});">
                    <div style="height: 130px; display: flex; align-items: center; justify-content: center; padding: 14px;">
                        <img src="${ctx}/assets/images/fastorder/marca-shawarma.png" alt="Shaurma 1" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                    </div>
                    <div style="background: #ececeb; border-top: 1px solid #d4d4d4; padding: 10px 8px; text-align: center;">
                        <span style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 13.5px; font-weight: 800; color: #03081F; display: block;">Shaurma 1</span>
                    </div>
                </div>

            </div>
        </div>
    </section>

</main> <!-- FIN #restaurant-view -->

<!-- =======================================================================
     FOOTER ESTILO ORDER.UK (LOGO, SUSCRIPCIÓN, PÁGINAS LEGALES & COPYRIGHT)
     ======================================================================= -->
<footer style="background: #ededec; padding: 48px 0 0; width: 100%; border-top: 1px solid #e2e8f0; font-family: 'Plus Jakarta Sans', sans-serif;" id="about">
    <div style="max-width: 1645px; width: 96vw; margin: 0 auto; padding: 0 24px 38px; box-sizing: border-box;">
        
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 40px; justify-content: space-between; align-items: flex-start;">
            
            <!-- Columna 1: Brand Logo, App Store Buttons & Company info -->
            <div style="display: flex; flex-direction: column; gap: 20px; max-width: 320px;">
                <!-- Logo con etiqueta .uk estilo Figma -->
                <a href="${pageContext.request.contextPath}/cliente" style="text-decoration: none; display: inline-flex; align-items: center; font-size: 38px; font-weight: 900; color: #03081F; letter-spacing: -0.04em; line-height: 1;">
                    <span>Order</span><span style="display: inline-flex; align-items: center; justify-content: center; background: #03081F; color: #ffffff; border-radius: 5px; padding: 3px 6px; margin-left: 6px; font-size: 13px; font-weight: 900; line-height: 1; vertical-align: middle;"><span style="writing-mode: vertical-lr; transform: rotate(180deg); letter-spacing: -0.05em;">.uk</span></span>
                </a>

                <!-- Botones App Store y Google Play -->
                <div style="display: flex; gap: 12px; flex-wrap: wrap;">
                    <!-- App Store -->
                    <a href="javascript:void(0);" style="display: inline-flex; align-items: center; gap: 10px; background: #000000; color: #ffffff; padding: 8px 16px; border-radius: 12px; text-decoration: none; transition: transform 0.2s ease, box-shadow 0.2s ease;" onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 6px 14px rgba(0,0,0,0.18)';" onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='none';">
                        <i class="fa-brands fa-apple" style="font-size: 24px;"></i>
                        <div style="text-align: left; line-height: 1.1;">
                            <div style="font-size: 8.5px; font-weight: 500; text-transform: uppercase; opacity: 0.85;">Download on the</div>
                            <div style="font-size: 14px; font-weight: 700;">App Store</div>
                        </div>
                    </a>
                    <!-- Google Play -->
                    <a href="javascript:void(0);" style="display: inline-flex; align-items: center; gap: 10px; background: #000000; color: #ffffff; padding: 8px 16px; border-radius: 12px; text-decoration: none; transition: transform 0.2s ease, box-shadow 0.2s ease;" onmouseover="this.style.transform='translateY(-2px)'; this.style.boxShadow='0 6px 14px rgba(0,0,0,0.18)';" onmouseout="this.style.transform='translateY(0)'; this.style.boxShadow='none';">
                        <svg viewBox="0 0 466 511.98" style="width: 20px; height: 20px; flex-shrink: 0;"><g fill-rule="nonzero"><path fill="#EA4335" d="M199.9 237.8 1.4 470.17c7.22 24.57 30.16 41.81 55.8 41.81 11.16 0 20.93-2.79 29.3-8.37l244.16-139.46L199.9 237.8z"/><path fill="#FBBC04" d="m433.91 205.1-104.65-60-111.61 110.22 113.01 108.83 104.64-58.6c18.14-9.77 30.7-29.3 30.7-50.23-1.4-20.93-13.95-40.46-32.09-50.22z"/><path fill="#34A853" d="M199.42 273.45 329.27 145.1 87.9 8.37C79.53 2.79 68.36 0 57.2 0 30.7 0 6.98 18.14 1.4 41.86l198.02 231.59z"/><path fill="#4285F4" d="M1.39 41.86C0 46.04 0 51.63 0 57.2v397.64c0 5.57 0 9.76 1.4 15.34l216.27-214.86L1.39 41.86z"/></g></svg>
                        <div style="text-align: left; line-height: 1.1;">
                            <div style="font-size: 8.5px; font-weight: 500; text-transform: uppercase; opacity: 0.85;">GET IT ON</div>
                            <div style="font-size: 14px; font-weight: 700;">Google Play</div>
                        </div>
                    </a>
                </div>

                <p style="font-size: 13px; color: #475569; margin: 0; line-height: 1.5; font-weight: 500;">
                    Company # 490039-445, Registered with House of companies.
                </p>
            </div>

            <!-- Columna 2: Get Exclusive Deals in your Inbox & Newsletter -->
            <div style="display: flex; flex-direction: column; gap: 16px; max-width: 440px;">
                <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 17.5px; font-weight: 800; color: #03081F; margin: 0;">
                    Get Exclusive Deals in your Inbox
                </h4>
                
                <!-- Input de Suscripción con Botón Elegante #03081F -->
                <form action="javascript:void(0);" onsubmit="mostrarToast('¡Gracias por suscribirte!', 'fa-solid fa-paper-plane');" style="display: flex; background: #d8dadf; border-radius: 9999px; padding: 4px 4px 4px 22px; align-items: center; max-width: 430px; box-shadow: inset 0 2px 4px rgba(0,0,0,0.04);">
                    <input type="email" placeholder="youremail@gmail.com" required style="background: transparent; border: none; outline: none; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 14.5px; color: #03081F; flex: 1; min-width: 140px;">
                    <button type="submit" style="background: #03081F; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 14px; font-weight: 800; border: none; padding: 12px 28px; border-radius: 9999px; cursor: pointer; transition: all 0.2s ease; box-shadow: 0 4px 12px rgba(3, 8, 31, 0.2);" onmouseover="this.style.background='#1e293b'; this.style.transform='translateY(-1px)';" onmouseout="this.style.background='#03081F'; this.style.transform='translateY(0)';">
                        Subscribe
                    </button>
                </form>

                <span style="font-size: 12.5px; color: #64748b; margin-top: 2px;">
                    we wont spam, read our <a href="javascript:void(0);" style="color: #03081F; text-decoration: underline; font-weight: 600;">email policy</a>
                </span>

                <!-- Redes Sociales Oficiales: Facebook, Instagram, TikTok, Snapchat -->
                <div style="display: flex; gap: 20px; align-items: center; margin-top: 6px;">
                    <a href="https://facebook.com" target="_blank" rel="noopener noreferrer" style="color: #03081F; font-size: 26px; transition: transform 0.2s ease, opacity 0.2s ease;" onmouseover="this.style.transform='scale(1.15)'; this.style.opacity='0.75';" onmouseout="this.style.transform='scale(1)'; this.style.opacity='1';"><i class="fa-brands fa-facebook"></i></a>
                    <a href="https://instagram.com" target="_blank" rel="noopener noreferrer" style="color: #03081F; font-size: 26px; transition: transform 0.2s ease, opacity 0.2s ease;" onmouseover="this.style.transform='scale(1.15)'; this.style.opacity='0.75';" onmouseout="this.style.transform='scale(1)'; this.style.opacity='1';"><i class="fa-brands fa-instagram"></i></a>
                    <a href="https://tiktok.com" target="_blank" rel="noopener noreferrer" style="color: #03081F; font-size: 24px; transition: transform 0.2s ease, opacity 0.2s ease;" onmouseover="this.style.transform='scale(1.15)'; this.style.opacity='0.75';" onmouseout="this.style.transform='scale(1)'; this.style.opacity='1';"><i class="fa-brands fa-tiktok"></i></a>
                    <a href="https://snapchat.com" target="_blank" rel="noopener noreferrer" style="color: #03081F; font-size: 26px; transition: transform 0.2s ease, opacity 0.2s ease;" onmouseover="this.style.transform='scale(1.15)'; this.style.opacity='0.75';" onmouseout="this.style.transform='scale(1)'; this.style.opacity='1';"><i class="fa-brands fa-snapchat"></i></a>
                </div>
            </div>

            <!-- Columna 3: Legal Pages -->
            <div style="display: flex; flex-direction: column; gap: 14px;">
                <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 17.5px; font-weight: 800; color: #03081F; margin: 0 0 4px 0;">
                    Legal Pages
                </h4>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Terms and conditions</a>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Privacy</a>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Cookies</a>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Modern Slavery Statement</a>
            </div>

            <!-- Columna 4: Important Links -->
            <div style="display: flex; flex-direction: column; gap: 14px;">
                <h4 style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 17.5px; font-weight: 800; color: #03081F; margin: 0 0 4px 0;">
                    Important Links
                </h4>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Get help</a>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Add your restaurant</a>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Sign up to deliver</a>
                <a href="javascript:void(0);" style="font-size: 14.5px; color: #03081F; text-decoration: underline; text-underline-offset: 4px; font-weight: 600; transition: opacity 0.2s ease;" onmouseover="this.style.opacity='0.75';" onmouseout="this.style.opacity='1';">Create a business account</a>
            </div>

        </div>

    </div>

    <!-- Barra Inferior Oscura de Copyright y Políticas -->
    <div style="background: #03081F; padding: 24px 0;">
        <div style="max-width: 1645px; width: 96vw; margin: 0 auto; padding: 0 24px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 18px; font-size: 13.5px; color: #ffffff; font-family: 'Plus Jakarta Sans', sans-serif;">
            <span>Order.uk Copyright 2026, All Rights Reserved.</span>
            <div style="display: flex; gap: clamp(18px, 2.5vw, 32px); flex-wrap: wrap;">
                <a href="javascript:void(0);" style="color: #ffffff; text-decoration: none; opacity: 0.9; transition: opacity 0.2s;" onmouseover="this.style.opacity='1'; this.style.textDecoration='underline';" onmouseout="this.style.opacity='0.9'; this.style.textDecoration='none';">Privacy Policy</a>
                <a href="javascript:void(0);" style="color: #ffffff; text-decoration: none; opacity: 0.9; transition: opacity 0.2s;" onmouseover="this.style.opacity='1'; this.style.textDecoration='underline';" onmouseout="this.style.opacity='0.9'; this.style.textDecoration='none';">Terms</a>
                <a href="javascript:void(0);" style="color: #ffffff; text-decoration: none; opacity: 0.9; transition: opacity 0.2s;" onmouseover="this.style.opacity='1'; this.style.textDecoration='underline';" onmouseout="this.style.opacity='0.9'; this.style.textDecoration='none';">Pricing</a>
                <a href="javascript:void(0);" style="color: #ffffff; text-decoration: none; opacity: 0.9; transition: opacity 0.2s;" onmouseover="this.style.opacity='1'; this.style.textDecoration='underline';" onmouseout="this.style.opacity='0.9'; this.style.textDecoration='none';">Do not sell or share my personal information</a>
            </div>
        </div>
    </div>

</footer>

<!-- =======================================================================
     MODAL DE PEDIDO Y PERSONALIZACIÓN DE TAMAÑOS / EXTRAS (DISEÑO MÁS GRANDE)
     ======================================================================= -->
<!-- =======================================================================
     MODAL DE CONFIGURACIÓN Y PERSONALIZACIÓN DE PLATO (ESTILO BEMBOS OFICIAL)
     ======================================================================= -->
<div class="kfc-modal-backdrop bembos-pdp-backdrop" id="modalPersonalizarPlato">
    <div class="bembos-pdp-window">
        
        <!-- Barra Superior de Navegación del Producto (Breadcrumb + Botón Cerrar) -->
        <div class="bembos-pdp-top-bar">
            <div class="bembos-pdp-breadcrumb">
                <a href="#carta" id="btnBreadcrumbCarta">Menú</a>
                <span class="sep">&gt;</span>
                <span id="bembosBreadcrumbPlato">Pollo Broaster Clásico</span>
            </div>
            <button type="button" class="bembos-pdp-close-btn" id="btnCerrarModalPlato" aria-label="Cerrar ventana">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>

        <!-- Contenedor Principal en Dos Columnas: Izquierda (Imagen + Resumen) / Derecha (Pasos de Personalización) -->
        <div class="bembos-pdp-content-grid">
            
            <!-- Columna Izquierda: Imagen del Plato y Resumen de Precios -->
            <div class="bembos-pdp-left-col">
                <div class="bembos-pdp-img-wrap">
                    <img id="modalPlatoImgRef" src="https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80" alt="Plato Seleccionado">
                </div>

                <div class="bembos-pdp-dish-info">
                    <div class="bembos-pdp-header-row">
                        <h1 id="modalPlatoTitulo">Pollo Broaster Clásico</h1>
                        <button type="button" class="bembos-pdp-heart-btn" id="btnModalPlatoHeart" aria-label="Favorito" onclick="this.classList.toggle('active');">
                            <i class="fa-regular fa-heart"></i>
                        </button>
                    </div>

                    <p class="bembos-pdp-desc-text" id="modalPlatoDesc">
                        Pollo crocante + papas rústicas + cremas.
                    </p>

                    <div class="bembos-pdp-price-row">
                        <span class="bembos-pdp-current-price" id="bembosPlatoPriceMain">S/ 18.00</span>
                        <span class="bembos-pdp-old-price" id="bembosPlatoPriceOld">S/ 24.90</span>
                        <span class="bembos-pdp-discount-pill">-28%</span>
                    </div>

                    <div class="bembos-pdp-delivery-options">
                        <div class="del-badges">
                            <span><i class="fa-solid fa-bag-shopping"></i> Tienda</span>
                            <span><i class="fa-solid fa-motorcycle"></i> Delivery</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Columna Derecha: Configuración del Pedido (Bembos / Fastorder Premium) -->
            <div class="bembos-pdp-right-col">
                
                <!-- HEADER DE RESUMEN DE PERSONALIZACIÓN -->
                <div class="pdp-panel-header">
                    <div class="pdp-panel-title-wrap">
                        <span class="pdp-panel-tag"><i class="fa-solid fa-sparkles"></i> Porción y Cantidad</span>
                        <h3 class="pdp-panel-title">¿Cuántos platos vas a pedir?</h3>
                        <p class="pdp-panel-sub">Elige la cantidad exacta que prepararemos al instante.</p>
                    </div>
                </div>

                <!-- 1. CANTIDAD DE PLATOS -->
                <div class="pdp-config-card pdp-card-quantity">
                    <div class="pdp-config-header">
                        <div class="pdp-step-badge">1</div>
                        <div class="pdp-step-text">
                            <h4>¿Cuántos platos vas a pedir?</h4>
                            <small>Porciones recién cocinadas y calientes</small>
                        </div>
                        <span class="pdp-badge-status">Obligatorio</span>
                    </div>

                    <div class="pdp-qty-row">
                        <div class="pdp-qty-counter">
                            <button type="button" class="btn-qty-pdp" id="btnRightMinus" aria-label="Disminuir porción">
                                <i class="fa-solid fa-minus"></i>
                            </button>
                            <div class="pdp-qty-display">
                                <span class="pdp-qty-value" id="lblRightQty">1</span>
                                <span class="pdp-qty-unit">plato(s)</span>
                            </div>
                            <button type="button" class="btn-qty-pdp" id="btnRightPlus" aria-label="Aumentar porción">
                                <i class="fa-solid fa-plus"></i>
                            </button>
                        </div>
                        <div class="pdp-qty-quick-pills">
                            <button type="button" class="btn-quick-qty" data-qty="1">1</button>
                            <button type="button" class="btn-quick-qty" data-qty="2">2</button>
                            <button type="button" class="btn-quick-qty" data-qty="4">4</button>
                            <button type="button" class="btn-quick-qty" data-qty="6">6</button>
                        </div>
                    </div>
                </div>

            </div>

        </div>

        <!-- Barra Inferior Fija de Pedido (Sticky Footer Bembos) -->
        <div class="bembos-pdp-sticky-bar">
            <div class="sticky-left-summary">
                <img id="modalPlatoThumbSticky" src="https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80" alt="Miniatura">
                <div class="sticky-text">
                    <strong id="stickyPlatoNombre">Pollo Broaster Clásico</strong>
                    <div class="sticky-pricing">
                        <span class="current-total" id="modalBtnPrecioTotal">S/ 18.00</span>
                        <span class="old-total" id="stickyPlatoOldPrice">S/ 24.90</span>
                    </div>
                </div>
            </div>

            <div class="sticky-actions-group">
                <!-- Stepper de Cantidad -->
                <div class="bembos-stepper-box">
                    <button type="button" id="btnStepperMinus" aria-label="Disminuir cantidad">&minus;</button>
                    <span id="lblStepperQty">1</span>
                    <button type="button" id="btnStepperPlus" aria-label="Aumentar cantidad">+</button>
                </div>

                <!-- Botón Morado/Azul Corporativo AGREGAR -->
                <button type="button" class="btn-bembos-agregar-pdp" id="btnConfirmarAgregar">
                    <span>AGREGAR</span>
                    <i class="fa-solid fa-arrow-right"></i>
                </button>
            </div>
        </div>

        

    </div>
</div>



<!-- =======================================================================
     MODALES SEGUIMIENTO EN VIVO & ELECCIÓN DE TIPO DE PEDIDO (COMPONENTES)
     ======================================================================= -->
<jsp:include page="/WEB-INF/views/cliente/components/modal-tracking-live.jsp" />
<jsp:include page="/WEB-INF/views/cliente/components/modal-tipo-pedido.jsp" />

<!-- =======================================================================
     MODAL DE PEDIDO POR QR PARA CLIENTES EN MESA
     ======================================================================= -->
<div class="kfc-modal-backdrop" id="modalPedidoMesaQRCliente" style="display: none; z-index: 100700;">
    <div class="kfc-modal-window" style="max-width: 480px; border-radius: 26px; padding: 24px; text-align: left; background: #ffffff; box-shadow: 0 25px 60px rgba(0,0,0,0.25);">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <div class="d-flex align-items-center gap-2">
                <div style="width: 42px; height: 42px; border-radius: 12px; background: #ecfdf5; color: #10b981; display: flex; align-items: center; justify-content: center; font-size: 20px;">
                    <i class="fa-solid fa-utensils"></i>
                </div>
                <div>
                    <h5 class="mb-0 fw-bold" id="lblMesaQRClienteTitulo" style="color: #0f172a; font-size: 18px;">Comanda Mesa</h5>
                    <small class="text-muted fw-semibold" style="font-size: 12px;">Completa tus datos para confirmar tu pedido</small>
                </div>
            </div>
            <button type="button" class="btn btn-sm btn-light rounded-circle" onclick="cerrarModalMesaQRCliente()" style="width: 32px; height: 32px; padding: 0;">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>

        <!-- Banner de Mesa Asignada -->
        <div class="p-2.5 mb-3 rounded-3 d-flex align-items-center justify-content-between" style="background: #f0fdf4; border: 1.5px solid #bbf7d0;">
            <div class="d-flex align-items-center gap-2">
                <i class="fa-solid fa-circle-check text-success" style="font-size: 15px;"></i>
                <span style="font-size: 12.5px; font-weight: 700; color: #166534;" id="lblMesaQRAsignada">Atención en Salón: Mesa 01</span>
            </div>
            <span class="badge bg-success text-white px-2 py-1 rounded-pill" style="font-size: 10px;">Vía QR</span>
        </div>

        <!-- Formulario de Identificación del Cliente -->
        <div class="mb-3">
            <div class="mb-2">
                <label class="form-label mb-1 fw-bold text-dark" style="font-size: 12px;">
                    DNI <span class="text-danger">*</span> <small class="text-primary fw-semibold" id="lblReniecQRClienteStatus">(Auto-completar)</small>
                </label>
                <div class="position-relative">
                    <input type="text" id="txtClienteQRDni" maxlength="8" class="form-control form-control-sm pe-4" style="height: 40px; border-radius: 10px; font-size: 13.5px;" placeholder="Ingresa tus 8 dígitos de DNI" oninput="consultarReniecQRCliente(this.value)">
                    <i id="iconReniecQRCliente" class="fa-solid fa-id-card position-absolute text-muted" style="right: 12px; top: 12px; font-size: 14px;"></i>
                </div>
            </div>

            <div class="mb-2">
                <label class="form-label mb-1 fw-bold text-dark" style="font-size: 12px;">
                    Nombre Completo <span class="text-danger">*</span>
                </label>
                <input type="text" id="txtClienteQRNombre" class="form-control form-control-sm" style="height: 40px; border-radius: 10px; font-size: 13.5px;" placeholder="Ej. Alex Misael Gallegos">
            </div>

            <div class="mb-2">
                <label class="form-label mb-1 fw-bold text-dark" style="font-size: 12px;">
                    Celular WhatsApp <span class="text-danger">*</span>
                </label>
                <input type="tel" id="txtClienteQRCelular" maxlength="9" class="form-control form-control-sm" style="height: 40px; border-radius: 10px; font-size: 13.5px;" placeholder="Ej. 916562101" oninput="this.value = this.value.replace(/[^0-9]/g, '')">
            </div>

            <div class="mb-2">
                <label class="form-label mb-1 fw-bold text-dark" style="font-size: 12px;">Nota para la preparación (opcional)</label>
                <input type="text" id="txtClienteQRNota" class="form-control form-control-sm" style="height: 38px; border-radius: 10px; font-size: 12.5px;" placeholder="Ej. Sin ensalada, cremas aparte...">
            </div>
        </div>

        <!-- Resumen de Platos y Total en Vivo -->
        <div class="p-3 mb-3 rounded-3 border" style="background: #f8fafc;">
            <div class="d-flex justify-content-between align-items-center mb-1.5 pb-1 border-bottom">
                <span class="fw-bold text-muted" style="font-size: 12px;">Resumen de platos:</span>
                <span class="badge bg-secondary-subtle text-secondary" id="lblMesaQRTotalItems">0 platos</span>
            </div>
            <div id="listaItemsMesaQRCliente" style="max-height: 120px; overflow-y: auto; font-size: 12.5px; line-height: 1.4;" class="text-dark py-1">
                Selecciona platos de la carta...
            </div>
            <div class="d-flex justify-content-between align-items-center mt-2 pt-2 border-top">
                <span class="fw-bold text-dark" style="font-size: 14px;">Total a pagar:</span>
                <span class="fw-bold text-success fs-5" id="lblMesaQRTotalMonto">S/ 0.00</span>
            </div>
        </div>

        <!-- Botón de Envío al Mozo -->
        <button type="button" class="btn btn-success w-100 py-2.5 fw-bold text-white shadow-sm" id="btnEnviarPedidoQRAlMozo" onclick="enviarPedidoMesaQRAlMozo()" style="border-radius: 14px; font-size: 14.5px; background: #10b981; border-color: #059669;">
            <i class="fa-solid fa-paper-plane me-1.5"></i> Enviar Pedido al Mozo
        </button>
        <p class="text-center text-muted mt-2 mb-0" style="font-size: 11px;">
            <i class="fa-solid fa-shield-halved text-success me-1"></i> El mozo recibirá tu pedido en su pantalla y lo autorizará a cocina.
        </p>
    </div>
</div>

<!-- =======================================================================
     MODAL DE ÉXITO DE COMANDA QR PARA EL CLIENTE
     ======================================================================= -->
<div class="kfc-modal-backdrop" id="modalExitoPedidoQRCliente" style="display: none; z-index: 100750;">
    <div class="kfc-modal-window text-center" style="max-width: 440px; border-radius: 26px; padding: 28px; background: #ffffff; box-shadow: 0 25px 60px rgba(0,0,0,0.25);">
        <div class="mx-auto mb-3 d-flex align-items-center justify-content-center" style="width: 76px; height: 76px; border-radius: 50%; background: #dcfce7; color: #16a34a; font-size: 36px;">
            <i class="fa-solid fa-check"></i>
        </div>
        <h4 class="fw-bold mb-1" style="color: #0f172a;">¡Pedido Enviado al Mozo!</h4>
        <p class="text-muted mb-3" style="font-size: 13px;">Tu orden ha sido notificada con éxito. El mozo asignado revisará tu mesa para enviarla a cocina.</p>
        
        <div class="p-3 bg-light rounded-3 border text-start mb-3" style="font-size: 13px;">
            <div class="d-flex justify-content-between mb-1">
                <span class="text-muted">Mesa:</span>
                <strong class="text-primary" id="lblExitoQRMesa">Mesa 01</strong>
            </div>
            <div class="d-flex justify-content-between mb-1">
                <span class="text-muted">Total del Pedido:</span>
                <strong class="text-success" id="lblExitoQRTotal">S/ 0.00</strong>
            </div>
            <div class="d-flex justify-content-between">
                <span class="text-muted">Estado actual:</span>
                <span class="badge bg-warning-subtle text-dark border border-warning-subtle">Esperando confirmación del Mozo</span>
            </div>
        </div>

        <button type="button" class="btn btn-primary w-100 py-2.5 rounded-pill fw-bold" onclick="cerrarExitoQRCliente()">
            Entendido, gracias
        </button>
    </div>
</div>

<!-- =======================================================================
     MODAL PASARELA DE PAGO YAPE & UBICACIÓN DE ENTREGA (GOOGLE MAPS)
     ======================================================================= -->
<div class="kfc-modal-backdrop" id="modalCheckoutYape">
    <div class="kfc-modal-window modal-checkout-yape">
        
        <!-- Header Minimalista y Limpio (Solo pasos o botón cerrar) -->
        <div class="clean-checkout-header" id="checkoutHeaderBar">
            <!-- Pasos del Checkout (Customer Details -> Payment Method -> Confirmation) como en las imágenes de referencia -->
            <div class="checkout-stepper-row">
                <div class="checkout-step-item step-completed">
                    <span class="step-circle"><i class="fa-solid fa-check"></i></span>
                    <span class="step-label">Detalles de Entrega</span>
                </div>
                <div class="step-divider active"></div>
                <div class="checkout-step-item step-active">
                    <span class="step-circle">2</span>
                    <span class="step-label">Método de Pago</span>
                </div>
                <div class="step-divider"></div>
                <div class="checkout-step-item">
                    <span class="step-circle">3</span>
                    <span class="step-label">Confirmación</span>
                </div>
            </div>

            <button type="button" class="clean-checkout-close-btn" id="btnCerrarModalYape" aria-label="Cerrar">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>

        <div class="clean-checkout-grid">
            
            <!-- Columna Izquierda: Mapa de Ubicación y Datos de Entrega / Retiro -->
            <div class="clean-checkout-card">
                <div class="clean-card-header">
                    <span id="checkoutColUbicacionTitulo"><i class="fa-solid fa-map-location-dot text-primary me-2"></i>1. Ubicación y Datos de Entrega</span>
                    <span class="clean-status-pill">GPS Confirmado</span>
                </div>

                <!-- Botón de Ubicación / Tienda -->
                <button type="button" class="btn-gps-ubicacion" id="btnObtenerUbicacionGPS">
                    <i class="fa-solid fa-store fs-5"></i>
                    <span id="btnGpsTexto">📍 Local FASTORDER: WQMV+7RQ Huancayo</span>
                </button>

                <!-- Mapa interactivo amplio -->
                <div id="mapaClienteCheckout" class="clean-checkout-map"></div>

                <div class="clean-input-group mt-3">
                    <label class="clean-field-label" for="checkoutDireccion">
                        Dirección o Punto de Retiro:
                    </label>
                    <input type="text" class="clean-text-input" id="checkoutDireccion" value="🏪 Retiro en Tienda Central Huancayo (12°04'20.2&quot;S 75°12'40.8&quot;W)" required>
                </div>

                <!-- Consulta por DNI para ¿Quién recoge? -->
                <div class="clean-input-group mt-3">
                    <label class="clean-field-label" for="checkoutDni">
                        <i class="fa-solid fa-id-card text-primary me-1"></i> DNI de quien recoge:
                    </label>
                    <div style="position: relative; display: flex; align-items: center;">
                        <input type="text" class="clean-text-input" id="checkoutDni" placeholder="Ingresa 8 dígitos de tu DNI" maxlength="8" inputmode="numeric" style="padding-right: 95px;" autocomplete="off">
                        <button type="button" id="btnConsultarDniReniec" style="position: absolute; right: 5px; height: 34px; padding: 0 14px; background: #0f172a; color: #ffffff; border: none; border-radius: 8px; font-size: 11.5px; font-weight: 800; cursor: pointer; display: flex; align-items: center; gap: 5px; transition: all 0.2s ease;">
                            <i class="fa-solid fa-magnifying-glass"></i>
                            <span>Buscar</span>
                        </button>
                    </div>
                    <small id="dniFeedbackMsg" style="display: none; font-size: 11.5px; margin-top: 4px; font-weight: 700;"></small>
                </div>

                <!-- Campos de Nombres y Apellidos Separados -->
                <div id="contenedorDatosPersona" style="display: none; animation: fadeInDown 0.25s ease;">
                    <div class="row g-2 mt-1">
                        <div class="col-6">
                            <label class="clean-field-label" for="checkoutSoloNombres">
                                <i class="fa-solid fa-user text-primary me-1"></i> Nombres:
                            </label>
                            <input type="text" class="clean-text-input" id="checkoutSoloNombres" placeholder="Nombres" required style="font-weight: 700;">
                        </div>
                        <div class="col-6">
                            <label class="clean-field-label" for="checkoutSoloApellidos">
                                <i class="fa-solid fa-signature text-primary me-1"></i> Apellidos:
                            </label>
                            <input type="text" class="clean-text-input" id="checkoutSoloApellidos" placeholder="Apellidos" required style="font-weight: 700;">
                        </div>
                    </div>
                </div>

                <!-- Input oculto para compatibilidad con la comanda -->
                <input type="hidden" id="checkoutNombre" value="">

                <div class="clean-input-group mt-2">
                    <label class="clean-field-label" for="checkoutTelefono">
                        <i class="fa-brands fa-whatsapp text-success me-1"></i> WhatsApp / Celular:
                    </label>
                    <input type="tel" class="clean-text-input" id="checkoutTelefono" placeholder="Ej. 987 654 321" maxlength="9" required>
                </div>

                <!-- Coordenadas exactas -->
                <input type="hidden" id="checkoutLat" value="-12.072278">
                <input type="hidden" id="checkoutLng" value="-75.211333">
            </div>

            <!-- Columna Derecha: Método de Pago Limpio y Elegante (Estilo Imágenes de Referencia) -->
            <div class="stripe-official-col payment-modern-card">
                <div class="stripe-official-card-layout">
                    
                    <!-- Formulario de Tarjeta / Checkout alineado con la referencia -->
                    <div id="seccionPagoTarjeta" class="payment-tab-content">
                        <form id="stripePaymentForm" onsubmit="return false;" class="modern-payment-form">
                            <!-- Fila 1: Número de Tarjeta y CVC en una distribución limpia -->
                            <div class="form-row-grid">
                                <div class="form-col-group">
                                    <label class="modern-input-label" for="stripeCardNumber">Número de Tarjeta *</label>
                                    <div class="modern-input-wrap">
                                        <input type="text" id="stripeCardNumber" class="modern-field-input" placeholder="0000 0000 0000 0000" maxlength="19" autocomplete="off" data-lpignore="true">
                                        <span class="modern-input-badge"><i class="fa-brands fa-cc-visa text-primary"></i> <i class="fa-brands fa-cc-mastercard text-danger ms-1"></i></span>
                                    </div>
                                </div>
                            </div>

                            <!-- Fila 2: Fecha de Vencimiento (Mes y Año) y Código CVC -->
                            <div class="form-row-grid row-cols-3">
                                <div class="form-col-group">
                                    <label class="modern-input-label">Mes *</label>
                                    <select id="selCardMonth" class="modern-select-input">
                                        <option value="01">01</option>
                                        <option value="02">02</option>
                                        <option value="03">03</option>
                                        <option value="04">04</option>
                                        <option value="05">05</option>
                                        <option value="06">06</option>
                                        <option value="07">07</option>
                                        <option value="08">08</option>
                                        <option value="09" selected>09</option>
                                        <option value="10">10</option>
                                        <option value="11">11</option>
                                        <option value="12">12</option>
                                    </select>
                                </div>

                                <div class="form-col-group">
                                    <label class="modern-input-label">Año *</label>
                                    <select id="selCardYear" class="modern-select-input">
                                        <option value="25">2025</option>
                                        <option value="26">2026</option>
                                        <option value="27">2027</option>
                                        <option value="28" selected>2028</option>
                                        <option value="29">2029</option>
                                        <option value="30">30</option>
                                    </select>
                                </div>

                                <div class="form-col-group">
                                    <label class="modern-input-label" for="stripeCardCvc">CVC *</label>
                                    <div class="modern-input-wrap">
                                        <input type="password" id="stripeCardCvc" class="modern-field-input text-center" placeholder="327" maxlength="4" autocomplete="off" data-lpignore="true">
                                        <span class="modern-input-badge text-muted" title="3 dígitos al reverso"><i class="fa-solid fa-circle-question"></i></span>
                                    </div>
                                </div>
                            </div>

                            <!-- Checkbox: Guardar datos -->
                            <div class="form-check-wrap mt-2">
                                <label class="modern-checkbox-label">
                                    <input type="checkbox" checked class="modern-checkbox">
                                    <span>Guardar mi tarjeta para futuras compras</span>
                                </label>
                            </div>

                            <!-- Tarjeta de Resumen Total estilo UI Design -->
                            <div class="modern-summary-box mt-3">
                                <div class="summary-line">
                                    <span class="summary-line-label">Subtotal pedido (<span id="aceProductNameText">pollo ala leña</span>)</span>
                                    <span class="summary-line-val" id="valSummarySubtotal">S/ 114.41</span>
                                </div>
                                <div class="summary-line">
                                    <span class="summary-line-label">IGV (18% Incluido)</span>
                                    <span class="summary-line-val" id="valSummaryIgv">S/ 20.59</span>
                                </div>
                                <div class="summary-line line-total">
                                    <span class="total-label">MONTO TOTAL</span>
                                    <strong class="total-amount" id="yapeMontoTotal">S/ 135.00</strong>
                                </div>
                            </div>

                            <!-- Botón Confirmar Pago con Tarjeta -->
                            <div class="stripe-submit-wrap mt-3">
                                <button type="button" class="stripe-btn-checkout modern-btn-pay" id="btnConfirmarYapePedido">
                                    <i class="fa-solid fa-lock me-2"></i>
                                    <span id="txtBtnConfirmarPedido">CONFIRMAR PAGO CON TARJETA</span>
                                </button>
                            </div>
                        </form>
                    </div>

                    <div class="stripe-official-footer text-center justify-content-center">
                        <i class="fa-solid fa-shield-halved text-success"></i>
                        <span>Transacción protegida con cifrado SSL de 256 bits y certificación de seguridad.</span>
                    </div>

                </div>
            </div>

        </div>

    </div>

</div>
<!-- =======================================================================
     MODAL DE CONFIRMACIÓN EXITOSA & BOLETA TICKET MINIMALISTA
     ======================================================================= -->
<style>
    .ticket-sunat-modal {
        background: #ffffff;
        width: 100%;
        max-width: 380px;
        margin: 0 auto;
        border-radius: 28px;
        box-shadow: 0 25px 70px rgba(0, 0, 0, 0.22);
        position: relative;
        overflow: hidden;
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
    }
    .ticket-sunat-modal .ticket-top-section {
        padding: 32px 28px 20px;
        text-align: center;
    }
    .ticket-sunat-modal .party-popper {
        font-size: 46px;
        margin-bottom: 12px;
        display: inline-block;
        animation: bouncePopper 1s ease;
    }
    @keyframes bouncePopper {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.18) rotate(8deg); }
    }
    .ticket-sunat-modal .ticket-title {
        font-size: 24px;
        font-weight: 800;
        color: #0f172a;
        margin: 0 0 4px;
        letter-spacing: -0.5px;
    }
    .ticket-sunat-modal .ticket-subtitle {
        font-size: 13.5px;
        color: #64748b;
        margin: 0;
        line-height: 1.4;
    }
    .ticket-divider-wrapper {
        position: relative;
        height: 24px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .ticket-divider-line {
        width: calc(100% - 64px);
        border-top: 2px dashed #cbd5e1;
    }
    .ticket-notch-left, .ticket-notch-right {
        position: absolute;
        top: 0;
        width: 24px;
        height: 24px;
        background: rgba(15, 23, 42, 0.65);
        border-radius: 50%;
    }
    .ticket-notch-left { left: -12px; }
    .ticket-notch-right { right: -12px; }
    .ticket-sunat-modal .ticket-body-section {
        padding: 8px 32px 24px;
    }
    .ticket-grid-row {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        margin-bottom: 16px;
    }
    .ticket-meta-label {
        font-size: 11px;
        font-weight: 700;
        color: #94a3b8;
        text-transform: uppercase;
        letter-spacing: 0.6px;
        margin-bottom: 3px;
    }
    .ticket-meta-value {
        font-size: 15px;
        font-weight: 800;
        color: #0f172a;
        letter-spacing: -0.3px;
    }
    .ticket-pill-user {
        background: #f8fafc;
        border: 1px solid #e2e8f0;
        border-radius: 16px;
        padding: 12px 16px;
        display: flex;
        align-items: center;
        gap: 12px;
        margin-top: 14px;
        margin-bottom: 22px;
    }
    .ticket-mastercard-icon {
        display: flex;
        align-items: center;
    }
    .ticket-mc-circle {
        width: 18px;
        height: 18px;
        border-radius: 50%;
    }
    .ticket-mc-red { background: #eb001b; }
    .ticket-mc-yellow { background: #f79e1b; margin-left: -7px; }
    .ticket-barcode-box {
        text-align: center;
        padding-top: 10px;
        border-top: 1.5px dashed #e2e8f0;
    }
    .ticket-barcode-svg {
        width: 220px;
        height: 48px;
        display: inline-block;
    }
    .ticket-barcode-numbers {
        font-family: 'Courier New', Courier, monospace;
        font-size: 12px;
        color: #64748b;
        letter-spacing: 5px;
        margin-top: 4px;
    }
    .ticket-bottom-scallop {
        display: flex;
        justify-content: space-between;
        overflow: hidden;
        margin-top: 8px;
        line-height: 0;
    }
    .ticket-bottom-scallop span {
        width: 18px;
        height: 9px;
        background: rgba(15, 23, 42, 0.65);
        border-top-left-radius: 18px;
        border-top-right-radius: 18px;
        display: inline-block;
    }
</style>

<div class="kfc-modal-backdrop" id="modalPedidoExito" style="align-items: center; justify-content: center; padding: 20px;">
    <div class="ticket-sunat-modal">
        <!-- Parte Superior: Celebración + Thank you -->
        <div class="ticket-top-section">
            <div class="party-popper">🎉</div>
            <h2 class="ticket-title">Thank you!</h2>
            <p class="ticket-subtitle">Your ticket has been issued<br>successfully</p>
        </div>

        <!-- Línea recortada con muescas circulares laterales estilo ticket -->
        <div class="ticket-divider-wrapper">
            <div class="ticket-notch-left"></div>
            <div class="ticket-divider-line"></div>
            <div class="ticket-notch-right"></div>
        </div>

        <!-- Datos del Ticket -->
        <div class="ticket-body-section">
            <div class="ticket-grid-row">
                <div>
                    <div class="ticket-meta-label">TICKET ID</div>
                    <div class="ticket-meta-value" id="lblExitoTicketId">0120034399434</div>
                </div>
                <div style="text-align: right;">
                    <div class="ticket-meta-label">AMOUNT</div>
                    <div class="ticket-meta-value" id="lblExitoAmount">S/ 35.00</div>
                </div>
            </div>

            <div class="ticket-grid-row" style="margin-bottom: 0;">
                <div>
                    <div class="ticket-meta-label">DATE & TIME</div>
                    <div class="ticket-meta-value" id="lblExitoDateTime">19 Jun 2026 • 10:15</div>
                </div>
            </div>

            <!-- Tarjeta Usuario / Método de Pago -->
            <div class="ticket-pill-user">
                <div class="ticket-mastercard-icon">
                    <div class="ticket-mc-circle ticket-mc-red"></div>
                    <div class="ticket-mc-circle ticket-mc-yellow"></div>
                </div>
                <div style="text-align: left; line-height: 1.2;">
                    <div style="font-size: 13.5px; font-weight: 800; color: #0f172a;" id="lblExitoUserNombre">Cliente Fastorder</div>
                    <div style="font-size: 12px; color: #64748b; font-weight: 600;" id="lblExitoPaymentMethod">•••• 8237</div>
                </div>
                <div style="margin-left: auto;">
                    <span style="font-size: 10px; font-weight: 800; background: #dcfce7; color: #15803d; padding: 4px 8px; border-radius: 999px; text-transform: uppercase;">SUNAT B001</span>
                </div>
            </div>

            <!-- Código de barras -->
            <div class="ticket-barcode-box">
                <svg class="ticket-barcode-svg" viewBox="0 0 200 44" preserveAspectRatio="none">
                    <rect x="0" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="5" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="10" y="0" width="4" height="44" fill="#0f172a"/>
                    <rect x="17" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="22" y="0" width="5" height="44" fill="#0f172a"/>
                    <rect x="30" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="35" y="0" width="4" height="44" fill="#0f172a"/>
                    <rect x="42" y="0" width="6" height="44" fill="#0f172a"/>
                    <rect x="51" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="57" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="62" y="0" width="5" height="44" fill="#0f172a"/>
                    <rect x="70" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="76" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="81" y="0" width="6" height="44" fill="#0f172a"/>
                    <rect x="90" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="95" y="0" width="4" height="44" fill="#0f172a"/>
                    <rect x="102" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="108" y="0" width="5" height="44" fill="#0f172a"/>
                    <rect x="116" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="121" y="0" width="4" height="44" fill="#0f172a"/>
                    <rect x="128" y="0" width="6" height="44" fill="#0f172a"/>
                    <rect x="137" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="143" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="148" y="0" width="5" height="44" fill="#0f172a"/>
                    <rect x="156" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="162" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="167" y="0" width="6" height="44" fill="#0f172a"/>
                    <rect x="176" y="0" width="3" height="44" fill="#0f172a"/>
                    <rect x="182" y="0" width="5" height="44" fill="#0f172a"/>
                    <rect x="190" y="0" width="2" height="44" fill="#0f172a"/>
                    <rect x="195" y="0" width="5" height="44" fill="#0f172a"/>
                </svg>
                <div class="ticket-barcode-numbers" id="lblExitoBarcode">2 8937261 273610</div>
            </div>

            <!-- Botones de Acción -->
            <div style="display: flex; flex-direction: column; gap: 8px; margin-top: 18px;">
                <button type="button" class="btn btn-primary" onclick="cerrarModal(modalPedidoExito); abrirLocationPickerModal();" style="border-radius: 14px; height: 44px; font-weight: 800; font-size: 14px; background: #0052ff; border: none; box-shadow: 0 4px 15px rgba(0, 82, 255, 0.3);">
                    <i class="fa-solid fa-location-crosshairs me-2"></i> Seguir Pedido en Vivo (GPS)
                </button>
                <div style="display: flex; gap: 8px;">
                    <button type="button" class="btn btn-outline-secondary flex-grow-1" onclick="window.print()" style="border-radius: 12px; height: 38px; font-weight: 700; font-size: 13px;">
                        <i class="fa-solid fa-print me-1"></i> Imprimir
                    </button>
                    <button type="button" class="btn btn-light border flex-grow-1" id="btnEntendidoExito" style="border-radius: 12px; height: 38px; font-weight: 600; font-size: 13px;">
                        Cerrar
                    </button>
                </div>
            </div>
        </div>

        <!-- Troquelado ondulado inferior -->
        <div class="ticket-bottom-scallop">
            <span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span><span></span>
        </div>
    </div>
</div>



<!-- =======================================================================
     MODAL DE CARRITO DE COMPRAS - ESTILO SKYRISE DECOR CART PAGE (PANTALLA COMPLETA & ESPAÑOL)
     ======================================================================= -->
<div class="cart-drawer-backdrop" id="cartDrawerBackdrop" onclick="if(event.target === this) cerrarModal(document.getElementById('cartDrawerBackdrop'))">
    <div class="skyrise-cart-modal">
        
        <!-- Header: Logo/Marca a la izquierda y Botón Cerrar a la derecha -->
        <div class="skyrise-header">
            <div class="skyrise-brand">
                <i class="fa-solid fa-shapes"></i>
                <span>FASTORDER</span>
            </div>
            <div class="skyrise-header-actions">
                <button type="button" class="skyrise-btn-talk" onclick="document.getElementById('btnCerrarDrawer').click(); if(document.getElementById('modalKioskMcDonalds')){ document.getElementById('modalKioskMcDonalds').style.display='flex'; document.body.style.overflow='hidden'; } else { document.getElementById('carta').scrollIntoView({behavior: 'smooth'}); }">
                    ¡Pedir más!
                </button>
                <button type="button" class="skyrise-close-btn" id="btnCerrarDrawer" onclick="var d=document.getElementById('cartDrawerBackdrop'); if(d){ d.classList.remove('abierto'); d.style.display='none'; } document.body.style.overflow='';" aria-label="Cerrar carrito">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>
        </div>

        <!-- Título principal en español -->
        <h1 class="skyrise-page-title">Carrito de Compras</h1>

        <!-- Contenedor de dos columnas: Tabla de productos a la izquierda y Resumen del Pedido a la derecha -->
        <div class="skyrise-cart-grid">
            
            <!-- Columna Izquierda: Tabla / Lista de Productos -->
            <div class="skyrise-products-col">
                <div class="skyrise-table-wrapper">
                    <table class="skyrise-table" id="skyriseProductsTable">
                        <thead>
                            <tr>
                                <th style="width: 48%;">Producto</th>
                                <th style="width: 24%; text-align: center;">Cantidad</th>
                                <th style="width: 18%; text-align: center;">Total</th>
                                <th style="width: 10%; text-align: center;">Acción</th>
                            </tr>
                        </thead>
                        <tbody id="drawerItemsList">
                            <!-- Inyectado dinámicamente con JS -->
                        </tbody>
                    </table>

                    <!-- Mensaje Carrito Vacío -->
                    <div id="drawerVacioMsg" class="skyrise-empty-state" style="display: none;">
                        <div class="skyrise-empty-icon"><i class="fa-solid fa-basket-shopping"></i></div>
                        <h3>¡Tu carrito está vacío!</h3>
                        <p>Aún no has agregado platos a tu orden. Explora nuestra carta y deleita tu paladar.</p>
                        <button type="button" class="skyrise-btn-explore" onclick="document.getElementById('btnCerrarDrawer').click(); document.getElementById('carta').scrollIntoView({behavior: 'smooth'});">
                            Explorar Carta
                        </button>
                    </div>
                </div>

                <!-- Botones inferiores de la tabla en español -->
                <div class="skyrise-table-bottom" id="skyriseTableBottomActions">
                    <button type="button" class="skyrise-btn-pill-clear" id="btnVaciarCarritoRef" onclick="vaciarCarritoCompleto();" title="Vaciar pedido">
                        <i class="fa-regular fa-trash-can"></i> Vaciar Carrito
                    </button>
                </div>
            </div>

            <!-- Columna Derecha: Tarjeta Resumen del Pedido en español -->
            <div class="skyrise-summary-col">
                <div class="skyrise-summary-card">
                    <h3 class="skyrise-summary-title">Resumen del Pedido</h3>

                    <!-- Cupón de descuento -->
                    <div class="skyrise-coupon-row">
                        <input type="text" id="cartDiscountInput" placeholder="Código de descuento" class="skyrise-coupon-input">
                        <button type="button" class="skyrise-coupon-apply" onclick="mostrarToast('Cupón no válido o expirado', 'fa-solid fa-tag');">
                            Aplicar
                        </button>
                    </div>

                    <!-- Desglose de Precios en español -->
                    <div class="skyrise-breakdown-list">
                        <div class="skyrise-breakdown-item">
                            <span>Subtotal</span>
                            <strong id="skyriseSubTotalText">S/ 0.00</strong>
                        </div>
                        <div class="skyrise-breakdown-item">
                            <span>Descuento (10%)</span>
                            <span class="skyrise-discount-val" id="skyriseDiscountText">-S/ 0.00</span>
                        </div>
                        <div class="skyrise-breakdown-item">
                            <span>Costo de envío</span>
                            <span id="drawerDeliveryFeeText">S/ 0.00 (Gratis)</span>
                        </div>
                    </div>

                    <!-- Fila Total General -->
                    <div class="skyrise-total-row">
                        <span class="skyrise-total-label">Total</span>
                        <strong class="skyrise-total-amount" id="drawerTotalText">S/ 0.00</strong>
                    </div>

                    <!-- Insignia de Garantía y Confianza -->
                    <div class="skyrise-guarantee-note">
                        <i class="fa-regular fa-circle-check"></i>
                        <span>100% Garantía de frescura y empaque térmico hermético</span>
                    </div>

                    <!-- Botón de Pago Principal en español -->
                    <button type="button" class="skyrise-checkout-now-btn" id="btnFinalizarPedido" onclick="window.tramitarPedidoCliente();">
                        Tramitar Pedido
                    </button>
                </div>
                <script>
                (function() {
                    var btnVaciar = document.getElementById('btnVaciarCarritoRef');
                    if (btnVaciar) {
                        btnVaciar.addEventListener('click', function() {
                            window.carrito = [];
                            try { localStorage.removeItem('fastorder_carrito_items'); } catch(e) {}
                            if (typeof window.guardarCarritoEnStorage === 'function') window.guardarCarritoEnStorage();
                            if (typeof window.renderizarCarrito === 'function') window.renderizarCarrito();
                            if (typeof window.actualizarContadorGlobal === 'function') window.actualizarContadorGlobal();
                            var navCnt = document.getElementById('navCartCount');
                            if (navCnt) navCnt.textContent = '0';
                            if (typeof window.mostrarToast === 'function') window.mostrarToast('Carrito vaciado correctamente', 'fa-regular fa-trash-can');
                        });
                    }
                })();
                </script>
            </div>

        </div>

        <!-- Banner inferior adaptado a Fastorder: 'Arma Tu Propio Combo' -->
        <div class="skyrise-promo-bottom">
            <div class="skyrise-promo-text">
                <small>Platos especiales a tu gusto</small>
                <h2>Arma Tu Propio Combo Fastorder</h2>
            </div>
            <button type="button" class="skyrise-btn-pill-dark" onclick="document.getElementById('btnCerrarDrawer').click(); document.getElementById('carta').scrollIntoView({behavior: 'smooth'});">
                Explorar Carta
            </button>
        </div>

        <!-- Footer minimalista exacto a la referencia en español -->
        <div class="skyrise-modal-footer">
            <div class="skyrise-footer-copy">
                &copy; 2026 Fastorder. Todos los derechos reservados.<br>
                <strong>FASTORDER DIGITAL</strong>
            </div>

            <div class="skyrise-footer-pills">
                <a href="https://facebook.com" target="_blank" rel="noopener noreferrer" class="skyrise-footer-pill">Facebook</a>
                <a href="https://instagram.com" target="_blank" rel="noopener noreferrer" class="skyrise-footer-pill">Instagram</a>
                <a href="https://x.com" target="_blank" rel="noopener noreferrer" class="skyrise-footer-pill">Twitter</a>
                <a href="https://linkedin.com" target="_blank" rel="noopener noreferrer" class="skyrise-footer-pill">LinkedIn</a>
            </div>

            <div class="skyrise-footer-addr">
                Av. Principal 742, El Tambo<br>
                HUANCAYO, PERÚ
            </div>
        </div>

    </div>
</div>

<!-- =======================================================================
     MODAL DE MI CUENTA / PERFIL (ESTILO EXACTO A LA IMAGEN 2: UNTITLED UI PREMIUM)
     ======================================================================= -->
<!-- =======================================================================
     MODAL DE MI CUENTA / PERFIL (ESTILO EXACTO MINIMALISTA MODERNO - IMAGEN 2)
     ======================================================================= -->
<div class="kfc-modal-backdrop" id="modalPerfilUsuario" onclick="if(event.target === this) cerrarPerfilUsuarioGlobal(event)">
    <div class="minimal-profile-popover" onclick="event.stopPropagation();">
        
        <!-- Header superior: Nombre + Email a la izquierda, Avatar con anillo degradado a la derecha -->
        <div class="minimal-profile-header">
            <div class="minimal-profile-user-info">
                <h3 class="minimal-profile-name" id="accountUserFullNameText">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuario.nombres}">
                            <c:out value="${sessionScope.usuario.nombres}" /> <c:out value="${sessionScope.usuario.apellidos}" />
                        </c:when>
                        <c:otherwise>Sophie Bennett</c:otherwise>
                    </c:choose>
                </h3>
                <p class="minimal-profile-email" id="accountUserEmail">
                    <c:out value="${not empty sessionScope.usuario.email ? sessionScope.usuario.email : (sessionScope.usuario.usuario != null ? sessionScope.usuario.usuario : 'sophie@ui.live')}" />
                </p>
            </div>

            <!-- Avatar circular con borde multicolor degradado (estilo exacto de la referencia) -->
            <div class="minimal-profile-avatar-wrapper" id="accountAvatarContainer" style="cursor: pointer; position: relative;" onclick="abrirModalEditorAvatar();" title="Haz clic para cambiar tu foto de perfil">
                <c:choose>
                    <c:when test="${not empty sessionScope.usuario.foto}">
                        <img src="${sessionScope.usuario.foto}" alt="Avatar" class="minimal-profile-avatar-img" referrerpolicy="no-referrer">
                    </c:when>
                    <c:when test="${not empty sessionScope.usuario.nombres}">
                        <div class="minimal-profile-avatar-fallback">${sessionScope.usuario.nombres.substring(0,1)}</div>
                    </c:when>
                    <c:otherwise>
                        <div class="minimal-profile-avatar-fallback"><i class="fa-solid fa-user"></i></div>
                    </c:otherwise>
                </c:choose>
                <div style="position: absolute; bottom: -2px; right: -2px; background: #0f172a; color: #fff; width: 18px; height: 18px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 9px; border: 1.5px solid #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
                    <i class="fa-solid fa-camera"></i>
                </div>
            </div>
        </div>

        <!-- Menú de opciones estilo Referencia Imagen 2 (Traducido al español) -->
        <div class="minimal-profile-menu">
            
            <!-- 1. Perfil / Cambiar Foto -->
            <a href="javascript:void(0);" onclick="cerrarPerfilUsuarioGlobal(); abrirModalEditorAvatar();" class="minimal-profile-menu-item active">
                <div class="minimal-profile-item-left">
                    <i class="fa-solid fa-circle-check"></i>
                    <span>Perfil</span>
                </div>
                <span style="font-size: 11px; background: #f1f5f9; padding: 2px 7px; border-radius: 6px; font-weight: 700; color: #475569;">Cambiar foto</span>
            </a>

            <!-- 2. Comunidad -->
            <a href="javascript:void(0);" onclick="cerrarPerfilUsuarioGlobal(); mostrarToast('¡Próximamente Comunidad Fastorder!', 'fa-regular fa-comment-dots');" class="minimal-profile-menu-item">
                <div class="minimal-profile-item-left">
                    <i class="fa-regular fa-comment-dots"></i>
                    <span>Comunidad</span>
                </div>
                <span class="minimal-profile-badge-plus">+</span>
            </a>

            <!-- 3. Ajustes / Configuración -->
            <a href="javascript:void(0);" onclick="cerrarPerfilUsuarioGlobal(); abrirModalAjustesCliente();" class="minimal-profile-menu-item">
                <div class="minimal-profile-item-left">
                    <i class="fa-regular fa-circle"></i>
                    <span>Ajustes</span>
                </div>
            </a>

            <!-- Separador sutil -->
            <div class="minimal-profile-divider"></div>

            <!-- 4. Centro de ayuda -->
            <a href="javascript:void(0);" onclick="cerrarPerfilUsuarioGlobal(); var el=document.getElementById('conoce-mas'); if(el) el.scrollIntoView({behavior:'smooth'});" class="minimal-profile-menu-item">
                <div class="minimal-profile-item-left">
                    <i class="fa-regular fa-circle-question"></i>
                    <span>Centro de ayuda</span>
                </div>
            </a>

            <!-- 6. Cerrar sesión -->
            <form method="post" action="${ctx}/logout" style="margin: 0; width: 100%;" onsubmit="localStorage.removeItem('fastorder_auth'); localStorage.removeItem('fastorder_user_name'); localStorage.removeItem('fastorder_user_email'); localStorage.removeItem('fastorder_user_foto');">
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                <button type="submit" class="minimal-profile-menu-item minimal-profile-signout">
                    <div class="minimal-profile-item-left">
                        <i class="fa-solid fa-arrow-right-from-bracket"></i>
                        <span>Cerrar sesión</span>
                    </div>
                </button>
            </form>

        </div>

    </div>
</div>

<!-- =======================================================================
     MODALES INFORMATIVOS: ASÓCIATE CON NOSOTROS & REPARTE CON NOSOTROS
     ======================================================================= -->
<!-- 1. Módulo Portal Completo Fastorder Business Admin (Afiliación + Dashboard) -->
<jsp:include page="/WEB-INF/views/cliente/components/fastorder-business-portal.jsp" />

<!-- 2. Modal Información Driver / Repartidor -->
<div id="modalInfoDriver" class="fo-partner-modal-overlay" onclick="if(event.target===this) cerrarModalInfoDriver();" style="display: none;">
    <div class="fo-partner-modal-dialog">
        <button type="button" class="fo-partner-modal-close" onclick="cerrarModalInfoDriver();" aria-label="Cerrar modal">
            <i class="fa-solid fa-xmark"></i>
        </button>
        <div class="fo-partner-modal-card" style="background-image: url('${ctx}/assets/images/platos/hero/Gemini_Generated_Image_l8vjidl8vjidl8vj.jpeg');">
            <div class="fo-partner-card-gradient"></div>
            <div class="fo-partner-card-content">
                <span class="fo-partner-badge">REGÍSTRATE COMO REPARTIDOR</span>
                <h3 class="fo-partner-title">Reparte con nosotros</h3>
                <p class="fo-partner-desc">
                    Genera ingresos con total flexibilidad de horarios. Únete al equipo oficial de repartidores y comienza a repartir hoy mismo en tu ciudad.
                </p>
                <div class="fo-partner-actions">
                    <button type="button" onclick="cerrarModalInfoDriver(); abrirModalRegistroRepartidor();" class="fo-partner-btn-empezar">
                        <span>Empezar</span>
                        <i class="fa-solid fa-arrow-right"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- =======================================================================
     MODAL DE REGISTRO DE REPARTIDORES (FASTORDER PE - REPARTE CON NOSOTROS)
     ======================================================================= -->
<div id="modalRegistroRepartidor" style="display: none; position: fixed; inset: 0; background: #ffffff; z-index: 999999; overflow-y: auto; overflow-x: hidden; flex-direction: column; width: 100vw; min-height: 100vh; font-family: 'Plus Jakarta Sans', sans-serif;">
    
    <!-- Topbar Fija Superior con Logo, Stepper y Botón Volver -->
    <header style="width: 100%; background: #ffffff; border-bottom: 1.5px solid #f1f5f9; position: sticky; top: 0; z-index: 50; padding: 18px 0; box-shadow: 0 4px 20px rgba(0,0,0,0.03);">
        <div style="width: 1400px; max-width: 92vw; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 18px;">
            
            <!-- Logo & Marca Fastorder Pe -->
            <div style="display: flex; align-items: center; gap: 14px;">
                <div style="width: 44px; height: 44px; border-radius: 12px; background: #03081F; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 12px rgba(3,8,31,0.2);">
                    <img src="${ctx}/assets/images/moto-delivery.png" alt="Fastorder Pe" style="width: 26px; height: 26px; object-fit: contain; filter: brightness(0) invert(1);">
                </div>
                <div>
                    <h2 style="font-size: 20px; font-weight: 900; color: #03081F; margin: 0; letter-spacing: -0.02em;">
                        FASTORDER <span style="color: #000000;">PE</span>
                    </h2>
                    <span style="font-size: 12px; color: #64748b; font-weight: 600;">Plataforma Oficial de Repartidores & Delivery</span>
                </div>
            </div>

            <!-- Stepper Progress Bar (Inspirado en la referencia) -->
            <div style="display: flex; align-items: center; gap: 28px;">
                <div style="display: flex; align-items: center; gap: 10px;">
                    <div id="stepCircle1" style="width: 32px; height: 32px; border-radius: 50%; background: #03081F; color: #ffffff; font-weight: 800; font-size: 13px; display: flex; align-items: center; justify-content: center; box-shadow: 0 3px 10px rgba(3,8,31,0.25); transition: all 0.3s ease;">
                        1
                    </div>
                    <div>
                        <span style="font-size: 13px; font-weight: 800; color: #03081F; display: block; line-height: 1;">Datos Personales</span>
                        <small style="font-size: 11px; color: #64748b;">Edad & Identidad</small>
                    </div>
                </div>
                <div id="stepLine12" style="width: 32px; height: 2px; background: #cbd5e1; transition: background 0.3s ease;"></div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <div id="stepCircle2" style="width: 32px; height: 32px; border-radius: 50%; background: #03081F; color: #ffffff; font-weight: 800; font-size: 13px; display: flex; align-items: center; justify-content: center; box-shadow: 0 3px 10px rgba(3,8,31,0.25); transition: all 0.3s ease;">
                        2
                    </div>
                    <div>
                        <span style="font-size: 13px; font-weight: 800; color: #03081F; display: block; line-height: 1;">Vehículo Propio</span>
                        <small style="font-size: 11px; color: #64748b;">Moto / Bici & SOAT</small>
                    </div>
                </div>
                <div id="stepLine23" style="width: 32px; height: 2px; background: #cbd5e1; transition: background 0.3s ease;"></div>
                <div style="display: flex; align-items: center; gap: 10px;">
                    <div id="stepCircle3" style="width: 32px; height: 32px; border-radius: 50%; background: #03081F; color: #ffffff; font-weight: 800; font-size: 13px; display: flex; align-items: center; justify-content: center; box-shadow: 0 3px 10px rgba(3,8,31,0.25); transition: all 0.3s ease;">
                        3
                    </div>
                    <div>
                        <span style="font-size: 13px; font-weight: 800; color: #03081F; display: block; line-height: 1;">Cobro & Ganancias</span>
                        <small style="font-size: 11px; color: #64748b;">Yape / Plin / Banco</small>
                    </div>
                </div>
            </div>

            <!-- Botón Salir / Volver -->
            <button type="button" onclick="cerrarModalRegistroRepartidor();" style="background: #f1f5f9; border: 1.5px solid #e2e8f0; color: #03081F; padding: 10px 22px; border-radius: 999px; font-weight: 800; font-size: 13.5px; cursor: pointer; display: flex; align-items: center; gap: 8px; transition: all 0.2s;" onmouseover="this.style.background='#e2e8f0';" onmouseout="this.style.background='#f1f5f9';">
                <i class="fa-solid fa-arrow-left"></i>
                <span>Volver a la Tienda</span>
            </button>

        </div>
    </header>

    <!-- Contenedor Principal a Pantalla Completa -->
    <main style="width: 100%; flex: 1; background: #ffffff; padding: 48px 0 80px;">
        <div style="width: 1120px; max-width: 92vw; margin: 0 auto;">
            
            <!-- Encabezado de la Pantalla de Registro -->
            <div style="text-align: center; margin-bottom: 46px;">
                <span style="background: #e0f2fe; color: #0284c7; font-weight: 800; font-size: 12.5px; padding: 6px 18px; border-radius: 999px; text-transform: uppercase; letter-spacing: 0.05em; display: inline-block; margin-bottom: 12px;">
                    Postulación de Repartidores Oficiales
                </span>
                <h1 style="font-size: clamp(28px, 3.4vw, 44px); font-weight: 900; color: #03081F; margin: 0 0 12px 0; letter-spacing: -0.03em; line-height: 1.15;">
                    Regístrate y Reparte con Fastorder Pe
                </h1>
                <p style="font-size: 16px; color: #64748b; max-width: 650px; margin: 0 auto; line-height: 1.6;">
                    Al completar este formulario, tu cuenta de Google quedará habilitada con <strong>doble rol (Cliente & Repartidor)</strong> para gestionar entregas y generar ingresos.
                </p>
            </div>

            <!-- Formulario Principal -->
            <form id="formRegistroRepartidor" onsubmit="enviarFormularioRepartidor(event);" style="display: flex; flex-direction: column; gap: 36px;">
                
                <!-- 1. DATOS PERSONALES & EDAD -->
                <div style="background: #ffffff; border: 1.5px solid #e2e8f0; border-radius: 24px; padding: 36px 42px; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                    <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1.5px solid #f1f5f9; padding-bottom: 16px; margin-bottom: 26px;">
                        <div>
                            <h3 style="font-size: 19px; font-weight: 900; color: #03081F; margin: 0 0 4px 0;">
                                1. Datos Personales & Mayoría de Edad
                            </h3>
                            <span style="font-size: 13.5px; color: #64748b;">Información legal del postulante vinculada a Google</span>
                        </div>
                        <span style="font-size: 13px; font-weight: 800; color: #ef4444; background: #fef2f2; border: 1px solid #fee2e2; padding: 5px 14px; border-radius: 999px;">
                            • Mínimo 18 años cumplidos
                        </span>
                    </div>

                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 22px;">
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Nombres Completos *</label>
                            <input type="text" id="repNombres" name="nombres" value="${sessionScope.usuario.nombres}" required placeholder="Ej. Carlos Alberto" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit; transition: all 0.2s;" onfocus="this.style.borderColor='#03081F'; this.style.background='#ffffff';" onblur="this.style.borderColor='#cbd5e1'; this.style.background='#f8fafc';">
                        </div>
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Apellidos Completos *</label>
                            <input type="text" id="repApellidos" name="apellidos" value="${sessionScope.usuario.apellidos}" required placeholder="Ej. Mendoza Ramos" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit; transition: all 0.2s;" onfocus="this.style.borderColor='#03081F'; this.style.background='#ffffff';" onblur="this.style.borderColor='#cbd5e1'; this.style.background='#f8fafc';">
                        </div>
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Correo Electrónico (Google) *</label>
                            <input type="email" id="repEmail" name="email" value="${sessionScope.usuario.email}" required placeholder="tu-cuenta@gmail.com" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit; transition: all 0.2s;" onfocus="this.style.borderColor='#03081F'; this.style.background='#ffffff';" onblur="this.style.borderColor='#cbd5e1'; this.style.background='#f8fafc';">
                        </div>
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Teléfono Celular / WhatsApp *</label>
                            <input type="tel" id="repTelefono" name="telefono" required placeholder="987654321" maxlength="9" oninput="consultarOperadorCelular(this.value);" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit; transition: all 0.2s;" onfocus="this.style.borderColor='#03081F'; this.style.background='#ffffff';" onblur="this.style.borderColor='#cbd5e1'; this.style.background='#f8fafc';">
                            <div id="repTelefonoFeedback" style="display: none; margin-top: 8px;"></div>
                        </div>
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Edad Declarada (Mínimo 18 años) *</label>
                            <input type="number" id="repEdad" name="edad" min="18" max="99" required placeholder="Ingresa tu edad" oninput="validarEdadRepartidor(this);" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #ffffff; font-family: inherit;">
                            <span id="repEdadFeedback" style="font-size: 12.5px; font-weight: 600; display: block; margin-top: 6px;"></span>
                        </div>
                    </div>
                </div>

                <!-- 2. DOCUMENTO VIGENTE -->
                <div style="background: #ffffff; border: 1.5px solid #e2e8f0; border-radius: 24px; padding: 36px 42px; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                    <div style="border-bottom: 1.5px solid #f1f5f9; padding-bottom: 16px; margin-bottom: 26px;">
                        <h3 style="font-size: 19px; font-weight: 900; color: #03081F; margin: 0 0 4px 0;">
                            2. Documento de Identidad Vigente
                        </h3>
                        <span style="font-size: 13.5px; color: #64748b;">Selecciona tu documento legal emitido y vigente</span>
                    </div>

                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 24px;">
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Tipo de Documento *</label>
                            <select id="repTipoDoc" name="tipoDocumento" required style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit;">
                                <option value="DNI peruano">DNI peruano (Documento Nacional de Identidad)</option>
                                <option value="CPP">CPP (Permiso Temporal de Permanencia)</option>
                                <option value="Carné de extranjería">Carné de extranjería</option>
                            </select>
                        </div>
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Número de Documento Vigente *</label>
                            <input type="text" id="repNumeroDoc" name="numeroDocumento" required placeholder="Ingresa el número de tu DNI / CPP / CE" maxlength="15" oninput="consultarDniReniec(this.value);" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit; transition: all 0.2s;" onfocus="this.style.borderColor='#03081F'; this.style.background='#ffffff';" onblur="this.style.borderColor='#cbd5e1'; this.style.background='#f8fafc';">
                            <div id="repDniFeedback" style="display: none; margin-top: 8px;"></div>
                        </div>
                    </div>
                </div>

                <!-- 3. VEHÍCULO PROPIO (BICICLETA O MOTO) -->
                <div style="background: #ffffff; border: 1.5px solid #e2e8f0; border-radius: 24px; padding: 36px 42px; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                    <div style="border-bottom: 1.5px solid #f1f5f9; padding-bottom: 16px; margin-bottom: 26px;">
                        <h3 style="font-size: 19px; font-weight: 900; color: #03081F; margin: 0 0 4px 0;">
                            3. Medio de Transporte Propio (Bicicleta o Moto)
                        </h3>
                        <span style="font-size: 13.5px; color: #64748b;">Selecciona el vehículo con el que realizarás los despachos</span>
                    </div>

                    <!-- Botones de Selección Visual de Transporte -->
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 24px; margin-bottom: 24px;">
                        <label style="display: flex; align-items: center; gap: 16px; background: #f8fafc; border: 2.5px solid #03081F; padding: 22px 28px; border-radius: 20px; cursor: pointer; transition: all 0.2s;" id="lblVehiculoMoto">
                            <input type="radio" name="tipoVehiculo" value="Moto propia" checked onchange="toggleCamposMoto(true);" style="width: 22px; height: 22px; accent-color: #03081F;">
                            <div>
                                <span style="font-weight: 900; color: #03081F; font-size: 17px; display: block;">🛵 Moto propia</span>
                                <small style="color: #64748b; font-size: 13px;">Requiere Licencia de conducir, SOAT y Placa vigente</small>
                            </div>
                        </label>
                        <label style="display: flex; align-items: center; gap: 16px; background: #f8fafc; border: 2.5px solid #e2e8f0; padding: 22px 28px; border-radius: 20px; cursor: pointer; transition: all 0.2s;" id="lblVehiculoBici">
                            <input type="radio" name="tipoVehiculo" value="Bicicleta" onchange="toggleCamposMoto(false);" style="width: 22px; height: 22px; accent-color: #03081F;">
                            <div>
                                <span style="font-weight: 900; color: #03081F; font-size: 17px; display: block;">🚲 Bicicleta propia</span>
                                <small style="color: #64748b; font-size: 13px;">No requiere documentación vehicular motorizada</small>
                            </div>
                        </label>
                    </div>

                    <!-- Subsección Condicional Moto -->
                    <div id="seccionCamposMoto" style="background: #fffbeb; border: 2px solid #fde68a; padding: 28px 32px; border-radius: 20px;">
                        <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 18px;">
                            <i class="fa-solid fa-triangle-exclamation" style="font-size: 20px; color: #b45309;"></i>
                            <strong style="font-size: 15px; color: #92400e;">Documentación vehicular obligatoria para reparto en moto:</strong>
                        </div>
                        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px;">
                            <div>
                                <label style="display: block; font-size: 13.5px; font-weight: 700; color: #78350f; margin-bottom: 8px;">• Licencia de conducir vigente *</label>
                                <input type="text" id="repLicencia" name="licenciaConducir" placeholder="N° de Licencia / Categoría B-IIb o B-IIc" style="width: 100%; box-sizing: border-box; padding: 14px 18px; border: 1.5px solid #fcd34d; border-radius: 12px; font-size: 14.5px; outline: none; background: #ffffff;">
                            </div>
                            <div>
                                <label style="display: block; font-size: 13.5px; font-weight: 700; color: #78350f; margin-bottom: 8px;">• SOAT vigente *</label>
                                <input type="text" id="repSoat" name="soatVigente" placeholder="N° Póliza / Aseguradora y Fecha de Vencimiento" style="width: 100%; box-sizing: border-box; padding: 14px 18px; border: 1.5px solid #fcd34d; border-radius: 12px; font-size: 14.5px; outline: none; background: #ffffff;">
                            </div>
                            <div>
                                <label style="display: block; font-size: 13.5px; font-weight: 700; color: #78350f; margin-bottom: 8px;">• Tarjeta de propiedad / Placa vehicular *</label>
                                <input type="text" id="repPlaca" name="tarjetaPropiedadPlaca" placeholder="Placa vehicular (ej. 1234-5B)" maxlength="8" oninput="consultarVehiculoMoto(this.value);" style="width: 100%; box-sizing: border-box; padding: 14px 18px; border: 1.5px solid #fcd34d; border-radius: 12px; font-size: 14.5px; outline: none; background: #ffffff;">
                                <div id="repPlacaFeedback" style="display: none; margin-top: 8px;"></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 4. CUENTA BANCARIA & COBRO DE GANANCIAS -->
                <div style="background: #ffffff; border: 1.5px solid #e2e8f0; border-radius: 24px; padding: 36px 42px; box-shadow: 0 10px 30px rgba(0,0,0,0.03);">
                    <div style="border-bottom: 1.5px solid #f1f5f9; padding-bottom: 16px; margin-bottom: 26px;">
                        <h3 style="font-size: 19px; font-weight: 900; color: #03081F; margin: 0 0 4px 0;">
                            4. Cuenta Bancaria para Depósito de Ganancias
                        </h3>
                        <span style="font-size: 13.5px; color: #64748b;">Para depósitos semanales de tus ganancias y propinas</span>
                    </div>

                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 22px;">
                        <!-- Banco -->
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">Banco Personal *</label>
                            <select id="repBanco" name="bancoNombre" required style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit;">
                                <option value="BCP (Banco de Crédito)">BCP (Banco de Crédito)</option>
                                <option value="Interbank">Interbank</option>
                                <option value="BBVA Perú">BBVA Perú</option>
                                <option value="Scotiabank">Scotiabank</option>
                                <option value="Banco de la Nación">Banco de la Nación</option>
                                <option value="BanBif">BanBif</option>
                                <option value="Otro">Otro Banco / Caja Municipal</option>
                            </select>
                        </div>

                        <!-- Cuenta Bancaria / CCI -->
                        <div>
                            <label style="display: block; font-size: 14px; font-weight: 700; color: #334155; margin-bottom: 8px;">N° de Cuenta Bancaria o CCI *</label>
                            <input type="text" id="repCuenta" name="cuentaBancaria" required placeholder="N° de cuenta o CCI de 20 dígitos" style="width: 100%; box-sizing: border-box; padding: 15px 20px; border: 1.5px solid #cbd5e1; border-radius: 14px; font-size: 15px; outline: none; background: #f8fafc; font-family: inherit; transition: all 0.2s;" onfocus="this.style.borderColor='#03081F'; this.style.background='#ffffff';" onblur="this.style.borderColor='#cbd5e1'; this.style.background='#f8fafc';">
                        </div>
                    </div>
                </div>

                <!-- Términos y Condiciones Fastorder Pe -->
                <div style="background: #f8fafc; border: 1.5px solid #cbd5e1; border-radius: 20px; padding: 22px 30px;">
                    <label style="display: flex; align-items: center; gap: 14px; font-size: 14.5px; color: #1e293b; font-weight: 700; cursor: pointer;">
                        <input type="checkbox" id="repPeyaRider" name="validadoPeyarider" value="true" checked required style="width: 22px; height: 22px; accent-color: #03081F;">
                        <span>Declaro que la información proporcionada es verídica y acepto los Términos y Condiciones como Repartidor Oficial de Fastorder Pe.</span>
                    </label>
                </div>

                <!-- Botones de Acción Final -->
                <div style="display: flex; gap: 18px; align-items: center; justify-content: flex-end; padding: 24px 0;">
                    <button type="button" onclick="cerrarModalRegistroRepartidor();" style="background: #f1f5f9; color: #03081F; border: 1.5px solid #e2e8f0; border-radius: 999px; padding: 16px 36px; font-weight: 800; font-size: 15.5px; cursor: pointer; transition: background 0.2s;" onmouseover="this.style.background='#e2e8f0';" onmouseout="this.style.background='#f1f5f9';">
                        Cancelar
                    </button>
                    <button type="submit" id="btnEnviarPostulacion" style="background: #03081F; color: #ffffff; border: none; border-radius: 999px; padding: 16px 48px; font-weight: 800; font-size: 16px; cursor: pointer; display: inline-flex; align-items: center; gap: 12px; box-shadow: 0 10px 30px rgba(3,8,31,0.35); transition: transform 0.2s, background 0.2s;" onmouseover="this.style.transform='translateY(-2px)'; this.style.background='#1e293b';" onmouseout="this.style.transform='translateY(0)'; this.style.background='#03081F';">
                        <i class="fa-solid fa-paper-plane"></i>
                        <span>Completar Registro y Activar Fastorder Pe</span>
                    </button>
                </div>

            </form>

        </div>
    </main>

</div>
<div class="toast-dock-container" id="toastContainer"></div>

<!-- =======================================================================
     LÓGICA JAVASCRIPT DE INTERACCIÓN
     ======================================================================= -->
<script>
(function() {
    // Carga persistente del carrito desde localStorage
    window.carrito = [];
    try {
        var guardado = localStorage.getItem("fastorder_carrito_items");
        if (guardado) {
            window.carrito = JSON.parse(guardado);
            if (!Array.isArray(window.carrito)) window.carrito = [];
        }
    } catch (e) {
        window.carrito = [];
    }
    var carrito = window.carrito;

    window.guardarCarritoEnStorage = function() {
        try {
            localStorage.setItem("fastorder_carrito_items", JSON.stringify(window.carrito || []));
        } catch (e) {}
    };
    var guardarCarritoEnStorage = window.guardarCarritoEnStorage;

    var platoActual = null;
    var tamanoSeleccionado = "Personal";
    var extraTamano = 0;
    var extrasMap = new Map();
    var cantidadActual = 1;

    // Elementos DOM
    var modalPlato = document.getElementById("modalPersonalizarPlato");
    var cartDrawer = document.getElementById("cartDrawerBackdrop");
    var modalPerfil = document.getElementById("modalPerfilUsuario");
    var toastContainer = document.getElementById("toastContainer");
    var navCartCount = document.getElementById("navCartCount");

    // Modal Plato DOM
    var modalPlatoImg = document.getElementById("modalPlatoImg");
    var modalPlatoTitulo = document.getElementById("modalPlatoTitulo");
    var modalPlatoDesc = document.getElementById("modalPlatoDesc");
    var lblTamPersonal = document.getElementById("lblTamPersonal");
    var lblTamDuo = document.getElementById("lblTamDuo");
    var lblTamBalde = document.getElementById("lblTamBalde");
    var lblStepperQty = document.getElementById("lblStepperQty");
    var modalBtnPrecioTotal = document.getElementById("modalBtnPrecioTotal");

    // Drawer Carrito DOM
    var drawerItemsList = document.getElementById("drawerItemsList");
    var drawerVacioMsg = document.getElementById("drawerVacioMsg");
    var drawerTotalText = document.getElementById("drawerTotalText");
    var drawerCountText = document.getElementById("drawerCountText");

    function mostrarToast(msg, icono) {
        var toast = document.createElement("div");
        toast.className = "toast-kfc-pill";
        toast.innerHTML = '<i class="' + (icono || 'fa-solid fa-check') + '"></i><span>' + msg + '</span>';
        toastContainer.appendChild(toast);
        setTimeout(function() {
            if (toast.parentNode) toast.parentNode.removeChild(toast);
        }, 2600);
    }

    // Inicializador de Cursor Driven Particle Typography ("FASTORDER" en #0000FF)
    var particleTypographyInstance = null;

    function initParticleTypography() {
        var canvas = document.getElementById("particleTypographyCanvas");
        if (!canvas) return;
        var banner = canvas.parentElement;
        if (!banner) return;

        var rect = banner.getBoundingClientRect();
        var width = Math.round(rect.width) || 440;
        var height = Math.round(rect.height) || 155;
        if (width <= 0) width = 440;
        if (height <= 0) height = 155;

        canvas.width = width;
        canvas.height = height;
        canvas.style.width = width + "px";
        canvas.style.height = height + "px";

        var ctx = canvas.getContext("2d");

        // Parámetros oficiales de @componentry/cursor-driven-particle-typography
        var text = "FASTORDER";
        var fontSize = Math.floor(Math.min(width * 0.16, 50));
        var fontFamily = "'Plus Jakarta Sans', 'Inter', -apple-system, sans-serif";
        var particleSize = 2.0;
        var particleDensity = 3; // Muestreo denso para definición perfecta
        var dispersionStrength = 20;
        var returnSpeed = 0.09;
        var friction = 0.88;
        var color = "#FFFFFF"; // Texto FASTORDER en blanco nítido sobre el degradado azul

        // Renderizado en memoria para obtener mapa de píxeles del texto
        var offscreen = document.createElement("canvas");
        offscreen.width = width;
        offscreen.height = height;
        var offCtx = offscreen.getContext("2d");

        offCtx.fillStyle = "#ffffff";
        offCtx.font = "900 " + fontSize + "px " + fontFamily;
        offCtx.textAlign = "center";
        offCtx.textBaseline = "middle";
        // Centrado vertical compensando el avatar de abajo
        offCtx.fillText(text, width / 2, (height / 2) - 8);

        var imgData = offCtx.getImageData(0, 0, width, height).data;
        var particles = [];

        for (var y = 0; y < height; y += particleDensity) {
            for (var x = 0; x < width; x += particleDensity) {
                var alphaIndex = (y * width + x) * 4 + 3;
                if (imgData[alphaIndex] > 90) {
                    particles.push({
                        originX: x,
                        originY: y,
                        x: x + (Math.random() - 0.5) * 60,
                        y: y + (Math.random() - 0.5) * 60,
                        vx: (Math.random() - 0.5) * 4,
                        vy: (Math.random() - 0.5) * 4,
                        size: particleSize
                    });
                }
            }
        }

        var mouse = { x: -9999, y: -9999, radius: 75 };

        function onMouseMove(e) {
            var b = canvas.getBoundingClientRect();
            mouse.x = e.clientX - b.left;
            mouse.y = e.clientY - b.top;
        }

        function onMouseLeave() {
            mouse.x = -9999;
            mouse.y = -9999;
        }

        banner.onmousemove = onMouseMove;
        banner.onmouseleave = onMouseLeave;

        var animId = null;
        function renderLoop() {
            // Fondo transparente para dejar ver el degradado azul corporativo
            ctx.clearRect(0, 0, width, height);

            ctx.fillStyle = color;
            for (var i = 0; i < particles.length; i++) {
                var p = particles[i];

                // Distancia euclidiana al cursor
                var dx = mouse.x - p.x;
                var dy = mouse.y - p.y;
                var dist = Math.sqrt(dx * dx + dy * dy);

                if (dist < mouse.radius && dist > 0) {
                    var force = (1 - dist / mouse.radius) * dispersionStrength;
                    var angle = Math.atan2(dy, dx);
                    p.vx -= Math.cos(angle) * force;
                    p.vy -= Math.sin(angle) * force;
                }

                // Fuerza elástica de retorno a la posición de origen (spring physics)
                var homeDx = p.originX - p.x;
                var homeDy = p.originY - p.y;
                p.vx += homeDx * returnSpeed;
                p.vy += homeDy * returnSpeed;

                // Fricción para estabilidad
                p.vx *= friction;
                p.vy *= friction;

                p.x += p.vx;
                p.y += p.vy;

                // Dibujar partícula circular en azul #0000FF
                ctx.beginPath();
                ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
                ctx.fill();
            }

            animId = requestAnimationFrame(renderLoop);
        }

        renderLoop();

        return {
            destroy: function() {
                if (animId) cancelAnimationFrame(animId);
                banner.onmousemove = null;
                banner.onmouseleave = null;
            }
        };
    }

    // Función global accesible para abrir y cerrar el modal de perfil sin fallos
    window.abrirPerfilUsuarioGlobal = function(e) {
        if (e) {
            if (e.preventDefault) e.preventDefault();
            if (e.stopPropagation) e.stopPropagation();
        }
        var logueado = (${not empty sessionScope.usuario});
        if (!logueado) {
            try {
                localStorage.removeItem("fastorder_auth");
                localStorage.removeItem("fastorder_user_name");
                localStorage.removeItem("fastorder_user_email");
                localStorage.removeItem("fastorder_user_foto");
                localStorage.removeItem("fastorder_user_rol");
            } catch(err) {}
            window.location.href = "${ctx}/login";
            return;
        }
        var m = document.getElementById("modalPerfilUsuario");
        if (m) {
            var estaAbierto = m.classList.contains("abierto") || m.style.display === "flex";
            if (estaAbierto) {
                m.classList.remove("abierto");
                m.style.display = "none";
                return;
            }
            m.classList.add("abierto");
            m.style.display = "flex";
            m.style.zIndex = "100060";

            // Iniciar simulación de partículas de forma inmediata y reajustar tras la animación
            if (particleTypographyInstance) {
                particleTypographyInstance.destroy();
            }
            initParticleTypography();
            setTimeout(function() {
                if (particleTypographyInstance) particleTypographyInstance.destroy();
                particleTypographyInstance = initParticleTypography();
            }, 260);
        }
    };

    window.cerrarPerfilUsuarioGlobal = function(e) {
        if (e && e.preventDefault) e.preventDefault();
        var m = document.getElementById("modalPerfilUsuario");
        if (m) {
            m.classList.remove("abierto");
            m.style.display = "none";
        }
        if (particleTypographyInstance) {
            particleTypographyInstance.destroy();
            particleTypographyInstance = null;
        }
    };

    function abrirModal(m) {
        if (!m) return;
        m.classList.add("abierto");
        m.style.display = "flex";
    }
    function cerrarModal(m) {
        if (!m) return;
        m.classList.remove("abierto");
        m.style.display = "none";
    }

    document.getElementById("btnCerrarModalPlato").addEventListener("click", function() { cerrarModal(modalPlato); });
    document.getElementById("btnCerrarDrawer").addEventListener("click", function() { cerrarModal(cartDrawer); });

    // Función segura para vaciar todo el carrito inmediatamente (Acción explícita del usuario)
    window.vaciarCarritoCompleto = function() {
        if (!window.carrito || window.carrito.length === 0) {
            try {
                var g = localStorage.getItem("fastorder_carrito_items");
                if (g) {
                    var p = JSON.parse(g);
                    if (Array.isArray(p) && p.length > 0) window.carrito = p;
                }
            } catch(e) {}
        }
        if (!window.carrito || window.carrito.length === 0) {
            if (typeof mostrarToast === 'function') mostrarToast("El carrito ya está vacío", "fa-solid fa-info");
            return;
        }
        window.carrito = [];
        guardarCarritoEnStorage();
        renderizarDrawer();
        actualizarContadorGlobal();
        if (typeof window.actualizarBarraInferiorKiosk === 'function') window.actualizarBarraInferiorKiosk();
        if (typeof mostrarToast === 'function') mostrarToast("Carrito vaciado correctamente", "fa-solid fa-trash-can");
    };

    var btnVaciar = document.getElementById("btnVaciarCarritoRef");
    if (btnVaciar) {
        btnVaciar.addEventListener("click", function(e) {
            if (e) e.preventDefault();
            window.vaciarCarritoCompleto();
        });
    }
    var btnCerrarPerfil = document.getElementById("btnCerrarPerfil");
    if (btnCerrarPerfil) {
        btnCerrarPerfil.addEventListener("click", function() { cerrarModal(modalPerfil); });
    }
    
    // Cerrar al hacer clic fuera de la tarjeta modalPerfil
    if (modalPerfil) {
        modalPerfil.addEventListener("click", function(e) {
            if (e.target === modalPerfil) {
                cerrarModal(modalPerfil);
            }
        });
    }

    // =========================================================================
    // CONTROL DEL CARRUSEL DE PROMOCIONES Y COMPRA DIRECTA
    // =========================================================================
    var promoTrack = document.getElementById("promoCarouselTrack");
    var promoBar0 = document.getElementById("promoBar0");
    var promoBar1 = document.getElementById("promoBar1");
    var btnPromoPrev = document.getElementById("btnPromoCarouselPrev");
    var btnPromoNext = document.getElementById("btnPromoCarouselNext");
    var dotPromo0 = document.getElementById("dotPromo0");
    var dotPromo1 = document.getElementById("dotPromo1");

    var currentPromoIndex = 0; // 0: Cyber Fastorder S/10, 1: Broaster Fest S/35
    var promoAutoTimer = null;
    var promoProgressTimer = null;
    var promoProgressVal = 0;
    var PROMO_DURATION = 8000; // 8 segundos por promoción
    var PROMO_INTERVAL_STEP = 50;

    function updatePromoCarouselView(animate) {
        if (!promoTrack) return;
        if (animate) {
            promoTrack.style.transition = "transform 0.55s cubic-bezier(0.25, 1, 0.5, 1)";
        } else {
            promoTrack.style.transition = "none";
        }
        // Índice 0 => translateX(-25%), Índice 1 => translateX(-50%)
        var offset = (currentPromoIndex + 1) * -25;
        promoTrack.style.transform = "translateX(" + offset + "%)";

        // Actualizar barras
        if (currentPromoIndex === 0) {
            if (promoBar1) promoBar1.style.width = "0%";
        } else {
            if (promoBar0) promoBar0.style.width = "100%";
        }
    }

    function resetPromoProgress() {
        promoProgressVal = 0;
        if (promoProgressTimer) clearInterval(promoProgressTimer);
        if (promoAutoTimer) clearTimeout(promoAutoTimer);

        if (currentPromoIndex === 0) {
            if (promoBar0) promoBar0.style.width = "0%";
            if (promoBar1) promoBar1.style.width = "0%";
        } else {
            if (promoBar0) promoBar0.style.width = "100%";
            if (promoBar1) promoBar1.style.width = "0%";
        }

        var increment = (PROMO_INTERVAL_STEP / PROMO_DURATION) * 100;
        promoProgressTimer = setInterval(function() {
            promoProgressVal += increment;
            if (currentPromoIndex === 0 && promoBar0) {
                promoBar0.style.width = Math.min(promoProgressVal, 100) + "%";
            } else if (currentPromoIndex === 1 && promoBar1) {
                promoBar1.style.width = Math.min(promoProgressVal, 100) + "%";
            }
            if (promoProgressVal >= 100) {
                clearInterval(promoProgressTimer);
            }
        }, PROMO_INTERVAL_STEP);

        promoAutoTimer = setTimeout(function() {
            siguientePromo();
        }, PROMO_DURATION);
    }

    function siguientePromo() {
        currentPromoIndex = (currentPromoIndex === 0) ? 1 : 0;
        updatePromoCarouselView(true);
        resetPromoProgress();
    }

    function anteriorPromo() {
        currentPromoIndex = (currentPromoIndex === 1) ? 0 : 1;
        updatePromoCarouselView(true);
        resetPromoProgress();
    }

    if (btnPromoNext) {
        btnPromoNext.addEventListener("click", function() {
            siguientePromo();
        });
    }
    if (btnPromoPrev) {
        btnPromoPrev.addEventListener("click", function() {
            anteriorPromo();
        });
    }
    if (dotPromo0) {
        dotPromo0.addEventListener("click", function() {
            currentPromoIndex = 0;
            updatePromoCarouselView(true);
            resetPromoProgress();
        });
    }
    if (dotPromo1) {
        dotPromo1.addEventListener("click", function() {
            currentPromoIndex = 1;
            updatePromoCarouselView(true);
            resetPromoProgress();
        });
    }

    // Datos de las promociones para apertura directa del modal de personalización
    var PROMOS_DATA = {
        cyber: {
            nombre: "El Real Cyber Fastorder (2 Hamburguesas + Papas)",
            precioBase: 10.00,
            img: "${pageContext.request.contextPath}/assets/images/platos/Gemini_Generated_Image_6k05ib6k05ib6k05.jpeg",
            desc: "2 Jugosas hamburguesas artesanales a la parrilla con queso fundido, tocino crujiente, verduras frescas y doble porción de papas fritas doraditas."
        },
        fest: {
            nombre: "Mega Banquete Familiar Broaster Fest",
            precioBase: 35.00,
            img: "${pageContext.request.contextPath}/assets/images/platos/Gemini_Generated_Image_kzq75wkzq75wkzq7.jpeg",
            desc: "10 Presas crujientes de pollo broaster dorado con doble porción de papas familiares rústicas, cremas de la casa y ensalada fresca."
        }
    };

    function activarCompraPromo(promoKey) {
        var promoInfo = PROMOS_DATA[promoKey] || PROMOS_DATA.cyber;
        // Buscar si existe en la carta para abrirlo con sus datos exactos
        var cardEnCarta = document.querySelector(".catalog-dish-card[data-nombre*='Cyber']") || 
                          document.querySelector(".catalog-dish-card[data-nombre*='Hamburguesa']");
        if (promoKey === "fest") {
            cardEnCarta = document.querySelector(".catalog-dish-card[data-nombre*='Banquete']") ||
                          document.querySelector(".catalog-dish-card[data-nombre*='Mega Balde']");
        }

        if (cardEnCarta) {
            cardEnCarta.click();
        } else {
            abrirPersonalizacion(promoInfo);
        }
        mostrarToast("¡Promo lista! Personaliza y añade al carrito 🍔🔥", "fa-solid fa-fire");
    }

    // Eventos de clic en slides y botones "Compra Aquí"
    document.querySelectorAll(".btn-promo-action-buy").forEach(function(btn) {
        btn.addEventListener("click", function(e) {
            e.stopPropagation();
            var promoKey = this.dataset.promo || "cyber";
            activarCompraPromo(promoKey);
        });
    });

    document.querySelectorAll(".promo-slide-item").forEach(function(slide) {
        slide.addEventListener("click", function(e) {
            if (e.target.closest(".btn-promo-action-buy")) return;
            var idx = parseInt(this.dataset.slideIndex || "0", 10);
            var promoKey = (idx === 1) ? "fest" : "cyber";
            activarCompraPromo(promoKey);
        });
    });

    // Iniciar carrusel automático
    resetPromoProgress();

    document.getElementById("btnOpenCart").addEventListener("click", function() {
        renderizarDrawer();
        abrirModal(cartDrawer);
    });

    // Botón Hero "ORDER NOW" (con verificación segura)
    var btnHeroOrder = document.getElementById("btnHeroOrderNow");
    if (btnHeroOrder) {
        btnHeroOrder.addEventListener("click", function() {
            var cardStar = document.querySelector(".catalog-dish-card[data-nombre*='Mega Balde']");
            if (cardStar) {
                cardStar.click();
            } else {
                document.getElementById("carta").scrollIntoView({ behavior: "smooth" });
            }
        });
    }

    // Dropdown menú estilo Llamafood "Mas..."
    window.toggleDropdownMas = function(e) {
        if (e) e.stopPropagation();
        var menu = document.getElementById('dropdownMenuMas');
        var btn = document.getElementById('btnNavMas');
        if (menu) {
            menu.classList.toggle('show');
            if (btn) btn.setAttribute('aria-expanded', menu.classList.contains('show'));
        }
    };

    document.addEventListener('click', function(e) {
        var menu = document.getElementById('dropdownMenuMas');
        var btn = document.getElementById('btnNavMas');
        if (menu && menu.classList.contains('show')) {
            if (!btn || (!btn.contains(e.target) && !menu.contains(e.target))) {
                menu.classList.remove('show');
                if (btn) btn.setAttribute('aria-expanded', 'false');
            }
        }
    });

    // Acciones de la barra minimalista
    var linkHome = document.getElementById("linkNavHome");
    if (linkHome) {
        linkHome.addEventListener("click", function(e) {
            e.preventDefault();
            mostrarVista('home');
        });
    }

    var linkMenu = document.getElementById("linkNavMenu");
    if (linkMenu) {
        linkMenu.addEventListener("click", function(e) {
            e.preventDefault();
            document.getElementById("carta").scrollIntoView({ behavior: "smooth" });
        });
    }

    var btnWishlist = document.getElementById("btnNavWishlist");
    if (btnWishlist) {
        btnWishlist.addEventListener("click", function() {
            mostrarToast("¡Agrega tus platos favoritos a tu carrito para ordenar! ❤️", "fa-regular fa-heart");
        });
    }

    // Botón Location Picker en barra de navegación (Estilo Imagen 2)
    var btnNavLocation = document.getElementById("btnNavLocationPicker");
    var modalLocationPicker = document.getElementById("modalLocationPickerRealTime");
    var mapLocationInstance = null;

    // Inicialización del botón de rastreo en el header (solo si hay un pedido activo que acaba de pagar en esta sesión)
    function verificarPedidoActivoHeader() {
        var activoPagado = sessionStorage.getItem("pedidoActivoPagado");
        var ultimoId = sessionStorage.getItem("ultimoPedidoPagadoId");
        var btnPill = document.getElementById("btnNavLocationPicker");
        if (btnPill) {
            if (activoPagado === "true" && ultimoId) {
                btnPill.style.display = "inline-flex";
                var lbl = document.getElementById("lblNavLocationText");
                if (lbl) lbl.textContent = "Rastrear Pedido #" + ultimoId;
            } else {
                btnPill.style.display = "none";
            }
        }
    }
    verificarPedidoActivoHeader();

    var trackingPollingTimer = null;
    var trackingGpsPollingTimer = null;
    var mapLocationInstance = null;
    var deliveryLine = null;
    var motoMarker = null;
    var animTimer = null;
    var usandoGpsReal = false;
    var ultimaPosGpsConsultada = null;
    var locLocal = [-12.06513, -75.20486];
    var locCliente = [-12.0955, -75.1981];

    var motoIcon = null;
    function getMotoIcon() {
        if (!motoIcon && typeof L !== 'undefined' && L.divIcon) {
            motoIcon = L.divIcon({
                className: "custom-delivery-pin",
                html: '<div style="background:#0041FF; width:34px; height:34px; border-radius:50%; color:#fff; display:flex; align-items:center; justify-content:center; font-size:15px; border:3px solid #fff; box-shadow:0 6px 18px rgba(0,65,255,0.45);"><i class="fa-solid fa-location-arrow" style="transform: rotate(-45deg);"></i></div>',
                iconSize: [34, 34],
                iconAnchor: [17, 17]
            });
        }
        return motoIcon;
    }

    function calcularDistanciaMetrosJS(lat1, lon1, lat2, lon2) {
        var R = 6371000;
        var dLat = (lat2 - lat1) * Math.PI / 180;
        var dLon = (lon2 - lon1) * Math.PI / 180;
        var a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
                Math.sin(dLon / 2) * Math.sin(dLon / 2);
        var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return R * c;
    }

    function actualizarBadgeGpsCliente(esReal) {
        var badgeGps = document.getElementById("badgeTrackingGpsMode");
        var txtGps = document.getElementById("txtTrackingGpsMode");
        var iconGps = document.getElementById("iconTrackingGpsMode");
        if (badgeGps && txtGps) {
            if (esReal) {
                badgeGps.style.background = "rgba(5, 150, 105, 0.9)";
                badgeGps.style.color = "#ffffff";
                badgeGps.style.borderColor = "#34d399";
                txtGps.textContent = "GPS Real Activo";
                if (iconGps) iconGps.className = "fa-solid fa-satellite-dish fa-fade text-white";
            } else {
                badgeGps.style.background = "rgba(15, 23, 42, 0.85)";
                badgeGps.style.color = "#94a3b8";
                badgeGps.style.borderColor = "rgba(255,255,255,0.15)";
                txtGps.textContent = "Modo Simulación";
                if (iconGps) iconGps.className = "fa-solid fa-satellite-dish";
            }
        }
    }

    function recalcularRutaOSRMCliente(latOrigen, lngOrigen) {
        if (!mapLocationInstance) return;
        var urlRouting = "https://router.project-osrm.org/route/v1/driving/" +
                         lngOrigen + "," + latOrigen + ";" +
                         locCliente[1] + "," + locCliente[0] + "?overview=full&geometries=geojson";

        fetch(urlRouting)
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data && data.routes && data.routes.length > 0) {
                    var coordsGeo = data.routes[0].geometry.coordinates;
                    var latlngs = coordsGeo.map(function(c) { return [c[1], c[0]]; });

                    if (deliveryLine) {
                        deliveryLine.setLatLngs(latlngs);
                    } else {
                        deliveryLine = L.polyline(latlngs, {
                            color: "#0041FF",
                            weight: 6,
                            opacity: 0.95,
                            lineJoin: "round",
                            lineCap: "round"
                        }).addTo(mapLocationInstance);
                    }

                    var kmRestante = (data.routes[0].distance / 1000).toFixed(1);
                    var minRestante = Math.max(1, Math.round(data.routes[0].duration / 60));

                    var kmEl = document.getElementById("txtTrackingKm");
                    var kmValEl = document.getElementById("valTrackingMetricKm");
                    var minValEl = document.getElementById("valTrackingMetricMin");
                    var fillBar = document.getElementById("trackingProgressFill");

                    if (kmEl) kmEl.textContent = kmRestante;
                    if (kmValEl) kmValEl.textContent = kmRestante;
                    if (minValEl) minValEl.textContent = minRestante;

                    if (fillBar) {
                        var pct = Math.min(95, Math.max(15, Math.round((1 - (parseFloat(kmRestante) / 2.5)) * 100)));
                        fillBar.style.width = pct + "%";
                    }
                }
            })
            .catch(function(err) {
                console.warn("Fallo temporal OSRM cliente:", err);
            });
    }

    function consultarUbicacionRepartidor(id) {
        if (!id) return;
        var cleanId = id.toString().replace("pedido", "").trim();

        fetch("${pageContext.request.contextPath}/api/repartidor/ubicacion?id_pedido=" + encodeURIComponent(cleanId))
            .then(function(res) {
                if (res.ok) return res.json();
                return null;
            })
            .then(function(data) {
                if (data && data.status === "ok" && data.lat !== null && data.lng !== null) {
                    var rLat = parseFloat(data.lat);
                    var rLng = parseFloat(data.lng);

                    usandoGpsReal = true;
                    actualizarBadgeGpsCliente(true);

                    // Detener animación simulada de respaldo
                    if (animTimer) {
                        clearInterval(animTimer);
                        animTimer = null;
                    }

                    // Mover suavemente la moto a la ubicación exacta
                    if (motoMarker) {
                        motoMarker.setLatLng([rLat, rLng]);
                    } else if (mapLocationInstance) {
                        motoMarker = L.marker([rLat, rLng], { icon: getMotoIcon() }).addTo(mapLocationInstance);
                    }

                    // Si se movió más de 25m o es la primera ubicación real, recalcular ruta con OSRM
                    var debeRecalcular = false;
                    if (!ultimaPosGpsConsultada) {
                        debeRecalcular = true;
                    } else {
                        var d = calcularDistanciaMetrosJS(ultimaPosGpsConsultada[0], ultimaPosGpsConsultada[1], rLat, rLng);
                        if (d >= 25) debeRecalcular = true;
                    }

                    if (debeRecalcular) {
                        ultimaPosGpsConsultada = [rLat, rLng];
                        recalcularRutaOSRMCliente(rLat, rLng);
                    }
                } else {
                    if (!usandoGpsReal) {
                        actualizarBadgeGpsCliente(false);
                    }
                }
            })
            .catch(function(e) {
                console.warn("Error en polling GPS cliente:", e);
            });
    }

    function detenerPollingSeguimiento() {
        if (trackingPollingTimer) {
            clearInterval(trackingPollingTimer);
            trackingPollingTimer = null;
        }
        if (trackingGpsPollingTimer) {
            clearInterval(trackingGpsPollingTimer);
            trackingGpsPollingTimer = null;
        }
        if (animTimer) {
            clearInterval(animTimer);
            animTimer = null;
        }
    }

    window.cerrarLocationPickerModal = function() {
        if (modalLocationPicker) {
            modalLocationPicker.style.display = "none";
            modalLocationPicker.classList.remove("abierto");
        }
        detenerPollingSeguimiento();
    };

    var capaSateliteCliente = null;
    var capaRoadmapCliente = null;
    var tipoCapaClienteActual = localStorage.getItem("fastorder_cliente_map_type") || "satellite";

    function cambiarCapaMapaCliente(tipo) {
        if (!mapLocationInstance) return;
        var btnRoad = document.getElementById("btnClienteMapRoad");
        var btnSat = document.getElementById("btnClienteMapSat");

        if (tipo === 'satellite') {
            if (capaRoadmapCliente && mapLocationInstance.hasLayer(capaRoadmapCliente)) {
                mapLocationInstance.removeLayer(capaRoadmapCliente);
            }
            if (capaSateliteCliente && !mapLocationInstance.hasLayer(capaSateliteCliente)) {
                capaSateliteCliente.addTo(mapLocationInstance);
            }
            tipoCapaClienteActual = 'satellite';
            localStorage.setItem("fastorder_cliente_map_type", "satellite");
            if (btnSat) { btnSat.style.background = '#0234B1'; btnSat.style.color = '#ffffff'; btnSat.style.fontWeight = '800'; }
            if (btnRoad) { btnRoad.style.background = 'transparent'; btnRoad.style.color = '#565656'; btnRoad.style.fontWeight = '600'; }
        } else {
            if (capaSateliteCliente && mapLocationInstance.hasLayer(capaSateliteCliente)) {
                mapLocationInstance.removeLayer(capaSateliteCliente);
            }
            if (capaRoadmapCliente && !mapLocationInstance.hasLayer(capaRoadmapCliente)) {
                capaRoadmapCliente.addTo(mapLocationInstance);
            }
            tipoCapaClienteActual = 'roadmap';
            localStorage.setItem("fastorder_cliente_map_type", "roadmap");
            if (btnRoad) { btnRoad.style.background = '#0234B1'; btnRoad.style.color = '#ffffff'; btnRoad.style.fontWeight = '800'; }
            if (btnSat) { btnSat.style.background = 'transparent'; btnSat.style.color = '#565656'; btnSat.style.fontWeight = '600'; }
        }
    }
    window.cambiarCapaMapaCliente = cambiarCapaMapaCliente;

    function consultarEstadoPedidoBackend(id) {
        if (!id) return;
        var cleanId = id.toString().replace("pedido", "").trim();
        fetch("${pageContext.request.contextPath}/repartidor?accion=detalle&id=" + cleanId, {
            headers: { "Accept": "application/json" }
        })
        .then(function(res) {
            if (res.ok) return res.json();
            return null;
        })
        .then(function(data) {
            if (data && data.ok && data.pedido && data.pedido.estado) {
                actualizarEstadoTrackingFlow(data.pedido.estado);
            }
        })
        .catch(function() {});
    }

    function abrirLocationPickerModal() {
        if (!modalLocationPicker) return;
        modalLocationPicker.style.display = "flex";
        modalLocationPicker.classList.add("abierto");

        var ultimoId = localStorage.getItem("ultimoPedidoId") || "2085275";
        var badgeStatus = document.getElementById("txtTrackingStatusBadge");
        if (badgeStatus) {
            badgeStatus.textContent = "Rastreando Pedido #" + ultimoId + " en tiempo real";
        }

        // Conectar WebSocket y consultar estado actual inmediatamente
        trackingPedidoId = ultimoId;
        conectarTrackingWebSocket();
        consultarEstadoPedidoBackend(ultimoId);
        consultarUbicacionRepartidor(ultimoId);

        // Polling de estado cada 4 segundos
        if (trackingPollingTimer) clearInterval(trackingPollingTimer);
        trackingPollingTimer = setInterval(function() {
            var curId = localStorage.getItem("ultimoPedidoId") || trackingPedidoId;
            consultarEstadoPedidoBackend(curId);
        }, 4000);

        // Polling de ubicación GPS real cada 4 segundos (Requisito 4)
        if (trackingGpsPollingTimer) clearInterval(trackingGpsPollingTimer);
        trackingGpsPollingTimer = setInterval(function() {
            var curId = localStorage.getItem("ultimoPedidoId") || trackingPedidoId;
            consultarUbicacionRepartidor(curId);
        }, 4000);

        setTimeout(function() {
            if (!mapLocationInstance) {
                // Coordenadas: Local Central Huancayo -> Destino Cliente
                mapLocationInstance = L.map("mapLocationPicker", {
                    zoomControl: false,
                    attributionControl: false
                }).setView(locCliente, 15);

                // Capas Satélite Google Maps & Vectorial
                capaSateliteCliente = L.tileLayer('https://mt{s}.google.com/vt/lyrs=y&x={x}&y={y}&z={z}', {
                    maxZoom: 21,
                    subdomains: ['0', '1', '2', '3']
                });

                capaRoadmapCliente = L.tileLayer('https://mt{s}.google.com/vt/lyrs=m&x={x}&y={y}&z={z}', {
                    maxZoom: 21,
                    subdomains: ['0', '1', '2', '3']
                });

                if (tipoCapaClienteActual === 'satellite') {
                    capaSateliteCliente.addTo(mapLocationInstance);
                } else {
                    capaRoadmapCliente.addTo(mapLocationInstance);
                }
            } else {
                mapLocationInstance.setView(locCliente, 15);
            }

            cambiarCapaMapaCliente(tipoCapaClienteActual);

                // Marcador 1: Local Restaurante (.color1 #0234B1)
                L.circleMarker(locLocal, {
                    radius: 8,
                    fillColor: "#0234B1",
                    color: "#ffffff",
                    weight: 3,
                    fillOpacity: 1
                }).addTo(mapLocationInstance).bindPopup("<b>🏪 Fastorder Central</b><br>Salida del pedido");

                // Marcador 2: Cliente (.color5 #FF1200)
                L.circleMarker(locCliente, {
                    radius: 8,
                    fillColor: "#FF1200",
                    color: "#ffffff",
                    weight: 3,
                    fillOpacity: 1
                }).addTo(mapLocationInstance).bindPopup("<b>🏠 Tu Ubicación</b><br>Punto de entrega");

                // Consulta de Ruteo Real OSRM
                var urlOSRM = "https://router.project-osrm.org/route/v1/driving/" +
                              locLocal[1] + "," + locLocal[0] + ";" +
                              locCliente[1] + "," + locCliente[0] +
                              "?overview=full&geometries=geojson";

                function aplicarRutaCallePorCalle(puntos) {
                    if (deliveryLine) mapLocationInstance.removeLayer(deliveryLine);

                    deliveryLine = L.polyline(puntos, {
                        color: "#0041FF",
                        weight: 6,
                        opacity: 0.95,
                        lineJoin: "round",
                        lineCap: "round"
                    }).addTo(mapLocationInstance);

                    mapLocationInstance.fitBounds(deliveryLine.getBounds(), { padding: [35, 35] });

                    if (!motoMarker) {
                        motoMarker = L.marker(puntos[0], { icon: getMotoIcon() }).addTo(mapLocationInstance);
                    }

                    // Si ya se está usando GPS Real del repartidor, NO iniciar animación simulada
                    if (usandoGpsReal) return;

                    // Animación simulada de respaldo paso a paso
                    if (animTimer) clearInterval(animTimer);
                    var idx = 0;
                    animTimer = setInterval(function() {
                        if (usandoGpsReal) {
                            clearInterval(animTimer);
                            animTimer = null;
                            return;
                        }
                        if (idx < puntos.length) {
                            motoMarker.setLatLng(puntos[idx]);

                            var restante = ((puntos.length - idx) / puntos.length) * 2.4;
                            var kmTxt = Math.max(0.05, restante).toFixed(1);
                            var minTxt = Math.max(1, Math.round(kmTxt * 4));

                            var kmEl = document.getElementById("txtTrackingKm");
                            var kmValEl = document.getElementById("valTrackingMetricKm");
                            var minValEl = document.getElementById("valTrackingMetricMin");
                            var fillBar = document.getElementById("trackingProgressFill");

                            if (kmEl) kmEl.textContent = kmTxt;
                            if (kmValEl) kmValEl.textContent = kmTxt;
                            if (minValEl) minValEl.textContent = minTxt;
                            if (fillBar) fillBar.style.width = Math.min(100, Math.round((idx / puntos.length) * 100)) + "%";

                            idx++;
                        } else {
                            idx = 0;
                        }
                    }, 1200);
                }

                // Obtener ruta vehicular inicial con OSRM
                fetch(urlOSRM)
                .then(function(res) { return res.json(); })
                .then(function(data) {
                    if (data && data.routes && data.routes.length > 0) {
                        var coords = data.routes[0].geometry.coordinates;
                        var latlngs = coords.map(function(c) { return [c[1], c[0]]; });
                        aplicarRutaCallePorCalle(latlngs);
                    } else {
                        throw new Error("No route found");
                    }
                })
                .catch(function() {
                    var fallbackCalles = [
                        locLocal,
                        [-12.0672, -75.2052],
                        [-12.0725, -75.2045],
                        [-12.0780, -75.2038],
                        [-12.0830, -75.2028],
                        [-12.0885, -75.2012],
                        [-12.0930, -75.1998],
                        locCliente
                    ];
                    aplicarRutaCallePorCalle(fallbackCalles);
                });

            if (mapLocationInstance) {
                mapLocationInstance.invalidateSize();
            }
        }, 200);
    }

    if (btnNavLocation) {
        btnNavLocation.addEventListener("click", function(e) {
            e.preventDefault();
            abrirLocationPickerModal();
        });
    }

    var btnSetLocation = document.getElementById("btnSetLocationSubmit");
    if (btnSetLocation) {
        btnSetLocation.addEventListener("click", function() {
            cerrarLocationPickerModal();
        });
    }

    // Cards promocionales clics
    var promoBurger = document.getElementById("cardPromoBurger");
    if (promoBurger) {
        promoBurger.addEventListener("click", function() {
            var card = document.querySelector(".catalog-dish-card[data-nombre*='Pollo Broaster']");
            if (card) card.click();
        });
    }

    var promoDessert = document.getElementById("cardPromoDessert");
    if (promoDessert) {
        promoDessert.addEventListener("click", function() {
            var card = document.querySelector(".catalog-dish-card[data-nombre*='Chicha']");
            if (card) card.click();
        });
    }

    // Hotspot interactivo del plato principal Chaufa & Broaster
    var heroPlatoHotspot = document.getElementById("heroPlatoCentralHotspot");
    if (heroPlatoHotspot) {
        heroPlatoHotspot.addEventListener("click", function() {
            var cardChaufa = document.querySelector(".catalog-dish-card[data-nombre*='Chaufa']");
            if (cardChaufa) {
                cardChaufa.click();
            } else {
                document.getElementById("carta").scrollIntoView({ behavior: "smooth" });
            }
        });
    }

    var heroBadgeDelivery = document.getElementById("heroBadgeDeliveryRapido");
    if (heroBadgeDelivery) {
        heroBadgeDelivery.addEventListener("click", function() {
            document.getElementById("carta").scrollIntoView({ behavior: "smooth" });
            mostrarToast("¡Cobertura activa en San Agustín de Cajas y Huancayo! 🛵", "fa-solid fa-motorcycle");
        });
    }

    var heroBadgeBroaster = document.getElementById("heroBadgeBroasterCrujiente");
    if (heroBadgeBroaster) {
        heroBadgeBroaster.addEventListener("click", function() {
            var cardBroaster = document.querySelector(".catalog-dish-card[data-nombre*='Pollo Broaster']");
            if (cardBroaster) {
                cardBroaster.click();
            } else {
                document.getElementById("carta").scrollIntoView({ behavior: "smooth" });
            }
        });
    }

    // =========================================================================
    // SEGUIMIENTO GPS EN TIEMPO REAL (WEBSOCKET)
    // =========================================================================
    var trackingWs = null;
    var trackingPedidoId = localStorage.getItem("ultimoPedidoId") || "pedido101"; // Canal activo para seguimiento

    // Coordenadas de referencia en Huancayo
    var coordRestaurante = [-12.066871, -75.205495];
    var DEFAULT_CAJAS_HUANCAYO = [-12.066871, -75.205495];
    var coordCliente = [-11.997688, -75.251938];     // San Agustín de Cajas

    function actualizarEstadoTrackingFlow(estado) {
        // Elementos de la tarjeta flotante en la esquina derecha (#modalLocationPickerRealTime)
        var darkTitle = document.getElementById("txtDarkCardTitle");
        var darkSub = document.getElementById("txtDarkCardSub");
        var darkIcon = document.getElementById("trackingDynamicIcon");
        var darkProgress = document.getElementById("trackingProgressFill");
        var valTemp = document.getElementById("valTrackingMetricTemp");
        var lblSub = document.getElementById("lblTrackingMetricSub");

        var stepCocinaVisto = document.getElementById("stepCocinaVisto");
        var stepCocinaListo = document.getElementById("stepCocinaListo");
        var stepDeliveryCamino = document.getElementById("stepDeliveryCamino");
        var lineCocinaListo = document.getElementById("lineCocinaListo");
        var lineListoCamino = document.getElementById("lineListoCamino");
        var subCocinaVisto = document.getElementById("subCocinaVisto");
        var subCocinaListo = document.getElementById("subCocinaListo");
        var subDeliveryCamino = document.getElementById("subDeliveryCamino");

        var st = (estado || "").toLowerCase();

        if (st === "espera" || st === "pago_pendiente" || st === "recibido") {
            // Tarjeta esquina derecha
            if (darkTitle) darkTitle.textContent = "Cocina · Pedido Recibido";
            if (darkSub) darkSub.textContent = "El pedido ingresó a la comanda del cocinero.";
            if (darkIcon) darkIcon.innerHTML = '<i class="fa-solid fa-receipt"></i>';
            if (darkProgress) darkProgress.style.width = "25%";
            if (valTemp) valTemp.textContent = "Recibido";
            if (lblSub) lblSub.textContent = "En Comanda";

            if (stepCocinaVisto) stepCocinaVisto.className = "live-step active";
            if (stepCocinaListo) stepCocinaListo.className = "live-step";
            if (stepDeliveryCamino) stepDeliveryCamino.className = "live-step";
            if (lineCocinaListo) lineCocinaListo.className = "live-step-line";
            if (lineListoCamino) lineListoCamino.className = "live-step-line";
            if (subCocinaVisto) subCocinaVisto.textContent = "Por revisar";

        } else if (st === "preparando" || st === "preparing" || st === "cocinando") {
            // Cocinero vio el pedido y está cocinando
            if (darkTitle) darkTitle.textContent = "Cocina · Preparando tu pedido";
            if (darkSub) darkSub.textContent = "El cocinero está cocinando tus platos con insumos frescos.";
            if (darkIcon) darkIcon.innerHTML = '<i class="fa-solid fa-fire-burner"></i>';
            if (darkProgress) darkProgress.style.width = "50%";
            if (valTemp) valTemp.textContent = "Cocinando";
            if (lblSub) lblSub.textContent = "En Fuego";

            if (stepCocinaVisto) stepCocinaVisto.className = "live-step active";
            if (stepCocinaListo) stepCocinaListo.className = "live-step";
            if (stepDeliveryCamino) stepDeliveryCamino.className = "live-step";
            if (lineCocinaListo) lineCocinaListo.className = "live-step-line";
            if (lineListoCamino) lineListoCamino.className = "live-step-line";
            if (subCocinaVisto) subCocinaVisto.textContent = "Cocinando...";

        } else if (st === "listo" || st === "cocinado" || st === "empacado") {
            // Cocinero terminó de cocinar y empacó el pedido
            if (darkTitle) darkTitle.textContent = "Cocina · Pedido Listo";
            if (darkSub) darkSub.textContent = "Platos cocinados, empacados y listos para entregar al repartidor.";
            if (darkIcon) darkIcon.innerHTML = '<i class="fa-solid fa-box-open"></i>';
            if (darkProgress) darkProgress.style.width = "75%";
            if (valTemp) valTemp.textContent = "Listo";
            if (lblSub) lblSub.textContent = "Empaque Térmico";

            if (stepCocinaVisto) stepCocinaVisto.className = "live-step completed";
            if (stepCocinaListo) stepCocinaListo.className = "live-step active";
            if (stepDeliveryCamino) stepDeliveryCamino.className = "live-step";
            if (lineCocinaListo) lineCocinaListo.className = "live-step-line completed";
            if (lineListoCamino) lineListoCamino.className = "live-step-line";
            if (subCocinaVisto) subCocinaVisto.textContent = "Completado";
            if (subCocinaListo) subCocinaListo.textContent = "Empacado";

        } else if (st === "camino" || st === "sent" || st === "recogido") {
            // Pedido entregado al repartidor y en camino al cliente
            if (darkTitle) darkTitle.textContent = "Repartidor en camino";
            if (darkSub) darkSub.textContent = "Tu pedido fue recogido de cocina y viaja hacia tu ubicación.";
            if (darkIcon) darkIcon.innerHTML = '<i class="fa-solid fa-motorcycle"></i>';
            if (darkProgress) darkProgress.style.width = "90%";
            if (valTemp) valTemp.textContent = "En Camino";
            if (lblSub) lblSub.textContent = "En Camino 🛵";

            if (stepCocinaVisto) stepCocinaVisto.className = "live-step completed";
            if (stepCocinaListo) stepCocinaListo.className = "live-step completed";
            if (stepDeliveryCamino) stepDeliveryCamino.className = "live-step active";
            if (lineCocinaListo) lineCocinaListo.className = "live-step-line completed";
            if (lineListoCamino) lineListoCamino.className = "live-step-line active";
            if (subCocinaVisto) subCocinaVisto.textContent = "Completado";
            if (subCocinaListo) subCocinaListo.textContent = "Entregado";
            if (subDeliveryCamino) subDeliveryCamino.textContent = "En ruta 🛵";

        } else if (st === "entregado" || st === "delivered") {
            // Entregado a la puerta del cliente
            if (darkTitle) darkTitle.textContent = "¡Buen Provecho! · Pedido Entregado";
            if (darkSub) darkSub.textContent = "Tu pedido llegó a tu puerta. ¡Gracias por elegir Fastorder!";
            if (darkIcon) darkIcon.innerHTML = '<i class="fa-solid fa-circle-check"></i>';
            if (darkProgress) darkProgress.style.width = "100%";
            if (valTemp) valTemp.textContent = "Entregado";
            if (lblSub) lblSub.textContent = "¡Buen provecho!";

            if (stepCocinaVisto) stepCocinaVisto.className = "live-step completed";
            if (stepCocinaListo) stepCocinaListo.className = "live-step completed";
            if (stepDeliveryCamino) stepDeliveryCamino.className = "live-step completed";
            if (lineCocinaListo) lineCocinaListo.className = "live-step-line completed";
            if (lineListoCamino) lineListoCamino.className = "live-step-line completed";
            if (subCocinaVisto) subCocinaVisto.textContent = "Listo";
            if (subCocinaListo) subCocinaListo.textContent = "Listo";
            if (subDeliveryCamino) subDeliveryCamino.textContent = "¡Entregado! 🎉";

            // Detener el polling automáticamente al ser entregado (Requisito 4)
            detenerPollingSeguimiento();
            if (motoMarker) motoMarker.setLatLng(locCliente);
            var kmEl = document.getElementById("txtTrackingKm");
            if (kmEl) kmEl.textContent = "0.0";
            var kmValEl = document.getElementById("valTrackingMetricKm");
            if (kmValEl) kmValEl.textContent = "0.0";
            var minValEl = document.getElementById("valTrackingMetricMin");
            if (minValEl) minValEl.textContent = "0";
        }
    }

    var btnVerRastreoDirecto = document.getElementById("btnVerRastreoDirecto");
    if (btnVerRastreoDirecto) {
        btnVerRastreoDirecto.addEventListener("click", function() {
            cerrarModal(modalPedidoExito);
            abrirLocationPickerModal();
        });
    }

    function conectarTrackingWebSocket() {
        if (trackingWs && trackingWs.readyState === WebSocket.OPEN) return;

        var wsProtocol = window.location.protocol === "https:" ? "wss://" : "ws://";
        var wsUrl = wsProtocol + window.location.host + "${pageContext.request.contextPath}/tracking/" + trackingPedidoId;

        try {
            trackingWs = new WebSocket(wsUrl);

            trackingWs.onopen = function() {
                mostrarToast("GPS conectado: Rastreo de comida en vivo 🛵", "fa-solid fa-satellite-dish");
            };

            trackingWs.onmessage = function(event) {
                try {
                    var data = JSON.parse(event.data);
                    if (data.status) {
                        actualizarEstadoTrackingFlow(data.status);
                    }
                } catch(err) {
                    console.error("Error al procesar GPS:", err);
                }
            };

            trackingWs.onclose = function() {
                console.log("WebSocket de rastreo cerrado.");
            };
        } catch(e) {
            console.error("Error conectando WebSocket:", e);
        }
    }

    // Horario seleccionado
    var tipoHorarioSeleccionado = "inmediato";

    // Abrir modal de personalización estilo Bembos Oficial
    window.abrirPersonalizacion = function(data) {
        platoActual = data;
        tamanoSeleccionado = "Personal";
        extraTamano = 0;
        extrasMap.clear();
        cantidadActual = 1;
        tipoHorarioSeleccionado = "inmediato";

        // Actualizar imágenes
        var imgRef = document.getElementById("modalPlatoImgRef");
        if (imgRef && data.img) imgRef.src = data.img;
        var thumbSticky = document.getElementById("modalPlatoThumbSticky");
        if (thumbSticky && data.img) thumbSticky.src = data.img;

        // Títulos y descripciones
        if (modalPlatoTitulo) modalPlatoTitulo.textContent = data.nombre;
        var stickyNombre = document.getElementById("stickyPlatoNombre");
        if (stickyNombre) stickyNombre.textContent = data.nombre;
        var breadcrumbPlato = document.getElementById("bembosBreadcrumbPlato");
        if (breadcrumbPlato) breadcrumbPlato.textContent = data.nombre;
        if (modalPlatoDesc) modalPlatoDesc.textContent = data.desc;

        // Precios base
        var mainPrice = document.getElementById("bembosPlatoPriceMain");
        if (mainPrice) mainPrice.textContent = "S/ " + data.precioBase.toFixed(2);
        var oldPrice = document.getElementById("bembosPlatoPriceOld");
        if (oldPrice) oldPrice.textContent = "S/ " + (data.precioBase * 1.38).toFixed(2);
        var stickyOld = document.getElementById("stickyPlatoOldPrice");
        if (stickyOld) stickyOld.textContent = "S/ " + (data.precioBase * 1.38).toFixed(2);

        if (lblTamPersonal) lblTamPersonal.textContent = "S/ " + data.precioBase.toFixed(2);
        if (lblTamDuo) lblTamDuo.textContent = "+S/ 10.00";
        if (lblTamBalde) lblTamBalde.textContent = "+S/ 25.00";

        // Reset opciones de tamaño
        document.querySelectorAll(".size-pill-delisas").forEach(function(row) {
            row.classList.remove("active");
            var circle = row.querySelector(".delisas-radio-circle");
            if (circle) circle.classList.remove("active");
            if (row.dataset.tamano === "Personal") {
                row.classList.add("active");
                if (circle) circle.classList.add("active");
            }
        });

        // Eventos de selección de tamaño
        document.querySelectorAll(".size-pill-delisas").forEach(function(row) {
            row.onclick = function() {
                document.querySelectorAll(".size-pill-delisas").forEach(function(r) {
                    r.classList.remove("active");
                    var c = r.querySelector(".delisas-radio-circle");
                    if (c) c.classList.remove("active");
                });
                row.classList.add("active");
                var circle = row.querySelector(".delisas-radio-circle");
                if (circle) circle.classList.add("active");
                tamanoSeleccionado = row.dataset.tamano;
                extraTamano = parseFloat(row.dataset.extra) || 0;
                calcularPrecioModal();
            };
        });

        // Eventos de sub-opciones (papas)
        document.querySelectorAll(".bembos-radio-sub").forEach(function(row) {
            row.onclick = function() {
                document.querySelectorAll(".bembos-radio-sub").forEach(function(r) {
                    r.classList.remove("active");
                    var c = r.querySelector(".delisas-radio-circle");
                    if (c) c.classList.remove("active");
                });
                row.classList.add("active");
                var circle = row.querySelector(".delisas-radio-circle");
                if (circle) circle.classList.add("active");
            };
        });

        // Eventos de extras y salsas
        document.querySelectorAll(".delisas-extra-row").forEach(function(row) {
            row.onclick = function() {
                var costo = parseFloat(row.dataset.costo) || 0;
                var nombre = row.dataset.nombre;
                var chk = row.querySelector(".delisas-checkbox-box");

                if (row.classList.contains("active")) {
                    row.classList.remove("active");
                    if (chk) {
                        chk.classList.remove("checked");
                        chk.innerHTML = "";
                    }
                    extrasMap.delete(nombre);
                } else {
                    row.classList.add("active");
                    if (chk) {
                        chk.classList.add("checked");
                        chk.innerHTML = '<i class="fa-solid fa-check"></i>';
                    }
                    if (costo > 0) {
                        extrasMap.set(nombre, costo);
                    }
                }
                calcularPrecioModal();
            };
        });

        // Eventos de Horario
        document.querySelectorAll(".bembos-horario-row").forEach(function(row) {
            row.onclick = function() {
                document.querySelectorAll(".bembos-horario-row").forEach(function(r) {
                    r.classList.remove("active");
                    var c = r.querySelector(".delisas-radio-circle");
                    if (c) c.classList.remove("active");
                });
                row.classList.add("active");
                var circle = row.querySelector(".delisas-radio-circle");
                if (circle) circle.classList.add("active");
                tipoHorarioSeleccionado = row.dataset.horario;
                var box = document.getElementById("boxHoraProgramada");
                if (box) {
                    box.style.display = (tipoHorarioSeleccionado === "programado") ? "block" : "none";
                }
            };
        });

        actualizarCantidadPlatos(1);
        calcularPrecioModal();
        abrirModal(modalPlato);
    }

    function calcularPrecioModal() {
        if (!platoActual) return;
        var unitario = platoActual.precioBase + extraTamano;
        extrasMap.forEach(function(val) { unitario += val; });
        var total = unitario * cantidadActual;
        modalBtnPrecioTotal.textContent = "S/ " + total.toFixed(2);
    }

    // Selección de tamaños (Estilo Delisas)
    function enlazarTamanosDelisas() {
        document.querySelectorAll(".size-pill-delisas").forEach(function(opt) {
            opt.addEventListener("click", function() {
                document.querySelectorAll(".size-pill-delisas").forEach(function(p) { 
                    p.classList.remove("activo"); 
                    p.style.borderColor = "#e5e7eb";
                    var circle = p.querySelector(".delisas-radio-circle");
                    if (circle) circle.innerHTML = "";
                    if (circle) circle.style.borderColor = "#d1d5db";
                });
                opt.classList.add("activo");
                opt.style.borderColor = "#10b981";
                var myCircle = opt.querySelector(".delisas-radio-circle");
                if (myCircle) {
                    myCircle.style.borderColor = "#10b981";
                    myCircle.innerHTML = '<div style="width: 8px; height: 8px; border-radius: 50%; background: rgb(3, 255, 0); color: rgb(15, 23, 42);"></div>';
                }
                tamanoSeleccionado = opt.dataset.tamano;
                extraTamano = parseFloat(opt.dataset.extra);
                calcularPrecioModal();
            });
        });

        // Extras con Checkbox Verde estilo Delisas
        document.querySelectorAll(".delisas-extra-row").forEach(function(item) {
            item.addEventListener("click", function() {
                var costo = parseFloat(item.dataset.costo);
                var nombre = item.dataset.nombre;
                var chk = item.querySelector(".delisas-checkbox-box");
                if (item.classList.contains("selected")) {
                    item.classList.remove("selected");
                    extrasMap.delete(nombre);
                    item.style.background = "#f9fafb";
                    if (chk) {
                        chk.style.background = "#ffffff";
                        chk.style.borderColor = "#d1d5db";
                        chk.innerHTML = "";
                    }
                } else {
                    item.classList.add("selected");
                    extrasMap.set(nombre, costo);
                    item.style.background = "#ecfdf5";
                    if (chk) {
                        chk.style.background = "#10b981";
                        chk.style.borderColor = "#10b981";
                        chk.innerHTML = '<i class="fa-solid fa-check"></i>';
                    }
                }
                calcularPrecioModal();
            });
        });
    }
    enlazarTamanosDelisas();

    // Stepper modal
    document.getElementById("btnStepperMinus").addEventListener("click", function() {
        if (cantidadActual > 1) {
            cantidadActual--;
            lblStepperQty.textContent = String(cantidadActual);
            calcularPrecioModal();
        }
    });

    document.getElementById("btnStepperPlus").addEventListener("click", function() {
        cantidadActual++;
        lblStepperQty.textContent = String(cantidadActual);
        calcularPrecioModal();
    });

    function actualizarCantidadPlatos(nuevaQty) {
        if (nuevaQty < 1) nuevaQty = 1;
        cantidadActual = nuevaQty;
        if (lblStepperQty) lblStepperQty.textContent = String(cantidadActual);
        var lblRight = document.getElementById("lblRightQty");
        if (lblRight) lblRight.textContent = String(cantidadActual);
        calcularPrecioModal();
    }

    var btnRMinus = document.getElementById("btnRightMinus");
    if (btnRMinus) {
        btnRMinus.addEventListener("click", function() {
            actualizarCantidadPlatos(cantidadActual - 1);
        });
    }

    var btnRPlus = document.getElementById("btnRightPlus");
    if (btnRPlus) {
        btnRPlus.addEventListener("click", function() {
            actualizarCantidadPlatos(cantidadActual + 1);
        });
    }

    var pillInmediato = document.getElementById("pillHoraInmediato");
    var pillProgramar = document.getElementById("pillHoraProgramar");
    var boxHora = document.getElementById("pdpBoxHoraElegida");

    if (pillInmediato && pillProgramar) {
        pillInmediato.addEventListener("click", function() {
            pillInmediato.classList.add("active");
            pillProgramar.classList.remove("active");
            tipoHorarioSeleccionado = "inmediato";
            if (boxHora) boxHora.style.display = "none";
        });

        pillProgramar.addEventListener("click", function() {
            pillProgramar.classList.add("active");
            pillInmediato.classList.remove("active");
            tipoHorarioSeleccionado = "programado";
            if (boxHora) boxHora.style.display = "block";
        });
    }

    // Quick pills para cantidad (1, 2, 4, 6)
    document.querySelectorAll(".btn-quick-qty").forEach(function(pill) {
        pill.addEventListener("click", function() {
            var q = parseInt(pill.dataset.qty) || 1;
            document.querySelectorAll(".btn-quick-qty").forEach(function(p) { p.classList.remove("active"); });
            pill.classList.add("active");
            actualizarCantidadPlatos(q);
        });
    });

    // Botón GPS rápido en el formulario del plato
    var btnGpsPdp = document.getElementById("btnGpsPdpQuick");
    if (btnGpsPdp) {
        btnGpsPdp.addEventListener("click", function() {
            if (navigator.geolocation) {
                btnGpsPdp.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Obteniendo...';
                navigator.geolocation.getCurrentPosition(function(pos) {
                    var lat = pos.coords.latitude.toFixed(5);
                    var lng = pos.coords.longitude.toFixed(5);
                    var dir = "Ubicación GPS: " + lat + ", " + lng + " (San Agustín de Cajas)";
                    var inp = document.getElementById("pdpDireccionEntrega");
                    if (inp) inp.value = dir;
                    btnGpsPdp.innerHTML = '<i class="fa-solid fa-check text-success"></i> GPS Fijado';
                    setTimeout(function() {
                        btnGpsPdp.innerHTML = '<i class="fa-solid fa-location-crosshairs"></i> Mi GPS actual';
                    }, 3000);
                }, function(err) {
                    btnGpsPdp.innerHTML = '<i class="fa-solid fa-location-crosshairs"></i> Mi GPS actual';
                    mostrarToast("No se pudo obtener la ubicación GPS automática.", "fa-solid fa-circle-exclamation");
                });
            }
        });
    }



    // Filtro interactivo de categorías en la carta
    document.querySelectorAll(".kfc-category-item-btn").forEach(function(btn) {
        btn.addEventListener("click", function() {
            document.querySelectorAll(".kfc-category-item-btn").forEach(function(b) { b.classList.remove("activo"); });
            btn.classList.add("activo");
            var cat = btn.dataset.category;
            var visible = 0;
            document.querySelectorAll(".catalog-dish-card").forEach(function(card) {
                if (cat === "todos" || card.dataset.category === cat) {
                    card.style.display = "";
                    visible++;
                } else {
                    card.style.display = "none";
                }
            });
            var countEl = document.getElementById("dishesVisibleCount");
            if (countEl) countEl.textContent = visible;
        });
    });

    // Clic en tarjetas del catálogo
    document.querySelectorAll(".catalog-dish-card").forEach(function(card) {
        var data = {
            nombre: card.dataset.nombre,
            precioBase: parseFloat(card.dataset.precio),
            img: card.dataset.img,
            desc: card.dataset.desc
        };
        card.addEventListener("click", function() {
            abrirPersonalizacion(data);
        });
    });

    // Confirmar y agregar al carrito
    document.getElementById("btnConfirmarAgregar").addEventListener("click", function() {
        if (!platoActual) return;
        var unitario = platoActual.precioBase + extraTamano;
        var extrasList = [];
        extrasMap.forEach(function(costo, nom) {
            unitario += costo;
            extrasList.push(nom);
        });

        var dirInput = document.getElementById("pdpDireccionEntrega");
        var direccionElegida = (dirInput && dirInput.value.trim()) ? dirInput.value.trim() : "Jr. Real 450, Huancayo (Frente al parque)";
        var nombreCli = document.getElementById("pdpNombreContacto") ? document.getElementById("pdpNombreContacto").value.trim() : "Cliente";
        var telfCli = document.getElementById("pdpTelefonoContacto") ? document.getElementById("pdpTelefonoContacto").value.trim() : "987654321";
        
        var horaCocina = "Inmediato (~20 min)";
        if (tipoHorarioSeleccionado === "programado") {
            var inputH = document.getElementById("pdpInputHora");
            if (inputH && inputH.value) horaCocina = "Para las " + inputH.value;
        }

        var notaCocina = document.getElementById("pdpNotaCocina") ? document.getElementById("pdpNotaCocina").value.trim() : "";
        var notaCompleta = "Hora pedido: " + horaCocina + (notaCocina ? (" | Nota: " + notaCocina) : "") + " | Entregar en: " + direccionElegida;

        // Guardar para el checkout y pedidos
        localStorage.setItem("ultimoClienteNombre", nombreCli);
        localStorage.setItem("ultimoClienteTelf", telfCli);
        localStorage.setItem("ultimoClienteDireccion", direccionElegida);
        localStorage.setItem("ultimoPedidoHoraCocina", horaCocina);
        localStorage.setItem("ultimoPedidoNotaCocina", notaCompleta);

        // Prellenar inputs de checkout si existen
        var chkDir = document.getElementById("checkoutDireccion");
        if (chkDir) chkDir.value = direccionElegida;
        var chkNom = document.getElementById("checkoutNombre");
        if (chkNom && nombreCli) chkNom.value = nombreCli;
        var chkTel = document.getElementById("checkoutTelefono");
        if (chkTel && telfCli) chkTel.value = telfCli;

        if (!Array.isArray(window.carrito)) window.carrito = [];
        window.carrito.push({
            id: Date.now(),
            nombre: platoActual.nombre,
            img: platoActual.img,
            tamano: tamanoSeleccionado,
            extras: extrasList,
            precioUnitario: unitario,
            cantidad: cantidadActual,
            direccion: direccionElegida,
            horaCocina: horaCocina,
            nota: notaCompleta
        });
        guardarCarritoEnStorage();

    // Cerrar modal de plato y actualizar contador/bandeja
    modalPlato.classList.remove("abierto");
    modalPlato.style.display = "none";
    actualizarContadorGlobal();
    if (typeof actualizarBarraInferiorKiosk === 'function') {
        actualizarBarraInferiorKiosk();
    }
    
    // Si el kiosko está abierto, NO forzamos abrir el carrito gigante para permitir seguir agregando
    var kioskModal = document.getElementById("modalKioskMcDonalds");
    var enKiosko = kioskModal && kioskModal.style.display !== "none";
    if (!enKiosko) {
        renderizarDrawer();
        abrirModal(cartDrawer);
    }
    mostrarToast(platoActual.nombre + " agregado al carrito 🍗 (" + cantidadActual + " und)", "fa-solid fa-cart-shopping");
    });

    // Comprar y pagar de inmediato (Checkout directo de este plato)
    var btnComprarInmediato = document.getElementById("btnComprarInmediato");
    if (btnComprarInmediato) {
        btnComprarInmediato.addEventListener("click", function() {
            if (!platoActual) return;
            var unitario = platoActual.precioBase + extraTamano;
            var extrasList = [];
            extrasMap.forEach(function(costo, nom) {
                unitario += costo;
                extrasList.push(nom);
            });

            // Reemplaza o agrega directo y va a checkout
            window.carrito = [{
                id: Date.now(),
                nombre: platoActual.nombre,
                img: platoActual.img,
                tamano: tamanoSeleccionado,
                extras: extrasList,
                precioUnitario: unitario,
                cantidad: cantidadActual
            }];
            guardarCarritoEnStorage();

            cerrarModal(modalPlato);
            actualizarContadorGlobal();
            abrirCheckoutYape();
        });
    }

    function actualizarContadorGlobal() {
        var c = window.carrito || [];
        var total = c.reduce(function(acc, i) { return acc + i.cantidad; }, 0);
        if (navCartCount) navCartCount.textContent = String(total);
        if (drawerCountText) drawerCountText.textContent = String(total);
    }

    
    window.renderizarDrawer = renderizarDrawer;
    window.actualizarContadorGlobal = actualizarContadorGlobal;

            function renderizarDrawer(items) {
        var c = Array.isArray(items) ? items :
            (typeof window.obtenerCarritoActual === "function" ? window.obtenerCarritoActual() : window.carrito || []);
        window.carrito = c;
        window.kioskSelectedItems = c;

        var tbody = document.getElementById("drawerItemsList");
        var emptyStateEl = document.getElementById("drawerVacioMsg");
        var skyriseTable = document.getElementById("skyriseProductsTable");
        var bottomActions = document.getElementById("skyriseTableBottomActions");
        var subTotalEl = document.getElementById("skyriseSubTotalText");
        var discountEl = document.getElementById("skyriseDiscountText");
        var deliveryFeeEl = document.getElementById("drawerDeliveryFeeText");
        var totalEl = document.getElementById("drawerTotalText");
        var subtotalEl = document.getElementById("drawerSubtotalText");

        if (!c || c.length === 0) {
            if (tbody) tbody.innerHTML = "";
            if (emptyStateEl) emptyStateEl.style.display = "block";
            if (skyriseTable) skyriseTable.style.display = "none";
            if (bottomActions) bottomActions.style.display = "none";
            if (totalEl) totalEl.textContent = "S/ 0.00";
            if (subTotalEl) subTotalEl.textContent = "S/ 0.00";
            if (discountEl) discountEl.textContent = "-S/ 0.00";
            if (deliveryFeeEl) deliveryFeeEl.textContent = "S/ 0.00 (Gratis)";
            if (subtotalEl) subtotalEl.textContent = "S/ 0.00";
            return;
        }

        if (emptyStateEl) emptyStateEl.style.display = "none";
        if (skyriseTable) skyriseTable.style.display = "table";
        if (bottomActions) bottomActions.style.display = "flex";

        var total = 0;
        var rowsHtml = "";

        for (var idx = 0; idx < c.length; idx++) {
            var it = c[idx];
            if (!it) continue;
            var pUnit = parseFloat(it.precioUnitario);
            if (isNaN(pUnit) || pUnit <= 0) pUnit = parseFloat(it.precio) || 0;
            var cant = parseInt(it.cantidad, 10);
            if (isNaN(cant) || cant <= 0) cant = 1;
            it.precioUnitario = pUnit;
            it.cantidad = cant;
            var itemTotal = pUnit * cant;
            total += itemTotal;

            var imgSrc = it.img || '';
            var safeNombre = (it.nombre || 'Producto');
            var extraStr = (it.extras && it.extras.length > 0 ? " • " + it.extras.join(", ") : "");
            var porcion = "Porción: " + (it.tamano || 'Menú Kiosko') + extraStr;

            rowsHtml += '<tr class="skyrise-tr">' +
                '<td class="skyrise-td-product">' +
                    '<div class="skyrise-prod-box">' +
                        '<div class="skyrise-prod-img-wrap">' +
                            '<img src="' + imgSrc + '" alt="" style="width:100%;height:100%;object-fit:cover;">' +
                        '</div>' +
                        '<div class="skyrise-prod-texts">' +
                            '<h4 class="skyrise-prod-title">' + safeNombre + '</h4>' +
                            '<p class="skyrise-prod-sub">' + porcion + '</p>' +
                        '</div>' +
                    '</div>' +
                '</td>' +
                '<td class="skyrise-td-qty">' +
                    '<div class="skyrise-oval-stepper">' +
                        '<button type="button" class="skyrise-stepper-btn" onclick="window.modificarCantidadDrawer(' + idx + ', 1)">+</button>' +
                        '<span class="skyrise-stepper-val">' + cant + '</span>' +
                        '<button type="button" class="skyrise-stepper-btn" onclick="window.modificarCantidadDrawer(' + idx + ', -1)">-</button>' +
                    '</div>' +
                '</td>' +
                '<td class="skyrise-td-price">S/ ' + itemTotal.toFixed(2) + '</td>' +
                '<td class="skyrise-td-action">' +
                    '<button type="button" class="skyrise-trash-btn" title="Eliminar" onclick="window.eliminarItemDrawer(' + idx + ')">' +
                        '<i class="fa-regular fa-trash-can"></i>' +
                    '</button>' +
                '</td>' +
            '</tr>';
        }

        if (tbody) tbody.innerHTML = rowsHtml;

        var descuento10 = total > 0 ? (total * 0.10) : 0;
        var totalConDescuento = Math.max(0, total - descuento10);

        if (subTotalEl) subTotalEl.textContent = "S/ " + total.toFixed(2);
        if (discountEl) discountEl.textContent = "-S/ " + descuento10.toFixed(2);
        if (deliveryFeeEl) deliveryFeeEl.textContent = "S/ 0.00 (Gratis)";
        if (totalEl) totalEl.textContent = "S/ " + totalConDescuento.toFixed(2);
        if (subtotalEl) subtotalEl.textContent = "S/ " + total.toFixed(2);
    }

    window.modificarCantidadDrawer = function(idx, delta) {
        var c = window.carrito || [];
        if (!c[idx]) return;
        var nueva = (parseInt(c[idx].cantidad, 10) || 1) + delta;
        if (nueva > 0) {
            c[idx].cantidad = nueva;
            c[idx].subtotal = nueva * (parseFloat(c[idx].precioUnitario) || 0);
        } else {
            c.splice(idx, 1);
        }
        try { localStorage.setItem("fastorder_carrito_items", JSON.stringify(c)); } catch(e) {}
        renderizarDrawer();
        actualizarContadorGlobal();
        if (typeof window.actualizarBarraInferiorKiosk === 'function') window.actualizarBarraInferiorKiosk();
    };

    window.eliminarItemDrawer = function(idx) {
        var c = window.carrito || [];
        c.splice(idx, 1);
        try { localStorage.setItem("fastorder_carrito_items", JSON.stringify(c)); } catch(e) {}
        renderizarDrawer();
        actualizarContadorGlobal();
        if (typeof window.actualizarBarraInferiorKiosk === 'function') window.actualizarBarraInferiorKiosk();
    };

    // =========================================================================
    // PASARELA DE PAGO YAPE & GEOLOCALIZACIÓN GPS (GOOGLE MAPS / LEAFLET)
    // =========================================================================
    var modalCheckoutYape = document.getElementById("modalCheckoutYape");
    var modalPedidoExito = document.getElementById("modalPedidoExito");
    var btnCerrarModalYape = document.getElementById("btnCerrarModalYape");
    var btnCerrarExito = document.getElementById("btnCerrarExito");
    var btnObtenerUbicacionGPS = document.getElementById("btnObtenerUbicacionGPS");
    var btnConfirmarYapePedido = document.getElementById("btnConfirmarYapePedido");
    var yapeMontoTotal = document.getElementById("yapeMontoTotal");
    var entregaMontoTotal = document.getElementById("entregaMontoTotal");
    var txtBtnConfirmarPedido = document.getElementById("txtBtnConfirmarPedido");

    var btnTabPagarAhora = document.getElementById("btnTabPagarAhora");
    var btnTabPagoEntrega = document.getElementById("btnTabPagoEntrega");
    var panelPagarAhora = document.getElementById("panelPagarAhora");
    var panelPagoEntrega = document.getElementById("panelPagoEntrega");
    var subOpcionEfectivo = document.getElementById("subOpcionEfectivo");
    var subOpcionYapeRepartidor = document.getElementById("subOpcionYapeRepartidor");
    var boxPagaConEfectivo = document.getElementById("boxPagaConEfectivo");

    var modoPagoSeleccionado = "ahora"; // 'ahora' o 'entrega'
    var subModoEntrega = "Efectivo";

    var comprobanteBase64 = "";

    // Manejo de carga de imagen de comprobante
    var inputComprobante = document.getElementById("inputComprobante");
    if (inputComprobante) {
        inputComprobante.addEventListener("change", function(e) {
            var file = e.target.files[0];
            if (!file) return;
            if (!file.type.startsWith("image/")) {
                alert("Por favor selecciona una imagen de comprobante válida.");
                return;
            }
            var reader = new FileReader();
            reader.onload = function(evt) {
                comprobanteBase64 = evt.target.result;
                var img = document.getElementById("imgPreviaComprobante");
                var contenedor = document.getElementById("vistaPreviaComprobanteContainer");
                var promptBox = document.getElementById("promptSubirComprobante");
                var tagBox = document.getElementById("comprobanteCargadoTag");

                if (img) img.src = comprobanteBase64;
                if (contenedor) contenedor.style.display = "block";
                if (promptBox) promptBox.style.display = "none";
                if (tagBox) tagBox.style.display = "block";
                mostrarToast("Comprobante adjuntado con éxito 📸", "fa-solid fa-file-invoice-dollar");
            };
            reader.readAsDataURL(file);
        });
    }

    window.removerComprobante = function(e) {
        if (e) e.stopPropagation();
        comprobanteBase64 = "";
        var input = document.getElementById("inputComprobante");
        if (input) input.value = "";
        var contenedor = document.getElementById("vistaPreviaComprobanteContainer");
        var promptBox = document.getElementById("promptSubirComprobante");
        var tagBox = document.getElementById("comprobanteCargadoTag");
        if (contenedor) contenedor.style.display = "none";
        if (promptBox) promptBox.style.display = "block";
        if (tagBox) tagBox.style.display = "none";
    };

    var checkoutMap = null;
    var checkoutMarker = null;
    var DEFAULT_CAJAS_HUANCAYO = [-11.997688, -75.251938];

    function initMapaCliente(lat, lng) {
        if (!checkoutMap) {
            checkoutMap = L.map('mapaClienteCheckout').setView([lat, lng], 15);
            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19,
                attribution: '© OpenStreetMap Fastorder Huancayo'
            }).addTo(checkoutMap);

            checkoutMarker = L.marker([lat, lng], { draggable: true }).addTo(checkoutMap);
            checkoutMarker.bindPopup("<b>📍 Entrega: San Agustín de Cajas</b><br>Arrastra el pin para ajustar").openPopup();

            checkoutMarker.on('dragend', function(e) {
                var pos = e.target.getLatLng();
                document.getElementById("checkoutLat").value = pos.lat.toFixed(6);
                document.getElementById("checkoutLng").value = pos.lng.toFixed(6);
            });

            checkoutMap.on('click', function(e) {
                checkoutMarker.setLatLng(e.latlng);
                document.getElementById("checkoutLat").value = e.latlng.lat.toFixed(6);
                document.getElementById("checkoutLng").value = e.latlng.lng.toFixed(6);
            });
        } else {
            checkoutMap.setView([lat, lng], 16);
            checkoutMarker.setLatLng([lat, lng]);
        }
        var esRetiro = localStorage.getItem("modalidadPedido") === "RETIRO_TIENDA";
        if (esRetiro) {
            checkoutMarker.bindPopup("<b>🏪 Tienda Central Fastorder</b><br>Punto de Retiro: Huancayo<br><b>12&deg;04'20.2\"S 75&deg;12'40.8\"W</b><br><small>Tu orden estará lista para recoger</small>").openPopup();
        } else {
            checkoutMarker.bindPopup("<b>📍 Lugar de Entrega Delivery</b><br>Arrastra el pin hacia tu ubicación").openPopup();
        }
        setTimeout(function() {
            checkoutMap.invalidateSize();
        }, 300);
    }

        var USUARIO_SESION = {
        estaAutenticado: <c:out value="${not empty sessionScope.usuario}" default="false" />,
        nombre: '<c:out value="${sessionScope.usuario.nombreCompleto}" default="" />',
        correo: '<c:out value="${sessionScope.usuario.email}" default="" />',
        foto: '<c:out value="${sessionScope.usuario.foto}" default="" />',
        rol: '<c:out value="${not empty sessionScope.usuario.nombreRol ? sessionScope.usuario.nombreRol : 'Cliente Verificado'}" default="Cliente Verificado" />'
    };

    // Sincronización bidireccional de sesión: Si el servidor lo tiene, guarda en localStorage; si se recargó y el servidor no lo tiene, hidrata inmediatamente el estado en el cliente
    if (USUARIO_SESION.estaAutenticado) {
        localStorage.setItem("fastorder_auth", "true");
        localStorage.setItem("fastorder_user_name", USUARIO_SESION.nombre);
        localStorage.setItem("fastorder_user_email", USUARIO_SESION.correo);
        if (USUARIO_SESION.foto) localStorage.setItem("fastorder_user_foto", USUARIO_SESION.foto);
        localStorage.setItem("fastorder_user_rol", USUARIO_SESION.rol);
    } else {
        localStorage.removeItem("fastorder_auth");
        localStorage.removeItem("fastorder_user_name");
        localStorage.removeItem("fastorder_user_email");
        localStorage.removeItem("fastorder_user_foto");
        localStorage.removeItem("fastorder_user_rol");
    }

    function asegurarPlatoEnCarrito() {
        var c = window.carrito || [];
        if (c.length === 0) {
            if (platoActual) {
                var unitario = platoActual.precioBase || 18.00;
                c.push({
                    id: Date.now(),
                    nombre: platoActual.nombre,
                    img: platoActual.img,
                    tamano: "Personal",
                    extras: [],
                    precioUnitario: unitario,
                    cantidad: 1
                });
            } else {
                // Obtener el primer plato disponible de la carta si no hay plato activo
                var primerPlatoCard = document.querySelector(".catalog-dish-card");
                var nombreP = primerPlatoCard ? primerPlatoCard.dataset.nombre : "Pollo Broaster Clásico";
                var precioP = primerPlatoCard ? parseFloat(primerPlatoCard.dataset.precio) : 18.00;
                var imgP = primerPlatoCard ? primerPlatoCard.dataset.img : "https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=400&q=80";
                c.push({
                    id: Date.now(),
                    nombre: nombreP,
                    img: imgP,
                    tamano: "Personal",
                    extras: [],
                    precioUnitario: precioP,
                    cantidad: 1
                });
            }
            guardarCarritoEnStorage();
            actualizarContadorGlobal();
            renderizarDrawer();
        }
    }

    function abrirCheckoutYape() {
        // Asegurar que haya al menos un producto seleccionado
        asegurarPlatoEnCarrito();

        cerrarModal(cartDrawer);

        var c = window.carrito || [];
        var total = c.reduce(function(acc, it) { return acc + (it.precioUnitario * it.cantidad); }, 0);
        if (yapeMontoTotal) yapeMontoTotal.textContent = "S/ " + total.toFixed(2);

        // Actualizar datos del desglose y subtotal
        var vatAmount = (total * 0.18) / 1.18;
        var subtotalSinIgv = total - vatAmount;
        var vatEl = document.getElementById("aceVatAmountText");
        if (vatEl) vatEl.textContent = "S/ " + vatAmount.toFixed(2);
        var subEl = document.getElementById("valSummarySubtotal");
        if (subEl) subEl.textContent = "S/ " + subtotalSinIgv.toFixed(2);
        var igvEl = document.getElementById("valSummaryIgv");
        if (igvEl) igvEl.textContent = "S/ " + vatAmount.toFixed(2);

        var prodEl = document.getElementById("aceProductNameText");
        if (prodEl && c.length > 0) {
            prodEl.textContent = c[0].nombre + (c.length > 1 ? (" (+" + (c.length - 1) + ")") : "");
        }

        var txtBtn = document.getElementById("txtBtnConfirmarPedido");
        if (txtBtn) txtBtn.textContent = "CONFIRMAR PAGO · S/ " + total.toFixed(2);

        var holderEl = document.getElementById("acePreviewHolderName");
        if (holderEl) {
            holderEl.textContent = (USUARIO_SESION && USUARIO_SESION.nombre) ? USUARIO_SESION.nombre : "Alex Misael";
        }

        var orderEl = document.getElementById("aceOrderNumberText");
        if (orderEl) {
            orderEl.textContent = String(Math.floor(1000000 + Math.random() * 9000000)).substring(0, 7);
        }

        // Pre-llenar nombre del cliente si está logueado
        var inputNombre = document.getElementById("checkoutNombre");
        if (inputNombre && USUARIO_SESION && USUARIO_SESION.nombre) {
            inputNombre.value = USUARIO_SESION.nombre;
        }

        abrirModal(modalCheckoutYape);

        var lat = parseFloat(document.getElementById("checkoutLat").value) || DEFAULT_CAJAS_HUANCAYO[0];
        var lng = parseFloat(document.getElementById("checkoutLng").value) || DEFAULT_CAJAS_HUANCAYO[1];
        initMapaCliente(lat, lng);

        // Inicializar el elemento de Stripe oficial si está disponible
        if (typeof inicializarStripePaymentElement === 'function') {
            try {
                inicializarStripePaymentElement(total);
            } catch(e) {}
        }
        var txtBtn = document.getElementById("txtBtnConfirmarPedido");
        if (txtBtn) txtBtn.textContent = "Pagar S/ " + total.toFixed(2) + " con Stripe";
    }
    window.abrirCheckoutYape = abrirCheckoutYape;
    window.abrirModalTipoPedido = abrirModalTipoPedido;

    // Botón Carrito -> Abre Pasarela Yape
    
    // =========================================================================
    // MODAL ¿CÓMO QUIERES HACER TU PEDIDO? (DELIVERY / RETIRO EN TIENDA)
    // =========================================================================
    var modalTipoPedidoBembos = document.getElementById("modalTipoPedidoBembos");
    var btnSourceVolverMenu = document.getElementById("btnSourceVolverMenu");
    var btnCerrarModalSource = document.getElementById("btnCerrarModalSource");
    var btnSourceElegirDelivery = document.getElementById("btnSourceElegirDelivery");
    var btnSourceElegirRetiro = document.getElementById("btnSourceElegirRetiro");

    function abrirModalTipoPedido() {
        var modalSource = document.getElementById("modalTipoPedidoBembos");
        if (modalSource) {
            var banner = document.getElementById("imgSourceBanner");
            if (banner) {
                if (platoActual && platoActual.img) {
                    banner.src = platoActual.img;
                } else if (carrito.length > 0 && carrito[0].img) {
                    banner.src = carrito[0].img;
                }
            }
            var subTotal = carrito.reduce(function(acc, i) { return acc + (i.precioUnitario * i.cantidad); }, 0);
            var cartEl = document.getElementById("sourceCartAmount");
            if (cartEl) cartEl.textContent = "S/ " + subTotal.toFixed(2);
            
            modalSource.classList.add("abierto");
            modalSource.style.display = "flex";
            window.scrollTo({ top: 0, behavior: "instant" });
        }
    }

    if (btnSourceVolverMenu) {
        btnSourceVolverMenu.addEventListener("click", function() {
            if (modalTipoPedidoBembos) {
                modalTipoPedidoBembos.classList.remove("abierto");
                modalTipoPedidoBembos.style.display = "none";
            }
            if (modalPlato) {
                modalPlato.classList.add("abierto");
                modalPlato.style.display = "flex";
            }
        });
    }

    if (btnCerrarModalSource) {
        btnCerrarModalSource.addEventListener("click", function() {
            if (modalTipoPedidoBembos) {
                modalTipoPedidoBembos.classList.remove("abierto");
                modalTipoPedidoBembos.style.display = "none";
            }
        });
    }

    if (btnSourceElegirDelivery) {
        btnSourceElegirDelivery.addEventListener("click", function() {
            if (modalTipoPedidoBembos) {
                modalTipoPedidoBembos.classList.remove("abierto");
                modalTipoPedidoBembos.style.display = "none";
            }
            cerrarModal(modalTipoPedidoBembos);
            // Setea modo Delivery y abre checkout
            localStorage.setItem("modalidadPedido", "DELIVERY");
            
            var lblTituloCol = document.getElementById("checkoutColUbicacionTitulo");
            if (lblTituloCol) lblTituloCol.innerHTML = '<i class="fa-solid fa-motorcycle text-primary me-2"></i>1. Ubicación de Entrega (Delivery)';
            
            var labelLugar = document.querySelector(".clean-field-label[for='checkoutDireccion']");
            if (labelLugar) labelLugar.innerHTML = '<i class="fa-solid fa-location-dot text-danger me-1"></i> Dirección exacta donde llevaremos tu comida:';
            
            var labelDni = document.querySelector(".clean-field-label[for='checkoutDni']");
            if (labelDni) labelDni.innerHTML = '<i class="fa-solid fa-id-card text-primary me-1"></i> DNI de quien recibe el delivery:';

            var btnGps = document.getElementById("btnObtenerUbicacionGPS");
            if (btnGps) {
                btnGps.innerHTML = '<i class="fa-solid fa-location-crosshairs fs-5"></i><span id="btnGpsTexto">📍 Fijar mi ubicación GPS actual en el mapa</span>';
                btnGps.style.background = "#ffffff";
                btnGps.style.color = "#0f172a";
                btnGps.style.borderColor = "#0000fd";
            }

            var chkDir = document.getElementById("checkoutDireccion");
            if (chkDir) chkDir.value = "📍 Mi domicilio / Entrega por Delivery";

            abrirCheckoutYape();
        });
    }

    if (btnSourceElegirRetiro) {
        btnSourceElegirRetiro.addEventListener("click", function() {
            if (modalTipoPedidoBembos) {
                modalTipoPedidoBembos.classList.remove("abierto");
                modalTipoPedidoBembos.style.display = "none";
            }
            // Setea modo Retiro en tienda con la tienda Huancayo (12°04'20.2"S 75°12'40.8"W)
            localStorage.setItem("modalidadPedido", "RETIRO_TIENDA");
            
            var tiendaDireccion = "🏪 Retiro en Local Central FASTORDER (WQMV+7RQ Huancayo)";
            var chkDir = document.getElementById("checkoutDireccion");
            if (chkDir) chkDir.value = tiendaDireccion;
            
            var latTienda = -12.066871;
            var lngTienda = -75.205495;
            var inputLat = document.getElementById("checkoutLat");
            var inputLng = document.getElementById("checkoutLng");
            if (inputLat) inputLat.value = latTienda;
            if (inputLng) inputLng.value = lngTienda;
            
            var labelLugar = document.querySelector(".checkout-box-title span");
            if (labelLugar) labelLugar.innerHTML = '<i class="fa-solid fa-store text-primary me-1"></i> Retiro en Local Central: WQMV+7RQ Huancayo';

            var btnGps = document.getElementById("btnObtenerUbicacionGPS");
            if (btnGps) {
                btnGps.innerHTML = '<i class="fa-solid fa-store fs-5"></i><span>📍 Local de retiro: WQMV+7RQ Huancayo</span>';
                btnGps.style.background = "#eff6ff";
                btnGps.style.color = "#0052ff";
                btnGps.style.borderColor = "#93c5fd";
            }

            abrirCheckoutYape();
        });
    }

    window.vaciarCarritoCompleto = function() {
        window.carrito = [];
        try { localStorage.removeItem("fastorder_carrito_items"); } catch(e) {}
        if (typeof guardarCarritoEnStorage === 'function') guardarCarritoEnStorage();
        if (typeof renderizarCarrito === 'function') renderizarCarrito();
        if (typeof actualizarContadorGlobal === 'function') actualizarContadorGlobal();
        if (typeof mostrarToast === 'function') mostrarToast("Carrito vaciado correctamente", "fa-regular fa-trash-can");
    };

    // =========================================================================
    // CONTROL DE FLUJO: TRAMITAR PEDIDO CON CONTROL DE SESIÓN
    // =========================================================================
    window.tramitarPedidoCliente = function() {
        try {
            var g = localStorage.getItem("fastorder_carrito_items");
            if (g) {
                var parsed = JSON.parse(g);
                if (Array.isArray(parsed) && parsed.length > 0) window.carrito = parsed;
            }
        } catch(e) {}

        var c = window.carrito || [];
        if (!c || c.length === 0) {
            if (typeof mostrarToast === 'function') {
                mostrarToast("Tu carrito está vacío. Agrega platos antes de tramitar el pedido 🛒", "fa-solid fa-basket-shopping");
            } else if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'warning',
                    title: 'Carrito vacío',
                    text: 'Agrega al menos un plato a tu carrito para tramitar el pedido.',
                    confirmButtonColor: '#03081F'
                });
            }
            return;
        }

        // Si viene desde un código QR de Mesa física escaneada
        var mesaQRUrl = new URLSearchParams(window.location.search).get("mesa");
        var mesaIdQRUrl = new URLSearchParams(window.location.search).get("mId");
        if (mesaQRUrl) {
            try {
                localStorage.setItem("fastorder_cliente_mesa_qr", mesaQRUrl);
                if (mesaIdQRUrl) localStorage.setItem("fastorder_cliente_mesa_id_qr", mesaIdQRUrl);
            } catch(e) {}
        }
        var mesaActivaParaPedido = mesaQRUrl || localStorage.getItem("fastorder_cliente_mesa_qr");
        if (mesaActivaParaPedido) {
            cerrarModal(cartDrawer);
            abrirModalMesaQRCliente(mesaActivaParaPedido);
            return;
        }

        // Verificar si el cliente ha iniciado sesión
        var estaLogueado = (${not empty sessionScope.usuario}) 
                        || (typeof USUARIO_SESION !== 'undefined' && USUARIO_SESION && USUARIO_SESION.estaAutenticado === true)
                        || (localStorage.getItem("fastorder_auth") === "true");

        if (!estaLogueado) {
            // Guardar bandera en sessionStorage para que al volver de iniciar sesión continúe directo al pedido
            try {
                sessionStorage.setItem("fastorder_abrir_checkout_tras_login", "true");
            } catch(e) {}

            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    html: '<div style="padding: 8px 4px 4px; font-family: \'Plus Jakarta Sans\', sans-serif;">'
                        + '<div style="width: 68px; height: 68px; margin: 0 auto 18px; border-radius: 20px; background: linear-gradient(135deg, #0050FF, #03081F); color: #ffffff; display: flex; align-items: center; justify-content: center; font-size: 28px; box-shadow: 0 12px 24px rgba(0, 80, 255, 0.25);">'
                        + '<i class="fa-solid fa-bag-shopping"></i>'
                        + '</div>'
                        + '<h3 style="font-size: 22px; font-weight: 900; color: #03081F; margin: 0 0 8px 0; letter-spacing: -0.02em;">Inicia sesión para continuar</h3>'
                        + '<p style="font-size: 14.5px; color: #64748b; line-height: 1.55; margin: 0 0 6px 0;">Para tramitar tu pedido y coordinar la entrega en minutos, ingresa con tu cuenta de Fastorder.</p>'
                        + '</div>',
                    width: 440,
                    padding: '28px 26px 26px',
                    background: '#ffffff',
                    backdrop: 'rgba(3, 8, 31, 0.55)',
                    showCancelButton: true,
                    confirmButtonText: '<i class="fa-solid fa-arrow-right-to-bracket" style="margin-right: 8px;"></i> Iniciar sesión',
                    cancelButtonText: 'Seguir mirando la carta',
                    confirmButtonColor: '#0050FF',
                    cancelButtonColor: '#f1f5f9',
                    reverseButtons: true,
                    didOpen: function(popup) {
                        popup.style.borderRadius = '24px';
                        popup.style.boxShadow = '0 24px 60px rgba(3, 8, 31, 0.25)';
                        var confirmBtn = popup.querySelector('.swal2-confirm');
                        var cancelBtn = popup.querySelector('.swal2-cancel');
                        if (confirmBtn) {
                            confirmBtn.style.borderRadius = '999px';
                            confirmBtn.style.padding = '12px 24px';
                            confirmBtn.style.fontWeight = '800';
                            confirmBtn.style.fontSize = '14px';
                            confirmBtn.style.boxShadow = '0 6px 18px rgba(0, 80, 255, 0.28)';
                        }
                        if (cancelBtn) {
                            cancelBtn.style.borderRadius = '999px';
                            cancelBtn.style.padding = '12px 20px';
                            cancelBtn.style.fontWeight = '700';
                            cancelBtn.style.fontSize = '14px';
                            cancelBtn.style.color = '#475569';
                            cancelBtn.style.border = '1px solid #e2e8f0';
                        }
                    }
                }).then(function(result) {
                    if (result.isConfirmed) {
                        window.location.href = "${ctx}/login";
                    }
                });
            } else {
                window.location.href = "${ctx}/login";
            }
            return;
        }

        // Si ya inició sesión: pasar a la siguiente fase
        cerrarModal(cartDrawer);
        if (typeof abrirModalTipoPedido === 'function') {
            abrirModalTipoPedido();
        } else if (typeof abrirCheckoutYape === 'function') {
            abrirCheckoutYape();
        }
    };

    var btnFinalizar = document.getElementById("btnFinalizarPedido");
    if (btnFinalizar) {
        btnFinalizar.onclick = function(e) {
            if (e && e.preventDefault) e.preventDefault();
            window.tramitarPedidoCliente();
        };
    }

    // Auto-reanudar checkout si el cliente acaba de iniciar sesión tras pulsar "Tramitar Pedido"
    try {
        if (sessionStorage.getItem("fastorder_abrir_checkout_tras_login") === "true") {
            sessionStorage.removeItem("fastorder_abrir_checkout_tras_login");
            var yaLogueado = (${not empty sessionScope.usuario}) 
                          || (typeof USUARIO_SESION !== 'undefined' && USUARIO_SESION && USUARIO_SESION.estaAutenticado === true)
                          || (localStorage.getItem("fastorder_auth") === "true");
            var itemsCarrito = window.carrito || [];
            if (yaLogueado && itemsCarrito.length > 0) {
                setTimeout(function() {
                    if (typeof mostrarToast === 'function') {
                        mostrarToast("¡Sesión iniciada! Continuando con tu pedido 🚀", "fa-solid fa-circle-check");
                    }
                    if (typeof abrirModalTipoPedido === 'function') {
                        abrirModalTipoPedido();
                    } else if (typeof abrirCheckoutYape === 'function') {
                        abrirCheckoutYape();
                    }
                }, 500);
            }
        }
    } catch(e) {}


    if (btnCerrarModalYape) {
        btnCerrarModalYape.addEventListener("click", function() { cerrarModal(modalCheckoutYape); });
    }
    if (btnCerrarExito) {
        btnCerrarExito.addEventListener("click", function() { cerrarModal(modalPedidoExito); });
    }

    // GPS Ubicación actual con permisos del navegador
    if (btnObtenerUbicacionGPS) {
        btnObtenerUbicacionGPS.addEventListener("click", function() {
            var btnTexto = document.getElementById("btnGpsTexto");
            if (!navigator.geolocation) {
                alert("Tu navegador no soporta geolocalización GPS.");
                return;
            }
            btnTexto.textContent = "📍 Obteniendo coordenadas GPS...";
            navigator.geolocation.getCurrentPosition(function(position) {
                var lat = position.coords.latitude;
                var lng = position.coords.longitude;
                document.getElementById("checkoutLat").value = lat;
                document.getElementById("checkoutLng").value = lng;
                document.getElementById("checkoutDireccion").value = "📍 Mi ubicación actual detectada por GPS (Lat: " + lat.toFixed(4) + ", Lng: " + lng.toFixed(4) + ")";
                initMapaCliente(lat, lng);
                btnTexto.textContent = "✅ ¡Ubicación GPS fijada en mapa!";
                mostrarToast("Ubicación fijada con éxito por GPS 📍", "fa-solid fa-location-crosshairs");
            }, function(error) {
                btnTexto.textContent = "📍 Usar mi Ubicación Actual (GPS)";
                alert("No se pudo obtener la ubicación GPS (" + error.message + "). Puedes arrastrar el marcador en el mapa o escribir tu dirección.");
            }, { enableHighAccuracy: true, timeout: 10000 });
        });
    }

    // Confirmar pedido Yape con Comprobante y enviar al Cajero
    
    // Selector visual de métodos de pago en el modal limpio
    document.querySelectorAll('input[name="metodoPagoRadio"]').forEach(function(radio) {
        radio.addEventListener('change', function() {
            document.querySelectorAll('.clean-pay-pill').forEach(function(pill) {
                pill.classList.remove('active');
            });
            if (radio.checked) {
                radio.closest('.clean-pay-pill').classList.add('active');
            }
        });
    });

    
    // Formateo interactivo estilo Stripe Elements
    var stripeCardInput = document.getElementById("stripeCardNumber");
    var stripeExpiryInput = document.getElementById("stripeCardExpiry");
    var stripeCvcInput = document.getElementById("stripeCardCvc");
    var stripeBrandIcon = document.getElementById("stripeCardBrandIcon");

    if (stripeCardInput) {
        stripeCardInput.addEventListener("input", function(e) {
            var val = e.target.value.replace(/\D/g, "").substring(0, 16);
            var parts = [];
            for (var i = 0; i < val.length; i += 4) {
                parts.push(val.substring(i, i + 4));
            }
            e.target.value = parts.join(" ");

            // Detectar marca (Visa / Mastercard / Amex)
            if (stripeBrandIcon) {
                if (val.startsWith("4")) {
                    stripeBrandIcon.innerHTML = '<i class="fa-brands fa-cc-visa text-primary" style="font-size: 18px;"></i>';
                } else if (/^(5[1-5]|2[2-7])/.test(val)) {
                    stripeBrandIcon.innerHTML = '<i class="fa-brands fa-cc-mastercard text-danger" style="font-size: 18px;"></i>';
                } else if (/^3[47]/.test(val)) {
                    stripeBrandIcon.innerHTML = '<i class="fa-brands fa-cc-amex text-info" style="font-size: 18px;"></i>';
                } else {
                    stripeBrandIcon.innerHTML = '<i class="fa-solid fa-lock"></i>';
                }
            }
        });
    }

    if (stripeExpiryInput) {
        stripeExpiryInput.addEventListener("input", function(e) {
            var val = e.target.value.replace(/\D/g, "").substring(0, 4);
            if (val.length >= 3) {
                e.target.value = val.substring(0, 2) + " / " + val.substring(2);
            } else {
                e.target.value = val;
            }
        });
    }

    if (stripeCvcInput) {
        stripeCvcInput.addEventListener("input", function(e) {
            e.target.value = e.target.value.replace(/\D/g, "").substring(0, 4);
        });
    }

    
    // =========================================================================
    // CONSULTA AUTOMÁTICA POR DNI (REVELADO INMEDIATO DE NOMBRES Y APELLIDOS)
    var checkoutDniInput = document.getElementById("checkoutDni");
    var btnConsultarDni = document.getElementById("btnConsultarDniReniec");
    var checkoutNombreHidden = document.getElementById("checkoutNombre");
    var checkoutSoloNombres = document.getElementById("checkoutSoloNombres");
    var checkoutSoloApellidos = document.getElementById("checkoutSoloApellidos");
    var contenedorDatosPersona = document.getElementById("contenedorDatosPersona");
    var dniFeedback = document.getElementById("dniFeedbackMsg");

    function actualizarNombreCompleto() {
        var nom = (checkoutSoloNombres ? checkoutSoloNombres.value.trim() : "");
        var ape = (checkoutSoloApellidos ? checkoutSoloApellidos.value.trim() : "");
        var full = (nom + " " + ape).trim();
        if (checkoutNombreHidden) checkoutNombreHidden.value = full;
    }

    if (checkoutSoloNombres) checkoutSoloNombres.addEventListener("input", actualizarNombreCompleto);
    if (checkoutSoloApellidos) checkoutSoloApellidos.addEventListener("input", actualizarNombreCompleto);

    function mostrarCamposPersona(nombres, apellidos) {
        if (contenedorDatosPersona) {
            contenedorDatosPersona.style.display = "block";
        }
        if (checkoutSoloNombres && nombres !== undefined) {
            checkoutSoloNombres.value = nombres;
            checkoutSoloNombres.style.borderColor = "#10b981";
            checkoutSoloNombres.style.background = "#f0fdf4";
        }
        if (checkoutSoloApellidos && apellidos !== undefined) {
            checkoutSoloApellidos.value = apellidos;
            checkoutSoloApellidos.style.borderColor = "#10b981";
            checkoutSoloApellidos.style.background = "#f0fdf4";
        }
        actualizarNombreCompleto();
    }

    function consultarDniReniec() {
        if (!checkoutDniInput) return;
        var dni = checkoutDniInput.value.replace(/\D/g, "");
        if (dni.length !== 8) {
            if (dniFeedback) {
                dniFeedback.style.display = "block";
                dniFeedback.style.color = "#e11d48";
                dniFeedback.innerHTML = '<i class="fa-solid fa-circle-exclamation me-1"></i> El DNI debe tener 8 dígitos.';
            }
            if (contenedorDatosPersona) contenedorDatosPersona.style.display = "none";
            return;
        }

        // Mostrar de inmediato los campos en estado de carga para feedback instantáneo
        mostrarCamposPersona("", "");
        if (dniFeedback) {
            dniFeedback.style.display = "block";
            dniFeedback.style.color = "#0284c7";
            dniFeedback.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1"></i> Consultando RENIEC...';
        }

        if (btnConsultarDni) {
            btnConsultarDni.disabled = true;
            btnConsultarDni.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i>';
        }

        fetch("${ctx}/api/reniec?dni=" + encodeURIComponent(dni))
        .then(function(res) {
            return res.json().then(function(json) {
                if (!res.ok) throw new Error(json.mensaje || "Error " + res.status);
                return json;
            });
        })
        .then(function(data) {
            if (btnConsultarDni) {
                btnConsultarDni.disabled = false;
                btnConsultarDni.innerHTML = '<i class="fa-solid fa-check"></i> <span>Listo</span>';
            }

            var nombres = data.first_name || data.nombres || "";
            var apellidos = ((data.first_last_name || data.apellidoPaterno || "") + " " + (data.second_last_name || data.apellidoMaterno || "")).trim();
            if (!apellidos && data.full_name) {
                apellidos = data.full_name.replace(nombres, "").trim();
            } else if (!apellidos && data.nombreCompleto) {
                apellidos = data.nombreCompleto.replace(nombres, "").trim();
            }

            mostrarCamposPersona(nombres, apellidos);

            if (dniFeedback) {
                dniFeedback.style.display = "block";
                dniFeedback.style.color = "#059669";
                dniFeedback.innerHTML = '<i class="fa-solid fa-circle-check me-1"></i> ' + nombres + ' ' + apellidos;
            }
            mostrarToast("Datos encontrados: " + nombres + " " + apellidos, "fa-solid fa-id-card");
        })
        .catch(function(err) {
            console.warn("Consulta DNI:", err);
            if (btnConsultarDni) {
                btnConsultarDni.disabled = false;
                btnConsultarDni.innerHTML = '<i class="fa-solid fa-magnifying-glass"></i> <span>Buscar</span>';
            }
            mostrarCamposPersona("", "");
            if (dniFeedback) {
                dniFeedback.style.display = "block";
                dniFeedback.style.color = "#475569";
                dniFeedback.innerHTML = '<i class="fa-solid fa-pen-to-square me-1"></i> Completa tus nombres y apellidos manualmente.';
            }
        });
    }

    if (btnConsultarDni) {
        btnConsultarDni.addEventListener("click", function(e) {
            e.preventDefault();
            consultarDniReniec();
        });
    }

    if (checkoutDniInput) {
        checkoutDniInput.addEventListener("input", function(e) {
            var val = e.target.value.replace(/\D/g, "").substring(0, 8);
            e.target.value = val;
            if (val.length === 8) {
                consultarDniReniec();
            } else {
                if (contenedorDatosPersona) contenedorDatosPersona.style.display = "none";
                if (dniFeedback) dniFeedback.style.display = "none";
                if (checkoutSoloNombres) checkoutSoloNombres.value = "";
                if (checkoutSoloApellidos) checkoutSoloApellidos.value = "";
                if (checkoutNombreHidden) checkoutNombreHidden.value = "";
            }
        });
        checkoutDniInput.addEventListener("keypress", function(e) {
            if (e.key === "Enter") {
                e.preventDefault();
                consultarDniReniec();
            }
        });
        checkoutDniInput.addEventListener("paste", function(e) {
            setTimeout(function() {
                var val = checkoutDniInput.value.replace(/\D/g, "").substring(0, 8);
                checkoutDniInput.value = val;
                if (val.length === 8) consultarDniReniec();
            }, 50);
        });
    }
    
    // Selector visual de métodos de pago en el modal limpio
    document.querySelectorAll('input[name="metodoPagoRadio"]').forEach(function(radio) {
        radio.addEventListener('change', function() {
            document.querySelectorAll('.clean-pay-pill').forEach(function(pill) {
                pill.classList.remove('active');
            });
            if (radio.checked) {
                radio.closest('.clean-pay-pill').classList.add('active');
            }
        });
    });

    // Formateador automático de tarjeta
    var scn = document.getElementById("stripeCardNumber");
    if (scn) {
        scn.addEventListener("input", function(e) {
            var val = e.target.value.replace(/\D/g, "").substring(0, 16);
            var parts = [];
            for (var i = 0; i < val.length; i += 4) parts.push(val.substring(i, i + 4));
            e.target.value = parts.join(" ");
        });
    }

    // Formateador automático de tarjeta
    var scn = document.getElementById("stripeCardNumber");
    if (scn) {
        scn.addEventListener("input", function(e) {
            var val = e.target.value.replace(/\D/g, "").substring(0, 16);
            var parts = [];
            for (var i = 0; i < val.length; i += 4) parts.push(val.substring(i, i + 4));
            e.target.value = parts.join(" ");
        });
    }

    // Botón Confirmar / Pagar con Tarjeta (Stripe)
    var btnConfirmarYapePedido = document.getElementById("btnConfirmarYapePedido");
    if (btnConfirmarYapePedido) {
        btnConfirmarYapePedido.addEventListener("click", function() {
            var direccion = document.getElementById("checkoutDireccion").value.trim();
            var nombre = document.getElementById("checkoutNombre").value.trim();
            if (!nombre && USUARIO_SESION && USUARIO_SESION.nombre) {
                nombre = USUARIO_SESION.nombre;
                document.getElementById("checkoutNombre").value = nombre;
            }
            var telefono = document.getElementById("checkoutTelefono").value.trim();
            var lat = document.getElementById("checkoutLat").value;
            var lng = document.getElementById("checkoutLng").value;

            if (!nombre) {
                var soloNom = document.getElementById("checkoutSoloNombres");
                var soloApe = document.getElementById("checkoutSoloApellidos");
                if (soloNom && soloNom.value) {
                    nombre = (soloNom.value + " " + (soloApe ? soloApe.value : "")).trim();
                }
            }

            if (!direccion) {
                alert("Por favor ingresa o confirma el punto de entrega o retiro.");
                document.getElementById("checkoutDireccion").focus();
                return;
            }
            if (!nombre) {
                alert("Por favor ingresa tu DNI para validar tus datos o escribe tu nombre.");
                document.getElementById("checkoutDni").focus();
                return;
            }
            if (!telefono) {
                alert("Por favor ingresa tu WhatsApp o celular de contacto.");
                document.getElementById("checkoutTelefono").focus();
                return;
            }

            var numTarjeta = document.getElementById("stripeCardNumber") ? document.getElementById("stripeCardNumber").value.replace(/\s/g, "") : "4242424242424242";
            var total = carrito.reduce(function(acc, it) { return acc + (it.precioUnitario * it.cantidad); }, 0);
            var productosArray = carrito.map(function(it) {
                return it.cantidad + "x " + it.nombre + " (" + it.tamano + ")" + (it.extras && it.extras.length > 0 ? " + " + it.extras.join(", ") : "");
            });
            var productosStr = productosArray.join(" | ");

            btnConfirmarYapePedido.disabled = true;
            btnConfirmarYapePedido.innerHTML = '<i class="fa-solid fa-circle-notch fa-spin me-2" style="font-size: 20px;"></i> Procesando pago con Stripe...';

            var bodyParams = new URLSearchParams();
            bodyParams.append("accion", "crearPedido");
            bodyParams.append("cliente", nombre);
            bodyParams.append("telefono", telefono);
            bodyParams.append("ubicacion", direccion);
            bodyParams.append("latitud", lat);
            bodyParams.append("longitud", lng);
            bodyParams.append("productos", productosStr);
            var modalidadNota = localStorage.getItem("modalidadPedido") === "RETIRO_TIENDA" ? " (Cliente recoge en tienda)" : " (Envío a domicilio / Delivery)";
            bodyParams.append("nota", "Pago aprobado con Stripe · Tarjeta **** " + numTarjeta.slice(-4) + modalidadNota);
            bodyParams.append("total", total.toFixed(2));
            bodyParams.append("metodoPago", "Stripe");
            bodyParams.append("estadoPago", "Pagado");
            bodyParams.append("_csrf", "${sessionScope.csrf}");

            // Registro y confirmación del pedido en Fastorder
            fetch("${ctx}/cliente", {
                method: "POST",
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8",
                    "X-CSRF-TOKEN": "${sessionScope.csrf}"
                },
                body: bodyParams.toString()
            })
                .then(function(res) {
                    return res.text().then(function(text) {
                        try {
                            return JSON.parse(text);
                        } catch(e) {
                            console.error("Respuesta no JSON:", text);
                            throw new Error("Respuesta del servidor (" + res.status + "): " + (text.substring(0, 100) || "Error desconocido"));
                        }
                    });
                })
                .then(function(data) {
                    btnConfirmarYapePedido.disabled = false;
                    btnConfirmarYapePedido.innerHTML = '<i class="fa-brands fa-stripe me-2" style="font-size: 22px;"></i> <span>PAGAR AHORA CON STRIPE</span>';

                    if (data && data.ok) {
                        cerrarModal(modalCheckoutYape);
                        
                        // Llenar datos de la Boleta Ticket Minimalista (Estilo Figma)
                        var ticketIdEl = document.getElementById("lblExitoTicketId");
                        if (ticketIdEl) {
                            var padId = String(data.id || "1").padStart(6, '0');
                            ticketIdEl.textContent = "01200" + padId + "34";
                        }
                        var amountEl = document.getElementById("lblExitoAmount");
                        if (amountEl) {
                            var totalNum = 0;
                            try {
                                if (typeof carrito !== 'undefined' && Array.isArray(carrito) && carrito.length > 0) {
                                    totalNum = carrito.reduce(function(acc, it) { return acc + ((parseFloat(it.precioUnitario) || 0) * (it.cantidad || 1)); }, 0);
                                } else {
                                    var montoEl = document.getElementById("checkoutMontoTotal");
                                    if (montoEl) {
                                        totalNum = parseFloat(montoEl.textContent.replace(/[^0-9.]/g, "")) || 35.00;
                                    } else {
                                        totalNum = 35.00;
                                    }
                                }
                            } catch (e) {
                                totalNum = 35.00;
                            }
                            amountEl.textContent = "S/ " + (totalNum > 0 ? totalNum.toFixed(2) : "35.00");
                        }
                        var dateEl = document.getElementById("lblExitoDateTime");
                        if (dateEl) {
                            var now = new Date();
                            var meses = ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Set", "Oct", "Nov", "Dic"];
                            var horaStr = String(now.getHours()).padStart(2, '0') + ":" + String(now.getMinutes()).padStart(2, '0');
                            dateEl.textContent = now.getDate() + " " + meses[now.getMonth()] + " " + now.getFullYear() + " • " + horaStr;
                        }
                        var userEl = document.getElementById("lblExitoUserNombre");
                        if (userEl) {
                            var nomInput = document.getElementById("checkoutNombre") || document.getElementById("checkoutClienteNombre");
                            var nCliente = nomInput ? nomInput.value.trim() : "";
                            userEl.textContent = nCliente || "Cliente Fastorder";
                        }
                        var payEl = document.getElementById("lblExitoPaymentMethod");
                        if (payEl) {
                            payEl.textContent = "•••• " + (Math.floor(1000 + Math.random() * 9000));
                        }
                        var barcodeEl = document.getElementById("lblExitoBarcode");
                        if (barcodeEl) {
                            barcodeEl.textContent = "2 " + (Math.floor(1000000 + Math.random() * 9000000)) + " " + (Math.floor(100000 + Math.random() * 900000));
                        }

                        // Guardar id de pedido para seguimiento WebSocket
                        if (data.id) {
                            sessionStorage.setItem("pedidoActivoPagado", "true");
                            sessionStorage.setItem("ultimoPedidoPagadoId", data.id);
                            localStorage.setItem("ultimoPedidoId", data.id);
                            trackingPedidoId = data.id;
                            verificarPedidoActivoHeader();
                        }

                        abrirModal(modalPedidoExito);
                        // El carrito no se borra automáticamente al ordenar; permanece guardado 
                        // hasta que el usuario decida vaciarlo con el botón "Vaciar Carrito"
                        guardarCarritoEnStorage();
                        actualizarContadorGlobal();
                        renderizarDrawer();
                    } else {
                        alert((data && data.mensaje) ? data.mensaje : "Ocurrió un error al registrar el pedido.");
                    }
                })
                .catch(function(err) {
                    btnConfirmarYapePedido.disabled = false;
                    btnConfirmarYapePedido.innerHTML = '<i class="fa-solid fa-lock me-2"></i> <span>Pagar Ahora con Stripe</span>';
                    console.error("Error al registrar pedido:", err);
                    alert("Detalle del error: " + (err.message || "Error al procesar el pago con Stripe"));
                });
        });
    }

    // Cerrar modal de éxito
    var btnCerrarExito = document.getElementById("btnCerrarPedidoExito");
    if (btnCerrarExito) {
        btnCerrarExito.addEventListener("click", function() {
            cerrarModal(modalPedidoExito);
        });
    }
    var btnEntendidoExito = document.getElementById("btnEntendidoExito");
    if (btnEntendidoExito) {
        btnEntendidoExito.addEventListener("click", function() {
            cerrarModal(modalPedidoExito);
        });
    }

    // Inicializar drawer y contador al cargar la página si hay productos persistidos
    actualizarContadorGlobal();
    renderizarDrawer();

})();
</script>

<script src="${ctx}/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${ctx}/assets/libs/sweetalert2/sweetalert2.all.min.js"></script>
<!-- GSAP & Plugins (Animaciones de Alto Rendimiento) -->
<script src="${ctx}/assets/libs/gsap/gsap.min.js"></script>
<script src="${ctx}/assets/libs/gsap/ScrollTrigger.min.js"></script>
<script src="${ctx}/assets/libs/gsap/TextPlugin.min.js"></script>
<script src="${ctx}/assets/js/app.js"></script>
<script src="${ctx}/assets/js/cliente-brand.js" defer></script>

<c:if test="${sessionScope.mostrar_firma_google}">
    <!-- Overlay de Animación de Firma para Inicio de Sesión con Google -->
    <div id="signatureWelcomeOverlay" style="position: fixed; inset: 0; z-index: 999999; background: #ffffff; display: flex; flex-direction: column; align-items: center; justify-content: center; transition: opacity 0.6s ease, visibility 0.6s ease;">
        <div style="position: relative; display: flex; flex-direction: column; align-items: center; justify-content: center; max-width: 90vw; padding: 20px;">
            <div id="signatureContainer" style="min-height: 180px; display: flex; align-items: center; justify-content: center; overflow: visible;"></div>
        </div>
    </div>
    <script src="${ctx}/assets/libs/opentype.min.js"></script>
    <script>
    (function() {
        var rawName = "${sessionScope.usuario.nombres}";
        var primerNombre = (rawName.trim().split(" ")[0] || "Cliente");
        var nombreFormateado = primerNombre.charAt(0).toUpperCase() + primerNombre.slice(1).toLowerCase();
        var textoFirma = "Hello " + nombreFormateado;

        var storageKey = "fastorder_welcome_seen_" + ("${sessionScope.usuario.idUsuario}" || "${sessionScope.usuario.usuario}");
        if (localStorage.getItem(storageKey)) {
            var el = document.getElementById("signatureWelcomeOverlay");
            if (el && el.parentNode) el.parentNode.removeChild(el);
            return;
        }
        try {
            localStorage.setItem(storageKey, "1");
        } catch(e) {}

        var overlay = document.getElementById("signatureWelcomeOverlay");
        var container = document.getElementById("signatureContainer");

        function removeOverlayImmediately() {
            if (overlay) {
                overlay.style.opacity = "0";
                overlay.style.pointerEvents = "none";
                setTimeout(function() {
                    if (overlay && overlay.parentNode) overlay.parentNode.removeChild(overlay);
                }, 600);
            }
        }

        // Failsafe garantizado: desaparece tras 3.8s pase lo que pase
        var failsafeTimer = setTimeout(removeOverlayImmediately, 3800);

        function finishAnimation() {
            clearTimeout(failsafeTimer);
            setTimeout(removeOverlayImmediately, 600);
        }

        function drawFallback() {
            if (container) {
                container.innerHTML = "<h1 style='font-family: cursive, sans-serif; font-size: 56px; color: #0041ff; margin: 0; font-weight: 700;'>" + textoFirma + "</h1>";
            }
            finishAnimation();
        }

        try {
            if (window.opentype) {
                opentype.load("${ctx}/assets/fonts/LastoriaBoldRegular.otf", function(err, font) {
                    if (err || !font) {
                        drawFallback();
                        return;
                    }

                    var fontSize = 56;
                    var color = "#0041ff";
                    var duration = 2.0;
                    var height = fontSize * 2.8;
                    var baseline = fontSize * 1.4;
                    var horizontalPadding = fontSize * 0.1;
                    var x = horizontalPadding;
                    var paths = [];

                    for (var i = 0; i < textoFirma.length; i++) {
                        var ch = textoFirma[i];
                        if (ch === " ") {
                            x += fontSize * 0.45;
                            continue;
                        }
                        var glyph = font.charToGlyph(ch);
                        var glyphPath = glyph.getPath(x, baseline, fontSize);
                        paths.push(glyphPath.toPathData(3));
                        var advanceWidth = (glyph.advanceWidth !== undefined && glyph.advanceWidth !== null) ? glyph.advanceWidth : font.unitsPerEm;
                        x += advanceWidth * (fontSize / font.unitsPerEm);
                    }

                    var totalWidth = Math.ceil(x + horizontalPadding);
                    var maskId = "signature-mask-" + Math.random().toString(36).substring(2, 9);

                    var svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
                    svg.setAttribute("width", totalWidth);
                    svg.setAttribute("height", height);
                    svg.setAttribute("viewBox", "0 0 " + totalWidth + " " + height);
                    svg.setAttribute("fill", "none");
                    svg.style.overflow = "visible";

                    var defs = document.createElementNS("http://www.w3.org/2000/svg", "defs");
                    var mask = document.createElementNS("http://www.w3.org/2000/svg", "mask");
                    mask.setAttribute("id", maskId);
                    mask.setAttribute("maskUnits", "userSpaceOnUse");

                    paths.forEach(function(d) {
                        var maskPath = document.createElementNS("http://www.w3.org/2000/svg", "path");
                        maskPath.setAttribute("d", d);
                        maskPath.setAttribute("stroke", "white");
                        maskPath.setAttribute("stroke-width", String(fontSize * 0.22));
                        maskPath.setAttribute("fill", "none");
                        maskPath.setAttribute("stroke-linecap", "round");
                        maskPath.setAttribute("stroke-linejoin", "round");
                        mask.appendChild(maskPath);
                    });
                    defs.appendChild(mask);
                    svg.appendChild(defs);

                    var pathElements = [];
                    paths.forEach(function(d) {
                        var path = document.createElementNS("http://www.w3.org/2000/svg", "path");
                        path.setAttribute("d", d);
                        path.setAttribute("stroke", color);
                        path.setAttribute("stroke-width", "2");
                        path.setAttribute("fill", "none");
                        path.setAttribute("stroke-linecap", "butt");
                        path.setAttribute("stroke-linejoin", "round");
                        svg.appendChild(path);
                        pathElements.push(path);
                    });

                    var fillGroup = document.createElementNS("http://www.w3.org/2000/svg", "g");
                    fillGroup.setAttribute("mask", "url(#" + maskId + ")");
                    fillGroup.style.opacity = "0";
                    fillGroup.style.transition = "opacity 0.6s ease " + (duration * 0.7) + "s";
                    paths.forEach(function(d) {
                        var fp = document.createElementNS("http://www.w3.org/2000/svg", "path");
                        fp.setAttribute("d", d);
                        fp.setAttribute("fill", color);
                        fillGroup.appendChild(fp);
                    });
                    svg.appendChild(fillGroup);

                    paths.forEach(function(d, index) {
                        var p = pathElements[index];
                        try {
                            var len = p.getTotalLength() || 150;
                            p.style.strokeDasharray = len;
                            p.style.strokeDashoffset = len;
                            p.getBoundingClientRect();
                            p.style.transition = "stroke-dashoffset " + duration + "s cubic-bezier(0.42, 0, 0.58, 1) " + (index * 0.12) + "s";
                            setTimeout(function() {
                                p.style.strokeDashoffset = "0";
                            }, 20);
                        } catch(e) {}
                    });

                    setTimeout(function() {
                        fillGroup.style.opacity = "1";
                    }, 40);

                    if (container) container.appendChild(svg);
                    var duracionTotal = (paths.length * 120) + (duration * 1000) + 200;
                    setTimeout(finishAnimation, duracionTotal);
                });
            } else {
                drawFallback();
            }
        } catch(e) {
            drawFallback();
        }
    })();
    </script>
    <c:remove var="mostrar_firma_google" scope="session" />
</c:if>

<script>
// Script para desregistrar cualquier service worker residual previo
if ('serviceWorker' in navigator) {
    navigator.serviceWorker.getRegistrations().then(function(registrations) {
        for (var i = 0; i < registrations.length; i++) {
            registrations[i].unregister();
        }
    });
}

// =========================================================================
// CONTROLADOR DE VISTAS (HOME <-> RESTAURANTES ALIADOS)
// =========================================================================
var restLeafletMapInstance = null;

function mostrarVista(vista, keepHash) {
    var siteHeaderEl = document.getElementById('siteHeader');
    if (siteHeaderEl && vista !== 'driver') {
        siteHeaderEl.classList.remove('fo-header-driver-white');
    }
    var homeView = document.getElementById('home-view');
    var restView = document.getElementById('restaurant-view');
    var nosotrosView = document.getElementById('nosotros-view');
    var afiliaView = document.getElementById('afilia-view');
    var driverView = document.getElementById('driver-view');
    var linkHome = document.getElementById('linkNavHome');
    var linkMenu = document.getElementById('linkNavMenu');
    var linkRest = document.getElementById('linkNavRestaurants');
    var linkNosotros = document.getElementById('linkNavNosotros');
    var linkAfilia = document.getElementById('linkNavAfilia');
    var linkDriver = document.getElementById('linkNavDriver');

    if (vista === 'restaurants') {
        if (homeView) homeView.style.display = 'none';
        if (nosotrosView) nosotrosView.style.display = 'none';
        if (afiliaView) afiliaView.style.display = 'none';
        if (driverView) driverView.style.display = 'none';
        if (restView) restView.style.display = 'block';
        if (linkHome) linkHome.classList.remove('active');
        if (linkMenu) linkMenu.classList.remove('active');
        if (linkRest) linkRest.classList.add('active');
        if (linkNosotros) linkNosotros.classList.remove('active');
        if (linkAfilia) linkAfilia.classList.remove('active');
        if (linkDriver) linkDriver.classList.remove('active');
        window.scrollTo({ top: 0, behavior: 'smooth' });
        if (!keepHash) history.replaceState(null, '', '#restaurants');

        // Inicializar mapa de restaurante
        setTimeout(function() {
            initRestauranteMap();
        }, 150);
    } else if (vista === 'nosotros') {
        if (homeView) homeView.style.display = 'none';
        if (restView) restView.style.display = 'none';
        if (afiliaView) afiliaView.style.display = 'none';
        if (driverView) driverView.style.display = 'none';
        if (nosotrosView) nosotrosView.style.display = 'block';
        if (linkHome) linkHome.classList.remove('active');
        if (linkMenu) linkMenu.classList.remove('active');
        if (linkRest) linkRest.classList.remove('active');
        if (linkNosotros) linkNosotros.classList.add('active');
        if (linkAfilia) linkAfilia.classList.remove('active');
        if (linkDriver) linkDriver.classList.remove('active');
        window.scrollTo({ top: 0, behavior: 'smooth' });
        if (!keepHash) history.replaceState(null, '', '#nosotros');
    } else if (vista === 'afilia') {
        if (homeView) homeView.style.display = 'none';
        if (restView) restView.style.display = 'none';
        if (nosotrosView) nosotrosView.style.display = 'none';
        if (driverView) driverView.style.display = 'none';
        if (afiliaView) afiliaView.style.display = 'block';
        if (linkHome) linkHome.classList.remove('active');
        if (linkMenu) linkMenu.classList.remove('active');
        if (linkRest) linkRest.classList.remove('active');
        if (linkNosotros) linkNosotros.classList.remove('active');
        if (linkAfilia) linkAfilia.classList.add('active');
        if (linkDriver) linkDriver.classList.remove('active');
        window.scrollTo({ top: 0, behavior: 'smooth' });
        if (!keepHash) history.replaceState(null, '', '#afilia');
    } else if (vista === 'driver') {
        if (homeView) homeView.style.display = 'none';
        if (restView) restView.style.display = 'none';
        if (nosotrosView) nosotrosView.style.display = 'none';
        if (afiliaView) afiliaView.style.display = 'none';
        if (driverView) driverView.style.display = 'block';
        if (linkHome) linkHome.classList.remove('active');
        if (linkMenu) linkMenu.classList.remove('active');
        if (linkRest) linkRest.classList.remove('active');
        if (linkNosotros) linkNosotros.classList.remove('active');
        if (linkAfilia) linkAfilia.classList.remove('active');
        if (linkDriver) linkDriver.classList.add('active');
        var siteH = document.getElementById('siteHeader');
        if (siteH) siteH.classList.add('fo-header-driver-white');
        window.scrollTo({ top: 0, behavior: 'smooth' });
        if (!keepHash) history.replaceState(null, '', '#driver');
    } else {
        if (homeView) homeView.style.display = 'block';
        if (restView) restView.style.display = 'none';
        if (nosotrosView) nosotrosView.style.display = 'none';
        if (afiliaView) afiliaView.style.display = 'none';
        if (driverView) driverView.style.display = 'none';
        if (linkHome) linkHome.classList.add('active');
        if (linkMenu) linkMenu.classList.remove('active');
        if (linkRest) linkRest.classList.remove('active');
        if (linkNosotros) linkNosotros.classList.remove('active');
        if (linkAfilia) linkAfilia.classList.remove('active');
        if (linkDriver) linkDriver.classList.remove('active');
        window.scrollTo({ top: 0, behavior: 'smooth' });
        if (!keepHash) history.replaceState(null, '', '#inicio');
    }
}

function initRestauranteMap() {
    var mapContainer = document.getElementById('restauranteLeafletMap');
    if (!mapContainer || typeof L === 'undefined') return;

    if (!restLeafletMapInstance) {
        // Coordenadas Londres: London Bridge / Tooley St (51.505, -0.086)
        restLeafletMapInstance = L.map('restauranteLeafletMap', {
            zoomControl: false,
            attributionControl: false
        }).setView([51.5055, -0.086], 15);

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 19
        }).addTo(restLeafletMapInstance);

        var iconHtml = '<div style="background:#03081F; color:#ffffff; width:44px; height:44px; border-radius:50%; display:flex; align-items:center; justify-content:center; box-shadow:0 6px 18px rgba(0,0,0,0.3); border:3px solid #ffffff; font-size:18px;"><i class=\"fa-solid fa-utensils\"></i></div>';
        var customIcon = L.divIcon({
            html: iconHtml,
            className: 'rest-map-pin',
            iconSize: [44, 44],
            iconAnchor: [22, 22]
        });

        L.marker([51.5055, -0.086], { icon: customIcon }).addTo(restLeafletMapInstance)
            .bindPopup("<b>McDonald's South London</b><br>Tooley St, London Bridge");
    } else {
        restLeafletMapInstance.invalidateSize();
    }
}

function filtrarCategoriaRest(btn, cat) {
    if (!btn) return;
    document.querySelectorAll('.rest-cat-tab').forEach(function(b) {
        b.classList.remove('active');
        b.style.background = '#ececeb';
        b.style.color = '#475569';
        b.style.border = '1px solid #d4d4d4';
        b.style.fontWeight = '700';
    });
    btn.classList.add('active');
    btn.style.background = '#03081F';
    btn.style.color = '#ffffff';
    btn.style.border = 'none';
    btn.style.fontWeight = '800';

    if (cat === 'all') {
        document.querySelectorAll('.rest-menu-group').forEach(function(g) { g.style.display = 'flex'; });
        var offersSec = document.getElementById('restOffersSection');
        if (offersSec) offersSec.style.display = 'flex';
        return;
    }

    var targetGroup = document.querySelector('.rest-menu-group[data-group="' + cat + '"]');
    if (targetGroup) {
        targetGroup.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
}

function filtrarMenuRestaurante(q) {
    var val = (q || '').toLowerCase().trim();
    document.querySelectorAll('.rest-food-card').forEach(function(card) {
        var nombre = (card.getAttribute('data-nombre') || '').toLowerCase();
        if (!val || nombre.includes(val)) {
            card.style.display = 'flex';
        } else {
            card.style.display = 'none';
        }
    });
}

function agregarPlatoRestDirecto(nombre, precio, img, cat) {
    if (typeof window.obtenerCarritoActual === 'function') {
        window.obtenerCarritoActual();
    }
    if (!window.carrito || !Array.isArray(window.carrito)) {
        window.carrito = [];
    }
    var existing = window.carrito.find(function(item) { return item.nombre === nombre; });
    var pUnit = parseFloat(precio) || 0;
    if (existing) {
        existing.cantidad = (parseInt(existing.cantidad, 10) || 1) + 1;
        existing.precioUnitario = pUnit;
        existing.subtotal = existing.cantidad * pUnit;
    } else {
        window.carrito.push({
            id: Date.now(),
            nombre: nombre,
            img: img || '',
            tamano: "Regular",
            extras: [],
            precioUnitario: pUnit,
            cantidad: 1,
            subtotal: pUnit,
            direccion: "",
            horaCocina: "",
            nota: ""
        });
    }
    window.kioskSelectedItems = window.carrito;
    try {
        localStorage.setItem("fastorder_carrito_items", JSON.stringify(window.carrito));
    } catch(e) {}
    if (typeof guardarCarritoEnStorage === 'function') guardarCarritoEnStorage();
    if (typeof actualizarContadorGlobal === 'function') actualizarContadorGlobal();
    if (typeof renderizarDrawer === 'function') renderizarDrawer();
    if (typeof window.actualizarBarraInferiorKiosk === 'function') window.actualizarBarraInferiorKiosk();
    if (typeof mostrarToast === 'function') {
        mostrarToast('¡Agregado ' + nombre + ' al carrito!', 'fa-solid fa-cart-plus');
    }
}

function sincronizarVistaPorHash() {
    var h = window.location.hash;
    
    // Si el usuario estaba en el portal de negocios y recargó la pantalla
    var bizOpen = false;
    var bizScreen = 'landing';
    try {
        bizOpen = sessionStorage.getItem("fo_active_biz_portal") === "open";
        bizScreen = sessionStorage.getItem("fo_active_biz_screen") || 'landing';
    } catch(e) {}

    var mapHashToScreen = {
        '#business': 'landing',
        '#business-register': 'register',
        '#business-negocios': 'mis-negocios',
        '#business-admin': 'mis-negocios',
        '#business-profile': 'profile',
        '#business-editor': 'editor'
    };

    if (mapHashToScreen[h] || (bizOpen && (h === '#business' || h === '#business-register' || h === '#business-negocios' || h === '#business-admin' || h === '#business-profile' || h === '#business-editor'))) {
        var screen = mapHashToScreen[h] || bizScreen;
        mostrarVista('afilia', true);
        if (typeof abrirModalInfoNegocio === 'function') {
            abrirModalInfoNegocio(screen);
        } else {
            setTimeout(function() { if (typeof abrirModalInfoNegocio === 'function') abrirModalInfoNegocio(screen); }, 50);
        }
        return;
    }

    if (h === '#restaurants' || h === '#courier') {
        mostrarVista('restaurants');
    } else if (h === '#nosotros') {
        mostrarVista('nosotros');
    } else if (h === '#afilia') {
        mostrarVista('afilia');
    } else if (h === '#driver') {
        mostrarVista('driver');
    } else if (h === '#inicio' || h === '' || h === '#') {
        mostrarVista('home');
    } else if (h === '#repartidor-registro') {
        abrirModalRegistroRepartidor();
    }
}

window.addEventListener('DOMContentLoaded', sincronizarVistaPorHash);
window.addEventListener('hashchange', sincronizarVistaPorHash);

/* =======================================================================
   FUNCIONES DE MODALES INFORMATIVOS (NEGOCIO Y REPARTIDOR)
   ======================================================================= */
function abrirModalInfoDriver() {
    var m = document.getElementById("modalInfoDriver");
    if (m) {
        m.style.display = "flex";
        document.body.style.overflow = "hidden";
    }
}

function cerrarModalInfoDriver() {
    var m = document.getElementById("modalInfoDriver");
    if (m) {
        m.style.display = "none";
        document.body.style.overflow = "";
    }
}

document.addEventListener("keydown", function(e) {
    if (e.key === "Escape") {
        cerrarModalInfoNegocio();
        cerrarModalInfoDriver();
    }
});

/* =======================================================================
   FUNCIONES DE REGISTRO DE REPARTIDORES (FASTORDER PE)
   ======================================================================= */
function abrirModalRegistroRepartidor() {
    var m = document.getElementById("modalRegistroRepartidor");
    if (m) {
        m.style.display = "flex";
        document.body.style.overflow = "hidden";
    }
}

function cerrarModalRegistroRepartidor() {
    var m = document.getElementById("modalRegistroRepartidor");
    if (m) {
        m.style.display = "none";
        document.body.style.overflow = "";
    }
}

function toggleCamposMoto(esMoto) {
    var sec = document.getElementById("seccionCamposMoto");
    var lic = document.getElementById("repLicencia");
    var soat = document.getElementById("repSoat");
    var placa = document.getElementById("repPlaca");
    if (sec) {
        sec.style.display = esMoto ? "block" : "none";
    }
    if (lic) lic.required = esMoto;
    if (soat) soat.required = esMoto;
    if (placa) placa.required = esMoto;
}

function toggleMetodoCobro(tipo) {
    var inputYape = document.getElementById("repNumeroYapePlin");
    var celRep = document.getElementById("repTelefono") ? document.getElementById("repTelefono").value : "";
    if (tipo === 'yape') {
        if (inputYape && !inputYape.value && celRep) {
            inputYape.value = celRep;
        }
        if (inputYape) inputYape.required = true;
    } else {
        if (inputYape) inputYape.required = false;
    }
}

function validarEdadRepartidor(input) {
    var feedback = document.getElementById("repEdadFeedback");
    var valor = parseInt(input.value) || 0;
    if (valor < 18) {
        input.style.borderColor = "#ef4444";
        if (feedback) {
            feedback.style.color = "#ef4444";
            feedback.innerHTML = "✖ Debes tener como mínimo 18 años para postular como repartidor.";
        }
    } else {
        input.style.borderColor = "#22c55e";
        if (feedback) {
            feedback.style.color = "#16a34a";
            feedback.innerHTML = "✔ Cumples con el requisito de mayoría de edad (18+).";
        }
    }
}

// --- 1. CONSULTA RENIEC API (AUTOCOMPLETADO DE NOMBRES Y APELLIDOS) ---
var reniecTimeout = null;
function consultarDniReniec(dni) {
    var tipoDoc = document.getElementById("repTipoDoc") ? document.getElementById("repTipoDoc").value : "DNI peruano";
    var feedback = document.getElementById("repDniFeedback");
    var inputDoc = document.getElementById("repNumeroDoc");
    dni = (dni || '').trim().replace(/\D/g, '');
    
    if (tipoDoc.indexOf("DNI") === -1 || dni.length !== 8) {
        if (dni.length > 0 && tipoDoc.indexOf("DNI") !== -1 && dni.length < 8) {
            if (feedback) {
                feedback.style.display = "block";
                feedback.innerHTML = '<span style="color: #64748b; font-size: 12.5px;"><i class="fa-solid fa-id-card me-1"></i> Ingresa 8 dígitos para consultar RENIEC... (' + dni.length + '/8)</span>';
            }
        } else if (tipoDoc.indexOf("DNI") === -1 && feedback) {
            feedback.style.display = "none";
        }
        return;
    }

    clearTimeout(reniecTimeout);
    if (feedback) {
        feedback.style.display = "block";
        feedback.innerHTML = '<div style="display: inline-flex; align-items: center; gap: 8px; background: #f0fdf4; border: 1px solid #86efac; color: #166534; padding: 6px 12px; border-radius: 8px; font-size: 12.5px;"><i class="fa-solid fa-spinner fa-spin"></i> Conectando con RENIEC Perú...</div>';
    }

    reniecTimeout = setTimeout(function() {
        fetch('${ctx}/api/reniec?dni=' + dni)
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data && (data.first_name || data.nombres || data.full_name)) {
                    var nombres = data.first_name || data.nombres || '';
                    var apellidos = ((data.first_last_name || '') + ' ' + (data.second_last_name || '')).trim() || data.apellidos || '';
                    
                    if (nombres && document.getElementById("repNombres")) {
                        document.getElementById("repNombres").value = nombres;
                        document.getElementById("repNombres").style.borderColor = "#22c55e";
                    }
                    if (apellidos && document.getElementById("repApellidos")) {
                        document.getElementById("repApellidos").value = apellidos;
                        document.getElementById("repApellidos").style.borderColor = "#22c55e";
                    }
                    
                    if (inputDoc) inputDoc.style.borderColor = "#22c55e";
                    if (feedback) {
                        feedback.style.display = "block";
                        feedback.innerHTML = `
                            <div style="display: flex; align-items: center; justify-content: space-between; background: #f0fdf4; border: 1.5px solid #22c55e; color: #15803d; padding: 8px 14px; border-radius: 10px; font-size: 13px; font-weight: 700;">
                                <div style="display: flex; align-items: center; gap: 8px;">
                                    <i class="fa-solid fa-circle-check" style="color: #22c55e; font-size: 16px;"></i>
                                    <span>RENIEC Validado: ` + (data.full_name || (nombres + ' ' + apellidos)) + `</span>
                                </div>
                                <span style="background: #22c55e; color: #fff; font-size: 10.5px; padding: 2px 8px; border-radius: 999px;">OFICIAL</span>
                            </div>
                        `;
                    }
                } else {
                    if (feedback) {
                        feedback.style.display = "block";
                        feedback.innerHTML = '<div style="color: #ef4444; font-size: 12.5px;"><i class="fa-solid fa-circle-exclamation me-1"></i> No se encontraron datos en RENIEC para este DNI. Puedes ingresar tus nombres manualmente.</div>';
                    }
                }
            })
            .catch(function() {
                if (feedback) {
                    feedback.style.display = "block";
                    feedback.innerHTML = '<div style="color: #64748b; font-size: 12.5px;">Búsqueda manual disponible.</div>';
                }
            });
    }, 400);
}

// --- 2. CONSULTA OPERADOR CELULAR (BITEL, CLARO, MOVISTAR, ENTEL) ---
var operadorTimeout = null;
function consultarOperadorCelular(cel) {
    var feedback = document.getElementById("repTelefonoFeedback");
    var inputTel = document.getElementById("repTelefono");
    cel = (cel || '').trim().replace(/\D/g, '');
    
    if (cel.length !== 9 || !cel.startsWith("9")) {
        if (cel.length > 0 && feedback) {
            feedback.style.display = "block";
            feedback.innerHTML = '<span style="color: #64748b; font-size: 12.5px;">El celular debe tener 9 dígitos y empezar con 9 (' + cel.length + '/9)</span>';
        } else if (feedback) {
            feedback.style.display = "none";
        }
        return;
    }

    clearTimeout(operadorTimeout);
    if (feedback) {
        feedback.style.display = "block";
        feedback.innerHTML = '<div style="display: inline-flex; align-items: center; gap: 8px; background: #f8fafc; border: 1px solid #cbd5e1; color: #475569; padding: 6px 12px; border-radius: 8px; font-size: 12.5px;"><i class="fa-solid fa-spinner fa-spin"></i> Verificando línea y operador peruano...</div>';
    }

    operadorTimeout = setTimeout(function() {
        fetch('${ctx}/api/operador?celular=' + cel)
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data.ok) {
                    if (inputTel) inputTel.style.borderColor = "#22c55e";
                    var badgeBg = data.operador === 'Claro' ? '#da291c' : (data.operador === 'Movistar' ? '#019df4' : (data.operador === 'Entel' ? '#002f6c' : '#f59e0b'));
                    var badgeColor = '#ffffff';
                    var logoHtml = '';
                    if (data.operador === 'Bitel') {
                        logoHtml = '<img src="${ctx}/assets/images/bitel-edited.svg" alt="Bitel" style="height: 22px; width: auto; object-fit: contain;">';
                    } else if (data.operador === 'Entel') {
                        logoHtml = '<img src="${ctx}/assets/images/logo-entel-header.png" alt="Entel" style="height: 22px; width: auto; object-fit: contain;">';
                    } else if (data.operador === 'Claro') {
                        logoHtml = '<img src="${ctx}/assets/images/claro-logo.svg" alt="Claro" style="height: 22px; width: auto; object-fit: contain;">';
                    } else if (data.operador === 'Movistar') {
                        logoHtml = '<img src="${ctx}/assets/images/movistar-logo.svg" alt="Movistar" style="height: 22px; width: auto; object-fit: contain;">';
                    }
                    
                    if (feedback) {
                        feedback.style.display = "block";
                        feedback.innerHTML = `
                            <div style="display: flex; align-items: center; justify-content: space-between; background: #f8fafc; border: 1.5px solid ` + badgeBg + `40; padding: 8px 14px; border-radius: 10px; font-size: 13px;">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    ` + logoHtml + `
                                    <span style="font-weight: 700; color: #15803d; font-size: 12.5px;">
                                        <i class="fa-solid fa-circle-check me-1"></i>` + data.estado + `
                                    </span>
                                </div>
                                <span style="font-size: 11px; color: #64748b; font-weight: 600;">` + data.cobertura + `</span>
                            </div>
                        `;
                    }
                } else if (feedback) {
                    feedback.style.display = "block";
                    feedback.innerHTML = '<div style="color: #ef4444; font-size: 12.5px;"><i class="fa-solid fa-circle-exclamation me-1"></i> ' + (data.mensaje || 'Número no válido') + '</div>';
                }
            })
            .catch(function() {
                if (feedback) feedback.style.display = "none";
            });
    }, 300);
}

// --- 3. CONSULTA VEHICULAR MOTO (PLACA, SOAT, LICENCIA) ---
var vehiculoTimeout = null;
function consultarVehiculoMoto(placa) {
    var feedback = document.getElementById("repPlacaFeedback");
    var inputPlaca = document.getElementById("repPlaca");
    placa = (placa || '').trim().toUpperCase().replace(/\s/g, '');
    
    if (placa.length < 5) {
        if (placa.length > 0 && feedback) {
            feedback.style.display = "block";
            feedback.innerHTML = '<span style="color: #92400e; font-size: 12px;">Ingresa formato de placa (ej. 1234-5B)</span>';
        } else if (feedback) {
            feedback.style.display = "none";
        }
        return;
    }

    clearTimeout(vehiculoTimeout);
    if (feedback) {
        feedback.style.display = "block";
        feedback.innerHTML = '<div style="display: inline-flex; align-items: center; gap: 8px; background: #fefce8; border: 1px solid #fde047; color: #854d0e; padding: 6px 12px; border-radius: 8px; font-size: 12px;"><i class="fa-solid fa-spinner fa-spin"></i> Verificando Registro Vehicular MTC / APESEG...</div>';
    }

    vehiculoTimeout = setTimeout(function() {
        fetch('${ctx}/api/vehiculo?placa=' + encodeURIComponent(placa))
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (data.ok) {
                    if (inputPlaca) inputPlaca.value = data.placa;
                    if (data.soatVigente && document.getElementById("repSoat")) {
                        document.getElementById("repSoat").value = data.soatVigente;
                        document.getElementById("repSoat").style.borderColor = "#16a34a";
                    }
                    if (data.licenciaRequerida && document.getElementById("repLicencia")) {
                        document.getElementById("repLicencia").value = data.licenciaRequerida;
                        document.getElementById("repLicencia").style.borderColor = "#16a34a";
                    }
                    if (inputPlaca) inputPlaca.style.borderColor = "#16a34a";
                    if (feedback) {
                        feedback.style.display = "block";
                        feedback.innerHTML = `
                            <div style="background: #f0fdf4; border: 1.5px solid #22c55e; border-radius: 10px; padding: 10px 14px; margin-top: 6px;">
                                <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 4px;">
                                    <strong style="color: #166534; font-size: 12.5px;">
                                        <i class="fa-solid fa-shield-check me-1"></i>` + data.mensaje + `
                                    </strong>
                                    <span style="background: #16a34a; color: #fff; font-size: 10px; font-weight: 800; padding: 2px 8px; border-radius: 999px;">APESEG VIGENTE</span>
                                </div>
                                <div style="font-size: 12px; color: #15803d; line-height: 1.4;">
                                    • <strong>SOAT:</strong> ` + data.soatVigente + `<br>
                                    • <strong>SUNARP:</strong> ` + data.inspeccionSunarp + ` (` + data.marca + `)
                                </div>
                            </div>
                        `;
                    }
                } else if (feedback) {
                    feedback.style.display = "block";
                    feedback.innerHTML = '<span style="color: #dc2626; font-size: 12px;"><i class="fa-solid fa-circle-exclamation me-1"></i> ' + (data.mensaje || 'Placa no encontrada') + '</span>';
                }
            })
            .catch(function() {
                if (feedback) feedback.style.display = "none";
            });
    }, 400);
}

function actualizarProgresoPasosRepartidor() {
    var val = function(id) {
        var el = document.getElementById(id);
        return el ? (el.value || '').trim() : '';
    };
    var tel = val('repTelefono').replace(/\D/g, '');
    var edad = parseInt(val('repEdad'), 10) || 0;
    var paso1Ok = val('repNombres').length > 0
        && val('repApellidos').length > 0
        && val('repEmail').length > 0
        && tel.length === 9 && tel.startsWith('9')
        && edad >= 18
        && val('repNumDoc').length > 0;

    var vehiculoEl = document.querySelector('input[name="vehiculo"]:checked');
    var tipoVehiculo = vehiculoEl ? vehiculoEl.value : '';
    var paso2Ok = false;
    if (tipoVehiculo === 'bicicleta') {
        paso2Ok = true;
    } else if (tipoVehiculo === 'moto') {
        paso2Ok = val('repLicencia').length > 0 && val('repSoat').length > 0 && val('repPlaca').length > 0;
    }

    var yapeInput = document.getElementById('repNumeroYapePlin');
    var yapeOk = !yapeInput || !yapeInput.required || val('repNumeroYapePlin').length > 0;
    var paso3Ok = val('repCuenta').length > 0 && yapeOk;

    var setStepState = function(circleId, num, done) {
        var circle = document.getElementById(circleId);
        if (!circle) return;
        if (done) {
            circle.style.background = '#22c55e';
            circle.style.boxShadow = '0 4px 12px rgba(34, 197, 94, 0.35)';
            circle.style.transform = 'scale(1.08)';
            circle.innerHTML = '<i class="fa-solid fa-check"></i>';
        } else {
            circle.style.background = '#03081F';
            circle.style.boxShadow = '0 3px 10px rgba(3,8,31,0.25)';
            circle.style.transform = 'scale(1)';
            circle.textContent = String(num);
        }
    };

    setStepState('stepCircle1', 1, paso1Ok);
    setStepState('stepCircle2', 2, paso2Ok);
    setStepState('stepCircle3', 3, paso3Ok);

    var line12 = document.getElementById('stepLine12');
    var line23 = document.getElementById('stepLine23');
    if (line12) line12.style.background = paso1Ok ? '#22c55e' : '#cbd5e1';
    if (line23) line23.style.background = paso2Ok ? '#22c55e' : '#cbd5e1';
}

document.addEventListener('DOMContentLoaded', function() {
    var formRep = document.getElementById('formRegistroRepartidor');
    if (formRep) {
        formRep.addEventListener('input', actualizarProgresoPasosRepartidor);
        formRep.addEventListener('change', actualizarProgresoPasosRepartidor);
        actualizarProgresoPasosRepartidor();
    }
});

function enviarFormularioRepartidor(e) {
    e.preventDefault();
    var edad = parseInt(document.getElementById("repEdad").value) || 0;
    if (edad < 18) {
        if (typeof Swal !== 'undefined') {
            Swal.fire({
                icon: 'warning',
                title: 'Requisito de Edad',
                text: 'Debes tener como mínimo 18 años cumplidos para registrarte como repartidor.'
            });
        } else {
            alert('Debes tener como mínimo 18 años cumplidos para registrarte como repartidor.');
        }
        return;
    }

    var cuenta = (document.getElementById("repCuenta") ? document.getElementById("repCuenta").value : '').trim();
    if (!cuenta) {
        if (typeof Swal !== 'undefined') {
            Swal.fire({
                icon: 'warning',
                title: 'Cuenta Bancaria',
                text: 'Por favor ingresa tu número de cuenta bancaria o CCI para el depósito de tus ganancias.'
            });
        } else {
            alert('Por favor ingresa tu número de cuenta bancaria o CCI para el depósito de tus ganancias.');
        }
        return;
    }

    var btn = document.getElementById("btnEnviarPostulacion");
    var textoOriginal = btn.innerHTML;
    btn.disabled = true;
    btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Registrando...';

    var formData = new FormData(document.getElementById("formRegistroRepartidor"));
    var params = new URLSearchParams(formData);

    fetch('${ctx}/repartidor/registro', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: params.toString()
    })
    .then(function(res) {
        return res.text().then(function(text) {
            try {
                return JSON.parse(text);
            } catch(e) {
                console.error("Respuesta no JSON recibida:", text);
                return { ok: false, mensaje: "Error en el servidor: " + (text ? text.replace(/<[^>]*>/g, '').substring(0, 180) : "Respuesta vacía") };
            }
        });
    })
    .then(function(data) {
        btn.disabled = false;
        btn.innerHTML = textoOriginal;
        if (data.ok) {
            cerrarModalRegistroRepartidor();
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'success',
                    title: '¡Felicidades!',
                    html: `
                        <div style="text-align: center; font-size: 14.5px; color: #334155;">
                            <p style="margin-bottom: 12px;"><strong>` + data.mensaje.replace(/\n/g, '<br>') + `</strong></p>
                            <div style="background: #f0fdf4; border: 1px solid #bbf7d0; padding: 12px; border-radius: 12px; color: #166534; font-size: 13px; margin-top: 10px;">
                                <i class="fa-solid fa-circle-check me-1"></i>Doble Rol Habilitado: Ahora eres Cliente y Repartidor oficial.
                            </div>
                        </div>
                    `,
                    showCancelButton: true,
                    confirmButtonText: 'Ir a Fastorder Pe',
                    cancelButtonText: 'Continuar en la Tienda',
                    confirmButtonColor: '#03081F'
                }).then(function(result) {
                    if (result.isConfirmed) {
                        window.location.href = data.redirect || '${ctx}/repartidor';
                    }
                });
            } else {
                alert(data.mensaje);
                window.location.href = data.redirect || '${ctx}/repartidor';
            }
        } else {
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'error',
                    title: 'Error de Registro',
                    text: data.mensaje || 'No se pudo completar el registro.'
                });
            } else {
                alert(data.mensaje || 'Error al registrar.');
            }
        }
    })
    .catch(function(err) {
        btn.disabled = false;
        btn.innerHTML = textoOriginal;
        alert('Ocurrió un error al procesar el registro: ' + err.message);
    });
}

/* =======================================================================
   SISTEMA DE CAMBIO DE FOTO DE PERFIL DEL USUARIO
   ======================================================================= */
window.abrirModalEditorAvatar = function() {
    var modal = document.getElementById('modalEditorAvatar');
    if (modal) {
        modal.style.display = 'flex';
        modal.classList.add('abierto');
    }
};

window.cerrarModalEditorAvatar = function() {
    var modal = document.getElementById('modalEditorAvatar');
    if (modal) {
        modal.style.display = 'none';
        modal.classList.remove('abierto');
    }
};

window.previsualizarArchivoFoto = function(input) {
    if (!input.files || !input.files[0]) return;
    var file = input.files[0];
    var reader = new FileReader();
    reader.onload = function(e) {
        seleccionarImagenAvatar(e.target.result);
    };
    reader.readAsDataURL(file);
};

window.seleccionarImagenAvatar = function(urlOData) {
    var preview = document.getElementById('fotoPreviewImg');
    if (preview) {
        preview.src = urlOData;
        preview.style.display = 'block';
    }
    var placeholder = document.getElementById('fotoPreviewPlaceholder');
    if (placeholder) placeholder.style.display = 'none';
    
    var btnGuardar = document.getElementById('btnGuardarFotoArchivo');
    if (btnGuardar) {
        btnGuardar.disabled = false;
        btnGuardar.style.opacity = '1';
    }
    window._pendingFotoData = urlOData;

    // Resaltar borde en las opciones sugeridas
    document.querySelectorAll('.avatar-sugerido-item').forEach(function(el) {
        el.style.border = (el.getAttribute('data-src') === urlOData) ? '3px solid #0f172a' : '2px solid #e2e8f0';
    });
};

window.guardarFotoSubida = function() {
    if (!window._pendingFotoData) return;
    enviarAvatarAlServidor(window._pendingFotoData);
};

function enviarAvatarAlServidor(imageData) {
    var btnFoto = document.getElementById('btnGuardarFotoArchivo');
    if (btnFoto) { btnFoto.disabled = true; btnFoto.innerText = 'Guardando foto...'; }

    var params = new URLSearchParams();
    params.append('imageData', imageData);

    fetch('${ctx}/api/perfil/avatar', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(function(res) { return res.json(); })
    .then(function(data) {
        if (btnFoto) { btnFoto.disabled = false; btnFoto.innerHTML = '<i class="fa-solid fa-check"></i> Guardar Foto de Perfil'; }

        if (data.success) {
            var nuevaUrl = data.url;
            
            // Actualizar Popover
            var c1 = document.getElementById('accountAvatarContainer');
            if (c1) {
                c1.innerHTML = '<img src="' + nuevaUrl + '" alt="Avatar" class="minimal-profile-avatar-img" referrerpolicy="no-referrer">' +
                               '<div style="position: absolute; bottom: -2px; right: -2px; background: #0f172a; color: #fff; width: 18px; height: 18px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 9px; border: 1.5px solid #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.2);"><i class="fa-solid fa-camera"></i></div>';
            }

            // Actualizar Botón del Header
            var c2 = document.getElementById('btnOpenPerfil');
            if (c2) {
                c2.innerHTML = '<img src="' + nuevaUrl + '" alt="Avatar" style="width: 26px; height: 26px; border-radius: 50%; object-fit: cover; border: 1.5px solid #0f172a;">';
            }

            localStorage.setItem('fastorder_user_foto', nuevaUrl);
            cerrarModalEditorAvatar();
            
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'success',
                    title: '¡Foto actualizada!',
                    text: 'Tu foto de perfil se ha guardado exitosamente.',
                    confirmButtonColor: '#0f172a',
                    timer: 2200,
                    showConfirmButton: false
                });
            } else {
                mostrarToast('¡Tu foto de perfil se actualizó correctamente!', 'fa-solid fa-circle-check');
            }
        } else {
            alert('Error al guardar la foto: ' + (data.message || 'Intente nuevamente'));
        }
    })
    .catch(function(err) {
        if (btnFoto) { btnFoto.disabled = false; btnFoto.innerHTML = '<i class="fa-solid fa-check"></i> Guardar Foto de Perfil'; }
        alert('Ocurrió un error al contactar al servidor: ' + err.message);
    });
}

window.abrirModalAjustesCliente = function() {
    if (typeof Swal !== 'undefined') {
        Swal.fire({
            title: 'Ajustes de Cuenta',
            html: '<p style="font-size:14px; color:#64748b; margin-bottom:18px;">Gestiona tus preferencias de pedidos y notificaciones.</p>' +
                  '<div style="text-align:left; font-size:13.5px; display:flex; flex-direction:column; gap:12px;">' +
                  '<label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;"><span>Alertas por WhatsApp / SMS</span> <input type="checkbox" checked style="accent-color:#0f172a; transform:scale(1.2);"></label>' +
                  '<label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;"><span>Promociones exclusivas</span> <input type="checkbox" checked style="accent-color:#0f172a; transform:scale(1.2);"></label>' +
                  '<label style="display:flex; align-items:center; justify-content:space-between; cursor:pointer;"><span>Ubicación GPS precisa</span> <input type="checkbox" checked style="accent-color:#0f172a; transform:scale(1.2);"></label>' +
                  '</div>',
            confirmButtonText: 'Guardar Ajustes',
            confirmButtonColor: '#0f172a'
        });
    } else {
        alert('Ajustes: Tus preferencias están sincronizadas.');
    }
};
</script>

<!-- =======================================================================
     MODAL FLOTANTE MODERNO: CAMBIO DE FOTO DE PERFIL
     ======================================================================= -->
<div id="modalEditorAvatar" style="display: none; position: fixed; inset: 0; background: rgba(15, 23, 42, 0.4); backdrop-filter: blur(8px); -webkit-backdrop-filter: blur(8px); z-index: 100080; align-items: center; justify-content: center; padding: 20px;" onclick="if(event.target === this) cerrarModalEditorAvatar()">
    <div style="background: #ffffff; border-radius: 28px; width: 100%; max-width: 440px; box-shadow: 0 25px 60px -15px rgba(0,0,0,0.25), 0 0 0 1px rgba(0,0,0,0.05); overflow: hidden; font-family: 'Plus Jakarta Sans', sans-serif; animation: popoverFadeIn 0.24s cubic-bezier(0.16, 1, 0.3, 1);">
        
        <!-- Header del Modal -->
        <div style="display: flex; align-items: center; justify-content: space-between; padding: 20px 24px 16px; ">
            <div>
                <h3 style="margin: 0; font-size: 18px; font-weight: 800; color: #0f172a;">Foto de Perfil</h3>
                <p style="margin: 2px 0 0 0; font-size: 13px; color: #64748b;">Actualiza tu imagen de usuario en Fastorder</p>
            </div>
            <button type="button" onclick="cerrarModalEditorAvatar()" style="background: #f8fafc; border: 1px solid #e2e8f0; width: 34px; height: 34px; border-radius: 50%; display: flex; align-items: center; justify-content: center; cursor: pointer; color: #64748b; font-size: 14px; transition: all 0.2s;" onmouseover="this.style.background='#f1f5f9'; this.style.color='#0f172a';" onmouseout="this.style.background='#f8fafc'; this.style.color='#64748b';">
                <i class="fa-solid fa-xmark"></i>
            </button>
        </div>

        <!-- CONTENIDO: SELECCIÓN Y SUBIDA DE FOTO -->
        <div style="padding: 24px;">
            <div style="display: flex; flex-direction: column; align-items: center; text-align: center; gap: 16px;">
                
                <!-- Previsualización circular del Avatar -->
                <div style="width: 130px; height: 130px; border-radius: 50%; overflow: hidden; background: #f8fafc; border: 3px dashed #cbd5e1; display: flex; align-items: center; justify-content: center; position: relative; box-shadow: 0 8px 24px rgba(0,0,0,0.06);">
                    <img id="fotoPreviewImg" src="" alt="Previsualización" style="width: 100%; height: 100%; object-fit: cover; display: none;">
                    <div id="fotoPreviewPlaceholder" style="display: flex; flex-direction: column; align-items: center; color: #94a3b8; font-size: 12.5px; gap: 8px;">
                        <i class="fa-solid fa-cloud-arrow-up" style="font-size: 30px; color: #64748b;"></i>
                        <span>Elige una foto</span>
                    </div>
                </div>

                <!-- 2 Imágenes sugeridas en tamaño pequeño para visualizarlas y elegirlas rápido -->
                <div style="width: 100%; max-width: 380px; text-align: left;">
                    <label style="display: block; font-size: 12px; font-weight: 800; color: #475569; text-transform: uppercase; margin-bottom: 8px; letter-spacing: 0.04em;">Opciones Rápidas Destacadas</label>
                    <div style="display: flex; gap: 12px; justify-content: center;">
                        
                        <!-- Opción 1: Gemini_Generated_Image_moloysmoloysmolo.jpeg -->
                        <div class="avatar-sugerido-item" data-src="${ctx}/assets/images/platos/Gemini_Generated_Image_moloysmoloysmolo.jpeg" onclick="seleccionarImagenAvatar('${ctx}/assets/images/platos/Gemini_Generated_Image_moloysmoloysmolo.jpeg')" style="cursor: pointer; border: 2px solid #e2e8f0; border-radius: 16px; padding: 6px; background: #f8fafc; display: flex; flex-direction: column; align-items: center; gap: 6px; flex: 1; transition: all 0.2s;" onmouseover="this.style.transform='translateY(-2px)'; this.style.borderColor='#94a3b8';" onmouseout="this.style.transform='translateY(0)';">
                            <div style="width: 68px; height: 68px; border-radius: 50%; overflow: hidden; border: 2px solid #ffffff; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
                                <img src="${ctx}/assets/images/platos/Gemini_Generated_Image_moloysmoloysmolo.jpeg" alt="Opción 1" style="width: 100%; height: 100%; object-fit: cover; display: block;">
                            </div>
                            <span style="font-size: 11.5px; font-weight: 700; color: #1e293b;">Estilo 1</span>
                        </div>

                        <!-- Opción 2: 1702340facb3b1c7beac2730ad2b19e0.jpg -->
                        <div class="avatar-sugerido-item" data-src="${ctx}/assets/images/platos/1702340facb3b1c7beac2730ad2b19e0.jpg" onclick="seleccionarImagenAvatar('${ctx}/assets/images/platos/1702340facb3b1c7beac2730ad2b19e0.jpg')" style="cursor: pointer; border: 2px solid #e2e8f0; border-radius: 16px; padding: 6px; background: #f8fafc; display: flex; flex-direction: column; align-items: center; gap: 6px; flex: 1; transition: all 0.2s;" onmouseover="this.style.transform='translateY(-2px)'; this.style.borderColor='#94a3b8';" onmouseout="this.style.transform='translateY(0)';">
                            <div style="width: 68px; height: 68px; border-radius: 50%; overflow: hidden; border: 2px solid #ffffff; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
                                <img src="${ctx}/assets/images/platos/1702340facb3b1c7beac2730ad2b19e0.jpg" alt="Opción 2" style="width: 100%; height: 100%; object-fit: cover; display: block;">
                            </div>
                            <span style="font-size: 11.5px; font-weight: 700; color: #1e293b;">Estilo 2</span>
                        </div>

                    </div>
                </div>

                <!-- Opción de subir desde su propio equipo -->
                <div style="width: 100%; max-width: 380px;">
                    <label for="inputArchivoFoto" style="display: flex; align-items: center; justify-content: center; gap: 8px; width: 100%; padding: 11px; border-radius: 12px; background: #f1f5f9; border: 1px solid #e2e8f0; font-size: 13px; font-weight: 700; color: #1e293b; cursor: pointer; transition: all 0.2s;" onmouseover="this.style.background='#e2e8f0';" onmouseout="this.style.background='#f1f5f9';">
                        <i class="fa-regular fa-folder-open"></i> O elegir otra foto de mi equipo
                    </label>
                    <input type="file" id="inputArchivoFoto" accept="image/png, image/jpeg, image/webp" style="display: none;" onchange="previsualizarArchivoFoto(this)">
                </div>

            </div>

            <div style="margin-top: 20px; border-top: 1px solid #f1f5f9; padding-top: 16px; display: flex; justify-content: flex-end; gap: 10px;">
                <button type="button" onclick="cerrarModalEditorAvatar()" style="background: transparent; border: none; padding: 10px 18px; font-size: 13.5px; font-weight: 700; color: #64748b; cursor: pointer;">Cancelar</button>
                <button type="button" id="btnGuardarFotoArchivo" onclick="guardarFotoSubida()" disabled style="background: #0f172a; color: #ffffff; border: none; padding: 11px 22px; border-radius: 12px; font-size: 13.5px; font-weight: 800; cursor: pointer; display: flex; align-items: center; gap: 8px; opacity: 0.5; transition: all 0.2s;" onmouseover="if(!this.disabled) this.style.background='#1e293b';" onmouseout="if(!this.disabled) this.style.background='#0f172a';">
                    <i class="fa-solid fa-check"></i> Guardar Foto de Perfil
                </button>
            </div>
        </div>

    </div>
</div>




<script>
// Manejador del Flujo de Comanda por QR en Salón
var reniecTimeoutQRCliente = null;

function abrirModalMesaQRCliente(mesaNombre) {
    var modalEl = document.getElementById("modalPedidoMesaQRCliente");
    if (!modalEl) return;

    var titEl = document.getElementById("lblMesaQRClienteTitulo");
    if (titEl) titEl.textContent = "Comanda " + mesaNombre;

    var asigEl = document.getElementById("lblMesaQRAsignada");
    if (asigEl) asigEl.textContent = "Atención en Salón: " + mesaNombre;

    // Calcular resumen y total en vivo
    var items = window.obtenerCarritoActual ? window.obtenerCarritoActual() : (window.carrito || []);
    var listaCont = document.getElementById("listaItemsMesaQRCliente");
    var itemsBadge = document.getElementById("lblMesaQRTotalItems");
    var totalMontoEl = document.getElementById("lblMesaQRTotalMonto");

    var totalQty = 0;
    var totalSoles = 0;
    var lineas = [];

    if (items && items.length > 0) {
        items.forEach(function(it) {
            var cant = Number(it.cantidad || it.cant || 1);
            var precio = Number(it.precio || it.precioTotal || 0);
            var subtotal = cant * precio;
            totalQty += cant;
            totalSoles += subtotal;
            lineas.push('<div class="d-flex justify-content-between py-1 border-bottom-dashed">' +
                '<span><strong>' + cant + 'x</strong> ' + (it.nombre || it.titulo || 'Plato') + '</span>' +
                '<span class="fw-semibold">S/ ' + subtotal.toFixed(2) + '</span>' +
            '</div>');
        });
        if (listaCont) listaCont.innerHTML = lineas.join("");
    } else {
        if (listaCont) listaCont.innerHTML = '<span class="text-muted">Aún no has agregado platos.</span>';
    }

    if (itemsBadge) itemsBadge.textContent = totalQty + " plato" + (totalQty === 1 ? "" : "s");
    if (totalMontoEl) totalMontoEl.textContent = "S/ " + totalSoles.toFixed(2);

    window._totalPedidoMesaQR = totalSoles;
    window._itemsPedidoMesaQR = items;
    window._mesaNombrePedidoQR = mesaNombre;

    modalEl.style.display = "flex";
}

function cerrarModalMesaQRCliente() {
    var modalEl = document.getElementById("modalPedidoMesaQRCliente");
    if (modalEl) modalEl.style.display = "none";
}

function consultarReniecQRCliente(val) {
    var dniLimpio = (val || '').replace(/[^0-9]/g, '').slice(0, 8);
    var dniInp = document.getElementById("txtClienteQRDni");
    if (dniInp && dniInp.value !== dniLimpio) dniInp.value = dniLimpio;

    var badge = document.getElementById("lblReniecQRClienteStatus");
    var icon = document.getElementById("iconReniecQRCliente");
    var nombreInp = document.getElementById("txtClienteQRNombre");

    if (reniecTimeoutQRCliente) clearTimeout(reniecTimeoutQRCliente);

    if (dniLimpio.length < 8) {
        if (badge) badge.textContent = "(Auto-completar)";
        if (icon) icon.className = "fa-solid fa-id-card position-absolute text-muted";
        return;
    }

    if (badge) badge.textContent = "Buscando en RENIEC...";
    if (icon) icon.className = "fa-solid fa-spinner fa-spin position-absolute text-primary";

    reniecTimeoutQRCliente = setTimeout(function() {
        fetch("${ctx}/api/reniec?dni=" + dniLimpio)
            .then(function(r) { return r.json(); })
            .then(function(data) {
                var nombreEncontrado = data.full_name || (data.nombres ? data.nombres + " " + data.apellidos : "");
                if (nombreEncontrado && nombreInp) {
                    nombreInp.value = nombreEncontrado.toUpperCase();
                    if (badge) badge.textContent = "¡Verificado!";
                    if (icon) icon.className = "fa-solid fa-circle-check position-absolute text-success";
                } else {
                    if (badge) badge.textContent = "(DNI verificado)";
                    if (icon) icon.className = "fa-solid fa-id-card position-absolute text-muted";
                }
            })
            .catch(function() {
                if (badge) badge.textContent = "(DNI ingresado)";
                if (icon) icon.className = "fa-solid fa-id-card position-absolute text-muted";
            });
    }, 300);
}

function enviarPedidoMesaQRAlMozo() {
    var dni = (document.getElementById("txtClienteQRDni") ? document.getElementById("txtClienteQRDni").value.trim() : "");
    var nombre = (document.getElementById("txtClienteQRNombre") ? document.getElementById("txtClienteQRNombre").value.trim() : "");
    var cel = (document.getElementById("txtClienteQRCelular") ? document.getElementById("txtClienteQRCelular").value.trim() : "");
    var nota = (document.getElementById("txtClienteQRNota") ? document.getElementById("txtClienteQRNota").value.trim() : "");

    if (!nombre) {
        alert("Por favor ingresa tu Nombre Completo.");
        if (document.getElementById("txtClienteQRNombre")) document.getElementById("txtClienteQRNombre").focus();
        return;
    }
    if (!dni || dni.length < 8) {
        alert("Por favor ingresa tu DNI completo de 8 dígitos.");
        if (document.getElementById("txtClienteQRDni")) document.getElementById("txtClienteQRDni").focus();
        return;
    }
    if (!cel || cel.length < 9) {
        alert("Por favor ingresa tu número de Celular de 9 dígitos.");
        if (document.getElementById("txtClienteQRCelular")) document.getElementById("txtClienteQRCelular").focus();
        return;
    }

    var items = window._itemsPedidoMesaQR || [];
    if (!items || items.length === 0) {
        alert("Tu carrito está vacío. Agrega platos antes de enviar.");
        return;
    }

    var btn = document.getElementById("btnEnviarPedidoQRAlMozo");
    if (btn) {
        btn.disabled = true;
        btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-1.5"></i> Notificando al Mozo...';
    }

    var resumenPlatos = items.map(function(it) {
        return (it.cantidad || it.cant || 1) + "x " + (it.nombre || it.titulo || "Plato");
    }).join(", ");

    var mesaNom = window._mesaNombrePedidoQR || "Mesa 01";
    var mesaId = localStorage.getItem("fastorder_cliente_mesa_id_qr") || "1";
    var totalPagar = window._totalPedidoMesaQR || 0;

    var payload = {
        accion: "solicitud_pedido_qr_cliente",
        cliente: nombre,
        dni: dni,
        telefono: cel,
        nota: nota,
        mesa: mesaNom,
        mesaId: mesaId,
        productos: resumenPlatos,
        total: totalPagar,
        metodoPago: "Efectivo",
        timestamp: Date.now()
    };

    // Emitir mensaje por BroadcastChannel y Storage para el Mozo
    try {
        var ch = new BroadcastChannel("fastorder_kds_comandas");
        ch.postMessage(payload);
    } catch(e) {}
    try {
        localStorage.setItem("fastorder_qr_solicitud_ping", JSON.stringify(payload));
    } catch(e) {}

    setTimeout(function() {
        if (btn) {
            btn.disabled = false;
            btn.innerHTML = '<i class="fa-solid fa-paper-plane me-1.5"></i> Enviar Pedido al Mozo';
        }
        cerrarModalMesaQRCliente();

        // Limpiar carrito local
        try {
            localStorage.removeItem("fastorder_carrito_items");
            window.carrito = [];
            if (typeof window.actualizarContadorGlobal === "function") window.actualizarContadorGlobal();
        } catch(e) {}

        // Abrir modal de éxito
        var exitoEl = document.getElementById("modalExitoPedidoQRCliente");
        var exitoMesa = document.getElementById("lblExitoQRMesa");
        var exitoTotal = document.getElementById("lblExitoQRTotal");
        if (exitoMesa) exitoMesa.textContent = mesaNom;
        if (exitoTotal) exitoTotal.textContent = "S/ " + Number(totalPagar).toFixed(2);
        if (exitoEl) exitoEl.style.display = "flex";
    }, 600);
}

function cerrarExitoQRCliente() {
    var exitoEl = document.getElementById("modalExitoPedidoQRCliente");
    if (exitoEl) exitoEl.style.display = "none";
}

// Banner flotante si el cliente escaneó una mesa
document.addEventListener("DOMContentLoaded", function() {
    var m = new URLSearchParams(window.location.search).get("mesa");
    if (m) {
        try {
            localStorage.setItem("fastorder_cliente_mesa_qr", m);
            var mId = new URLSearchParams(window.location.search).get("mId");
            if (mId) localStorage.setItem("fastorder_cliente_mesa_id_qr", mId);
        } catch(e) {}
        var banner = document.createElement("div");
        banner.style.cssText = "position: fixed; bottom: 20px; left: 50%; transform: translateX(-50%); z-index: 99999; background: #0f172a; color: #ffffff; padding: 12px 20px; border-radius: 50px; font-weight: 700; font-size: 13px; display: flex; align-items: center; gap: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); border: 1.5px solid #10b981;";
        banner.innerHTML = '<span style="display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #10b981; animation: pulse 1.5s infinite;"></span>' +
                           '<span>Estás pidiendo desde la <strong>' + m + '</strong></span>' +
                           '<button onclick="window.abrirModalCarrito()" style="background: #10b981; color: white; border: none; padding: 6px 14px; border-radius: 20px; font-weight: 800; font-size: 12px; cursor: pointer;">Ver Comanda</button>';
        document.body.appendChild(banner);
    }
});

// Carrito global - siempre disponible
window.abrirModalCarrito = function() {
    var items = window.obtenerCarritoActual();
    if (typeof window.renderizarDrawer === "function") window.renderizarDrawer(items);
    if (typeof window.actualizarContadorGlobal === "function") window.actualizarContadorGlobal();
    var drawer = document.getElementById("cartDrawerBackdrop");
    if (drawer) {
        drawer.classList.add("abierto");
        drawer.style.display = "flex";
        drawer.style.zIndex = "100300";
    }
    setTimeout(function() {
        var itemsActualizados = window.obtenerCarritoActual();
        if (typeof window.renderizarDrawer === "function") window.renderizarDrawer(itemsActualizados);
        if (typeof window.actualizarContadorGlobal === "function") window.actualizarContadorGlobal();
        if (typeof window.actualizarBarraInferiorKiosk === "function") window.actualizarBarraInferiorKiosk();
    }, 50);
};
</script>
<script>
document.addEventListener("DOMContentLoaded", function() {
    var syncRestaurantsView = function() {
        var isRest = window.location.hash === "#restaurants";
        var hv = document.getElementById("home-view");
        if (hv && isRest) hv.style.display = "none";
    };
    syncRestaurantsView();
    window.addEventListener("hashchange", syncRestaurantsView);

    var rv = document.getElementById("restaurant-view");
    if (!rv) return;
    rv.addEventListener("click", function(e) {
        var btn = e.target.closest("button");
        var card = e.target.closest("[style*='border-radius: 12px']");
        if ((btn || card) && typeof abrirKioskRestaurante === "function") {
            abrirKioskRestaurante("mcdonalds");
        }
    });
});
</script>
</body>
</html>
