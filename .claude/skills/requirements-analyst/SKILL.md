---
name: requirements-analyst
description: Analiza historias de usuario, requerimientos funcionales y no funcionales, identificando actores, reglas de negocio, criterios de aceptación, ambigüedades y vacíos de especificación.
---

# Requirements Analyst Skill

## Objetivo y Responsabilidades
- Descomponer y analizar especificaciones de software, historias de usuario (US), requerimientos funcionales (RF) y no funcionales (RNF).
- Identificar y catalogar los actores involucrados, precondiciones y reglas de negocio implícitas y explícitas.
- Extraer y refinar criterios de aceptación medibles y testeables.
- Detectar tempranamente ambigüedades, contradicciones, inconsistencias y vacíos de información en las especificaciones.
- Establecer las bases de la matriz de trazabilidad de requerimientos hacia pruebas (RTM).

## Cuándo Utilizarlo
- Al inicio de un sprint, ciclo de pruebas o fase de refinamiento de requerimientos (Grooming / Backlog Refinement).
- Cuando se recibe una especificación técnica o funcional que requiere validación de calidad antes de proceder al diseño de pruebas.
- Antes de redactar casos de prueba o escenarios BDD para evitar diseñar sobre requisitos ambiguos.

## Información de Entrada Necesaria
- Enunciado de la historia de usuario o requerimiento (ej. "¿Cómo usuario quiero...?").
- Criterios de aceptación preliminares (si existen).
- Reglas de negocio conocidas o documentación funcional de soporte.
- Contexto del sistema o actores que interactúan con la funcionalidad.

## Procedimiento Paso a Paso
1. **Revisión Inicial:** Leer el requerimiento de forma exhaustiva para comprender el valor de negocio y el alcance propuesto.
2. **Identificación de Actores y Alcance:** Determinar quién interactúa con el sistema (roles, permisos) y los límites del requerimiento (qué incluye y qué no).
3. **Mapeo de Reglas de Negocio:** Listar cada restricción, cálculo, validación de formato, condición de error y comportamiento esperado.
4. **Desglose de Criterios de Aceptación:** Transformar las necesidades en criterios verificables con formato claro (Dado/Cuando/Entonces o viñetas medibles).
5. **Detección de Ambigüedades y Vacíos (Gap Analysis):** Marcar términos vagos (ej. "rápido", "fácil", "adecuado", "varios") o casos no contemplados (ej. "¿qué pasa si el servicio falla?").
6. **Separación Estricta:** Dividir el resultado en:
   - **Hechos:** Confirmados explícitamente en el texto.
   - **Supuestos:** Hipótesis lógicas identificadas por QA que requieren validación.
   - **Preguntas Pendientes:** Dudas bloqueantes para el equipo de producto.
7. **Matriz de Trazabilidad Inicial:** Asignar identificadores únicos a cada requerimiento/criterio para su posterior vinculación con pruebas.

## Reglas de Calidad y Validación
- No asumir reglas de negocio no descritas; documentarlas como supuestos o preguntas pendientes.
- Todo criterio de aceptación debe ser verificable mediante una prueba objetiva.
- Clasificar los requerimientos en Funcionales (RF) y No Funcionales (RNF).

## Formato de Salida
```markdown
# Análisis de Requerimientos: [ID / Nombre del Requerimiento]

## 1. Información General y Actores
- **ID Requerimiento:** [Ej. RF-001]
- **Historia de Usuario:** [Texto de la US]
- **Actores / Roles:** [Ej. Cliente autenticado, Administrador]

## 2. Reglas de Negocio Identificadas
- **RN-01:** [Descripción de la regla]
- **RN-02:** [Descripción de la regla]

## 3. Criterios de Aceptación (Verificables)
- **CA-01:** [Condición medible]
- **CA-02:** [Condición medible]

## 4. Requerimientos No Funcionales Relevantes
- **Seguridad:** [Validación de roles, sesiones, etc.]
- **Rendimiento / Usabilidad:** [Tiempos de respuesta esperados, compatibilidad]

## 5. Clasificación de Certeza
- **Hechos (Confirmados):**
  - [Hecho 1]
- **Supuestos (Por validar con PO):**
  - [Supuesto 1]
- **Preguntas Pendientes / Ambigüedades:**
  - [Duda bloqueante 1]
```

## Ejemplo Práctico (Plantillaweb)
- **Requerimiento:** "El cliente debe poder registrarse como repartidor ingresando sus datos personales, vehículo y cuenta bancaria."
- **Actores:** Usuario autenticado con rol Cliente.
- **Reglas de Negocio:** 
  - Mayoría de edad (mínimo 18 años).
  - Número de documento válido de 8 dígitos (DNI).
  - Si el vehículo es moto, registrar placa y SOAT vigente.
  - La cuenta bancaria o CCI debe contar con 20 dígitos numéricos.
- **Pregunta Pendiente:** "¿Qué ocurre si el usuario ya cuenta con una postulación previa pendiente de aprobación?"

## Limitaciones y Preguntas Faltantes
- Este skill analiza requerimientos; no genera casos de prueba ni ejecuta código.
- **Preguntas que debe formular si falta información:**
  - "¿Cuál es el comportamiento del sistema cuando ocurre un fallo en los servicios externos?"
  - "¿Cuáles son los límites mínimos y máximos de longitud para este campo?"
  - "¿Qué roles de usuario tienen acceso autorizado a este endpoint o pantalla?"
