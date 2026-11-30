# PLAN DE PRUEBAS MAESTRO (MASTER TEST PLAN)
**Proyecto:** QA ENGINEER AGENT / Plantillaweb (Fastorder Pe)  
**Versión:** 1.0.0  
**Fecha:** 17 de Noviembre de 2026  
**Responsable:** QA Engineer Agent  
**Estado:** Aprobado para Ejecución  
**Estándar de Referencia:** ISO/IEC/IEEE 29119-3 / IEEE 829  

---

## 1. INTRODUCCIÓN Y OBJETIVOS

### 1.1 Propósito del Documento
El propósito de este Plan de Pruebas es definir el alcance, enfoque, recursos, ambiente, cronograma, riesgos y criterios de aceptación para el aseguramiento de la calidad de la plataforma web **Plantillaweb (Fastorder Pe)**, enfocándose en los módulos operativos clave:
1. Autenticación y control de acceso basado en roles (RBAC).
2. Catálogo público de clientes y gestión de pedidos.
3. Postulación y registro de repartidores (Fastorder Pe) con doble rol.
4. Panel administrativo (Dashboard) con auditoría de comandas y repartidores registrados.
5. Pantallas operativas de Cocina (KDS) y Caja (Cajero).

### 1.2 Objetivo Principal de Calidad
- Garantizar que las funcionalidades críticas del sistema operen de forma correcta, íntegra y segura bajo las reglas de negocio establecidas.
- Asegurar que la integridad de la base de datos (SQL Server) no se vea comprometida por entradas inválidas o desbordamientos de datos.
- Proveer trazabilidad completa entre requerimientos, casos de prueba y defectos detectados.

---

## 2. ALCANCE DE LAS PRUEBAS

### 2.1 En Alcance (In Scope)
- **Módulo 1: Autenticación y Sesiones**
  - Inicio de sesión con credenciales locales (`admin`, `cocina`, `cajero`, etc.).
  - Manejo de tokens CSRF en formularios sensibles.
  - Cierre de sesión y expiración segura de cookies de sesión.
  - Redirección automática según el rol asignado (`getRutaInicio()`).
- **Módulo 2: Postulación y Registro de Repartidores**
  - Formulario de registro desde la vista de cliente.
  - Validación de mayoría de edad (mínimo 18 años).
  - Validación de documentos vehiculares según tipo de transporte (Moto vs. Bicicleta).
  - Registro de información de cobro (Yape/Plin, Banco, CCI de 20 dígitos).
  - Asignación de identificador único correlativo (`#1`, `#2`, etc.) y doble rol (Cliente & Repartidor).
- **Módulo 3: Panel Administrativo (Dashboard)**
  - Navegación fluida desde el menú lateral sin parpadeo de pantalla.
  - Acceso directo a la tabla de *Repartidores Registrados (Fastorder Pe)* (`#seccionRepartidoresDashboard`) sin redirigir a pantallas operativas de chofer.
  - Modal interactivo de ficha técnica completa del expediente del repartidor.
  - Métricas KPI del dashboard (Total de pedidos, Usuarios activos, En Cocina, En Despacho, Repartidores).
- **Módulo 4: Operaciones de Cocina y Caja**
  - Avance de estados de comanda en Cocina (`espera` -> `preparando` -> `listo`).
  - Validación de comprobantes y pagos en Cajero.
  - Botón de retorno al *Panel Admin* para usuarios administradores.
- **Módulo 5: Interfaz Web y Responsividad**
  - Adaptabilidad de vistas en resoluciones móviles, tablets y escritorio.
  - Verificación de renderizado de elementos vectoriales (SVG de marcas asociadas).

### 2.2 Fuera de Alcance (Out of Scope)
- Pruebas de estrés y rendimiento concurrente con más de 10,000 usuarios simultáneos (planificado para Fase de Carga masiva).
- Integración real con pasarelas de pago externas con cobro monetario en producción (se utiliza entorno simulado/test).
- Pruebas de compatibilidad con navegadores obsoletos (Internet Explorer 11 o versiones no compatibles con HTML5/ES6).

---

## 3. ESTRATEGIA Y NIVELES DE PRUEBA

```
+-------------------------------------------------------------+
|                     PRUEBAS DE SISTEMA (E2E)                |
|           Flujos completos de usuario mediante Cypress      |
+-------------------------------------------------------------+
                              |
+-------------------------------------------------------------+
|                 PRUEBAS DE INTEGRACIÓN (API / HTTP)         |
|         Servlets, Endpoints JSON y llamadas Postman         |
+-------------------------------------------------------------+
                              |
+-------------------------------------------------------------+
|                   PRUEBAS UNITARIAS / DAO                   |
|     Conexión SQL Server, consultas y modelos con JUnit      |
+-------------------------------------------------------------+
```

### 3.1 Niveles de Prueba
1. **Pruebas de Componentes / Unitarias (JUnit):**
   - Validación de consultas en `UsuarioDAO`, `PedidoDAO` y `RepartidorPostulacionDAO`.
   - Control de transacciones JDBC y no truncamiento de cadenas.
2. **Pruebas de Integración y Servicios (Postman / HTTP):**
   - Solicitudes `GET` y `POST` a servlets (`/dashboard`, `/repartidor`, `/cajero`, `/pedidos`).
   - Verificación de códigos de estado HTTP (200, 302, 400, 401, 500).
   - Respuestas en formato JSON (`?formato=json`).
3. **Pruebas de Sistema y E2E (Cypress / Manuales):**
   - Recorrido punta a punta de los flujos de cliente, repartidor y administrador.

### 3.2 Tipos de Prueba Aplicados
- **Pruebas de Humo (Smoke Testing):** Verificación de despliegue saludable tras cada reinicio de Tomcat/Docker.
- **Pruebas Funcionales Positivas (Happy Path):** Cumplimiento exacto de los requisitos del negocio.
- **Pruebas Funcionales Negativas:** Ingreso de datos erróneos, campos requeridos vacíos, credenciales inválidas.
- **Pruebas de Valores Límite y Borde:** Longitud de campos de texto, cédulas/DNI, edades límite (17 vs 18 años).
- **Pruebas de Regresión:** Verificación de que correcciones no alteren módulos existentes.

---

## 4. AMBIENTES Y DATOS DE PRUEBA

### 4.1 Infraestructura del Ambiente
| Componente | Especificación Técnica |
| :--- | :--- |
| **Servidor de Aplicaciones** | Apache Tomcat 10.1 (Java 17 / Jakarta EE) en Docker `plantillaweb-app-1` |
| **Base de Datos** | Microsoft SQL Server 2022 en Docker `plantillaweb-db-1` (Puerto 1433) |
| **Base de Datos Nombre** | `PlantillaWeb` |
| **URL Base de la App** | `http://localhost:8080/Plantillaweb` |
| **Navegadores Soportados** | Google Chrome (última versión), Mozilla Firefox, Apple Safari, Microsoft Edge |

### 4.2 Datos de Prueba Semilla (Test Data)
| Rol | Usuario | Contraseña | Propósito de la Cuenta |
| :--- | :--- | :--- | :--- |
| **Administrador** | `admin` | `admin123` | Control total del sistema, auditoría y panel admin |
| **Cocina** | `cocina` | *(Gestión interna)* | Gestión de comandas KDS |
| **Cajero** | `cajero` | *(Gestión interna)* | Validación de comprobantes y pagos |
| **Cliente / Repartidor** | `alex.repartidor` | *(OAuth / Local)* | Flujo de delivery y doble rol |

---

## 5. GESTIÓN DE RIESGOS Y PLAN DE CONTINGENCIA

| ID | Riesgo Identificado | Probabilidad | Impacto | Estrategia de Mitigación |
| :--- | :--- | :---: | :---: | :--- |
| **RSK-01** | Truncamiento de cadenas en columnas `VARCHAR` al postular repartidores | Alta | Alto | Validación estricta en frontend, `safeSubstring` en Servlets y dimensionamiento adecuado en esquemas de BD. |
| **RSK-02** | Redirección incorrecta del administrador a vistas de chofer operativo | Media | Medio | Separación de rutas de navegación en `menu.jspf` vinculando el ancla administrativa `#seccionRepartidoresDashboard`. |
| **RSK-03** | Inconsistencia en sesiones concurrentes de doble rol (Cliente y Repartidor) | Media | Alto | Verificación en `Usuario.java` con banderas booleanas `isCliente()` y `isRepartidor()`. |
| **RSK-04** | Caída o desconexión del contenedor SQL Server en Docker | Baja | Crítico | Verificación de persistencia mediante volúmenes Docker y scripts idempotentes en `database/`. |

---

## 6. CRITERIOS DE ENTRADA, SUSPENSIÓN Y SALIDA

### 6.1 Criterios de Entrada (Entry Criteria)
- Contenedores Docker `plantillaweb-app-1` y `plantillaweb-db-1` en estado `running`.
- Tablas base inicializadas y usuario `admin` activo en `dbo.usuario`.
- Plan de Pruebas aprobado por el equipo de QA y Desarrollo.

### 6.2 Criterios de Suspensión y Reanudación
- **Suspensión:** Falla en el despliegue de Tomcat (HTTP 404 generalizado) o bloqueo de base de datos que impida el login del administrador.
- **Reanudación:** Corrección del error de arranque, verificación de conexión a SQL Server y ejecución exitosa de un Smoke Test básico.

### 6.3 Criterios de Salida (Exit Criteria / Definition of Done)
- **100%** de los casos de prueba de prioridad Alta (P1) ejecutados.
- Tasa de aprobación mínima del **95%** en la suite de pruebas funcionales.
- **0 defectos de Severidad Crítica (S1) o Alta (S2)** en estado Abierto.
- Todos los defectos cerrados deben contar con su prueba de re-test y regresión aprobada.
- Emisión formal del Informe Final de Calidad (`qa-report-generator`).

---

## 7. ROLES, RESPONSABILIDADES Y ENTREGABLES

### 7.1 Matriz RACI
| Actividad / Hito | QA Engineer Agent | Desarrollador Lead | Product Owner |
| :--- | :---: | :---: | :---: |
| Diseño del Plan de Pruebas | **R / A** | C | I |
| Diseño de Casos de Prueba & BDD | **R / A** | C | I |
| Ejecución de Pruebas | **R** | I | I |
| Corrección de Defectos | I | **R / A** | I |
| Aprobación de Cierre (Go / No-Go) | C | C | **A** |

*R = Responsable de ejecutar | A = Aprobador final | C = Consultado | I = Informado*

### 7.2 Entregables Formales de QA
1. **Plan de Pruebas Maestro:** Este documento ([test-plan.md](file:///Users/alwx/IdeaProjects/Plantillaweb/docs/qa/test-plan.md)).
2. **Matriz de Casos de Prueba:** Archivo estructurado con casos positivos, negativos y de borde.
3. **Especificaciones BDD:** Archivos de escenarios en formato Gherkin (`.feature`).
4. **Reportes de Defectos:** Fichas técnicas de cada bug con evidencias objetivas.
5. **Informe de Cierre de Pruebas:** Resumen de métricas de ejecución, cobertura y dictamen final.
