---
name: test-plan-designer
description: Elabora planes de prueba completos con objetivo, alcance, fuera de alcance, estrategia, tipos de prueba, ambiente, datos, roles, riesgos, cronograma, criterios de entrada y salida, y entregables.
---

# Test Plan Designer Skill

## Objetivo y Responsabilidades
- Diseñar y formalizar Planes de Prueba (Test Plans) maestros y de nivel conforme a estándares reconocidos (IEEE 829 / ISO/IEC/IEEE 29119).
- Delimitar con precisión el alcance incluido y el fuera de alcance (In Scope / Out of Scope).
- Formular la estrategia de pruebas seleccionando los tipos y niveles de prueba adecuados (funcionales, integración, regresión, seguridad, UI/E2E).
- Identificar los requisitos de ambientes de prueba, datos de prueba y roles necesarios.
- Evaluar riesgos de producto y riesgos del proceso de pruebas con sus planes de contingencia.
- Definir criterios claros de entrada, suspensión, reanudación y salida (criterios de aceptación de QA).

## Cuándo Utilizarlo
- Al inicio de un proyecto, release mayor, épica o ciclo de pruebas formal.
- Cuando el equipo necesita coordinar recursos, cronogramas, alcances y expectativas de aseguramiento de calidad.
- Antes de iniciar el diseño detallado de casos de prueba.

## Información de Entrada Necesaria
- Documento de Requerimientos del Sistema (SRS) o historias de usuario consolidadas.
- Arquitectura general y componentes involucrados (ej. Web, API, BD, servicios externos).
- Fechas tentativas o hitos del release/sprint.
- Ambientes disponibles (desarrollo, QA/Staging, producción).
- Herramientas acordadas (ej. JUnit, Postman, Cypress).

## Procedimiento Paso a Paso
1. **Definición de Objetivos:** Establecer qué busca validar el plan de pruebas (calidad funcional, estabilidad, compatibilidad).
2. **Delimitación del Alcance:**
   - Detallar qué módulos o flujos se probarán exhaustivamente (*In Scope*).
   - Indicar explícitamente qué queda excluido y por qué (*Out of Scope*, ej. pruebas de carga masiva en este sprint).
3. **Estrategia y Niveles de Prueba:** Definir qué niveles aplicarán (Unitarias, Integración, Sistema, Aceptación UAT) y qué tipos (Humo, Funcional, Regresión, Negativas, Borde).
4. **Infraestructura y Ambientes:** Detallar URL, versiones de base de datos, navegadores y plataformas soportadas.
5. **Estrategia de Datos de Prueba (Test Data):** Identificar usuarios semilla, datos válidos, datos inválidos y dependencias de bases de datos.
6. **Matriz de Riesgos y Mitigación:** Catalogar riesgos de negocio y técnicos con probabilidad, impacto y plan de acción.
7. **Criterios de Entrada y Salida:** 
   - *Entrada:* Despliegue exitoso en QA, smoke test aprobado, requerimientos aprobados.
   - *Salida:* 100% de casos críticos ejecutados, 0 defectos bloqueantes/críticos abiertos.
8. **Roles, Responsabilidades y Entregables:** Quién diseña, ejecuta y aprueba; y qué artefactos se entregarán al cierre.

## Reglas de Calidad y Validación
- El alcance debe ser realista y medible; no usar términos vagos como "se probará todo".
- Los criterios de salida deben basarse en evidencias y métricas concretas.
- No asumir ambientes ni accesos si no han sido confirmados.

## Formato de Salida
```markdown
# Plan de Pruebas: [Nombre del Proyecto / Módulo]

## 1. Introducción y Objetivos
- **Propósito:** [Descripción del objetivo de la prueba]
- **Objetivo Principal:** [Meta de calidad del ciclo]

## 2. Alcance
- **En Alcance (In Scope):**
  - Módulo A: [Flujos a probar]
  - Módulo B: [Flujos a probar]
- **Fuera de Alcance (Out of Scope):**
  - [Pruebas o módulos excluidos con justificación]

## 3. Estrategia y Tipos de Prueba
- **Niveles:** Pruebas de Sistema, Pruebas de Integración.
- **Tipos:** Pruebas Funcionales, Pruebas de Regresión, Pruebas de Humo (Smoke Test).
- **Herramientas de Apoyo:** [Ej. Cypress para E2E, Postman para API, JUnit para integración DAO]

## 4. Ambiente de Pruebas y Datos
- **Ambiente:** [Ej. Staging / Docker Localhost:8080]
- **Navegadores / Plataformas:** [Chrome, Firefox, Safari, Mobile Viewports]
- **Datos de Prueba:** [Usuarios de prueba por rol, credenciales seguras de testing]

## 5. Criterios de Aceptación del Ciclo
- **Criterios de Entrada:** [Condiciones mínimas para iniciar]
- **Criterios de Suspensión y Reanudación:** [Qué suspende las pruebas]
- **Criterios de Salida:** [Definición de Done para QA]

## 6. Gestión de Riesgos
| Riesgo | Probabilidad | Impacto | Plan de Mitigación |
|---|---|---|---|
| [Riesgo 1] | Media | Alta | [Acción preventiva] |

## 7. Roles, Responsabilidades y Entregables
- **Roles:** QA Analyst (Diseño/Ejecución), Dev Lead (Resolución), PO (Aprobación).
- **Entregables:** Plan de Pruebas, Casos de Prueba, Reportes de Defectos, Informe Final de QA.
```

## Ejemplo Práctico (Plantillaweb)
- **Módulo:** Módulo de Postulación de Repartidores y Aprobación en Dashboard.
- **In Scope:** Flujo de registro cliente a repartidor, validaciones de vehículo (moto/bicicleta), visualización en tabla de administración `seccionRepartidoresDashboard`, modal de expediente.
- **Out of Scope:** Pasarela de pago de nóminas semanal (requiere integración bancaria en fase 2).
- **Criterio de salida:** 0 defectos de severidad Crítica o Alta abiertos.

## Limitaciones y Preguntas Faltantes
- Este skill no diseña los pasos detallados de cada caso de prueba individual ni ejecuta tests.
- **Preguntas que debe formular si falta información:**
  - "¿Cuál es la fecha límite de entrega de los resultados de prueba?"
  - "¿Qué ambientes y datos de prueba están disponibles y quién los administra?"
  - "¿Existen pruebas no funcionales (rendimiento o seguridad estricta) requeridas para este release?"
