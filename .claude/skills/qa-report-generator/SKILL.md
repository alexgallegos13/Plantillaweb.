---
name: qa-report-generator
description: Elabora informes ejecutivos y técnicos de QA con resumen de ejecución, métricas de pruebas (totales, aprobados, fallidos, bloqueados, pendientes), cobertura, análisis de defectos, riesgos y recomendaciones finales, calculadas estrictamente con datos provistos.
---

# QA Report Generator Skill

## Objetivo y Responsabilidades
- Consolidar y generar Informes de Cierre de Pruebas (Test Summary Reports) formales para stakeholders, líderes técnicos y gerencia de producto.
- Calcular y presentar métricas objetivas de ejecución: casos totales, aprobados (Passed), fallidos (Failed), bloqueados (Blocked) y pendientes (Not Run).
- Evaluar la cobertura de requerimientos alcanzada frente a la suite ejecutada.
- Resumir el estado del backlog de defectos detectados durante el ciclo de pruebas.
- Proveer una recomendación informada sobre el estado de la release (Aprobada para Producción / Aprobada con Riesgo / No Aprobada).
- **Regla estricta:** Todas las métricas y porcentajes deben calcularse exclusivamente sobre los datos reales proporcionados por el usuario. Si faltan datos de ejecución, se reportan como "No suministrados" o "Pendientes de ejecución", sin inventar cifras.

## Cuándo Utilizarlo
- Al finalizar un ciclo de pruebas de sprint, prueba de integración o ciclo de regresión previo a un pase a producción.
- Para presentar el estado de calidad de una funcionalidad o épica a líderes de proyecto.
- Cuando se requiere auditar la madurez de pruebas de un módulo específico.

## Información de Entrada Necesaria
- Listado de casos de prueba ejecutados con sus estados reales (Aprobado, Fallido, Bloqueado, No Ejecutado).
- Lista de defectos detectados durante el ciclo con su severidad y estado de resolución.
- Versión o build del software evaluado.
- Período de ejecución de las pruebas.

## Procedimiento Paso a Paso
1. **Recolección y Verificación de Datos:** Totalizar los casos de prueba según su estado final reportado por el equipo.
2. **Cálculo Matemático de Métricas:**
   - **Tasa de Ejecución:** `(Casos Ejecutados / Total Casos) * 100`
   - **Tasa de Aprobación (Pass Rate):** `(Casos Aprobados / Total Ejecutados) * 100`
   - **Tasa de Fallo (Fail Rate):** `(Casos Fallidos / Total Ejecutados) * 100`
   - **Tasa de Bloqueo (Blocked Rate):** `(Casos Bloqueados / Total Casos) * 100`
3. **Análisis de Cobertura de Requerimientos:** Contrastar los requerimientos del plan contra los casos ejecutados exitosamente.
4. **Resumen de Defectos:** Clasificar los bugs reportados por severidad (Crítica, Alta, Media, Baja) y estado (Abierto, Corregido, Verificado, Descartado).
5. **Evaluación de Criterios de Salida:** Comparar las métricas obtenidas contra los criterios de salida pactados en el Plan de Pruebas.
6. **Identificación de Riesgos Residuales:** Documentar qué riesgos permanecen abiertos en caso de liberar la versión.
7. **Emisión de Dictamen Final:** Dictaminar de forma explícita el estado del release:
   - **Go (Aprobado):** Cumple 100% criterios de salida.
   - **Go con Riesgo:** Existen fallos menores o pruebas pendientes no críticas con plan de mitigación.
   - **No-Go (Rechazado):** Bloqueantes o criterios de calidad no cumplidos.

## Reglas de Calidad y Validación
- No redondear ni maquillar métricas; reflejar la realidad del ciclo con transparencia.
- Si no hay casos ejecutados, la tasa de ejecución es 0% y debe declararse claramente.
- Las recomendaciones deben sustentarse en datos técnicos y de negocio, no en intuición.

## Formato de Salida
```markdown
# Informe de Cierre de Pruebas (Test Summary Report)
**Proyecto / Módulo:** [Nombre del Sistema / Sprint]
**Versión / Build:** [vX.Y.Z o Commit SHA]
**Fecha de Emisión:** [DD/MM/AAAA]
**Autor / QA Lead:** QA Engineer Agent

---

## 1. Resumen Ejecutivo y Dictamen Final
- **Dictamen de QA:** [ GO / GO CON RIESGO / NO-GO ]
- **Resumen:** [Breve síntesis de los resultados alcanzados y estado de calidad del sistema].

---

## 2. Métricas Generales de Ejecución
| Métrica | Cantidad | Porcentaje |
|---|---|---|
| **Casos Totales Planificados** | [N] | 100.0% |
| **Casos Aprobados (Passed)** | [N] | [%] |
| **Casos Fallidos (Failed)** | [N] | [%] |
| **Casos Bloqueados (Blocked)** | [N] | [%] |
| **Casos No Ejecutados (Pending)** | [N] | [%] |

- **Porcentaje de Ejecución:** `[%]`
- **Tasa de Aprobación sobre Ejecutados (Pass Rate):** `[%]`

---

## 3. Cobertura por Requerimiento
| ID Requisito | Descripción | Casos Asociados | Casos Aprobados | Cobertura Funcional |
|---|---|---|---|---|
| RF-001 | [Nombre] | [N] | [N] | [100% / Parcial / 0%] |

---

## 4. Estado de Defectos (Bugs)
| Severidad | Abiertos | En Progreso | Cerrados / Verificados | Total |
|---|---|---|---|---|
| **Crítica (S1)** | [N] | [N] | [N] | [N] |
| **Alta (S2)** | [N] | [N] | [N] | [N] |
| **Media (S3)** | [N] | [N] | [N] | [N] |
| **Baja (S4)** | [N] | [N] | [N] | [N] |
| **Total** | [N] | [N] | [N] | [N] |

---

## 5. Evaluación de Criterios de Salida
- [x / ] **Criterio 1:** 100% de casos críticos ejecutados. (Estado: Cumplido / No Cumplido)
- [x / ] **Criterio 2:** 0 defectos críticos/altos abiertos. (Estado: Cumplido / No Cumplido)

---

## 6. Riesgos Residuales y Conclusiones
- **Riesgo 1:** [Descripción del riesgo técnico o funcional detectado]
- **Conclusión General:** [Evaluación global de la estabilidad del software]

---

## 7. Recomendaciones de QA
1. [Recomendación técnica o de proceso 1]
2. [Recomendación técnica o de proceso 2]
```

## Ejemplo Práctico (Plantillaweb)
- **Escenario:** Evaluación del módulo de comandas y repartidor tras 10 casos diseñados: 8 ejecutados (7 aprobados, 1 fallido por límite de placa en SQL Server), 2 pendientes.
- **Métricas:** 
  - Total: 10
  - Aprobados: 7 (70% del total, 87.5% de los ejecutados)
  - Fallidos: 1 (10% del total, 12.5% de los ejecutados)
  - Pendientes: 2 (20%)
- **Dictamen:** `GO CON RIESGO` condicionado a la corrección del bug de base de datos antes de habilitar inscripciones masivas.

## Limitaciones y Preguntas Faltantes
- Este skill no inventa resultados; requiere que el usuario o el pipeline de CI/CD proporcione el reporte de ejecución.
- **Preguntas que debe formular si falta información:**
  - "¿Cuántos casos fueron ejecutados y cuál fue el resultado de cada uno?"
  - "¿Se resolvieron los defectos reportados en la ronda anterior de pruebas?"
  - "¿Cuál es el criterio de aceptación acordado para aprobar la release?"
