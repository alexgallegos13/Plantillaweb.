# Manual: conectar la plantilla con SQL Server usando Docker

**Programa:** Diseño y Programación Web  
**Curso:** Arquitectura de Soluciones Web  
**Docente:** Mesías Wiliam Pérez Zanabria

## Objetivo

Ejecutar esta aplicación Java web (Servlets, JSP y Tomcat) junto con SQL Server en Docker en una Mac. El manual corresponde a los archivos de este proyecto: `database/plantillaweb.sql`, `Dockerfile`, `docker-compose.yml` y `.env.example`.

> **Importante:** SQL Server no se instala de forma nativa en macOS. En esta guía corre en un segundo contenedor Docker, junto con la aplicación. La plantilla usa una base llamada `PlantillaWeb`; el script existente crea sus tablas (incluida `dbo.producto`), el login `plantilla_app` y el usuario inicial `admin`. No necesitas activar el modo SQLCMD ni ejecutar scripts separados de Productos.

## Cómo funciona

```text
Navegador -- http://localhost:8080/Plantillaweb/
    |
    v
Docker en Mac: contenedor app (Tomcat + aplicación Java)
    |
    | DB_HOST=db, TCP 1433
    v
Docker en Mac: contenedor db (SQL Server) -- base PlantillaWeb
```

Los dos contenedores comparten una red privada de Docker. `DB_HOST=db` usa el nombre del servicio de SQL Server en `docker-compose.yml`; no uses `host.docker.internal` para esta configuración. Los datos del servidor se conservan en el volumen `mssql_data`.

## Requisitos

- Mac con Docker Desktop instalado y en estado **Engine running**.
- El proyecto de la plantilla.
- Para conectarte y consultar la base desde macOS, puedes usar un cliente SQL como Azure Data Studio o DBeaver.

La imagen oficial de SQL Server para Linux se ejecuta como `linux/amd64`. En una Mac con Apple Silicon Docker puede necesitar emulación x86_64; el inicio puede tardar más y el rendimiento ser menor.

## Paso 1 — Crear el archivo `.env`

En la Terminal, desde la carpeta raíz del proyecto:

```bash
cp .env.example .env
```

El `.env.example` ya contiene esta configuración para los dos contenedores:

```dotenv
MSSQL_SA_PASSWORD=LocalDev#SA2026
DB_HOST=db
DB_PORT=1433
DB_NAME=PlantillaWeb
DB_USER=plantilla_app
DB_PASSWORD=Plantilla#2025
```

`MSSQL_SA_PASSWORD` es la clave administrativa de SQL Server; `DB_USER` y `DB_PASSWORD` son el login limitado que usa la aplicación. Estas claves son solo para desarrollo local. No compartas ni subas `.env`.

## Paso 2 — Iniciar SQL Server

En la Terminal, desde la raíz del proyecto, ejecuta:

```bash
docker compose up -d db
docker compose logs -f db
```

Espera a que SQL Server indique que está listo para aceptar conexiones. Puedes detener la lectura de logs con `Ctrl+C`; eso no detiene el contenedor.

## Paso 3 — Crear la base, tablas y login

El script `database/plantillaweb.sql` crea la base `PlantillaWeb`, el login `plantilla_app`, su usuario de base de datos y las tablas de la plantilla. También inserta el usuario inicial. Ejecútalo dentro del contenedor:

```bash
docker compose exec -T db sh -c 'SQLCMDPASSWORD="$MSSQL_SA_PASSWORD" /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -i /scripts/plantillaweb.sql'
```

Comprueba las tablas ejecutando:

```bash
docker compose exec -T db sh -c 'SQLCMDPASSWORD="$MSSQL_SA_PASSWORD" /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -d PlantillaWeb -Q "SELECT name FROM sys.tables ORDER BY name"'
```

Deben aparecer, entre otras, `producto`, `rol` y `usuario`. El script puede ejecutarse más de una vez para completar objetos faltantes; no cambia la contraseña de un login que ya existe.

## Paso 4 — Construir y levantar la aplicación

1. Confirma que Docker Desktop esté iniciado y que SQL Server esté arriba.
2. En la Terminal, desde la raíz del proyecto, ejecuta:

   ```bash
   docker compose up --build -d
   ```

   Docker construye el WAR con Maven y lo ejecuta en Tomcat. SQL Server conserva sus datos en `mssql_data`.
3. Revisa el estado y los registros:

   ```bash
   docker compose ps
   docker compose logs app
   ```

   En los registros de la aplicación debe aparecer el mensaje de Tomcat `Server startup in [...] milliseconds`.

## Paso 5 — Iniciar sesión y probar la conexión

1. Abre **http://localhost:8080/Plantillaweb/**. La aplicación está bajo el contexto `/Plantillaweb`; no uses solo `http://localhost:8080`.
2. Inicia sesión con el usuario inicial:
   - **Usuario:** `admin`
   - **Contraseña inicial:** `admin123`
3. Cambia la contraseña desde **Mi perfil**.
4. Ve a **Productos**, registra un producto de prueba y luego verifica en SSMS:

   ```sql
   SELECT codigo, nombre, stock
   FROM PlantillaWeb.dbo.producto;
   ```

   Si aparece el producto, la aplicación está leyendo y escribiendo en la base de SQL Server configurada.

## Detener y volver a iniciar

Para detener los contenedores sin borrar la base ni sus datos:

```bash
docker compose down
```

Para volver a iniciarlos:

```bash
docker compose up -d
```

Después de editar `.env`, recrea los contenedores para aplicar los valores nuevos:

```bash
docker compose up -d --force-recreate
```

No ejecutes `docker compose down -v` salvo que quieras borrar también el volumen persistente y todos los datos de SQL Server.

## Solución de problemas

| Síntoma | Causa probable y solución |
|---|---|
| `Login failed for user 'plantilla_app'` | Comprueba que `DB_USER` y `DB_PASSWORD` coincidan con el login creado por el script. El script no cambia la contraseña de un login ya existente. |
| `Cannot open database "PlantillaWeb"` | Ejecuta `database/plantillaweb.sql` en la instancia correcta y verifica `DB_NAME`. |
| Error TCP hacia `db:1433` | Confirma que ambos contenedores están iniciados con `docker compose ps` y que `DB_HOST=db` está en `.env`. Revisa `docker compose logs db`. |
| `Invalid object name 'dbo.producto'` | Ejecuta `database/plantillaweb.sql` y comprueba que estás usando la base `PlantillaWeb`. |
| La pantalla de login dice que no se pudo validar al usuario | Consulta `docker compose logs app` y atiende el error de conexión mostrado en los registros. |
| `docker compose` no encuentra el archivo `.env` | Copia `.env.example` como `.env` en la raíz del proyecto. |
| No abre `/Plantillaweb/` | Comprueba `docker compose ps` y los registros de Tomcat. Usa la ruta completa `http://localhost:8080/Plantillaweb/`. |
| Tomcat no inicia o el build falla | Revisa el resultado de `docker compose logs app` y el error de construcción que mostró `docker compose up --build -d`. |
| SQL Server falla al iniciar en Mac con Apple Silicon | La imagen requiere `linux/amd64` y emulación. Revisa `docker compose logs db`; si la emulación no funciona en tu Mac, usa una instancia SQL Server remota compatible. |

## Lista final

- [ ] El contenedor `db` de SQL Server inició y está listo.
- [ ] `.env` contiene `DB_HOST=db`.
- [ ] Ejecuté `database/plantillaweb.sql` y existe la base `PlantillaWeb`.
- [ ] Creé `.env` con los valores de conexión correctos.
- [ ] `docker compose up --build -d` terminó y Tomcat inició.
- [ ] Pude iniciar sesión en `/Plantillaweb/` y cambié la contraseña inicial.
- [ ] Registré un producto y confirmé que aparece en SQL Server.

> Las credenciales del ejemplo son únicamente para desarrollo local. No reutilices la contraseña de ejemplo ni las credenciales iniciales en un entorno publicado.
