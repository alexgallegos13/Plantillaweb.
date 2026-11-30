---
name: bug-report-specialist
description: Documenta defectos e incidencias de software con rigor técnico, incluyendo ID, título, ambiente, versión, precondiciones, pasos de reproducción, resultado esperado, resultado obtenido, evidencias, severidad, prioridad y estado, sin inventar bugs hipotéticos.
---

# Bug Report Specialist Skill

## Objetivo y Responsabilidades
- Documentar defectos de software reportados por el usuario o sustentados en evidencias de ejecución reales (logs de consola, trazas de error, respuestas HTTP, capturas).
- Redactar reportes de bugs claros, reproducibles, atómicos y libres de ambigüedades.
- Asignar objetivamente la **Severidad** (impacto técnico en el sistema) y la **Prioridad** (urgencia de resolución para el negocio).
- Proveer información suficiente para que los desarrolladores puedan aislar, reproducir y corregir la anomalía sin requerir ida y vuelta innecesario.
- **Regla estricta:** No inventar defectos hipotéticos, no fabricar logs inexistentes ni reportar como bug un comportamiento que no esté sustentado en datos proporcionados por el usuario.

## Cuándo Utilizarlo
- Cuando una prueba manual o automatizada falla con evidencia verificable.
- Cuando el usuario proporciona un error real en consola, excepción en logs de Tomcat/Docker, o comportamiento anómalo en pantalla.
- Para formalizar y categorizar incidencias detectadas durante una fase de pruebas.

## Información de Entrada Necesaria
- Descripción del comportamiento erróneo observado.
- Evidencia objetiva (captura de pantalla, mensaje de error en pantalla, log de servidor, respuesta JSON de API).
- Ambiente donde ocurrió el fallo (ej. Localhost Docker, Staging, Producción).
- Pasos previos que realizó el usuario para llegar a ese estado.
- Comportamiento que se esperaba según los requerimientos.

## Procedimiento Paso a Paso
1. **Validación de la Evidencia:** Verificar que el fallo esté documentado por el usuario con logs, capturas o texto literal de error. Si no hay evidencia, solicitarla antes de crear el reporte.
2. **Definición de Título Atómico:** Formato estándar: `[Módulo] Acción + Error observado + Bajo qué condición`.
3. **Identificación del Ambiente y Versión:** Registrar navegador, versión de software, contenedor Docker, base de datos y usuario/rol utilizado.
4. **Redacción de Pasos de Reproducción (Steps to Reproduce):** Detallar pasos mínimos, numerados y secuenciales desde un estado limpio.
5. **Diferenciación Clara:**
   - **Resultado Esperado:** Qué debía ocurrir según la especificación.
   - **Resultado Obtenido:** Qué ocurrió realmente en el sistema (citando error literal o código de estado HTTP).
6. **Clasificación de Severidad e Impacto Técnico:**
   - **Crítica (S1):** Bloqueo total del sistema, caída del servidor, pérdida de datos o vulnerabilidad grave de seguridad sin alternativa (workaround).
   - **Alta (S2):** Funcionalidad principal rota, pero el resto de la aplicación sigue operativa.
   - **Media (S3):** Funcionalidad secundaria afectada o existe un workaround viable.
   - **Baja (S4):** Defecto cosmético, error ortográfico, desalineación menor de interfaz.
7. **Clasificación de Prioridad:** Alta (P1), Media (P2) o Baja (P3).
8. **Asignación de Estado:** Estado inicial: `Nuevo` / `Abierto`.

## Reglas de Calidad y Validación
- **Prohibido inventar:** Si el usuario no aportó un stack trace, no inventar líneas de código de error.
- Un reporte de bug debe documentar **un solo defecto** (aislamiento).
- No emitir juicios de valor ni culpabilizar; mantener un tono técnico y objetivo.

## Formato de Salida
```markdown
# Reporte de Defecto: [BUG-ID] - [Título Conciso y Descriptivo]

## 1. Información General
- **ID Defecto:** BUG-[AÑO]-[CORRELATIVO]
- **Módulo / Componente:** [Ej. Autenticación / Registro Repartidor]
- **Ambiente:** [Ej. Docker Local / Tomcat 10 / SQL Server 2022]
- **Navegador / Plataforma:** [Ej. Google Chrome v120 / macOS]
- **Rol de Usuario:** [Ej. Cliente autenticado]
- **Severidad:** [Crítica (S1) / Alta (S2) / Media (S3) / Baja (S4)]
- **Prioridad:** [P1 (Urgente) / P2 (Alta) / P3 (Normal)]
- **Estado:** Abierto
- **Requisito Asociado:** [RF-XXX o Historia de Usuario]

## 2. Precondiciones
1. [Precondición 1]
2. [Precondición 2]

## 3. Pasos para Reproducir
1. Ingresar a `[URL o pantalla]`
2. Realizar `[Acción]` con datos `[Datos específicos]`
3. Presionar el botón `[Nombre del botón]`

## 4. Resultados
- **Resultado Esperado:** [Comportamiento correcto según especificación]
- **Resultado Obtenido:** [Comportamiento erróneo observado, mensaje de error exacto]

## 5. Evidencias Adjuntas
- **Logs / Respuestas del Servidor:**
  ```text
  [Pegar aquí la traza o log literal provisto por el usuario]
  ```
- **Captura / Referencia Visual:** [Mención al archivo o screenshot provisto]

## 6. Impacto y Workaround (Alternativa Temporal)
- **Impacto en el Negocio:** [Explicación del riesgo para el usuario o negocio]
- **Workaround:** [Existe / No existe alternativa temporal para el usuario]
```

## Ejemplo Práctico (Plantillaweb)
- **ID:** `BUG-2026-003`
- **Título:** [RepartidorRegistro] Error 500 al guardar postulación cuando el campo tarjeta_propiedad_placa supera 20 caracteres.
- **Severidad:** Alta (S2)
- **Prioridad:** P2
- **Resultado Obtenido:** El servlet devuelve HTTP 500 con error en log SQL Server: `String or binary data would be truncated in table 'repartidor_postulacion', column 'tarjeta_propiedad_placa'`.
- **Resultado Esperado:** El sistema debe validar la longitud del campo previamente o truncar de forma segura retornando un mensaje amigable al usuario.

## Limitaciones y Preguntas Faltantes
- Este skill no arregla código ni ejecuta fixes en el repositorio.
- **Preguntas que debe formular si falta información:**
  - "¿Podrías compartir la traza del error o la captura de pantalla del fallo?"
  - "¿En qué ambiente exacto y con qué usuario se presentó la incidencia?"
  - "¿El fallo ocurre siempre (100% reproducible) o de manera intermitente?"
