# SP01 · Validaciones Externas de Banderas Críticas

**Sprint número:** 01  
**Fase del AT08:** Fase 0 · Pre-Trabajo  
**Sprint anterior obligatorio:** Ninguno (primer sprint del proyecto)  
**Próximo sprint:** SP02 · Configuración del Repositorio y Pipeline Base  
**Estado:** No iniciado  
**Versión:** 2.0 (regenerado con prompts incluidos)

---

## ⚠ AVISO IMPORTANTE SOBRE ESTE SPRINT

Este sprint es **diferente al resto de la serie**. La mayoría de las acciones finales (reunirte con alta gerencia, crear cuenta de HubSpot, hablar con vendor de Monetiza) las ejecutas tú físicamente en el mundo real. Sin embargo, **cada task incluye un prompt para Claude Code** que genera los materiales que necesitas llevar a esas acciones humanas.

Es decir: Claude Code prepara los entregables, tú ejecutas la acción humana usando esos entregables.

**No te saltes este sprint.** Si lo haces, vas a desarrollar sobre supuestos sobre HubSpot Free que pueden ser falsos, vas a redactar código que asume decisiones de finanzas que no se han tomado, y vas a generar dependencias técnicas con plazos legales que pueden cambiar. Las consecuencias de saltar este sprint son **semanas o meses de retrabajo**.

---

## 1 · Objetivo del Sprint

Cerrar las decisiones bloqueantes de negocio, legales, financieras y técnicas externas que el Marco Teórico identificó como banderas pendientes, de manera que cuando empieces a programar en SP02 lo hagas sobre cimientos firmes.

---

## 2 · Pre-requisitos

Como primer sprint, no tiene pre-requisitos de sprints anteriores. Sin embargo, requiere:

- [ ] Acceso al paquete documental completo (22 documentos del proyecto).
- [ ] Los 22 documentos del proyecto ubicados en una carpeta accesible (recomendado: una carpeta temporal `/embajadores-pre-sp02/docs/` mientras tanto, ya que el repositorio formal se crea en SP02).
- [ ] Claude Code CLI instalado y funcionando.
- [ ] Capacidad de coordinar reuniones con alta gerencia, legal, finanzas.
- [ ] Posibilidad de crear cuentas de prueba en servicios externos.
- [ ] Una semana de calendario disponible para gestión de stakeholders.

---

## 3 · Documentos Referenciados

Para los prompts de este sprint son críticos los siguientes documentos del paquete original:

- `Programa_Embajadores_Marco_Teorico_Maestro.md`
- `Terminos_y_Condiciones_Embajadores.md`
- `Politica_de_Privacidad_Embajadores.md`
- `Aviso_Privacidad_Referido.md`
- `AT01_Vision_General_Arquitectura.md`
- `AT02_Modelo_Datos.md`
- `AT05_Integraciones_Externas.md`
- `AT07_Observabilidad_Backups_DevOps.md`
- `AT08_Plan_de_Implementacion.md`

**Importante:** debes tener todos estos archivos accesibles para Claude Code antes de ejecutar los prompts. Los prompts asumen ubicación en una carpeta `/docs/` dentro de tu directorio de trabajo.

---

## 4 · Tasks del Sprint

Este sprint contiene **8 tasks**. Se ejecutan secuencialmente.

---

### Task 01.01 · Preparar Reunión de Kickoff con Alta Gerencia

**Tipo:** Coordinación con stakeholders (Claude Code prepara materiales, tú ejecutas la reunión)  
**Estimación:** Mediano (medio día de preparación + reunión de 1-2 horas)  
**Pre-requisito:** Inicio del sprint

#### Descripción

Claude Code te genera los tres materiales que necesitas para la reunión: el resumen ejecutivo de una página, el slide deck en formato Markdown convertible a presentación, y la plantilla de acta de reunión en blanco. Tú ejecutas la reunión usando estos materiales.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01 (Validaciones Externas de Banderas
Críticas), Task 01.01 (Preparar Reunión de Kickoff con Alta Gerencia)
del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- Programa_Embajadores_Marco_Teorico_Maestro.md
- AT08_Plan_de_Implementacion.md

OBJETIVO DEL TASK:
Generar los tres materiales que el Product Owner necesita para liderar
la reunión fundacional con alta gerencia: resumen ejecutivo de una página,
slide deck de presentación, y plantilla de acta de reunión.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/01-resumen-ejecutivo-alta-gerencia.md
2. /docs/sprints/sp01/01-slide-deck-alta-gerencia.md
3. /docs/sprints/sp01/01-acta-reunion-template.md

ESPECIFICACIÓN DETALLADA DE CADA ARCHIVO:

ARCHIVO 1: Resumen ejecutivo (máximo 1 página al imprimirse)
Estructura:
- Título: "Programa Embajadores BDCG·BDREX - Resumen Ejecutivo"
- Sección "Qué es": 2-3 oraciones sintetizando el programa.
- Sección "Cómo funciona": diagrama simple en texto del flujo cliente
  refiere → cliente compra → embajador recibe recompensa.
- Sección "Por qué es defensible legalmente": 2-3 puntos sobre por qué
  no es corretaje y sí promoción.
- Sección "Cronograma": 6-9 meses con las 4 fases del AT08.
- Sección "Inversión requerida": menciona costos operativos estimados
  del AT07 y costos de recompensas (a definir).
- Sección "Decisiones requeridas hoy": las 6 decisiones que el Product
  Owner necesita obtener en la reunión.

ARCHIVO 2: Slide deck en Markdown
Formato: Markdown con separadores de slide (---) que pueda convertirse
fácilmente a presentación con herramientas como Marp, Reveal.js o
copiarse a PowerPoint/Google Slides.

Estructura de slides (22 slides totales):
1. Portada: nombre del programa, fecha, presentador.
2. Agenda de la reunión (los 5 puntos principales).
3. Contexto: qué problema soluciona el programa.
4. El programa en una imagen: diagrama del flujo principal.
5. Los 10 journeys operativos (resumen visual).
6. Decisiones del marco ya tomadas (lista clara de qué está cerrado).
7. Multi-marca BDCG y BDREX: cómo se manejan ambas marcas.
8. Recompensas: tabla preliminar con los 3 segmentos y rangos USD.
9. Recompensas: pregunta abierta a alta gerencia para cerrar valores
   exactos.
10. Marco legal: T&C, Política Privacidad, Aviso Referido están
    redactados, pendiente revisión legal externa.
11. Riesgos identificados y mitigaciones.
12. Cronograma realista del AT08: 4 fases, 6-9 meses.
13. Comparación: cronograma original 1-3 meses vs realista 6-9 meses,
    razones.
14. Decisiones requeridas hoy: lista de 6 decisiones específicas.
15. Decisión 1: Recompensas exactas por proyecto.
16. Decisión 2: Bienes físicos en MVP sí o no.
17. Decisión 3: Empleados como embajadores en fase 2.
18. Decisión 4: Autorización asesor legal externo.
19. Decisión 5: Designación responsable funcional de privacidad.
20. Decisión 6: Aprobación cronograma 6-9 meses.
21. Próximos pasos.
22. Cierre: gracias, preguntas.

Cada slide debe tener:
- Título claro.
- Contenido conciso (no más de 5-7 viñetas).
- Notas del presentador en bloque separado debajo del slide.

ARCHIVO 3: Acta de reunión template
Estructura:
- Encabezado con campos en blanco: fecha, hora, ubicación, asistentes.
- Sección "Decisiones tomadas" con tabla vacía de:
  - Tema | Decisión tomada | Responsable de ejecución | Fecha límite
- Sección "Decisiones pendientes" con tabla similar.
- Sección "Compromisos asumidos por cada parte".
- Sección "Próxima reunión" con campos en blanco.
- Espacio para firmas digitales o nombres de aprobadores.

PROCEDIMIENTO ESPERADO:
1. Lee Programa_Embajadores_Marco_Teorico_Maestro.md, especialmente:
   - Sección A (decisiones cerradas)
   - Sección B (banderas pendientes externas)
   - Sección C (banderas operativas)
2. Lee AT08_Plan_de_Implementacion.md, especialmente:
   - Sección 2 (Fase 0)
   - Sección 7 (cronograma con fechas)
3. Genera los 3 archivos siguiendo las especificaciones arriba.
4. Verifica que el resumen ejecutivo cabe en una página (estimado:
   ~600 palabras máximo).
5. Verifica que el slide deck tiene exactamente 22 slides.
6. Reporta archivos generados con su ubicación.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /docs/sprints/sp01/01-resumen-ejecutivo-alta-gerencia.md existe.
✓ El resumen ejecutivo no excede 600 palabras.
✓ El resumen menciona las 6 decisiones específicas a obtener.
✓ /docs/sprints/sp01/01-slide-deck-alta-gerencia.md existe.
✓ El slide deck tiene 22 slides separados por ---.
✓ Cada slide del deck tiene notas del presentador.
✓ /docs/sprints/sp01/01-acta-reunion-template.md existe.
✓ El acta tiene secciones para decisiones tomadas, pendientes,
  compromisos y próxima reunión.

RESTRICCIONES:
- NO inventes recompensas específicas en USD; deja indicado que es
  decisión de alta gerencia.
- NO inventes nombres de personas reales para asistentes.
- NO uses lenguaje grandilocuente; tono profesional y directo.

Reporta cuando termines: archivos creados, número de palabras del
resumen, número de slides del deck, y confirmación de los 8 criterios
de aceptación.
```

#### Verificación post-ejecución (que tú haces)

1. Abre el resumen ejecutivo y léelo. Debe sentirse claro y profesional.
2. Verifica que el slide deck tenga 22 slides y que cada uno tenga notas del presentador.
3. Personaliza fechas, nombres y datos específicos de tu organización.
4. Convierte el deck a PowerPoint/Google Slides si la reunión lo requiere.
5. Agenda la reunión con alta gerencia (responsabilidad humana).
6. Lleva el resumen impreso, el deck en formato presentable, y el acta lista para llenar.
7. Después de la reunión, llena el acta con las decisiones tomadas.
8. Guarda el acta llenada en `/docs/decisions/2026-mm-dd-kickoff-alta-gerencia.md`.

#### Criterios de aceptación finales del task

- [ ] Los 3 archivos generados por Claude Code existen y son correctos.
- [ ] Reunión realizada y documentada en acta llenada.
- [ ] Alta gerencia ratificó alcance del programa.
- [ ] Recompensas específicas por proyecto definidas (al menos rango).
- [ ] Decisión sobre bienes físicos en MVP tomada.
- [ ] Cronograma realista ratificado o renegociado.
- [ ] Autorización para asesor legal externo obtenida.
- [ ] Responsable funcional de privacidad designado.
- [ ] Acta de reunión llenada y guardada en `/docs/decisions/`.

#### Riesgos comunes y mitigaciones

| Riesgo                                             | Mitigación                                                                           |
| -------------------------------------------------- | ------------------------------------------------------------------------------------ |
| Alta gerencia no quiere comprometerse a cronograma | El slide 13 del deck explícitamente compara cronogramas; usar argumentación del AT08 |
| Recompensas no se pueden definir hoy               | Solicitar fecha específica para definirlas (no dejar abierto)                        |
| Postergan la decisión de bienes físicos            | Asumir "no en MVP" si no hay decisión, comunicar implicación                         |
| No autorizan asesor legal externo                  | Argumentar riesgo legal de no validar T&C externamente                               |

---

### Task 01.02 · Preparar Reunión con Departamento Legal Interno

**Tipo:** Coordinación con stakeholders  
**Estimación:** Mediano (medio día de preparación + reunión de 1-2 horas)  
**Pre-requisito:** Task 01.01 completado (autorización de alta gerencia)

#### Descripción

Claude Code genera el documento ejecutivo para legal interno, el resumen consolidado de banderas legales pendientes, el TDR (términos de referencia) para asesor legal externo, y la plantilla de acta. Tú llevas estos materiales a la reunión con legal interno y avanzas la contratación del externo.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.02 (Preparar Reunión con
Departamento Legal Interno) del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- Programa_Embajadores_Marco_Teorico_Maestro.md
- Terminos_y_Condiciones_Embajadores.md
- Politica_de_Privacidad_Embajadores.md
- Aviso_Privacidad_Referido.md
- /docs/sprints/sp01/ (debe existir, creada en task 01.01)

OBJETIVO DEL TASK:
Generar los materiales para la reunión con departamento legal interno
y los términos para contratar asesor legal externo especializado en RD.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/02-brief-legal-interno.md
2. /docs/sprints/sp01/02-banderas-legales-consolidadas.md
3. /docs/sprints/sp01/02-tdr-asesor-legal-externo.md
4. /docs/sprints/sp01/02-acta-reunion-legal-template.md

ESPECIFICACIÓN DETALLADA DE CADA ARCHIVO:

ARCHIVO 1: Brief para legal interno
Documento de 2-3 páginas que sintetiza:
- Qué es el programa Embajadores BDCG·BDREX (1 párrafo).
- Estructura legal del programa: por qué no es corretaje y sí
  promoción (1 párrafo con argumentos).
- Listado de los 3 documentos legales que entregamos: T&C, Política
  Privacidad, Aviso Referido. Para cada uno: una oración explicando
  su función.
- Marco regulatorio aplicable: Ley 172-13, Ley 358-05, Ley 126-02,
  Código Civil. Para cada una, 1 línea sobre qué cubre.
- Qué solicitamos del departamento legal interno:
  1. Primera revisión de los 3 documentos.
  2. Identificación de cláusulas que requieren ajuste.
  3. Recomendación de asesor legal externo especializado en RD.
  4. Acompañamiento durante la validación con externo.
- Plazos sugeridos: 2 semanas para primera revisión, 4 semanas para
  validación final con externo.

ARCHIVO 2: Banderas legales consolidadas
Tabla detallada con todas las banderas pendientes que requieren
decisión legal. Para cada bandera incluir:
- Código de bandera (B-07, B-15, B-16, etc.).
- Descripción del tema.
- Documento donde aparece la bandera.
- Decisión específica que se necesita.
- Implicación si no se decide.
- Plazo deseable para resolución.

Las banderas legales a incluir:
- B-07: notificación previa al embajador investigado.
- B-08: marcado anónimo de dispositivos antifraude.
- B-15: validación final integral T&C por asesor externo.
- B-16: designación formal responsable de privacidad.
- Notas finales de Terminos_y_Condiciones_Embajadores.md (cláusulas
  marcadas con corchetes).
- Notas finales de Politica_de_Privacidad_Embajadores.md.
- Notas finales de Aviso_Privacidad_Referido.md.

ARCHIVO 3: TDR para asesor legal externo
Términos de Referencia formales para contratación. Estructura:
- Antecedentes del proyecto: contexto del programa.
- Objetivo de la contratación: validar 3 documentos legales y dar
  opinión sobre estructura del programa.
- Alcance específico del trabajo:
  1. Revisión de Términos y Condiciones para garantizar que las
     cláusulas son ejecutables en RD.
  2. Revisión de Política de Privacidad para cumplimiento Ley 172-13.
  3. Revisión de Aviso del Referido para cumplimiento como
     consentimiento informado.
  4. Opinión sobre estructura legal del programa: confirmación de
     que no es corretaje inmobiliario regulado.
  5. Identificación de riesgos legales específicos.
  6. Recomendaciones de ajuste a los documentos.
- Entregables esperados: opinión legal escrita, documentos con
  comentarios, una sesión de aclaraciones.
- Perfil del asesor: especialización en derecho inmobiliario y/o
  protección de datos en RD, mínimo 5 años de experiencia.
- Plazo: máximo 3 semanas desde aceptación.
- Honorarios: a negociar (placeholder para llenar).
- Confidencialidad: NDA estándar.
- Forma de pago: a definir.

ARCHIVO 4: Acta de reunión template para legal interno
Estructura similar a la del task 01.01 pero adaptada:
- Encabezado con campos en blanco.
- Sección "Documentos entregados a legal interno": checklist.
- Sección "Feedback inicial de legal interno": tabla con tema,
  comentario, gravedad.
- Sección "Decisiones tomadas en reunión".
- Sección "Asesor legal externo identificado": nombre, contacto,
  fecha de contratación.
- Sección "Plazos acordados".
- Sección "Próximos pasos".

PROCEDIMIENTO ESPERADO:
1. Lee los 4 documentos legales del proyecto.
2. Lee la sección B del marco maestro (banderas pendientes externas).
3. Genera los 4 archivos siguiendo las especificaciones.
4. En el archivo 2 (banderas consolidadas), asegúrate de extraer
   TODAS las menciones de [CORCHETES] o "SUJETO A DEFINICIÓN" o
   "SUJETO A VALIDACIÓN" de los 3 documentos legales.
5. Reporta archivos generados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 4 archivos existen en /docs/sprints/sp01/.
✓ El brief para legal interno tiene entre 2-3 páginas (~800-1200
  palabras).
✓ Las banderas consolidadas incluyen al menos las 4 banderas B
  legales (B-07, B-08, B-15, B-16) más todas las cláusulas con
  corchetes de los 3 documentos legales.
✓ El TDR para asesor externo tiene los 9 secciones especificadas.
✓ El acta template tiene las 7 secciones especificadas.

RESTRICCIONES:
- NO inventes nombres de asesores legales reales.
- NO sugieras honorarios específicos en el TDR (deja placeholder).
- NO modifiques el contenido de los documentos legales originales;
  solo extrae información de ellos.

Reporta cuando termines: archivos creados, número de banderas
consolidadas extraídas, y confirmación de los 5 criterios de
aceptación.
```

#### Verificación post-ejecución (que tú haces)

1. Revisa los 4 archivos generados.
2. Personaliza el TDR con tus datos organizacionales (RNC, dirección, etc.).
3. Identifica posibles asesores legales externos especializados en RD (referencias, búsqueda en colegio de abogados, recomendaciones).
4. Agenda reunión con legal interno y entrega los materiales con 48-72h de anticipación.
5. Lleva a la reunión: brief impreso, banderas consolidadas, TDR del asesor externo, acta para llenar.
6. Después de la reunión, llena el acta y guárdala en `/docs/decisions/2026-mm-dd-legal-interno.md`.

#### Criterios de aceptación finales del task

- [ ] Los 4 archivos generados por Claude Code existen.
- [ ] Reunión con legal interno realizada.
- [ ] Documentos entregados a legal con acuse de recibo.
- [ ] Lista de cambios sugeridos por legal interno documentada (si los hay).
- [ ] Plazo para validación final con externo acordado.
- [ ] Asesor legal externo identificado y contactado con TDR.
- [ ] Acta llenada en `/docs/decisions/`.

---

### Task 01.03 · Preparar Reunión con Departamento de Finanzas

**Tipo:** Coordinación con stakeholders  
**Estimación:** Mediano (medio día de preparación + reunión de 1-2 horas)  
**Pre-requisito:** Task 01.01 completado

#### Descripción

Claude Code genera el brief financiero, el cuestionario estructurado con las decisiones específicas que necesitas, y el acta template. Tú llevas estos materiales a la reunión con finanzas y obtienes definiciones concretas.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.03 (Preparar Reunión con
Departamento de Finanzas) del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- Programa_Embajadores_Marco_Teorico_Maestro.md
- AT02_Modelo_Datos.md
- /docs/sprints/sp01/

OBJETIVO DEL TASK:
Generar los materiales para la reunión con departamento de finanzas,
con foco en obtener definiciones específicas sobre tope anual fiscal,
tratamiento contable, retención y comprobantes fiscales.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/03-brief-finanzas.md
2. /docs/sprints/sp01/03-cuestionario-finanzas.md
3. /docs/sprints/sp01/03-tabla-decisiones-pendientes-finanzas.md
4. /docs/sprints/sp01/03-acta-reunion-finanzas-template.md

ESPECIFICACIÓN DETALLADA DE CADA ARCHIVO:

ARCHIVO 1: Brief para finanzas
Documento de 2 páginas que sintetiza:
- Contexto del programa Embajadores en lenguaje no técnico.
- Cómo opera el ciclo financiero del programa:
  1. Cliente refiere a otro cliente.
  2. Si el referido firma contrato, el embajador genera derecho a
     recompensa.
  3. La recompensa se consolida 60 días post-firma (anulada si
     referido cancela).
  4. Tras consolidación, finanzas ejecuta la entrega.
  5. Existen 3 tipos de recompensa: nota de crédito al estado de
     cuenta, descuento en cuotas pendientes, bienes físicos del
     catálogo.
- Volumen estimado: 50-200 referidos al mes en operación plena,
  tasa de cierre estimada 5-10%, lo que implica 5-20 recompensas
  mensuales.
- Rangos de monto preliminar: USD 1000-5000 según segmento.
- Por qué necesitamos su definición: el sistema técnico requiere
  reglas claras para validaciones, comprobantes, retenciones.

ARCHIVO 2: Cuestionario estructurado para finanzas
Documento con preguntas específicas y espacios para que finanzas
responda durante o después de la reunión.

Estructura: cada pregunta debe tener formato:
- Número y tema.
- Pregunta específica.
- Contexto: por qué se pregunta y qué implica para el sistema.
- Espacio para respuesta de finanzas.
- Espacio para fecha de respuesta y responsable.

Las preguntas a incluir:

SECCIÓN A · TOPE ANUAL FISCAL
A1. ¿Cuál es el tope anual recomendado por embajador en USD acumulado?
A2. ¿Qué pasa cuando un embajador supera el tope?
   - Opción 1: pausa de futuras recompensas hasta inicio del
     siguiente año fiscal.
   - Opción 2: continúa recibiendo recompensas pero con tratamiento
     fiscal diferenciado.
   - Opción 3: reportado a DGII con comprobante específico.
A3. ¿El tope se mide por año calendario o por año fiscal de la empresa?
A4. ¿El tope es por embajador o por NIF/RNC?

SECCIÓN B · TRATAMIENTO CONTABLE POR TIPO DE RECOMPENSA
B1. Para nota de crédito al estado de cuenta del embajador:
   - ¿Cómo se asienta contablemente?
   - ¿Genera obligación fiscal para el embajador?
   - ¿Requiere comprobante específico?
B2. Para descuento en cuotas pendientes del plan de pagos:
   - ¿Cómo se asienta?
   - ¿Es tratamiento distinto al anterior?
B3. Para bienes físicos del catálogo de aliados:
   - ¿Cómo se asienta el valor?
   - ¿Genera ingreso en especie reportable?
   - ¿Quién emite el comprobante: la constructora o el aliado?

SECCIÓN C · RETENCIÓN FISCAL
C1. ¿A partir de qué monto USD se aplica retención fiscal?
C2. ¿Cuál es el porcentaje de retención aplicable?
C3. ¿Cómo se documenta la retención al embajador?
C4. ¿Hay diferencias entre embajadores con NIF empresarial vs
    cédula personal?

SECCIÓN D · COMPROBANTES FISCALES
D1. ¿Qué tipo de NCF se emite por la entrega de la recompensa?
D2. ¿El NCF es por entrega individual o consolidación periódica?
D3. ¿En qué momento se emite el NCF: al consolidar o al entregar?
D4. ¿Qué información debe contener el NCF para ser válido?

SECCIÓN E · CONVERSIÓN USD A DOP
E1. ¿Qué tasa de cambio se usa: BCRD oficial, promedio del día,
    o específica?
E2. ¿La tasa se fija al momento de aprobación o de entrega efectiva?
E3. ¿Se documenta la tasa usada en cada transacción?

SECCIÓN F · ENTREGA OPERATIVA
F1. ¿Cuál es el flujo operativo desde notificación de finanzas hasta
    entrega efectiva?
F2. ¿Qué SLA interno tiene finanzas para procesar entregas?
F3. ¿Quién firma físicamente la orden interna de entrega?
F4. ¿Qué documentación quedará en archivo por cada entrega?

ARCHIVO 3: Tabla de decisiones pendientes finanzas
Tabla resumen con todas las decisiones que finanzas debe tomar,
priorizadas por impacto en el desarrollo técnico:

| Bandera | Tema | Impacto técnico | Plazo deseable | Estado |
|---|---|---|---|---|

Las banderas a incluir:
- B-02: tope anual fiscal exacto.
- B-03: tratamiento contable de cada tipo de recompensa.
- B-05: regla de retención fiscal por monto.
- B-06: tipo de comprobante fiscal por escenario.
- Otras decisiones derivadas de las preguntas del cuestionario.

ARCHIVO 4: Acta de reunión template
Estructura:
- Encabezado con campos en blanco.
- Sección "Asistentes de finanzas".
- Sección "Cuestionario respondido": referencia al archivo del
  cuestionario llenado.
- Sección "Decisiones tomadas en reunión".
- Sección "Decisiones que requieren consulta con asesor fiscal externo":
  con plazos.
- Sección "Compromisos de finanzas hacia el proyecto".
- Sección "Próximos pasos".

PROCEDIMIENTO ESPERADO:
1. Lee Programa_Embajadores_Marco_Teorico_Maestro.md, especialmente
   la sección sobre recompensas (A.3) y banderas B.
2. Lee AT02_Modelo_Datos.md, sección sobre tabla rewards.
3. Genera los 4 archivos siguiendo las especificaciones.
4. Reporta archivos generados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 4 archivos existen en /docs/sprints/sp01/.
✓ El brief para finanzas tiene aproximadamente 2 páginas
  (~800 palabras).
✓ El cuestionario tiene las 6 secciones (A-F) y todas las preguntas
  numeradas.
✓ Cada pregunta del cuestionario tiene contexto y espacio para
  respuesta.
✓ La tabla de decisiones pendientes incluye al menos las 4 banderas
  B financieras (B-02, B-03, B-05, B-06).
✓ El acta template tiene las 7 secciones especificadas.

RESTRICCIONES:
- NO inventes valores específicos de retención fiscal o tope anual;
  son decisiones de finanzas.
- NO asumas tratamiento contable; deja todo como pregunta abierta.
- NO uses jerga técnica de programación en estos documentos;
  finanzas no es audiencia técnica.

Reporta cuando termines: archivos creados, número de preguntas en
el cuestionario, y confirmación de los 6 criterios de aceptación.
```

#### Verificación post-ejecución (que tú haces)

1. Revisa los 4 archivos generados.
2. Agenda reunión con finanzas y entrega el cuestionario con anticipación.
3. Lleva los materiales a la reunión.
4. Llena el cuestionario y el acta durante o inmediatamente después.
5. Si hay decisiones que requieren asesor fiscal externo, documenta plazos.
6. Guarda materiales llenados en `/docs/decisions/2026-mm-dd-finanzas.md`.

#### Criterios de aceptación finales del task

- [ ] Los 4 archivos generados por Claude Code existen.
- [ ] Reunión con finanzas realizada.
- [ ] Cuestionario respondido con respuestas concretas o plazos para responder.
- [ ] Tope anual fiscal definido o con plazo para definir.
- [ ] Tratamiento contable de cada tipo de recompensa clarificado.
- [ ] Reglas de retención fiscal definidas.
- [ ] Tipo de comprobante fiscal por escenario definido.
- [ ] Acta llenada en `/docs/decisions/`.

---

### Task 01.04 · Validación Empírica de HubSpot Free

**Tipo:** Validación técnica externa (Claude Code prepara plan, tú ejecutas)  
**Estimación:** Grande (1-2 días completos)  
**Pre-requisito:** Task 01.01 completado

#### Descripción

Claude Code genera el plan estructurado de pruebas, los scripts de validación de API ejecutables, y la plantilla de documento de hallazgos. Tú creas la cuenta de HubSpot, ejecutas las pruebas siguiendo el plan, y llenas el documento de hallazgos.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.04 (Validación Empírica de
HubSpot Free) del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- AT05_Integraciones_Externas.md
- /docs/sprints/sp01/

OBJETIVO DEL TASK:
Generar los materiales necesarios para que el Product Owner valide
empíricamente las capacidades de HubSpot Free y determine si es viable
para el programa o si requiere upgrade a un plan superior.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/04-plan-pruebas-hubspot.md
2. /docs/sprints/sp01/04-script-tests-api-hubspot.sh
3. /docs/sprints/sp01/04-template-hallazgos-hubspot.md
4. /docs/integrations/hubspot-empirical-validation.md (en blanco para
   llenar durante las pruebas)

ESPECIFICACIÓN DETALLADA DE CADA ARCHIVO:

ARCHIVO 1: Plan estructurado de pruebas
Documento que guía paso a paso al Product Owner para realizar las
validaciones. Estructura con 9 secciones:

A. INTRODUCCIÓN
   - Por qué se hacen estas pruebas (Bandera C-06).
   - Qué se busca validar.
   - Tiempo estimado: 4-6 horas.

B. PREPARACIÓN
   1. Crear cuenta HubSpot Free en hubspot.com.
   2. Obtener API key desde Settings > Integrations > API Key.
   3. Anotar Portal ID.

C. PRUEBA 1 · LÍMITE DE CONTACTOS
   - Procedimiento: revisar dashboard de cuenta, ir a Settings >
     Account > Plan & Usage.
   - Qué documentar: límite de contactos del plan Free, límite de
     imports masivos.

D. PRUEBA 2 · CUSTOM PROPERTIES
   Procedimiento detallado para crear cada una de las 7 properties
   necesarias:
   - embajadores_external_id (single-line text)
   - embajadores_role (dropdown: ambassador, referral)
   - embajadores_brand (dropdown: BDCG, BDREX)
   - embajadores_attributed_to (single-line text)
   - embajadores_status (dropdown con estados del referral)
   - embajadores_project (single-line text)
   - dr_cedula (single-line text)
   - Pasos exactos para crear cada una desde Settings > Properties.
   - Qué documentar: si todas se crearon o cuál es el límite.

E. PRUEBA 3 · PIPELINES
   Procedimiento para crear pipeline "Embajadores - Programa de
   Referidos" con etapas:
   - Lead atribuido
   - Contactado
   - Cita agendada
   - Visita realizada
   - Reserva firmada
   - Contrato firmado
   - Cancelado
   - Pasos exactos desde Settings > Objects > Deals > Pipelines.
   - Qué documentar: si Free permite crear pipelines o solo modificar
     la default, y cuántas pipelines permite.

F. PRUEBA 4 · API
   - Cómo obtener la API key.
   - Cómo verificar autenticación con curl.
   - Test de creación de contacto vía API.
   - Test de actualización de custom property vía API.
   - Test de rate limit: ejecutar 100 calls seguidas.
   - Cómo medir latencia.

G. PRUEBA 5 · WEBHOOKS
   - Procedimiento para configurar webhook saliente.
   - Cómo recibir webhook de prueba.
   - Si Free no permite: documentar limitación.

H. PRUEBA 6 · WORKFLOWS
   - Verificar disponibilidad de workflows en plan Free.
   - Si están disponibles: crear workflow simple de prueba.

I. ANÁLISIS Y DECISIÓN
   Matriz de decisión:
   - Si todas las pruebas pasan: Free es viable para MVP.
   - Si algunas fallan pero hay workarounds: Free es viable con
     limitaciones documentadas.
   - Si fallan críticas: requiere upgrade a Starter o cambio de CRM.

ARCHIVO 2: Script bash de tests de API
Script ejecutable que automatiza las pruebas de API. Debe ser
funcional, no pseudocódigo. Estructura:

#!/bin/bash
# Script de validación de HubSpot Free API
# Uso: HUBSPOT_API_KEY=tu_key ./04-script-tests-api-hubspot.sh

set -e

API_KEY="${HUBSPOT_API_KEY:?Variable HUBSPOT_API_KEY requerida}"
BASE_URL="https://api.hubapi.com"

# Test 1: Verificar autenticación
# Llamada a /crm/v3/objects/contacts con paginación 1
# Documentar: respuesta, tiempo de respuesta

# Test 2: Crear contacto de prueba
# POST a /crm/v3/objects/contacts con datos básicos
# Capturar contact_id retornado para tests siguientes
# Documentar: éxito, tiempo

# Test 3: Actualizar custom property
# PATCH a /crm/v3/objects/contacts/{id}
# Si custom property no existe, documentar el error

# Test 4: Buscar contacto por email
# Usar /crm/v3/objects/contacts/search

# Test 5: Rate limit
# Loop de 100 llamadas con curl, medir tiempo total
# Detectar si se aplica rate limiting

# Test 6: Limpiar contacto de prueba
# DELETE para no contaminar la cuenta

# Resumen final con tests pasados/fallados

Genera el script bash COMPLETO Y FUNCIONAL con todos los curl
commands necesarios, manejo de errores, captura de tiempos de
respuesta, y output legible.

ARCHIVO 3: Template de documento de hallazgos
Documento que el Product Owner llenará después de ejecutar las pruebas.
Estructura:

# HubSpot Free - Validación Empírica

**Fecha de validación:** [llenar]
**Ejecutado por:** [llenar]
**Tiempo invertido:** [llenar]

## Resumen ejecutivo
[Síntesis de 1 párrafo: ¿Free es viable o no?]

## Tabla de hallazgos

| Capacidad | Resultado | Limitación encontrada | Workaround |
|---|---|---|---|
| Custom properties | [pasó/falló] | [detalle] | [si aplica] |
| Pipelines | [pasó/falló] | [detalle] | [si aplica] |
| Webhooks salientes | [pasó/falló] | [detalle] | [si aplica] |
| Workflows | [pasó/falló] | [detalle] | [si aplica] |
| Rate limit API | [pasó/falló] | [detalle] | [si aplica] |
| Latencia | [valor] | [si es alta] | [si aplica] |

## Detalles por prueba
[Sección por cada prueba con resultado detallado]

## Decisión
- [ ] HubSpot Free es viable para MVP sin restricciones.
- [ ] HubSpot Free es viable para MVP con las limitaciones documentadas.
- [ ] Se requiere upgrade a HubSpot Starter (costo adicional [USD/mes]).
- [ ] Se requiere considerar CRM alternativo.

## Implicaciones para el desarrollo
[Cómo afectan los hallazgos al diseño técnico de la integración
descrita en AT05]

## Próximos pasos
[Acciones a tomar como resultado de esta validación]

ARCHIVO 4: Documento /docs/integrations/hubspot-empirical-validation.md
Crear el archivo en blanco con el mismo template del archivo 3 listo
para que el Product Owner lo llene durante las pruebas reales.

PROCEDIMIENTO ESPERADO:
1. Lee AT05_Integraciones_Externas.md, especialmente sección 3
   (HubSpot).
2. Genera los 4 archivos siguiendo las especificaciones.
3. Asegúrate de que el script bash sea ejecutable y funcional
   (no pseudocódigo).
4. Verifica que el plan de pruebas guíe paso a paso sin asumir
   conocimiento previo de HubSpot.
5. Reporta archivos generados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /docs/sprints/sp01/04-plan-pruebas-hubspot.md existe con las
  9 secciones (A-I).
✓ /docs/sprints/sp01/04-script-tests-api-hubspot.sh existe y es
  un script bash funcional con 6 tests.
✓ /docs/sprints/sp01/04-template-hallazgos-hubspot.md existe.
✓ /docs/integrations/hubspot-empirical-validation.md existe en
  blanco listo para llenar.
✓ El script bash usa la variable HUBSPOT_API_KEY de entorno.
✓ El script bash hace cleanup del contacto de prueba al final.

RESTRICCIONES:
- NO inventes API endpoints; usa los reales documentados de HubSpot.
- NO asumas que custom property existe; el script debe detectar y
  reportar si no existe.
- El script debe poder ejecutarse en Linux/Mac sin dependencias
  exóticas (solo bash, curl, jq).

Reporta cuando termines: archivos creados, número de tests en el
script, y confirmación de los 6 criterios de aceptación.
```

#### Verificación post-ejecución (que tú haces)

1. Revisa los 4 archivos generados.
2. Crea la cuenta HubSpot Free.
3. Obtén la API key.
4. Sigue el plan de pruebas paso a paso.
5. Ejecuta el script bash con tu API key: `HUBSPOT_API_KEY=xxx ./04-script-tests-api-hubspot.sh`.
6. Llena el documento de hallazgos `/docs/integrations/hubspot-empirical-validation.md` con los resultados reales.
7. Toma la decisión sobre viabilidad de Free.

#### Criterios de aceptación finales del task

- [ ] Los 4 archivos generados por Claude Code existen.
- [ ] Cuenta HubSpot Free creada y operacional.
- [ ] Plan de pruebas ejecutado completamente.
- [ ] Documento de hallazgos llenado con resultados reales.
- [ ] Decisión documentada: Free viable / requiere upgrade / requiere alternativa.
- [ ] Si requiere upgrade, costo mensual documentado para llevar a alta gerencia.

---

### Task 01.05 · Validación de Brevo

**Tipo:** Validación técnica externa  
**Estimación:** Mediano (medio día)  
**Pre-requisito:** Task 01.01 completado

#### Descripción

Claude Code genera el plan de validación, el script de prueba de envío de correo, y la plantilla de hallazgos. Tú ejecutas con tu cuenta de Brevo.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.05 (Validación de Brevo)
del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- AT05_Integraciones_Externas.md
- /docs/sprints/sp01/

OBJETIVO DEL TASK:
Generar los materiales para validar empíricamente las capacidades de
Brevo (Sendinblue) para el envío de correos transaccionales del programa.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/05-plan-validacion-brevo.md
2. /docs/sprints/sp01/05-script-test-email-brevo.sh
3. /docs/sprints/sp01/05-template-hallazgos-brevo.md
4. /docs/integrations/brevo-validation.md (en blanco para llenar)

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: Plan de validación con 8 secciones (A-H):

A. INTRODUCCIÓN
   - Volumen esperado: 5,000-15,000 correos/mes en MVP.
   - Capacidades a validar.

B. PREPARACIÓN
   1. Crear cuenta Brevo en brevo.com.
   2. Decisión de plan: Free (300/día = 9,000/mes) vs Starter
      (mayor volumen).
   3. Obtener API key desde panel SMTP & API.
   4. Configurar dominio del programa para envío.

C. PRUEBA 1 · ENVÍO BÁSICO VÍA API
   - Test de envío con curl.
   - Validar que llega al destinatario.

D. PRUEBA 2 · ENVÍO CON HTML PERSONALIZADO
   - Test con plantilla HTML embebida.
   - Validar renderizado en cliente de correo (Gmail, Outlook).

E. PRUEBA 3 · PLANTILLAS LOCALES VS BREVO
   - Probar enfoque de plantillas locales (HTML enviado en cada call).
   - Probar enfoque de plantillas en Brevo (template_id en cada call).
   - Decisión: cuál usar según AT05 sección 4.2.

F. PRUEBA 4 · WEBHOOKS DE BOUNCE Y UNSUBSCRIBE
   - Configurar webhook entrante.
   - Provocar un bounce intencional (correo inválido).
   - Provocar un unsubscribe.
   - Validar que llegan eventos al webhook.
   - Validar firma HMAC.

G. PRUEBA 5 · CONFIGURACIÓN DE DOMINIO
   - Configurar SPF, DKIM, DMARC para el dominio.
   - Enviar correo y verificar headers.
   - Verificar reputación con herramientas como mail-tester.com.

H. ANÁLISIS Y DECISIÓN
   - Plan apropiado.
   - Arquitectura de plantillas (local vs Brevo).
   - Configuración final.

ARCHIVO 2: Script bash funcional con 5 tests:
- Test 1: Envío básico por API.
- Test 2: Envío con HTML personalizado y variables.
- Test 3: Envío con template_id (si se decide usar plantillas en Brevo).
- Test 4: Verificación de status del envío.
- Test 5: Cleanup si aplica.

Genera el script bash COMPLETO Y FUNCIONAL usando variables de entorno
BREVO_API_KEY y TEST_EMAIL_TO. Manejo de errores explícito.

ARCHIVO 3: Template de hallazgos
Estructura:
- Plan elegido y justificación.
- Resultados de cada prueba.
- Decisión sobre arquitectura de plantillas.
- Configuración de dominio confirmada.
- Costos mensuales esperados.

ARCHIVO 4: /docs/integrations/brevo-validation.md
Versión en blanco del template para llenar.

PROCEDIMIENTO ESPERADO:
1. Lee AT05_Integraciones_Externas.md, especialmente sección 4 (Brevo).
2. Genera los 4 archivos.
3. El script bash debe ser funcional (no pseudocódigo).

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 4 archivos existen en las ubicaciones especificadas.
✓ Plan de validación tiene las 8 secciones (A-H).
✓ Script bash tiene 5 tests funcionales.
✓ Template de hallazgos tiene secciones para plan, pruebas,
  arquitectura, costos.
✓ Script usa variables de entorno BREVO_API_KEY y TEST_EMAIL_TO.
✓ /docs/integrations/brevo-validation.md existe en blanco.

RESTRICCIONES:
- NO uses endpoints inventados; usa los reales de Brevo API v3.
- El script debe manejar errores y reportarlos claramente.
- NO incluyas API keys hardcoded.

Reporta cuando termines: archivos creados, número de tests, y
confirmación de los 6 criterios de aceptación.
```

#### Verificación post-ejecución

1. Revisa archivos generados.
2. Crea cuenta Brevo, decide plan.
3. Configura dominio (SPF, DKIM).
4. Ejecuta script con tus credenciales.
5. Llena `/docs/integrations/brevo-validation.md` con resultados.

#### Criterios de aceptación finales del task

- [ ] Los 4 archivos generados existen.
- [ ] Cuenta Brevo configurada con plan apropiado.
- [ ] Dominio configurado con SPF/DKIM/DMARC.
- [ ] Pruebas ejecutadas y documentadas.
- [ ] Decisión de arquitectura de plantillas tomada.

---

### Task 01.06 · Validación de Monetiza App

**Tipo:** Validación técnica externa con vendor  
**Estimación:** Grande (depende del vendor, 2-5 días)  
**Pre-requisito:** Task 01.01 completado

#### Descripción

Claude Code genera el cuestionario para enviar al vendor de Monetiza, las 7 plantillas WhatsApp que necesitan aprobación, y la plantilla de hallazgos. Tú coordinas con el vendor.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.06 (Validación de Monetiza App)
del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- AT05_Integraciones_Externas.md
- /docs/sprints/sp01/

OBJETIVO DEL TASK:
Generar los materiales para coordinar con el vendor de Monetiza App:
cuestionario formal, las 7 plantillas WhatsApp que necesitan aprobación
de Meta, y la plantilla de hallazgos.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/06-cuestionario-vendor-monetiza.md
2. /docs/sprints/sp01/06-plantillas-whatsapp-para-aprobacion.md
3. /docs/sprints/sp01/06-template-hallazgos-monetiza.md
4. /docs/integrations/monetiza-validation.md (en blanco para llenar)

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: Cuestionario para vendor con 7 secciones:

ENCABEZADO
- Identificación de la empresa solicitante.
- Contexto del proyecto (sin entrar en detalles confidenciales).
- Volumen estimado: 5,000-15,000 mensajes/mes.
- Tipos de mensajes: notificaciones operativas (utility) principalmente.

SECCIÓN A · TIPO DE CUENTA
A1. ¿Qué nivel de cuenta es necesario para uso programático?
A2. ¿Hay diferencia entre uso manual y uso por API?
A3. ¿Cuál es el costo del nivel de cuenta requerido?

SECCIÓN B · API
B1. ¿Pueden compartir documentación oficial de la API?
B2. ¿Cuál es el método de autenticación?
B3. ¿Qué endpoints están disponibles?
B4. ¿Hay sandbox de pruebas separado del ambiente productivo?
B5. ¿Hay rate limits específicos?

SECCIÓN C · PLANTILLAS WHATSAPP
C1. ¿Las plantillas requieren aprobación de Meta para uso programático?
C2. ¿Cuál es el proceso para enviar plantillas a aprobación?
C3. ¿Quién las envía: Monetiza o nosotros directamente con Meta?
C4. ¿Tiempo promedio de aprobación?
C5. ¿Categorías permitidas (utility, marketing, authentication)?
C6. ¿Hay restricciones de contenido específicas?
C7. Anexamos las 7 plantillas que queremos aprobar (referenciar
    archivo 2).

SECCIÓN D · WEBHOOKS DE ESTADO
D1. ¿Soportan webhooks salientes de estado de entrega?
D2. ¿Qué eventos se notifican (sent, delivered, read, failed)?
D3. ¿Cómo se autentica el webhook (firma HMAC u otro)?

SECCIÓN E · PRICING
E1. ¿Cuál es el costo por mensaje según categoría?
E2. ¿Hay costo mensual fijo independiente del volumen?
E3. ¿Hay descuentos por volumen?
E4. ¿Cómo se factura: prepago o postpago?

SECCIÓN F · SLA Y SOPORTE
F1. ¿Qué SLA ofrecen para disponibilidad del servicio?
F2. ¿Cuál es el canal de soporte técnico?
F3. ¿Tiempo de respuesta a incidentes?

SECCIÓN G · DURACIÓN DEL CONTRATO
G1. ¿Hay duración mínima de contrato?
G2. ¿Cómo se cancela el servicio?
G3. ¿Hay penalizaciones por cancelación temprana?

CIERRE
- Solicitud de propuesta formal con costos.
- Plazos de respuesta.
- Datos de contacto.

ARCHIVO 2: Las 7 plantillas WhatsApp para aprobación
Para cada una de las 7 plantillas según AT05 sección 5.3, generar:
- Código de plantilla.
- Categoría sugerida (utility/marketing/authentication).
- Texto exacto con variables.
- Justificación de uso.

Las 7 plantillas:
1. wa.ambassador.welcome - Bienvenida al programa.
2. wa.ambassador.referral_registered - Notificación de nuevo referido.
3. wa.ambassador.referral_progress - Cambio de estado del referido.
4. wa.ambassador.reward_consolidation_50 - Recordatorio día 50.
5. wa.ambassador.reward_consolidation_60 - Período completado.
6. wa.ambassador.reward_delivered - Recompensa entregada.
7. wa.referral.confirmation - Confirmación al referido.

Para cada una, redactar texto en español de RD que:
- Sea claro y conciso (máximo 600 caracteres).
- Use variables tipo {{1}}, {{2}}, {{3}} según convención de Meta.
- Tenga tono profesional pero cálido.
- Cumpla con políticas de WhatsApp Business.
- Incluya nombre del programa y/o marca cuando sea apropiado.

ARCHIVO 3: Template de hallazgos
Estructura para llenar después de validar:
- Costos confirmados.
- API funcional confirmada con tests.
- Plantillas en proceso de aprobación con plazos esperados.
- Webhooks de estado confirmados.
- Decisión: viable / requiere alternativa.

ARCHIVO 4: /docs/integrations/monetiza-validation.md
Versión en blanco del template para llenar.

PROCEDIMIENTO ESPERADO:
1. Lee AT05_Integraciones_Externas.md, especialmente sección 5
   (Monetiza).
2. Genera los 4 archivos.
3. Para las plantillas WhatsApp, asegúrate de que el texto sea
   profesional, claro, y cumpla con políticas de Meta (no spam,
   no promesas exageradas).

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 4 archivos existen.
✓ El cuestionario para vendor tiene 7 secciones (A-G).
✓ El archivo de plantillas tiene exactamente 7 plantillas.
✓ Cada plantilla tiene código, categoría, texto y justificación.
✓ Cada texto de plantilla es ≤ 600 caracteres.
✓ Cada plantilla usa variables {{1}}, {{2}}, etc.
✓ El template de hallazgos cubre costos, API, plantillas, webhooks.

RESTRICCIONES:
- NO inventes información sobre el vendor que no se haya confirmado.
- NO inventes costos o plazos específicos en el cuestionario.
- En las plantillas WhatsApp, NO incluyas promesas exageradas,
  beneficios garantizados, ni lenguaje agresivo de venta.
- NO uses emojis en plantillas (Meta es estricto al respecto).

Reporta cuando termines: archivos creados, número de plantillas
WhatsApp, y confirmación de los 7 criterios de aceptación.
```

#### Verificación post-ejecución

1. Revisa archivos.
2. Personaliza el cuestionario con datos de tu empresa.
3. Envía el cuestionario al vendor de Monetiza.
4. Coordina envío de las 7 plantillas para aprobación de Meta.
5. Espera respuesta del vendor (puede tomar días).
6. Llena `/docs/integrations/monetiza-validation.md` con respuestas.

#### Criterios de aceptación finales del task

- [ ] Los 4 archivos generados existen.
- [ ] Cuestionario enviado al vendor.
- [ ] Las 7 plantillas en proceso de aprobación.
- [ ] Pricing documentado.
- [ ] Decisión sobre viabilidad documentada.

---

### Task 01.07 · Configuración Inicial de Cloudways

**Tipo:** Configuración de infraestructura (mayormente manual con guía)  
**Estimación:** Mediano (medio día)  
**Pre-requisito:** Task 01.01 completado

#### Descripción

Claude Code genera la guía paso a paso para configurar Cloudways, los scripts de validación post-configuración, y la plantilla de documentación de credenciales.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.07 (Configuración Inicial de
Cloudways) del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si alguno
no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- AT01_Vision_General_Arquitectura.md
- AT07_Observabilidad_Backups_DevOps.md
- /docs/sprints/sp01/

OBJETIVO DEL TASK:
Generar la guía operativa para configurar Cloudways con servidores de
staging y producción, scripts de validación, y documento de credenciales.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/07-guia-configuracion-cloudways.md
2. /docs/sprints/sp01/07-script-validacion-servidor.sh
3. /docs/sprints/sp01/07-template-credenciales.md
4. /docs/infrastructure/cloudways-setup.md (en blanco para llenar)

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: Guía paso a paso de configuración con 9 secciones:

A. SELECCIÓN DE PLAN
- Recomendaciones según AT01 sección 2.2.
- Plan mínimo viable: 2GB RAM, 1 CPU, 25GB SSD.
- Plan recomendado: 4GB RAM, 2 CPU, 80GB SSD.
- Decisión sobre proveedor underlying: DigitalOcean, Linode, AWS,
  Vultr (Cloudways permite varios).

B. CREACIÓN DE SERVIDOR DE STAGING
1. Login a Cloudways.
2. Add Server > Application: Node.js 20.
3. Configurar nombre: "embajadores-staging".
4. Tamaño según plan elegido.
5. Localización geográfica: la más cercana a RD (Miami típicamente).
6. Click en "Launch Now".
7. Esperar provisioning (5-15 min).

C. CREACIÓN DE SERVIDOR DE PRODUCCIÓN
Similar a B pero con nombre "embajadores-prod".

D. INSTALACIÓN DE POSTGRESQL EN AMBOS
1. SSH al servidor.
2. Verificar PostgreSQL preinstalado.
3. Si no: instalar siguiendo guía oficial Cloudways.
4. Crear base de datos del proyecto: `embajadores_db`.
5. Crear usuario: `embajadores_user`.
6. Asignar permisos.

E. INSTALACIÓN DE REDIS EN AMBOS
1. Verificar disponibilidad como add-on en Cloudways.
2. Si no es add-on: instalar manualmente.
3. Configurar persistencia.
4. Validar conexión.

F. CONFIGURACIÓN DE DOMINIOS Y SSL
1. Configurar subdominios:
   - staging.embajadores.[dominio]
   - embajadores.[dominio]
2. Apuntar DNS desde tu proveedor.
3. Esperar propagación.
4. Activar Let's Encrypt en Cloudways.
5. Verificar HTTPS.

G. CONFIGURACIÓN DE BACKUPS
1. Activar backups automáticos en Cloudways (típicamente daily).
2. Documentar frecuencia y retención.
3. Configurar bucket S3-compatible para backups propios:
   - Crear bucket en DigitalOcean Spaces o AWS S3.
   - Generar credenciales.
4. (El script de backup propio se creará en SP31).

H. CONFIGURACIÓN DE ACCESOS
1. Crear SSH keys.
2. Configurar acceso compartido con persona de respaldo (mitigación
   C-02).
3. Documentar credenciales en archivo seguro.

I. PRUEBA FINAL
1. SSH funcional a ambos servidores.
2. PostgreSQL accesible desde local.
3. Redis accesible desde local.
4. Subdominios responden.
5. SSL válido.

ARCHIVO 2: Script bash de validación funcional con 9 checks:

#!/bin/bash
# Validación post-configuración de servidor Cloudways
# Ejecutar en el servidor: bash 07-script-validacion-servidor.sh

set -e

# Check 1: Verificar Node.js
# Check 2: Verificar PostgreSQL
# Check 3: Verificar Redis
# Check 4: Verificar conexión a PostgreSQL
# Check 5: Verificar conexión a Redis
# Check 6: Verificar disco disponible
# Check 7: Verificar memoria
# Check 8: Verificar SSL/HTTPS (curl al subdominio)
# Check 9: Verificar puertos abiertos

# Resumen final con checks pasados/fallados

Genera el script bash COMPLETO Y FUNCIONAL.

ARCHIVO 3: Template de credenciales
Documento estructurado para llenar y guardar de forma segura
(NO en repositorio):

# Credenciales de Cloudways - Embajadores

⚠️ ADVERTENCIA: NUNCA commitear este archivo al repositorio.
Guardar en password manager (1Password, Bitwarden, LastPass) o
ubicación segura cifrada.

## Cuenta Cloudways
- Email: [llenar]
- Password: [usar password manager]

## Servidor STAGING
- IP: [llenar]
- SSH user: [llenar]
- SSH key path: [llenar]
- URL: staging.embajadores.[dominio]

## Servidor PRODUCCIÓN
- IP: [llenar]
- SSH user: [llenar]
- SSH key path: [llenar]
- URL: embajadores.[dominio]

## Base de datos STAGING
- Host: [llenar]
- Port: 5432
- Database: embajadores_db
- User: embajadores_user
- Password: [usar password manager]

## Base de datos PRODUCCIÓN
- (similar)

## Redis STAGING
- Host: [llenar]
- Port: 6379
- Password: [llenar]

## Redis PRODUCCIÓN
- (similar)

## Bucket S3 para backups
- Provider: [llenar]
- Bucket name: embajadores-backups
- Access key: [usar password manager]
- Secret key: [usar password manager]

## Persona de respaldo con acceso
- Nombre: [llenar]
- Email: [llenar]
- Fecha de compartido: [llenar]

ARCHIVO 4: /docs/infrastructure/cloudways-setup.md
Versión del template anterior pero estructurado como "documento de
infraestructura vivo":
- Decisiones técnicas tomadas (plan, provider, tamaños).
- Procedimientos operativos (SSH, deploy, backup).
- Contactos de soporte.
- Costos mensuales.

PROCEDIMIENTO ESPERADO:
1. Lee AT01_Vision_General_Arquitectura.md sección 2.2.
2. Lee AT07_Observabilidad_Backups_DevOps.md secciones 5 y 6.
3. Genera los 4 archivos.
4. El script bash debe funcionar sin dependencias exóticas.
5. El template de credenciales debe enfatizar uso de password manager
   y NO commitear al repo.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 4 archivos existen.
✓ Guía de configuración tiene 9 secciones (A-I).
✓ Script de validación tiene 9 checks numerados.
✓ Template de credenciales cubre todos los recursos (servidores,
  BDs, Redis, S3, persona de respaldo).
✓ Template de credenciales advierte explícitamente NO commitear.
✓ Documento de infraestructura está estructurado para mantenerse vivo.

RESTRICCIONES:
- NO inventes IPs o credenciales reales.
- NO sugieras commitear credenciales al repositorio.
- Las advertencias de seguridad deben ser explícitas y en negrita.

Reporta cuando termines: archivos creados, número de checks en el
script, y confirmación de los 6 criterios de aceptación.
```

#### Verificación post-ejecución

1. Revisa archivos.
2. Sigue guía paso a paso para configurar Cloudways.
3. Ejecuta script de validación en cada servidor.
4. Llena credenciales en password manager.
5. Llena `/docs/infrastructure/cloudways-setup.md` con configuración real.
6. Comparte acceso con persona de respaldo.

#### Criterios de aceptación finales del task

- [ ] Los 4 archivos generados existen.
- [ ] Servidor staging operacional.
- [ ] Servidor producción operacional.
- [ ] PostgreSQL 15+ en ambos.
- [ ] Redis 7 en ambos.
- [ ] Subdominios con SSL.
- [ ] Bucket S3 configurado.
- [ ] Acceso compartido configurado.
- [ ] Credenciales documentadas en password manager.

---

### Task 01.08 · Cierre del Sprint y Decisión de Continuidad

**Tipo:** Revisión y decisión  
**Estimación:** Pequeño (2-4 horas)  
**Pre-requisito:** Tasks 01.01 a 01.07 completados

#### Descripción

Claude Code consolida los hallazgos de todas las tasks anteriores y genera el documento de cierre formal del sprint. Tú revisas, validas decisiones, y declaras formalmente si se procede a SP02.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP01, Task 01.08 (Cierre del Sprint y
Decisión de Continuidad) del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que existen los siguientes archivos. Si
alguno no existe, REPORTA EL BLOQUEO Y NO PROCEDAS:
- /docs/decisions/ (carpeta con actas de las reuniones)
- /docs/integrations/hubspot-empirical-validation.md
- /docs/integrations/brevo-validation.md
- /docs/integrations/monetiza-validation.md
- /docs/infrastructure/cloudways-setup.md
- /docs/sprints/sp01/ (con todos los archivos previos)

Si alguno de estos archivos no existe o está vacío, indica que el
sprint NO puede cerrarse hasta completar las tasks faltantes.

OBJETIVO DEL TASK:
Consolidar todos los hallazgos del sprint, identificar bloqueos
pendientes, y generar el documento de cierre formal con la decisión
de continuidad hacia SP02.

ARCHIVOS A CREAR:
1. /docs/sprints/sp01/08-cierre-sprint-consolidado.md
2. /docs/sprints/sp01/08-checklist-decision-continuidad.md
3. /docs/sprint-tracking.md (actualizar o crear con estado del SP01)

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: Documento de cierre consolidado
Documento ejecutivo de 4-6 páginas con 6 secciones:

SECCIÓN 1 · RESUMEN EJECUTIVO
- 1 párrafo con el resultado del sprint.
- Tabla de estado de cada task (1-7) con: completado, parcial,
  bloqueado.

SECCIÓN 2 · DECISIONES OBTENIDAS
Para cada bandera del marco que se cerraba en este sprint:
- B-04 (bienes físicos en MVP): decisión.
- B-15 (asesor legal externo): autorización + asesor identificado.
- B-16 (responsable privacidad): persona designada.
- B-17 (recompensas exactas): valores definidos por proyecto.
- C-01 (cronograma realista): aprobación.
- C-06 (HubSpot Free viabilidad): decisión empírica.
- B-02 a B-06 (decisiones financieras): estado de cada una.

SECCIÓN 3 · DOCUMENTOS QUE REQUIEREN ACTUALIZACIÓN
Si las validaciones del sprint revelaron información que contradice
o complementa documentos del paquete:
- Listar documento.
- Cambio requerido.
- Estado: actualizado / pendiente.

Documentos típicamente afectados:
- AT05 (si HubSpot Free tiene limitaciones distintas).
- AT08 (si cronograma cambió).
- T&C y Política (si legal pidió cambios).
- AT02 (si finanzas requiere campos adicionales).

SECCIÓN 4 · BLOQUEOS PENDIENTES
Lista de cualquier decisión que no se obtuvo:
- Tema.
- Razón del bloqueo.
- Plan para resolver.
- Plazo.
- Responsable.

SECCIÓN 5 · APRENDIZAJES Y AJUSTES
- ¿Qué tomó más tiempo del esperado?
- ¿Qué fue más fácil de lo esperado?
- ¿Qué se debe ajustar para sprints futuros?

SECCIÓN 6 · DECISIÓN DE CONTINUIDAD
Aplicar los criterios:

CRITERIOS PARA PROCEDER A SP02 (todos deben cumplirse):
- ✓ B-04 cerrada (decisión sobre bienes físicos).
- ✓ B-15 con plan claro (asesor externo contratado o en proceso
  con plazo definido).
- ✓ B-17 cerrada (recompensas definidas).
- ✓ C-06 cerrada (HubSpot Free validado o decisión de upgrade).
- ✓ Cloudways operacional.
- ✓ Cronograma ratificado.

CRITERIOS DE BLOQUEO (cualquiera bloquea SP02):
- ✗ HubSpot no viable y sin alternativa decidida.
- ✗ Legal no autorizó uso de documentos.
- ✗ Recompensas no definidas (impide modelar tabla rewards).
- ✗ Monetiza no responde y sin plan B.

DECISIÓN FORMAL:
[ ] PROCEDER A SP02 - todos los criterios cumplidos.
[ ] BLOQUEAR - con plan de resolución.

Si se procede: fecha de inicio estimada de SP02.
Si se bloquea: bloqueante específico, responsable, plazo.

ARCHIVO 2: Checklist de decisión de continuidad
Documento de 1 página con checkboxes verificables:

# Checklist Cierre SP01

## Tasks ejecutadas
- [ ] Task 01.01 (Alta Gerencia) completada.
- [ ] Task 01.02 (Legal) completada.
- [ ] Task 01.03 (Finanzas) completada.
- [ ] Task 01.04 (HubSpot) completada.
- [ ] Task 01.05 (Brevo) completada.
- [ ] Task 01.06 (Monetiza) completada.
- [ ] Task 01.07 (Cloudways) completada.

## Banderas cerradas
- [ ] B-04 cerrada con decisión documentada.
- [ ] B-15 con plan claro.
- [ ] B-16 con persona designada.
- [ ] B-17 con valores definidos.
- [ ] C-01 ratificado por alta gerencia.
- [ ] C-06 con validación empírica.

## Documentos actualizados
- [ ] AT05 actualizado si HubSpot reveló diferencias.
- [ ] AT08 actualizado si cronograma cambió.
- [ ] T&C actualizado si legal pidió cambios.
- [ ] Otros documentos según hallazgos.

## Infraestructura
- [ ] Cloudways operacional staging y prod.
- [ ] Backups configurados.
- [ ] Acceso compartido con persona de respaldo.

## Decisión final
- [ ] Decisión formal tomada y documentada.
- [ ] Si procede: SP02 puede iniciar.
- [ ] Si bloquea: plan de resolución documentado.

ARCHIVO 3: /docs/sprint-tracking.md
Actualizar o crear el archivo de tracking del proyecto:

# Tracking de Sprints - Programa Embajadores BDCG·BDREX

**Última actualización:** [fecha automática]

## Resumen ejecutivo
- Sprints completados: 1/32
- Sprint actual: SP02 (si se procede) o SP01 (si bloqueado)
- Cronograma actual: en línea / atrasado / adelantado

## Detalle de sprints

### Fase 0 · Pre-Trabajo
| Sprint | Estado | Inicio | Fin | Notas |
|---|---|---|---|---|
| SP01 | [Completado/Bloqueado] | [fecha] | [fecha o -] | [resumen] |
| SP02 | No iniciado | - | - | - |
| SP03 | No iniciado | - | - | - |
| SP04 | No iniciado | - | - | - |

### Fase 1.1 · Core Técnico
[Tabla similar para sprints 5-9]

[etc. para todas las fases hasta SP32]

PROCEDIMIENTO ESPERADO:
1. Lee todos los archivos de /docs/decisions/ generados durante el
   sprint.
2. Lee los 4 documentos de validación en /docs/integrations/ y
   /docs/infrastructure/.
3. Lee los archivos generados en /docs/sprints/sp01/.
4. Consolida la información en los 3 archivos especificados.
5. NO inventes información: si un dato no está en los archivos
   leídos, marca como "[pendiente verificar]".
6. Reporta archivos generados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /docs/sprints/sp01/08-cierre-sprint-consolidado.md existe con
  6 secciones.
✓ /docs/sprints/sp01/08-checklist-decision-continuidad.md existe
  con todos los checkboxes.
✓ /docs/sprint-tracking.md existe (creado o actualizado) con
  estructura para 32 sprints.
✓ La sección 2 del cierre cubre las 7 banderas críticas.
✓ La sección 6 del cierre tiene la decisión formal explícita.
✓ El checklist de continuidad tiene los grupos: tasks, banderas,
  documentos, infraestructura, decisión final.

RESTRICCIONES:
- NO inventes resultados que no estén en los archivos leídos.
- Si un archivo de validación está vacío o incompleto, refleja eso
  en el cierre, no inventes contenido.
- Si los criterios de continuidad no se cumplen, NO marques como
  procedente; documenta el bloqueo.

Reporta cuando termines: archivos creados, estado del sprint
(completado/bloqueado), y confirmación de los 6 criterios de
aceptación.
```

#### Verificación post-ejecución

1. Revisa los 3 archivos generados.
2. Lee el documento de cierre completo.
3. Llena el checklist de continuidad uno por uno.
4. Toma la decisión formal.
5. Si procede: marca SP01 como "Completado" en `/docs/sprint-tracking.md`.
6. Si bloquea: documenta el bloqueante con plazo y mantén SP01 como "En progreso".

#### Criterios de aceptación finales del task

- [ ] Los 3 archivos generados por Claude Code existen.
- [ ] Documento de cierre revisado y completo.
- [ ] Checklist de continuidad llenado.
- [ ] Decisión formal de continuidad tomada y documentada.
- [ ] Sprint tracking actualizado.

---

## 5 · Definition of Done del Sprint Completo

El sprint SP01 se considera completado cuando **TODOS** los siguientes criterios se cumplen:

- [ ] Las 8 tasks ejecutadas con sus criterios de aceptación cumplidos.
- [ ] Banderas B-04, B-15, B-16, B-17 cerradas o con plan claro de cierre.
- [ ] Bandera C-06 cerrada con validación empírica.
- [ ] Decisiones de finanzas (B-02 a B-06) cerradas o con plazo definido.
- [ ] HubSpot Free validado o decisión de plan superior tomada.
- [ ] Brevo configurado y testeado.
- [ ] Monetiza validado o con plan de validación clara.
- [ ] Cloudways configurado con staging y producción.
- [ ] Cronograma del AT08 ratificado por alta gerencia.
- [ ] Acceso compartido configurado (mitigación C-02).
- [ ] Documento de cierre del sprint creado y revisado.
- [ ] Decisión formal de proceder a SP02 documentada.
- [ ] /docs/sprint-tracking.md actualizado con SP01 como Completado.

---

## 6 · Riesgos Comunes del Sprint

### 6.1. "Esto no es trabajo real, voy a saltar al SP02"

**Por qué pasa:** SP01 no genera código de aplicación y se siente improductivo.

**Por qué es un error:** todo el trabajo posterior se construye sobre las decisiones de este sprint. Saltarlo genera retrabajo masivo después.

**Mitigación:** disciplina con la regla de secuencialidad. Marca el avance de cada task aunque no haya código de aplicación. Recuerda que Claude Code está generando documentos útiles en cada task, eso ES trabajo real.

### 6.2. "Los stakeholders no están disponibles, voy a avanzar yo solo"

**Por qué pasa:** dependencia de agendas externas frustra.

**Por qué es un error:** las decisiones tomadas unilateralmente terminan siendo cuestionadas o cambiadas después.

**Mitigación:** insistir en agendar reuniones formales. Si la organización no las prioriza, escalarlo como riesgo del proyecto.

### 6.3. "Las validaciones técnicas son obvias, no las hago"

**Por qué pasa:** asumir que la documentación pública del provider es exacta.

**Por qué es un error:** la diferencia entre lo documentado y lo real puede ser semanas de retrabajo.

**Mitigación:** validación empírica de cada item con los scripts que Claude Code genera.

### 6.4. "Tengo prisa, valido HubSpot mientras programo SP02"

**Por qué pasa:** ansiedad por avanzar.

**Por qué es un error:** si HubSpot resulta no viable, el código de SP02 puede estar comprometido.

**Mitigación:** completar validaciones primero, programar después.

---

## 7 · Notas para el Product Owner

### 7.1. Sobre la duración real de este sprint

Este sprint **no depende solo de ti**. Depende de alta gerencia, legal, finanzas y vendors externos. Su duración real va a depender de qué tan rápido respondan ellos.

En condiciones óptimas: 1-2 semanas.  
En condiciones realistas: 3-4 semanas.  
En condiciones adversas: 2 meses.

No es señal de fracaso si tarda más. Es la naturaleza del proceso.

### 7.2. Sobre cómo aprovechar los tiempos de espera

Mientras esperas respuestas de stakeholders externos, puedes:

- Configurar Cloudways y servicios técnicos (no requiere stakeholders).
- Hacer validaciones técnicas de HubSpot, Brevo, Monetiza.
- Familiarizarte con Claude Code CLI haciendo proyectos pequeños no relacionados.
- Releer la documentación del paquete completo para internalizarla.

**No empieces a programar el sistema real** mientras no esté el sprint cerrado. Es tentador, pero genera retrabajo.

### 7.3. Sobre los prompts de este sprint

Notarás que los prompts de SP01 son **distintos** a los de SP02 en adelante. En SP01, Claude Code genera artefactos de coordinación (briefs, cuestionarios, scripts de validación) y tú ejecutas las acciones humanas. En SP02 en adelante, Claude Code escribirá código directamente.

Ambos formatos son legítimos y válidos. La diferencia refleja la naturaleza distinta de las tareas.

### 7.4. Sobre tu salud durante este sprint

Este sprint es de gestión, no de programación. La carga es distinta: requiere energía social y de coordinación, no concentración técnica. Reconócelo y no te exijas como si estuvieras programando 8 horas al día.

---

## 8 · Próximo Sprint

Una vez SP01 esté en estado "Completado":

- **SP02 · Configuración del Repositorio y Pipeline Base.**
- Será el primer sprint con prompts para Claude Code que generan código directamente.
- Crearás el repositorio en GitHub, configurarás la estructura monorepo, ESLint, Prettier, TypeScript estricto, GitHub Actions con pipeline básico.

---

**Fin de SP01 · Validaciones Externas de Banderas Críticas (versión 2.0)**

_Próximo documento: SP02 · Configuración del Repositorio y Pipeline Base._
