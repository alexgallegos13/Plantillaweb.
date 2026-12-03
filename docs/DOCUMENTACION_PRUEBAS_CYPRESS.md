# Documentación Técnica: Pruebas Automatizadas End-to-End con Cypress

> **Proyecto:** Sistema Web / Inventario (Fastorder - Plantillaweb)  
> **Área:** Control de Calidad de Software (QA & Testing)  
> **Tecnologías:** Cypress 15.21.1, Node.js, Docker, Tomcat 10.1, SQL Server  
> **Fecha:** Noviembre 2026  

---

## 1. Introducción y Fundamentos Teóricos

### 1.1 ¿Qué es una prueba automatizada?
Una prueba automatizada es un programa que ejecuta de forma autónoma una serie de casos de prueba previamente codificados, interactuando con la aplicación como lo haría un usuario final, y validando si el comportamiento y las respuestas del sistema corresponden a los resultados esperados sin intervención humana.

### 1.2 ¿Qué son las pruebas End-to-End (E2E)?
Las pruebas **End-to-End (de punta a punta)** verifican el flujo completo de la aplicación, desde la interfaz de usuario en el navegador web hasta la capa de controladores, lógica de negocio y base de datos persistente.

```text
Cypress ──► Navegador ──► Aplicación (Docker, puerto 8080) ──► SQL Server
   ▲                                                           │
   └──────────────── comprueba lo que aparece ─────────────────┘
```

### 1.3 Estructura estándar de una prueba E2E
Cada prueba en Cypress sigue el ciclo estándar de testing:

| Etapa | Descripción | Ejemplo en el proyecto |
| :--- | :--- | :--- |
| **1. Abrir (`Visit`)** | Entra a una página específica. | `cy.visit("/login")` |
| **2. Actuar (`Act`)** | Realiza las acciones del usuario. | `cy.get("#usuario").type("admin")`<br>`cy.contains("button", "Ingresar").click()` |
| **3. Comprobar (`Assert`)** | Verifica que el resultado sea correcto. | `cy.location("pathname").should("eq", "/login")`<br>`cy.get(".swal2-title").should("have.text", "...")` |

---

## 2. Requisitos Previos y Entorno

Para replicar y ejecutar las pruebas se requiere:

- **Node.js**: v20.x o superior (entorno verificado con Node v25.9.0 y npm 11.12.1).
- **Docker & Docker Compose**: Contenedores activos para `plantillaweb-app-1` (Tomcat) y `plantillaweb-db-1` (SQL Server).
- **Base de datos inicializada**: Al menos un usuario administrador registrado (para evitar redirección inicial a `/instalacion`).
- **Navegador compatible**: Chrome, Chromium o el navegador headless integrado de Electron.

---

## 3. Instalación y Configuración del Proyecto

### 3.1 Instalación de Cypress
En la raíz del proyecto (`Plantillaweb`), Cypress se instaló como dependencia de desarrollo:

```bash
npm install --save-dev --save-exact cypress
```

Para verificar que el binario de Cypress se descargó y enlazó correctamente:
```bash
npx cypress verify
npx cypress --version
```

### 3.2 Configuración del Runner (`cypress.config.js`)
Se configuró el archivo central de opciones de Cypress en la raíz del proyecto:

```javascript
const { defineConfig } = require("cypress");

module.exports = defineConfig({
  e2e: {
    // Dirección base de la aplicación web
    baseUrl: "http://localhost:8080",
    
    // Patrón de descubrimiento de suites de pruebas
    specPattern: "cypress/e2e/**/*.cy.js",
    
    // Desactiva soporte compartido no requerido por ahora
    supportFile: false,
    
    // Optimización de recursos: sin grabaciones de video ni capturas en fallos
    screenshotOnRunFailure: false,
    video: false,
  },
});
```

### 3.3 Automatización en `package.json`
Se añadieron los scripts de ejecución en `package.json`:

```json
"scripts": {
  "build": "tailwindcss -i src/main/frontend/app.css -o src/main/webapp/assets/css/app.css --minify",
  "dev": "tailwindcss -i src/main/frontend/app.css -o src/main/webapp/assets/css/app.css --watch",
  "cy:open": "env -u ELECTRON_RUN_AS_NODE cypress open",
  "cy:run": "env -u ELECTRON_RUN_AS_NODE cypress run"
}
```

---

## 4. Casos de Prueba Implementados

El archivo de pruebas se ubica en `cypress/e2e/login.cy.js`.

### Código Fuente de la Suite:

```javascript
// Pruebas de la pantalla de inicio de sesión.
// No usan credenciales reales ni modifican datos de la base.
describe("Inicio de sesión", () => {

  it("muestra el formulario de login", () => {
    cy.visit("/login");

    cy.contains("h1", "Iniciar sesión").should("be.visible");
    cy.get("#usuario").should("be.visible");
    cy.get("#password").should("be.visible");
    cy.contains("button", "Ingresar al sistema").should("be.visible");
  });

  it("envía al login a quien entra al dashboard sin sesión", () => {
    cy.visit("/dashboard");

    cy.location("pathname").should("eq", "/login");
  });

  it("rechaza un usuario o contraseña incorrectos", () => {
    cy.visit("/login");

    cy.get("#usuario").type("usuario_inexistente_cypress");
    cy.get("#password").type("clave-incorrecta");
    cy.contains("button", "Ingresar al sistema").click();

    cy.location("pathname").should("eq", "/login");
    cy.get(".swal2-title").should("have.text", "Usuario o contraseña incorrectos");
  });

  it("indica cómo recuperar la contraseña", () => {
    cy.visit("/login");

    cy.get("#linkOlvido").click();

    cy.get(".swal2-title").should("have.text", "Recuperar contraseña");
  });

});
```

### Detalle de cada caso de prueba:

1. **CP-01: Verificación de elementos del formulario**
   - **Objetivo:** Comprobar que la vista `/login` renderiza los elementos esenciales para el usuario.
   - **Aserciones:** Título `h1` visible, campo `#usuario` visible, campo `#password` visible y botón `Ingresar al sistema` visible.
2. **CP-02: Protección de rutas privadas (AuthFilter)**
   - **Objetivo:** Garantizar que rutas protegidas como `/dashboard` no sean accesibles sin autenticación.
   - **Aserciones:** La URL final del navegador redirige estrictamente a `/login`.
3. **CP-03: Manejo de credenciales inválidas**
   - **Objetivo:** Asegurar que el sistema no permita el acceso a usuarios no autorizados o contraseñas erróneas.
   - **Aserciones:** La página permanece en `/login` y SweetAlert2 muestra la alerta con título *"Usuario o contraseña incorrectos"*.
4. **CP-04: Asistencia para recuperación de contraseña**
   - **Objetivo:** Permitir al usuario acceder a las instrucciones para recuperar el acceso a su cuenta.
   - **Aserciones:** Al hacer clic en `#linkOlvido`, se despliega un diálogo informativo con el título *"Recuperar contraseña"*.

---

## 5. Guía de Ejecución y Verificación

### 5.1 Modo Consola / Headless (CI / CD)
Ideal para ejecuciones automáticas y revisiones rápidas:

```bash
npm run cy:run
```

**Resultado de ejecución:**
```text
  Inicio de sesión
    ✓ muestra el formulario de login (1704ms)
    ✓ envía al login a quien entra al dashboard sin sesión (86ms)
    ✓ rechaza un usuario o contraseña incorrectos (1017ms)
    ✓ indica cómo recuperar la contraseña (132ms)

  4 passing (3s)
  ✔ All specs passed!
```

### 5.2 Modo Interfaz Gráfica (Cypress Interactive App)
Permite inspeccionar paso a paso cada acción en un navegador real:

1. Ejecutar en terminal:
   ```bash
   npm run cy:open
   ```
2. En la ventana de bienvenida, presionar **Continue >**.
3. Seleccionar **E2E Testing**.
4. Elegir el navegador deseado (**Chrome** o **Electron**) y pulsar **Start E2E Testing**.
5. En la lista de especificaciones, hacer clic en **`login.cy.js`**.
6. Se observará en tiempo real la ejecución de las pruebas y el estado del DOM en cada comando.

---

## 6. Buenas Prácticas Aplicadas

1. **Aislamiento de Pruebas:** Cypress limpia cookies y `localStorage` antes de cada bloque `it()`, evitando que una prueba dependa del estado de la anterior.
2. **Sin Credenciales Reales en Código:** Para validar fallos y seguridad se utilizaron datos deliberadamente falsos (`usuario_inexistente_cypress`), protegiendo la confidencialidad.
3. **Selectores Robustos:** Se priorizaron identificadores únicos del estándar HTML (`id="usuario"`, `id="password"`, `id="linkOlvido"`) en lugar de clases CSS volátiles o dependientes del diseño gráfico.
4. **Espera Implícita (Smart Waiting):** Se evitó el uso de tiempos fijos (`cy.wait(5000)`), permitiendo que Cypress reintente dinámicamente hasta 4.000 ms antes de declarar fallo.
5. **Verificación de Fallos Deliberados:** Se contrastó la prueba alterando temporalmente la expectativa a `"Texto equivocado"` para certificar que el motor de testing detecta anomalías reales de forma confiable.

