<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, viewport-fit=cover">
    <title>Configuraciones · Bumam & FastOrder</title>
    <!-- Bootstrap & FontAwesome -->
    <link rel="stylesheet" href="${ctx}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="${ctx}/assets/libs/fontawesome/css/all.min.css">
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800;900&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background-color: #f8fafc;
            color: #0f172a;
            margin: 0;
            padding: 30px 20px;
        }

        .config-container {
            max-width: 1100px;
            margin: 0 auto;
        }

        .config-header {
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            margin-bottom: 40px;
        }

        .config-header h1 {
            font-size: 2.2rem;
            font-weight: 900;
            letter-spacing: -0.5px;
            text-transform: uppercase;
            margin: 0;
        }

        .btn-volver-salon {
            position: absolute;
            right: 0;
            background: #000000;
            color: #ffffff;
            border: none;
            border-radius: 9999px;
            padding: 10px 24px;
            font-size: 13px;
            font-weight: 800;
            text-decoration: none;
            transition: all 0.15s ease;
        }
        .btn-volver-salon:hover {
            background: #262626;
            color: #ffffff;
        }

        /* GRID DE LOS 12 MÓDULOS */
        .config-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        @media (max-width: 991px) {
            .config-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        @media (max-width: 600px) {
            .config-grid {
                grid-template-columns: 1fr;
            }
            .config-header {
                flex-direction: column;
                gap: 16px;
            }
            .btn-volver-salon {
                position: static;
            }
        }

        /* TARJETA DE MÓDULO */
        .config-card {
            background: #ffffff;
            border: 2px solid #e2e8f0;
            border-radius: 28px;
            padding: 30px 20px;
            text-align: center;
            text-decoration: none;
            color: inherit;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 14px rgba(0,0,0,0.03);
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            min-height: 180px;
        }

        .config-card:hover {
            transform: translateY(-4px);
            border-color: #0052ff;
            box-shadow: 0 12px 28px rgba(0, 82, 255, 0.1);
            color: #0052ff;
        }

        .config-card-icon {
            background: #f1f5f9;
            color: #334155;
            width: 72px;
            height: 52px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.15rem;
            font-weight: 900;
            margin-bottom: 16px;
            transition: all 0.2s ease;
        }

        .config-card:hover .config-card-icon {
            background: #eff6ff;
            color: #0052ff;
        }

        .config-card-title {
            font-size: 1.15rem;
            font-weight: 900;
            margin-bottom: 6px;
            line-height: 1.2;
        }

        .config-card-desc {
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            line-height: 1.35;
            margin: 0;
        }
    </style>
</head>
<body>

    <div class="config-container">
        <!-- HEADER -->
        <div class="config-header">
            <h1>CONFIGURACIONES</h1>
            <a href="${ctx}/salon" class="btn-volver-salon">Volver</a>
        </div>

        <!-- GRID DE 12 MÓDULOS -->
        <div class="config-grid">

            <!-- EMP -->
            <a href="${ctx}/salon" class="config-card">
                <div class="config-card-icon">EMP</div>
                <div class="config-card-title">Empresa</div>
                <p class="config-card-desc">Configura tu empresa</p>
            </a>

            <!-- CAT -->
            <a href="${ctx}/producto" class="config-card">
                <div class="config-card-icon">CAT</div>
                <div class="config-card-title">Categorías de productos</div>
                <p class="config-card-desc">Asigna categorías a tus productos</p>
            </a>

            <!-- PRO -->
            <a href="${ctx}/producto" class="config-card">
                <div class="config-card-icon">PRO</div>
                <div class="config-card-title">Productos</div>
                <p class="config-card-desc">Registra tus productos</p>
            </a>

            <!-- CLI -->
            <a href="${ctx}/cliente" class="config-card">
                <div class="config-card-icon">CLI</div>
                <div class="config-card-title">Clientes</div>
                <p class="config-card-desc">Gestiona tus clientes</p>
            </a>

            <!-- PAY -->
            <a href="${ctx}/salon" class="config-card">
                <div class="config-card-icon">PAY</div>
                <div class="config-card-title">Métodos de pago</div>
                <p class="config-card-desc">Gestiona tus métodos de pago</p>
            </a>

            <!-- DEU -->
            <a href="${ctx}/salon" class="config-card" style="border-color: #3b82f6;">
                <div class="config-card-icon" style="background: #eff6ff; color: #3b82f6;">DEU</div>
                <div class="config-card-title" style="color: #3b82f6;">Deudores</div>
                <p class="config-card-desc">Seguimiento a clientes con deuda (fiado) y registro de pagos</p>
            </a>

            <!-- S/. -->
            <a href="${ctx}/cajero" class="config-card">
                <div class="config-card-icon">S/.</div>
                <div class="config-card-title">Pagos rápidos</div>
                <p class="config-card-desc">Configura tus botones de cobro rápido en efectivo</p>
            </a>

            <!-- CAJ -->
            <a href="${ctx}/cajero" class="config-card">
                <div class="config-card-icon">CAJ</div>
                <div class="config-card-title">Sucursales y cajas</div>
                <p class="config-card-desc">Gestiona tus sucursales y cajas</p>
            </a>

            <!-- USR -->
            <a href="${ctx}/usuario" class="config-card">
                <div class="config-card-icon">USR</div>
                <div class="config-card-title">Usuarios</div>
                <p class="config-card-desc">Gestiona tus usuarios</p>
            </a>

            <!-- MES -->
            <a href="${ctx}/salon" class="config-card">
                <div class="config-card-icon">MES</div>
                <div class="config-card-title">Salones y mesas</div>
                <p class="config-card-desc">Gestiona tus salones y mesas</p>
            </a>

            <!-- DEL -->
            <a href="${ctx}/repartidores" class="config-card">
                <div class="config-card-icon">DEL</div>
                <div class="config-card-title">Central de Delivery</div>
                <p class="config-card-desc">Gestión de pedidos a domicilio y tiquetera de despacho</p>
            </a>

            <!-- REP -->
            <a href="${ctx}/dashboard" class="config-card">
                <div class="config-card-icon">REP</div>
                <div class="config-card-title">Reportes</div>
                <p class="config-card-desc">Exporta a Excel y PDF</p>
            </a>

            <!-- ALM -->
            <a href="${ctx}/salon" class="config-card">
                <div class="config-card-icon">ALM</div>
                <div class="config-card-title">Almacén</div>
                <p class="config-card-desc">Control de almacenes, stock 'cosita por cosita', compras y mermas</p>
            </a>

        </div>
    </div>

</body>
</html>
