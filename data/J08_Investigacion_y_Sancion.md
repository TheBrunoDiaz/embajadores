# Journey J08 · Investigación y Sanción por Sospecha de Fraude

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Investigación, sanción y apelación  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir cómo se procesa formalmente una sospecha de fraude desde que se enciende la primera alerta hasta la sanción definitiva o el sobreseimiento. Cubre la investigación, las decisiones del comité, la comunicación al embajador y el derecho a apelación. Es el journey con mayor implicación legal del programa, donde el cuidado de procedimiento es crítico para la defensibilidad de las decisiones.

## Actores Involucrados

- **Sistema:** detecta alertas automáticas y mantiene logs auditables.
- **Administrador del programa:** primera línea de evaluación, recopila evidencia.
- **Comité administrador:** decide sobre sanciones (Marco A.5).
- **Gerencia general:** evalúa apelaciones (Marco A.5).
- **Departamento legal:** consulta para casos complejos.
- **Embajador investigado:** sujeto del proceso, con derechos y plazos.
- **Referido o referidos involucrados:** pueden ser parte del fraude o víctimas.

## Pre-condiciones

- Sistema de alertas antifraude operativo (5 patrones del Marco A.4).
- Logs auditables completos: IP, timestamp, dispositivo, historial de interacciones.
- Comité administrador conformado y disponible.
- Procedimiento legal validado (banderas B-07 y B-08 cerradas o con criterio definido).
- Política de notificación clara según severidad.

---

## Flujo Paso a Paso

### Paso 1 · Origen de la Sospecha

Una investigación puede iniciarse de cuatro maneras:

1. **Alerta automática del sistema** (Marco A.4):

   - Múltiples registros desde la misma IP en corto tiempo.
   - Coincidencia de apellido entre embajador y referido sin verificación.
   - Coincidencia de domicilio entre embajador y referido.
   - Uso de correos desechables o dominios temporales.
   - Cancelaciones recurrentes de referidos del mismo embajador.

2. **Reporte del asesor comercial** (J04): asesor detecta señales sospechosas durante el contacto.

3. **Reporte del referido**: el referido reporta haber sido manipulado, presionado o haber recibido información falsa del embajador.

4. **Reclamo de otro embajador**: durante una disputa (J07), aparecen indicios de fraude.

### Paso 2 · Recopilación Inicial de Evidencia

El administrador del programa inicia la fase de recopilación. Esta etapa es **silenciosa y preliminar**: el embajador investigado NO es notificado todavía (Marco A.5).

**Importante (bandera B-07):** la decisión actual del marco es notificar solo al final de la investigación. Sin embargo, se recomienda validar con asesor legal si conviene introducir notificación previa cuando la investigación supere cierto umbral de gravedad o tiempo (ej. más de 30 días). Hasta cerrar B-07, se aplica la regla actual.

El administrador recopila:

- **Logs del sistema** asociados al embajador investigado: registros, clics, IPs, dispositivos.
- **Historial de referidos** del embajador: cuántos, en qué estados, cuántos cancelados.
- **Información del referido o referidos sospechosos:** logs de su lado.
- **Comunicaciones** disponibles si las hay (asesor comercial puede aportar).

### Paso 3 · Evaluación de Severidad

El administrador clasifica el caso en uno de tres niveles:

#### Nivel 1 · Alerta Aislada Sin Evidencia Sólida

Una sola alerta automática sin patrones adicionales. Por ejemplo: coincidencia de apellido en un único caso, sin otras señales.

**Acción:** monitoreo aumentado pero sin acción visible al embajador. El sistema marca el caso para seguimiento. Si en 3 meses no aparecen más alertas, se cierra automáticamente.

**Resultado al embajador (Marco A.5):** notificación de advertencia sin restricción. Comunicación tipo:

> "[Embajador], queremos recordarte algunas reglas importantes del programa para que tu participación sea siempre exitosa. [Recordatorio general de buenas prácticas]."

Esta comunicación es preventiva, no punitiva, y no menciona la alerta específica para evitar revelar mecanismos antifraude.

#### Nivel 2 · Múltiples Alertas o Patrón Sospechoso

Varias alertas asociadas al mismo embajador, o un patrón claro (varios referidos cancelando, varios desde la misma IP, etc.).

**Acción:** investigación formal. Se escala al comité.

#### Nivel 3 · Evidencia Sólida de Fraude

Caso con evidencia clara: colusión documentada, declaración del referido sobre manipulación, coincidencia de identidad bancaria, etc.

**Acción:** investigación formal con suspensión preventiva de cualquier recompensa pendiente del embajador. Se escala al comité urgentemente.

### Paso 4 · Suspensión Preventiva (Solo Niveles 2 y 3)

Cuando se eleva a Nivel 2 o 3, el sistema:

1. **Suspende preventivamente** la capacidad del embajador de generar nuevos referidos. Su enlace y QR siguen funcionando técnicamente, pero los nuevos registros entrantes se marcan como pendientes de revisión sin atribución activa.
2. **Congela todas las recompensas pendientes** del embajador (Marco A.5).
3. **Mantiene activo el portal del embajador** para no levantar sospecha durante la investigación. El embajador puede iniciar sesión y ver sus referidos existentes, pero ningún nuevo cierre se procesa.
4. **NO notifica al embajador todavía** (regla actual del marco, sujeta a B-07).

### Paso 5 · Investigación del Comité

El comité (marketing, comercial, finanzas, legal, gerencia general) recibe el caso con toda la evidencia recopilada. Su rol es decidir si:

- **Hay evidencia suficiente para sancionar.**
- **El caso requiere más investigación.**
- **El caso debe sobreseerse (no había fraude).**

El comité tiene plazo objetivo de 15 días hábiles para decidir, aunque casos urgentes pueden resolverse en menos.

Durante la investigación, el comité puede:

- Solicitar al referido información adicional (con cuidado para no revelar la investigación al embajador).
- Solicitar al asesor comercial detalles de sus interacciones.
- Consultar al departamento legal para casos complejos.
- Hacer cruce de bases de datos para detectar patrones extendidos.

### Paso 6 · Decisión del Comité

El comité tiene cuatro outcomes posibles:

#### Outcome A · Sobreseimiento

No hay evidencia suficiente. El caso se cierra. El embajador NUNCA fue notificado de la investigación (porque no se le notificó preventivamente según regla actual). Se descongelan recompensas y se restablece su capacidad operativa.

**Bandera B-07:** si en el futuro se decide notificar previamente, este outcome requiere comunicación explícita al embajador: "Hemos completado una revisión rutinaria de tu cuenta. Todo está en orden. Gracias por tu paciencia."

#### Outcome B · Sanción Leve

Para casos con conducta inapropiada pero no fraude grave. Por ejemplo: promesas exageradas no validadas, incumplimiento de reglas menores.

**Acciones:**

- Notificación formal al embajador con detalle de la conducta y la sanción.
- Restricción temporal: por ejemplo, suspensión de capacidad de referir por 30-60 días, sin pérdida de recompensas ya consolidadas.
- Aviso de que reincidencia llevará a sanción mayor.

#### Outcome C · Suspensión Definitiva por Fraude Confirmado

Para casos de colusión confirmada (Marco A.4) u otros fraudes graves.

**Acciones:**

- Suspensión definitiva del programa (Marco A.4).
- Anulación de recompensas pendientes asociadas al fraude (Marco A.4).
- Recompensas ya entregadas: se evalúa recuperación según tipo (ver bandera B-13 sobre recuperación de bienes físicos).
- Notificación formal al embajador.
- Documentación completa del caso para precedente.

#### Outcome D · Suspensión Pendiente Más Investigación

Para casos donde se necesita más tiempo o evidencia. La suspensión preventiva continúa. Plazo adicional sugerido: 30 días máximo.

### Paso 7 · Comunicación de la Sanción al Embajador

Cuando se confirma sanción (Outcomes B o C), la comunicación es formal:

**Canal:** correo formal (Brevo) Y bloqueo simultáneo del portal (Marco A.5).

**Contenido del correo:**

> Asunto: Comunicación importante sobre tu participación en el Programa Embajadores
>
> Estimado [Embajador],
>
> Tras una revisión cuidadosa, hemos identificado [descripción de la conducta] que constituye [incumplimiento / fraude] según los Términos y Condiciones del programa que aceptaste el [Fecha de aceptación].
>
> Como consecuencia, hemos tomado la siguiente acción: [Sanción específica].
>
> [Si aplica:] Las recompensas pendientes asociadas a esta situación quedan anuladas según [cláusula específica].
>
> [Si aplica:] Tienes derecho a presentar apelación dentro de los próximos 15 días enviando nueva evidencia a [correo del programa]. La gerencia general evaluará tu apelación y responderá en máximo 15 días.
>
> Lamentamos haber llegado a esta situación. Tu cuenta del programa ha sido [suspendida / restringida].
>
> Atentamente,  
> Equipo del Programa Embajadores

Simultáneamente:

- El portal del embajador queda bloqueado. Al intentar login, ve mensaje formal con resumen de la situación y referencia al correo enviado.
- Se cierra cualquier sesión activa.
- Los referidos existentes en pipeline se marcan como atribuidos al embajador suspendido pero sin generar recompensa futura.

### Paso 8 · Apelación del Embajador

El embajador tiene **15 días desde la notificación** para presentar apelación con **nueva evidencia** no considerada en la decisión original (Marco A.5).

Canales de apelación:

- Correo electrónico a la dirección dedicada del programa.
- Carta formal si el embajador prefiere canal físico.

La apelación debe incluir:

- Caso ID de la sanción.
- Nueva evidencia clara y documentada.
- Justificación de por qué la evidencia no fue presentada antes.

### Paso 9 · Evaluación de la Apelación

La apelación es evaluada por **gerencia general directamente** (Marco A.5), no por el mismo comité que decidió la sanción. Esto preserva imparcialidad.

Plazo de respuesta: **15 días desde recepción** (Marco A.5).

Outcomes posibles:

- **Mantener la sanción:** la nueva evidencia no es suficiente. Se notifica al embajador con justificación. Caso cerrado definitivamente.
- **Revertir la sanción:** la nueva evidencia es contundente. Se restablece la cuenta del embajador, se reactivan recompensas pendientes, se considera compensación si la sanción causó pérdidas verificables.
- **Modificar la sanción:** caso intermedio. Por ejemplo, una suspensión definitiva pasa a temporal, o una sanción leve se reduce.

### Paso 10 · Cierre Definitivo del Caso

Tras la decisión final (con o sin apelación), el sistema:

1. Marca el caso como cerrado.
2. Aplica las consecuencias finales según outcome.
3. Documenta el caso completo en la base de conocimiento interna (Marco A.5).
4. Si la sanción es definitiva, el embajador queda en estado **Suspendido** permanente. Su perfil no se elimina (necesario para auditoría legal), pero su acceso queda bloqueado.
5. Si el embajador fue sobreseído o reivindicado, se restablece su operación normal y se le envía comunicación de cierre del proceso.

### Paso 11 · Decisión sobre Re-registro

Si el embajador suspendido intenta volver a registrarse o aparece en otra cuenta (familiar directo), el sistema detecta coincidencias y escala al comité (Marco A.4).

El comité evalúa caso por caso si:

- Permitir el re-registro en un nuevo perfil.
- Bloquear automáticamente.
- Tratar como caso nuevo sin antecedentes.

La decisión por defecto es bloquear si hay evidencia razonable de continuidad fraudulenta.

---

## Estados del Sistema y Transiciones

| Estado del Caso              | Acción que dispara la transición | Estado siguiente             |
| ---------------------------- | -------------------------------- | ---------------------------- |
| Sin sospecha                 | Alerta automática o reporte      | En recopilación inicial      |
| En recopilación inicial      | Clasificación Nivel 1            | Monitoreo aumentado          |
| En recopilación inicial      | Clasificación Nivel 2 o 3        | Investigación formal         |
| Investigación formal         | Suspensión preventiva activada   | Investigación con suspensión |
| Investigación con suspensión | Comité sobresee                  | Cerrado sin sanción          |
| Investigación con suspensión | Comité sanciona leve             | Sanción leve activa          |
| Investigación con suspensión | Comité suspende definitivamente  | Suspendido                   |
| Investigación con suspensión | Comité pide más tiempo           | Investigación extendida      |
| Sancionado o suspendido      | Embajador apela en 15 días       | En apelación                 |
| En apelación                 | Gerencia mantiene sanción        | Cerrado con sanción          |
| En apelación                 | Gerencia revierte sanción        | Restablecido                 |
| En apelación                 | Gerencia modifica sanción        | Sanción modificada activa    |
| Suspendido                   | Intento de re-registro detectado | Evaluación del comité        |

---

## Comunicaciones del Journey

| Momento                                     | Canal                                 | Destinatario | Plantilla                               |
| ------------------------------------------- | ------------------------------------- | ------------ | --------------------------------------- |
| Apertura silenciosa                         | (sin notificación al embajador)       | -            | -                                       |
| Comunicación preventiva (Nivel 1)           | Correo (Brevo)                        | Embajador    | Recordatorio de buenas prácticas        |
| Sobreseimiento (Nivel 2 o 3)                | Sin notificación si nunca se notificó | -            | (Bandera B-07 a validar)                |
| Sanción leve confirmada                     | Correo formal + Portal                | Embajador    | Sanción con detalle y derecho a apelar  |
| Suspensión definitiva                       | Correo formal + Bloqueo portal        | Embajador    | Sanción definitiva con derecho a apelar |
| Apelación recibida                          | Correo (Brevo)                        | Apelante     | Acuse de recibo de apelación            |
| Decisión de apelación                       | Correo formal + Portal                | Apelante     | Resolución con justificación            |
| Restablecimiento (post-apelación favorable) | WhatsApp + Correo                     | Embajador    | Reactivación con disculpa formal        |

---

## Reglas del Marco Teórico Aplicables

- **A.4 Patrones automáticos de alerta:** los 5 patrones específicos detectan sospechas iniciales.
- **A.4 Comportamiento no bloqueante del sistema:** alertas marcan, no bloquean.
- **A.4 Sanción por colusión confirmada:** suspensión definitiva.
- **A.4 Sanción por múltiples alertas sin fraude:** advertencia sin restricción.
- **A.4 No marcado de dispositivos:** decisión actual sujeta a B-08.
- **A.4 Sin comunicación pública:** sanciones se comunican solo internamente y al sancionado.
- **A.5 Apelación con nueva evidencia:** plazo 15 días para presentar.
- **A.5 Apelación evaluada por gerencia general:** no por el mismo comité.
- **A.5 Plazo de respuesta de apelación:** 15 días.
- **A.5 Comunicación de sanción:** correo formal Y bloqueo simultáneo del portal.
- **A.5 Investigación silenciosa:** sin notificación previa al embajador (sujeta a B-07).
- **A.5 Documentación en base de conocimiento.**

---

## Métricas y Eventos a Trackear

- **Cantidad de alertas automáticas por mes** (por tipo de patrón).
- **Tasa de alertas que escalan a investigación formal.**
- **Tasa de sobreseimiento** vs sanción.
- **Tiempo promedio de investigación.**
- **Tasa de apelación presentada** sobre sanciones aplicadas.
- **Tasa de apelaciones que cambian la decisión.**
- **Distribución de tipos de sanción** (leve, definitiva).
- **Casos confirmados de fraude** (impacto en métrica clave: tolerancia cero).
- **Patrones de fraude más frecuentes** (para fortalecer detección).
- **Costo de fraude** (recompensas anuladas, recuperaciones, costo legal).

---

## Casos Especiales y Excepciones

### Embajador con sanción leve que reincide

Si tras sanción leve el embajador comete nuevo incumplimiento dentro de 12 meses, se considera reincidencia y se eleva a evaluación de suspensión definitiva. El historial de sanciones es factor en la decisión del comité.

### Fraude confirmado pero recompensa ya entregada

Si se confirma fraude después de que la recompensa ya fue entregada al embajador, se activa el flujo de recuperación (bandera B-13). Acciones posibles:

- Solicitud formal de devolución al embajador.
- Compensación con penalidad de cancelación del referido si aplica (decisión del marco con cautela legal).
- Acción legal si los montos lo justifican y la recuperación voluntaria falla.

### Investigación que involucra a múltiples embajadores en red

Si se detecta una red de fraude (varios embajadores coludidos), el comité maneja todos los casos en simultáneo. La complejidad aumenta y puede requerir consulta extendida al departamento legal y, eventualmente, asesor externo.

### Embajador que renuncia voluntariamente durante investigación

Si el embajador solicita baja voluntaria mientras está bajo investigación, la baja se procesa pero se documenta el contexto. Las consecuencias de la investigación se aplican igual (recompensas pendientes anuladas si corresponde, registro como suspendido por fraude si se confirma).

### Referido como cómplice del fraude

Si la investigación determina que el referido fue cómplice activo del fraude, también se le sanciona:

- Anulación de su contrato si aún en consolidación.
- Notificación formal.
- En casos extremos, acción legal si causó perjuicio económico verificable.

### Asesor comercial que detecta fraude pero no reporta

Si un asesor detecta señales pero no reporta al programa, y luego se descubre, esto se maneja internamente como problema de gestión comercial, no del programa Embajadores. Sin embargo, la información se comparte con gerencia comercial.

### Sospecha falsa por mala fe (otro embajador o asesor inventa el reporte)

Si la investigación determina que el reporte original fue mal intencionado, se considera mala fe del reportante. En el caso de embajador reportante, se le aplica sanción leve por uso indebido del canal de reporte.

### Investigación que toca aspectos legales sensibles

Si durante la investigación surgen elementos que podrían escalar a denuncia formal (estafa, falsificación de documentos), el caso se eleva inmediatamente al departamento legal. La investigación interna se pausa hasta que legal defina el camino.

---

## Banderas del Marco Vinculadas

- **B-07:** notificación previa al embajador investigado. Crítica para defensibilidad bajo Ley 172-13. Validar con asesor legal antes de finalizar política.
- **B-08:** marcado técnico anónimo de dispositivos. Útil para detectar re-registro post-suspensión. Validar con asesor legal.
- **B-13:** recuperación de recompensas en bienes físicos. Aplica en casos de fraude confirmado post-entrega.
- **C-03:** runbooks operativos para procesar investigaciones cuando el Product Owner no está disponible. Crítico para casos urgentes.
- **C-12:** changelog interno de cada caso documentado.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[ALERTA AUTOMÁTICA / REPORTE]
            │
            ▼
[RECOPILACIÓN INICIAL · SILENCIOSA]
            │
   Clasificación de severidad
            │
   ┌────────┼────────┬─────────┐
   │        │        │         │
   ▼        ▼        ▼         ▼
Nivel 1  Nivel 2  Nivel 3   Falsa
Aislado  Múltiple Confirma- alerta
                  do
   │        │        │         │
   ▼        ▼        ▼         ▼
Comuni- Suspen-  Suspen-   Cerrado
cación  sión     sión      sin
preven- preven-  preven-   acción
tiva    tiva     tiva +
        Comité   urgencia
        decide   Comité
                 decide
            │
            ▼
   ┌────────┼─────────┬────────┐
   │        │         │        │
   ▼        ▼         ▼        ▼
Sobre-   Sanción   Suspen-  Más
seido    leve      sión     tiempo
                   defini-
                   tiva
   │        │         │
   │        ▼         ▼
   │  COMUNICACIÓN FORMAL
   │  Correo + Bloqueo portal
   │        │         │
   │        ▼         ▼
   │  15 días para apelar
   │  con nueva evidencia
   │        │         │
   │        ▼         ▼
   │  Gerencia general
   │  decide en 15 días
   │        │         │
   │   ┌────┼─────┐
   │   │    │     │
   │   ▼    ▼     ▼
   │  Mantiene Modifica Revierte
   │   │    │     │
   ▼   ▼    ▼     ▼
   CERRADO DEFINITIVAMENTE
```

---

**Fin de Journey J08**
