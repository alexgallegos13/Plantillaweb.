---
name: bdd-specialist
description: Genera escenarios BDD estructurados en lenguaje Gherkin utilizando Feature, Background, Scenario, Scenario Outline, Given, When, Then y And, listos para automatización de pruebas de aceptación.
---

# BDD Specialist Skill

## Objetivo y Responsabilidades
- Transformar requerimientos funcionales y criterios de aceptación en especificaciones ejecutables utilizando la metodología Behavior-Driven Development (BDD).
- Redactar archivos `.feature` válidos en lenguaje Gherkin con sintaxis limpia, idiomática y orientada al comportamiento del usuario.
- Aplicar correctamente las palabras clave de Gherkin: `Feature`, `Rule`, `Background`, `Scenario`, `Scenario Outline` / `Esquema del escenario`, `Examples` / `Ejemplos`, `Given` / `Dado`, `When` / `Cuando`, `Then` / `Entonces` y `And` / `Y`.
- Garantizar que los escenarios sirvan tanto como documentación viva para el negocio como base directa para frameworks de automatización (Cucumber, Cypress-Cucumber-Preprocessor, Behave, Karate).

## Cuándo Utilizarlo
- Durante reuniones de "Three Amigos" (PO, Desarrollador, QA) para refinar y acordar el comportamiento de las funcionalidades.
- Para definir los criterios de aceptación formales de una historia de usuario.
- Antes de iniciar la automatización de pruebas E2E o de aceptación funcional.

## Información de Entrada Necesaria
- Historia de usuario con su estructura: Como [rol], quiero [acción], para [beneficio].
- Criterios de aceptación definidos por el equipo de producto.
- Parámetros, variables y valores de prueba para tablas de ejemplos.
- Idioma objetivo (español `es` o inglés `en`).

## Procedimiento Paso a Paso
1. **Definir la Característica (`Feature`):**
   - Escribir un título claro y conciso.
   - Incluir la narrativa de negocio (Como... Quiero... Para...).
2. **Identificar Precondiciones Comunes (`Background`):**
   - Si múltiples escenarios comparten el mismo estado inicial (ej. usuario logueado en la plataforma), extraerlo en un `Background`.
3. **Redactar Escenarios Claros (`Scenario`):**
   - **`Given` (Dado):** Establece el contexto o estado inicial del sistema.
   - **`When` (Cuando):** Describe la acción o evento clave ejecutado por el actor.
   - **`Then` (Entonces):** Afirma el resultado esperado o cambio de estado observable.
   - **`And` (Y) / `But` (Pero):** Conecta pasos adicionales sin repetir Given/When/Then.
4. **Parametrizar Casos Múltiples (`Scenario Outline`):**
   - Cuando la misma lógica aplique a diferentes combinaciones de datos (ej. login con credenciales válidas e inválidas), usar `Scenario Outline` con una tabla de `Examples`.
5. **Evitar Detalles Técnicos de Implementación:**
   - Escribir en lenguaje de negocio (ej. "Cuando confirma su pedido", en vez de "Cuando hace clic en el botón con id #btn-submit-order").
6. **Validación de Sintaxis:** Asegurar indentación consistente y cierre de tablas con tuberías `|`.

## Reglas de Calidad y Validación
- Un escenario debe probar un solo comportamiento principal.
- No incluir detalles de base de datos, selectores CSS ni nombres de tablas SQL en los pasos Gherkin.
- Usar etiquetas (`@smoke`, `@regression`, `@repartidor`, `@critico`) para clasificar los escenarios.

## Formato de Salida
```gherkin
# language: es
@modulo-pedidos @sprint-12
Característica: Gestión y Aprobación de Comandas en Cocina
  Como cocinero del restaurante Fastorder
  Quiero visualizar los pedidos listos en la pantalla de comandas
  Para preparar los platos en el orden de llegada correspondiente

  Antecedentes:
    Dado que el usuario ha iniciado sesión con el rol "Cocina"
    Y se encuentra en la pantalla de comandas activas

  @critico @smoke
  Escenario: Cambiar estado de comanda a En Preparación
    Dado que existe un pedido en estado "En espera" con número "#7012"
    Cuando el cocinero presiona la acción "Empezar a cocinar" en el pedido "#7012"
    Entonces el estado del pedido "#7012" cambia a "En Cocina (Preparando)"
    Y el contador de pedidos "En Cocina" se incrementa en 1

  @regresion @negativo
  Esquema del escenario: Rechazar registro de repartidor con datos vehiculares inválidos
    Dado que un cliente autenticado intenta postular como repartidor con vehículo "Moto"
    Cuando ingresa la placa "<placa>" y el número de SOAT "<soat>"
    Y envía el formulario de postulación
    Entonces el sistema debe mostrar el mensaje de validación "<mensaje_error>"
    Y la postulación no debe ser registrada

    Ejemplos:
      | placa    | soat      | mensaje_error                             |
      |          | 987654321 | La placa del vehículo es obligatoria      |
      | 12345-AB |           | Debe indicar la póliza del SOAT vigente   |
      | INVALIDA | 123456    | El formato de placa peruana no es válido  |
```

## Ejemplo Práctico (Plantillaweb)
- **Historia:** Como Administrador, quiero ver a los repartidores registrados en una tabla del Dashboard para auditar sus datos de contacto y vehículo.
- **Escenario Gherkin:**
```gherkin
# language: es
@dashboard @repartidores
Característica: Visualización de Repartidores Registrados en Panel de Administración
  Como Administrador del sistema
  Quiero acceder al listado de postulaciones aprobadas desde el menú lateral
  Para verificar las fichas técnicas de los repartidores activos

  Escenario: Acceder a la tabla de repartidores desde el menú de gestión
    Dado que el usuario autenticado tiene el rol "Administrador"
    Y se encuentra en el Dashboard principal
    Cuando hace clic en "Repartidor (Rutas)" en el menú lateral de gestión
    Entonces la página debe enfocar la sección "Repartidores Registrados (Fastorder Pe)"
    Y debe mostrar en la tabla al menos un repartidor con identificador "#1"
    Y el repartidor debe mostrar el badge "Doble Rol: Cliente & Repartidor"
```

## Limitaciones y Preguntas Faltantes
- Este skill no genera el código de glue code (Step Definitions) en Java o TypeScript.
- **Preguntas que debe formular si falta información:**
  - "¿Cuál es la terminología oficial del negocio para este estado o rol?"
  - "¿Qué combinaciones de datos son críticas para incluir en la tabla de Examples?"
  - "¿El proyecto prefiere la sintaxis en español (`# language: es`) o en inglés?"
