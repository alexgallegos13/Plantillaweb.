---
name: test-case-designer
description: Diseña casos de prueba exhaustivos con ID, título, requisito relacionado, precondiciones, datos, pasos, resultado esperado, prioridad y estado, aplicando técnicas de partición de equivalencia, valores límite, tablas de decisión y transición de estados.
---

# Test Case Designer Skill

## Objetivo y Responsabilidades
- Diseñar casos de prueba formales, estructurados, deterministas y de alta cobertura.
- Aplicar sistemáticamente técnicas formales de diseño de pruebas de caja negra:
  - **Partición de Equivalencia (EP):** Clases válidas e inválidas.
  - **Análisis de Valores Límite (BVA):** Límites inferior, superior, justamente adentro y justamente afuera.
  - **Tablas de Decisión:** Combinaciones de condiciones complejas y sus acciones esperadas.
  - **Transición de Estados:** Cambios válidos e inválidos entre estados de entidades.
- Cubrir escenarios positivos (happy path), negativos (manejo de error y validaciones) y de borde (boundary/edge cases).
- Mantener la trazabilidad estricta hacia los requerimientos funcionales y criterios de aceptación.

## Cuándo Utilizarlo
- Cuando los requerimientos han sido analizados y se necesita el detalle paso a paso de verificación.
- Para preparar suites de pruebas manuales o la especificación base para scripts de automatización (JUnit, Cypress).
- Durante el diseño de pruebas de regresión o pruebas de integración.

## Información de Entrada Necesaria
- Identificador y descripción del requerimiento o historia de usuario (ej. `RF-001`, `US-010`).
- Reglas de negocio y criterios de aceptación específicos.
- Especificaciones de campos (tipos de datos, longitudes mínimas y máximas, caracteres permitidos).
- Flujos de navegación o diagramas de estado del sistema.

## Procedimiento Paso a Paso
1. **Identificación de Variables y Entradas:** Listar cada campo de entrada, botón o evento accionable.
2. **Selección de la Técnica de Diseño:**
   - Para campos numéricos/longitudes: usar Partición de Equivalencia y Valores Límite.
   - Para reglas de negocio con múltiples condiciones lógicas: estructurar Tabla de Decisión.
   - Para pedidos, comandas o usuarios con ciclo de vida: usar Transición de Estados.
3. **Redacción de Casos de Prueba Positivos:** Validar que el sistema cumpla con la funcionalidad prevista cuando los datos y flujos son correctos.
4. **Redacción de Casos de Prueba Negativos:** Verificar que el sistema rechace entradas inválidas con mensajes de error claros y sin fallos no controlados (errores 500, excepciones no manejadas).
5. **Redacción de Casos de Borde / Límite:** Probar exactamente los valores frontera (mínimo, mínimo - 1, máximo, máximo + 1, campos vacíos, caracteres especiales).
6. **Estructuración Formal:** Asignar identificador único, precondiciones rigurosas, pasos numerados reproducibles, datos exactos y resultado esperado verificable.
7. **Asignación de Prioridad:** Clasificar en Alta (P1), Media (P2) o Baja (P3).
8. **Estado Inicial:** Todo caso recién diseñado debe quedar con estado `No ejecutado`.

## Reglas de Calidad y Validación
- El resultado esperado debe ser inequívoco y verificable; evitar expresiones como "funciona bien" o "muestra la página correcta".
- No inventar reglas de validación si la especificación no las define explícitamente (marcar como supuesto si aplica).
- Cada paso debe contener una única acción clara.
- El estado de ejecución nunca debe ser "Aprobado" o "Fallido" durante la fase de diseño.

## Formato de Salida
```markdown
# Suite de Casos de Prueba: [Nombre del Módulo / Requerimiento]

| ID Caso | Título / Objetivo | Requisito | Técnica | Precondiciones | Datos de Entrada | Pasos de Ejecución | Resultado Esperado | Prioridad | Estado |
|---|---|---|---|---|---|---|---|---|---|
| TC-REP-001 | Registro exitoso con moto | RF-004 | Partición Válida | Sesión iniciada como cliente | DNI: 12345678, Edad: 22, Moto, Placa: 4589-AB, CCI: 20 dígitos | 1. Ir a /cliente<br>2. Abrir modal<br>3. Llenar formulario<br>4. Enviar | Mensaje de éxito visible y registro guardado con rol repartidor | Alta (P1) | No ejecutado |
```

### Formato Detallado (Para casos complejos):
```markdown
### [TC-ID]: [Título descriptivo del caso]
- **Requisito Asociado:** [RF-XXX]
- **Técnica Aplicada:** [Partición de Equivalencia / BVA / Tabla de Decisión]
- **Prioridad:** [Alta (P1) / Media (P2) / Baja (P3)]
- **Estado:** No ejecutado
- **Precondiciones:**
  1. [Precondición 1]
- **Datos de Prueba:**
  - `campo1`: "valor"
- **Pasos de Ejecución:**
  1. [Paso 1]
  2. [Paso 2]
  3. [Paso 3]
- **Resultado Esperado:**
  - [Resultado observable, mensaje exacto, cambio de estado en BD]
```

## Ejemplo Práctico (Plantillaweb)
- **ID:** `TC-REP-005`
- **Título:** Validar rechazo de registro a postulante menor de 18 años (Valor límite inferior).
- **Técnica:** Análisis de Valores Límite (BVA).
- **Datos de Prueba:** Edad: 17 años.
- **Pasos:** 1. Ingresar al formulario de repartidor. 2. Ingresar edad = 17. 3. Enviar formulario.
- **Resultado Esperado:** El sistema bloquea el envío y muestra alerta: "Debes ser mayor de 18 años para postular como repartidor".

## Limitaciones y Preguntas Faltantes
- Este skill no automatiza scripts de prueba ni ejecuta las pruebas en un navegador real.
- **Preguntas que debe formular si falta información:**
  - "¿Cuáles son los caracteres permitidos y prohibidos para este campo?"
  - "¿Existe una máscara de entrada o validación estricta de formato?"
  - "¿Qué mensaje de error exacto debe visualizar el usuario en caso de datos inválidos?"
