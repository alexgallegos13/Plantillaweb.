# ==============================================================================
# GUÍA DE DESPLIEGUE SEGURO EN SERVIDOR VPS (UBUNTU / DEBIAN / CENTOS)
# ==============================================================================

Este documento detalla los pasos para desplegar Fastorder de forma blindada en un servidor hosting VPS.

---

### 1. Requisitos Previos en el VPS
Asegurarse de tener instalados Docker y Docker Compose:
```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y docker.io docker-compose-v2
sudo systemctl enable --now docker
```

---

### 2. Configurar Firewall del VPS (UFW)
Cerrar todos los puertos internos y exponer únicamente SSH, HTTP (80) y HTTPS (443):
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```
*Importante:* Nunca abras el puerto 1433 hacia Internet. El servicio de base de datos se comunica internamente con la app mediante la red privada de Docker.

---

### 3. Configurar Variables de Producción
1. Clonar el repositorio en el VPS:
   ```bash
   git clone -b security-hardening-full <URL_REPOSITORIO>
   cd Plantillaweb
   ```
2. Crear el archivo `.env` basado en la plantilla:
   ```bash
   cp .env.production.example .env
   nano .env
   ```
   *Definir contraseñas de alta entropía para `MSSQL_SA_PASSWORD` y `DB_PASSWORD`.*

---

### 4. Iniciar los Contenedores
```bash
docker compose up -d --build
```
Verificar que los servicios estén activos:
```bash
docker compose ps
```

---

### 5. Aplicar Blindaje en la Base de Datos
Ejecutar el script de endurecimiento dentro del contenedor para deshabilitar `xp_cmdshell` y activar el usuario de privilegios mínimos:
```bash
docker compose exec db /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -i /scripts/security-hardening.sql
```

---

### 6. Configurar Proxy Inverso Nginx con Certificado SSL/TLS (Let's Encrypt)
Instalar Nginx y Certbot en el servidor VPS:
```bash
sudo apt install -y nginx certbot python3-certbot-nginx
```

Crear archivo de configuración en `/etc/nginx/sites-available/fastorder`:
```nginx
server {
    server_name tudominio.com www.tudominio.com;

    client_max_body_size 15M;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        # Soporte para WebSockets en tiempo real
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
```

Habilitar el sitio y solicitar el certificado SSL gratis:
```bash
sudo ln -s /etc/nginx/sites-available/fastorder /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
sudo certbot --nginx -d tudominio.com -d www.tudominio.com
```

Con esto, el proyecto queda 100% blindado con HTTPS forzado, cabeceras de seguridad activas y sin exponer puertos internos.
