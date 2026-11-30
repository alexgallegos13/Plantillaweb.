# Manual técnico: módulo de Productos

**Programa:** Diseño y Programación Web  
**Curso:** Arquitectura de Soluciones Web  
**Docente:** Mesías Wiliam Pérez Zanabria

## Objetivo

Entender cómo está construido y cómo probar el módulo de inventario de esta plantilla. Permite
listar, buscar, registrar, editar y desactivar productos, además de consultar un resumen de
existencias y valor del inventario.

> **Esta guía corresponde a este proyecto.** El módulo ya está implementado. La plantilla usa
> la base `PlantillaWeb`, el script `database/plantillaweb.sql` y la llave primaria
> `id_producto`. No pegues aquí el script de otra plantilla que use la base `prueba` o una
> columna `id`: sus nombres no corresponden a este esquema.

## Antes de empezar

- Docker Desktop debe estar iniciado.
- Desde la carpeta del proyecto, `docker compose up -d` debe mostrar los servicios `app` y
  `db` activos (`docker compose ps`).
- Debes poder iniciar sesión con una cuenta administradora. En la instalación inicial se usa
  `admin` / `admin123`; cambia esa contraseña después de entrar.
- La aplicación se abre en <http://localhost:8080/Plantillaweb/>.

## Cómo viaja una petición

```text
Navegador                 ProductoServlet             ProductoDAO             SQL Server
GET /productos  ────────► doGet() ──────────────────► listar(), resumen() ──► SELECT
                 ◄─────── lista.jsp ◄──────────────── List<Producto>

POST /productos ────────► doPost(guardar/eliminar) ──► insertar/actualizar/
                                                     eliminar() ───────────► INSERT/UPDATE
                 ◄─────── redirección a /productos
```

Cada capa tiene una responsabilidad:

| Capa | Archivo | Responsabilidad |
|---|---|---|
| Base de datos | `database/plantillaweb.sql` | Define `dbo.producto`, sus columnas y la unicidad del código activo. |
| Modelo | `model/Producto.java` | Representa un producto y calcula textos de fecha y estado de stock. |
| Resumen | `model/ResumenInventario.java` | Transporta los totales que aparecen en las tarjetas. |
| DAO | `dao/ProductoDAO.java` | Ejecuta todas las consultas y traduce filas SQL a objetos Java. |
| Servlet | `controller/ProductoServlet.java` | Recibe GET/POST, valida datos y elige entre mostrar o redirigir. |
| Vista | `WEB-INF/views/productos/lista.jsp` | Presenta las tarjetas, tabla y modal de alta/edición. |
| Estilos | `assets/css/productos.css` | Da formato al resumen y a los indicadores de inventario. |

## Paso 1 — Revisar la tabla de productos

La tabla se crea y migra desde `database/plantillaweb.sql`. El esquema vigente contiene:

| Columna | Tipo | Uso |
|---|---|---|
| `id_producto` | `INT IDENTITY` | Identificador generado por SQL Server. |
| `codigo` | `VARCHAR(30)` | Código/SKU; único entre productos activos. |
| `nombre` | `VARCHAR(150)` | Nombre visible. |
| `descripcion` | `VARCHAR(255) NULL` | Descripción opcional. |
| `unidad_medida` | `VARCHAR(20)` | Unidad, caja, kg, etc. |
| `precio_compra`, `precio_venta` | `DECIMAL(10,2)` | Precios exactos para dinero. |
| `stock`, `stock_minimo` | `INT` | Existencia y umbral de stock bajo. |
| `estado` | `BIT` | `1` activo; `0` desactivado (baja lógica). |
| `fecha_creacion`, `fecha_actualizacion` | `DATETIME2` | Fechas del registro y de su última edición. |

El script es idempotente e incluye una migración desde el esquema antiguo de productos: conserva
las filas, lleva `precio` a `precio_venta`, `cantidad` a `stock` y genera códigos cuando faltan.
No borres la tabla ni ejecutes `database/prueba-usuarios.sql` para preparar este módulo.

Si la base de Docker ya existía antes de incorporar cambios al script, vuelve a ejecutarlo desde
la raíz del proyecto:

```bash
docker compose exec -T db sh -c 'SQLCMDPASSWORD="$MSSQL_SA_PASSWORD" /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -i /scripts/plantillaweb.sql'
```

Comprueba el esquema y los registros desde un cliente SQL conectado al servicio o con `sqlcmd`:

```sql
USE PlantillaWeb;
SELECT name
FROM sys.columns
WHERE object_id = OBJECT_ID(N'dbo.producto')
ORDER BY column_id;

SELECT id_producto, codigo, nombre, precio_venta, stock, estado
FROM dbo.producto
ORDER BY id_producto;
```

La tabla nueva tiene 12 columnas. El script también crea el índice filtrado
`UX_producto_codigo`: no admite códigos duplicados activos y permite reutilizar el código de
un producto desactivado.

## Paso 2 — Modelo `Producto`

Archivo: `src/main/java/com/example/plantillaweb/model/Producto.java`.

El POJO usa nombres Java en camelCase (`precioCompra`) y tipos adecuados para las columnas:
`BigDecimal` para precios, `Integer` para valores numéricos que pueden estar pendientes de
validación y `LocalDateTime` para fechas. El DAO traduce los nombres SQL con guion bajo.

Además de getters y setters, incluye:

- `getFechaCreacionTexto()` y `getFechaActualizacionTexto()` para presentar fechas.
- `getEstadoStock()` que devuelve `agotado`, `bajo` u `ok`, según el stock actual y mínimo.

## Paso 3 — Modelo `ResumenInventario`

Archivo: `src/main/java/com/example/plantillaweb/model/ResumenInventario.java`.

Contiene los cuatro valores de las tarjetas: productos activos, stock bajo, agotados y valor del
inventario. El valor se calcula como la suma de `stock × precio_compra`. Mantener estos cálculos
en el DAO/base de datos evita mezclar consultas SQL con la vista.

## Paso 4 — DAO `ProductoDAO`

Archivo: `src/main/java/com/example/plantillaweb/dao/ProductoDAO.java`.

Todo el SQL del módulo está en esta clase. Los métodos principales son:

| Método | Qué hace |
|---|---|
| `listar()` | Devuelve productos activos ordenados por nombre. |
| `contar()` | Cuenta los productos activos, disponible para otros módulos. |
| `resumen()` | Obtiene en una consulta los totales para las tarjetas. |
| `existeCodigo(codigo, idExcluir)` | Detecta códigos activos duplicados, excluyendo el producto editado. |
| `obtenerActivoPorId(id)` | Busca un producto activo por su identificador. |
| `insertar(producto)` | Inserta un producto y recupera el identificador generado. |
| `actualizar(producto)` | Actualiza sus datos y la fecha de modificación. |
| `eliminar(id)` | Desactiva el producto mediante `estado = 0`; no borra la fila. |

Las consultas usan `PreparedStatement` con parámetros `?`, y las conexiones, sentencias y
resultados se cierran con `try-with-resources`. No agregues SQL al servlet ni a la JSP.

## Paso 5 — Servlet `ProductoServlet`

Archivo: `src/main/java/com/example/plantillaweb/controller/ProductoServlet.java`. La ruta es
`/productos`.

- **GET** consulta la lista y el resumen, prepara los atributos y hace `forward` a
  `productos/lista.jsp`.
- **POST `accion=guardar`** lee los campos, valida en el servidor y decide entre insertar o
  actualizar. Si la validación falla, vuelve a mostrar la lista, conserva lo escrito y abre el
  modal.
- **POST `accion=eliminar`** valida el identificador y llama a la baja lógica.
- Después de guardar o desactivar, usa el patrón **Post/Redirect/Get**: muestra un mensaje
  `Flash` y redirige a `/productos`.

La validación del servidor es obligatoria aunque el formulario también tenga atributos HTML.
Comprueba campos requeridos, longitudes, formato del código, importes no negativos con máximo
dos decimales y stocks no negativos. La base de datos añade una protección final contra códigos
activos duplicados.

El módulo está restringido a administradores por `AuthFilter.java`, que comprueba las rutas
`/usuarios` y `/productos`. Los formularios POST incluyen el token `_csrf` que valida
`CsrfFilter.java`.

## Paso 6 — Vista `productos/lista.jsp`

Archivo: `src/main/webapp/WEB-INF/views/productos/lista.jsp`.

La vista incluye el layout de la plantilla y presenta:

1. Cuatro tarjetas alimentadas por `ResumenInventario`.
2. La tabla con los productos y el buscador/orden/paginación de DataTables en el navegador.
3. Un modal reutilizado para registrar y editar.
4. Un formulario por producto para desactivarlo con confirmación.

Los botones de edición ponen los valores en atributos `data-*`; el JavaScript de la vista actualiza
el título del modal y `assets/js/app.js` rellena los campos que tengan el mismo nombre. Los
formularios incluyen `_csrf`.

Toda salida de datos se escapa con `<c:out>` o `fn:escapeXml`, incluso los textos que se colocan
en atributos HTML. Mantén esa protección al agregar campos o columnas.

## Paso 7 — Estilos y navegación

Los estilos específicos están en `src/main/webapp/assets/css/productos.css`. Ya se importan
desde `src/main/webapp/assets/css/app.css`; no es necesario agregar otro `<link>` al layout.

El enlace **Productos** ya está en `WEB-INF/views/layout/menu.jspf`, dentro del grupo Gestión y
visible solo para administradores. La variable `activo` marca esa opción cuando se renderiza la
lista.

## Paso 8 — Compilar, levantar y probar

Desde la carpeta raíz:

```bash
docker compose up --build -d
docker compose ps
docker compose logs app
```

Espera a que la aplicación y SQL Server estén activos. Luego inicia sesión en
<http://localhost:8080/Plantillaweb/> y abre **Gestión → Productos** o visita
<http://localhost:8080/Plantillaweb/productos>.

Prueba estos casos:

1. Registra un producto con código, nombre, precios y stocks válidos. Debe aparecer en la tabla
   y actualizar las tarjetas.
2. Intenta registrar otra vez el mismo código activo. Debe mostrarse un mensaje y no duplicarse.
3. Edita el producto. Los campos deben aparecer precargados en el modal y los cambios persistir.
4. Desactiva el producto. Desaparece de la lista y del resumen, pero su fila permanece con
   `estado = 0`; el código queda disponible para reutilizarse.
5. Intenta enviar valores inválidos (precio negativo, más de dos decimales, stock negativo o
   código mal formado). El servidor debe rechazarlos.
6. Cierra sesión y confirma que no puedes abrir la ruta privada. Un usuario sin rol Administrador
   tampoco debe poder entrar.

Verifica en SQL Server:

```sql
USE PlantillaWeb;
SELECT id_producto, codigo, nombre, precio_compra, precio_venta, stock, stock_minimo, estado
FROM dbo.producto
ORDER BY id_producto;
```

## Errores comunes

| Síntoma | Qué revisar |
|---|---|
| `Invalid object name 'dbo.producto'` | Ejecuta `database/plantillaweb.sql` contra `PlantillaWeb`. |
| `Invalid column name 'id_producto'` | Asegúrate de usar el script y esquema de esta plantilla; no el ejemplo genérico con `id`. |
| No aparece Productos en el menú | Inicia sesión con una cuenta administradora. El enlace está oculto para otros roles. |
| Error al registrar un código repetido | Los códigos deben ser únicos entre productos activos. |
| Error 403 al guardar o eliminar | El formulario debe incluir el campo oculto `_csrf` con el token de la sesión. |
| El producto desapareció después de eliminar | Es el comportamiento esperado: se desactiva con `estado = 0`, no se borra físicamente. |
| Los cambios SQL no aparecen en una base persistente | Vuelve a ejecutar el script con el comando del Paso 1; reconstruir el WAR no migra la base por sí solo. |

## Reglas para extender el módulo

- SQL únicamente en `ProductoDAO`, con parámetros en `PreparedStatement`.
- Validar los datos también en el servidor; las restricciones del navegador no son suficientes.
- Usar POST para cambios, incluir `_csrf` y redirigir después de una operación válida.
- Desactivar con `estado = 0` en vez de borrar registros.
- Escapar con `<c:out>`/`fn:escapeXml` todos los datos renderizados.
- Si agregas o cambias columnas, modifica el script idempotente y su migración, el POJO, el DAO,
  la validación del servlet y la vista de forma coordinada.
