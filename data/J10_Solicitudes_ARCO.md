# Journey J10 · Solicitudes ARCO bajo Ley 172-13

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Cumplimiento legal de protección de datos  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir cómo se procesan las solicitudes de los titulares de datos para ejercer sus derechos ARCO bajo la Ley 172-13 sobre Protección de Datos Personales de la República Dominicana. Aplica tanto a embajadores como a referidos del programa. Cubre los cuatro derechos fundamentales: Acceso, Rectificación, Cancelación y Oposición. Es un journey de cumplimiento legal con plazos y obligaciones específicas.

## Actores Involucrados

- **Titular de los datos:** embajador o referido que ejerce sus derechos.
- **Responsable funcional de privacidad:** rol asignado dentro de la empresa para procesar estas solicitudes (Product Owner en MVP, pendiente bandera B-16 para definición formal).
- **Sistema:** facilita la presentación de la solicitud y registra todo el proceso.
- **Departamento legal:** consulta para casos complejos.
- **Departamento de tecnología:** ejecuta acciones técnicas requeridas (especialmente eliminación de datos).

## Pre-condiciones

- Formulario dedicado de solicitudes ARCO disponible en el portal (Marco A.6).
- SLA documentado y comunicado a los titulares.
- Responsable funcional de privacidad designado (al menos internamente, bandera B-16).
- Procedimientos definidos para cada tipo de derecho.
- Política de privacidad del programa publicada y accesible.

---

## Los Cuatro Derechos ARCO

Antes del flujo, definimos brevemente cada derecho:

- **A · Acceso:** el titular tiene derecho a saber qué datos suyos están siendo tratados, con qué finalidad, durante cuánto tiempo y con quién se comparten.
- **R · Rectificación:** el titular tiene derecho a corregir datos inexactos o incompletos.
- **C · Cancelación:** el titular tiene derecho a solicitar la eliminación de sus datos, sujeto a excepciones legales (obligaciones contractuales, plazos legales de conservación, etc.).
- **O · Oposición:** el titular tiene derecho a oponerse al tratamiento de sus datos para finalidades específicas (por ejemplo, marketing).

---

## Flujo Paso a Paso

### Paso 1 · Acceso al Formulario de Solicitud ARCO

El titular puede acceder al formulario por dos vías:

**Si es embajador (registrado en el portal):**

- Ingresa al portal con sus credenciales (J02).
- Va a "Configuración" → "Privacidad y Datos Personales" → "Ejercer mis derechos ARCO".
- Llega al formulario pre-cargado con su identidad ya verificada.

**Si es referido (no tiene cuenta en el portal):**

- Accede a `embajadores.[dominio]/privacidad/arco` (URL pública).
- Llega al formulario sin pre-carga, debe identificarse.

### Paso 2 · Identificación del Titular

El formulario solicita:

- **Tipo de titular:** embajador / referido / no estoy seguro.
- **Nombre completo.**
- **Cédula o documento de identidad.**
- **Correo electrónico de contacto.**
- **Adjuntar copia del documento de identidad** (para verificación).

La identificación es crítica: una solicitud ARCO mal procesada (compartir datos con la persona equivocada) sería una violación de la Ley 172-13 más grave que el incumplimiento original.

### Paso 3 · Selección del Derecho a Ejercer

El formulario presenta los cuatro derechos con explicación clara:

**Acceso a mis datos:**

> "Quiero saber qué datos tienen sobre mí, cómo los están usando y con quién los comparten."

**Rectificación de mis datos:**

> "Hay datos sobre mí que están incorrectos o desactualizados. Quiero corregirlos."

**Cancelación de mis datos:**

> "Quiero que eliminen mis datos personales del programa."

**Oposición al tratamiento:**

> "Quiero que dejen de usar mis datos para fines específicos (por ejemplo, para enviarme comunicaciones)."

El titular puede seleccionar uno o varios derechos en la misma solicitud.

### Paso 4 · Detalles Específicos por Derecho

Según el derecho seleccionado, el formulario solicita información adicional:

**Para Acceso:** ¿Hay alguna sección específica de tus datos que te interesa más? (opcional). Selección de formato de entrega: PDF / JSON / CSV.

**Para Rectificación:** ¿Cuál dato necesita corrección? ¿Cuál debe ser el dato correcto? Adjuntar evidencia si aplica (copia de cédula con dato actual, recibo de servicios, etc.).

**Para Cancelación:** ¿Es cancelación total o parcial (de algunos datos específicos)? ¿Razón de la solicitud? (opcional pero útil para mejora del programa).

**Para Oposición:** ¿A qué finalidad específica te opones? Opciones: comunicaciones de marketing / análisis y métricas / compartir mi visibilidad limitada al embajador (aplica solo a referidos) / otro.

### Paso 5 · Confirmación y Envío

Antes de enviar, el titular ve un resumen de su solicitud y debe confirmar:

- "He verificado mi identidad correctamente."
- "Entiendo que el plazo de respuesta es de [X días hábiles] según el SLA del programa."
- "Entiendo que algunos datos pueden no ser eliminables por obligaciones legales o contractuales."

Al enviar, el sistema:

1. Genera un número de caso ARCO único (ej. ARCO-2026-001).
2. Registra IP, timestamp y dispositivo de la solicitud.
3. Envía acuse de recibo al correo del titular.
4. Notifica al responsable funcional de privacidad.

### Paso 6 · Acuse de Recibo Inmediato

El titular recibe correo automático:

> Asunto: Hemos recibido tu solicitud ARCO · Caso ARCO-2026-001
>
> Estimado [Nombre],
>
> Hemos recibido tu solicitud relacionada con tus derechos sobre datos personales, ejerciendo: [Derecho(s) seleccionados].
>
> Tu caso es: ARCO-2026-001.
>
> Te responderemos formalmente en un máximo de [X días hábiles].
>
> Si necesitas contactarnos antes, puedes responder este correo.
>
> Atentamente,  
> Equipo del Programa Embajadores

### Paso 7 · Evaluación del Responsable Funcional

El responsable funcional de privacidad (Product Owner en MVP) revisa la solicitud:

1. **Verificación de identidad:** confirma que el documento adjunto coincide con los datos en la base.
2. **Validación del derecho ejercido:** evalúa si la solicitud es procedente bajo Ley 172-13 y el alcance del programa.
3. **Identificación de excepciones legales:** ¿hay obligaciones de conservación que limiten la cancelación? ¿Hay datos que deben mantenerse por interés legítimo o legal?
4. **Coordinación con otros departamentos:** si la solicitud afecta sistemas externos (HubSpot, Brevo, Monetiza App), coordina con tecnología.

### Paso 8 · Ejecución por Tipo de Derecho

#### Caso A · Solicitud de Acceso

El sistema (con apoyo del responsable) genera reporte completo de los datos del titular:

- Datos personales registrados.
- Finalidades del tratamiento.
- Plazo de conservación.
- Terceros con quienes se compartieron datos (HubSpot, Brevo, Monetiza App).
- Historial de cambios y consentimientos otorgados.
- Trazabilidad: cuándo se registraron los datos, quién los modificó, etc.

El reporte se entrega en el formato seleccionado por el titular (PDF por defecto), por correo seguro, dentro del SLA.

#### Caso B · Solicitud de Rectificación

El responsable verifica la solicitud:

- Confirma el dato actual en la base.
- Valida la nueva información con la evidencia adjunta.
- Coordina actualización en la base de datos propia.
- Coordina propagación a sistemas externos (HubSpot principalmente).
- Confirma al titular la rectificación con detalle de los datos cambiados.

**Importante:** la rectificación queda registrada en logs auditables (quién pidió, quién ejecutó, qué cambió, cuándo).

#### Caso C · Solicitud de Cancelación

Este es el caso más complejo, especialmente para embajadores con historial activo en el programa.

**Evaluación de procedencia:**

- **Cancelación total para referidos sin conversión:** procede sin restricción si el referido no firmó contrato. Plazo de conservación normal era 12 meses (Marco A.6), la cancelación lo acelera.
- **Cancelación total para referidos que firmaron contrato:** se conserva la información mínima legalmente requerida por el contrato comercial (esto pertenece al departamento comercial, no al programa). El programa Embajadores elimina la atribución y cualquier dato no requerido por el contrato.
- **Cancelación total para embajadores activos:** se procesa baja del programa. La atribución de los referidos pasados se anonimiza (se pierde el vínculo con el embajador, pero los referidos siguen siendo clientes/leads). Las recompensas pendientes se evalúan caso por caso (el embajador puede solicitar entregarlas antes de la cancelación o anularlas).
- **Cancelación total para embajadores con historial significativo:** se consulta con legal para determinar qué se conserva por obligación legal o contractual.

**Acción técnica:**

1. Identificación de todos los datos del titular en la base propia.
2. Coordinación con tecnología para eliminación o anonimización.
3. Coordinación con HubSpot para baja del contacto (respetando obligaciones del contrato comercial).
4. Coordinación con Brevo para baja de listas de correo.
5. Coordinación con Monetiza App para baja del WhatsApp.
6. Generación de constancia de eliminación al titular.

**Conservación obligatoria:**

- Logs auditables de la solicitud ARCO misma (no se eliminan, son evidencia legal).
- Datos requeridos por contratos comerciales activos.
- Datos requeridos por obligaciones legales (fiscales, etc.).

#### Caso D · Solicitud de Oposición

Más simple operativamente:

- Se actualiza el perfil del titular marcando las finalidades a las que se opone.
- Se ajustan listas de comunicación (remover de campañas de marketing, mantener solo comunicaciones operativas necesarias).
- Se confirma al titular las acciones tomadas.

### Paso 9 · Caso Especial · Solicitud de Cancelación de Referido y la Atribución del Embajador

Este es el cruce más delicado entre derechos ARCO y mecánica del programa.

**Situación:** un referido solicita cancelación total de sus datos del programa. Su embajador tiene actualmente atribución sobre él, posiblemente con recompensa pendiente.

**Decisión del marco (Marco A.6):** "Se evalúa según etapa del proceso."

**Tratamiento recomendado por etapa:**

- **Referido aún no contactado por asesor:** se elimina sin más, anonimizando la atribución. El embajador no se entera (no ve nombre del referido visible en su portal aún si no fue contactado).
- **Referido contactado pero no firmó:** se elimina. El embajador ve en su portal "Referido baja por solicitud de privacidad" sin más detalle.
- **Referido en consolidación:** la cancelación procede pero el caso se eleva a evaluación. La recompensa al embajador puede mantenerse o anularse según consulta legal. Argumento: si el referido firmó contrato, hay obligación contractual que limita la "cancelación total".
- **Referido post-entrega:** la entrega ya ocurrió. La cancelación afecta solo los datos personales del referido, no la atribución histórica del embajador (que ya se entregó y cerró).

### Paso 10 · Respuesta Formal al Titular

Dentro del SLA, el responsable funcional envía respuesta formal con:

- Resumen de lo solicitado.
- Acción tomada o explicación de excepciones aplicables.
- Documentación adjunta (reporte de acceso si aplica, constancia de eliminación si aplica, etc.).
- Información sobre derecho a presentar reclamación ante la autoridad de protección de datos en RD si el titular no está satisfecho.

### Paso 11 · Cierre del Caso y Documentación

El caso ARCO se cierra:

1. Estado final marcado en el sistema interno.
2. Documentación completa archivada por al menos 5 años (sugerencia, validar con legal).
3. Métricas actualizadas para el dashboard del Product Owner.
4. Si el caso reveló un patrón problemático (varios referidos solicitando cancelación), se documenta para análisis de mejora del programa.

### Paso 12 · Reclamación Externa (si aplica)

Si el titular no queda satisfecho con la respuesta, tiene derecho a presentar reclamación ante la autoridad nacional de protección de datos. El procedimiento se le informa explícitamente en la respuesta formal.

Si llega comunicación de la autoridad sobre una reclamación, el departamento legal asume el caso. El programa coopera con toda la documentación generada en el flujo.

---

## Estados del Sistema y Transiciones

| Estado del Caso ARCO      | Acción que dispara la transición | Estado siguiente          |
| ------------------------- | -------------------------------- | ------------------------- |
| Sin solicitud             | Titular completa formulario      | Solicitud presentada      |
| Solicitud presentada      | Acuse de recibo enviado          | En evaluación             |
| En evaluación             | Responsable verifica y procede   | En ejecución              |
| En ejecución              | Acción técnica completada        | Pendiente de comunicación |
| Pendiente de comunicación | Respuesta formal enviada         | Cerrado conforme          |
| Cerrado conforme          | Titular reclama ante autoridad   | En proceso legal externo  |

---

## Comunicaciones del Journey

| Momento                                         | Canal                 | Destinatario | Plantilla                          |
| ----------------------------------------------- | --------------------- | ------------ | ---------------------------------- |
| Recepción de solicitud                          | Correo (Brevo)        | Titular      | Acuse de recibo con caso ID        |
| Solicitud de información adicional (si aplica)  | Correo (Brevo)        | Titular      | Petición de aclaración o evidencia |
| Respuesta formal                                | Correo (Brevo)        | Titular      | Resolución con acción tomada       |
| Constancia de eliminación (Caso C)              | Correo (Brevo)        | Titular      | Documento formal de cancelación    |
| Reporte de acceso (Caso A)                      | Correo (Brevo) seguro | Titular      | PDF con datos completos            |
| Notificación al embajador por baja del referido | Portal                | Embajador    | Aviso neutral sin detalle          |

---

## Reglas del Marco Teórico Aplicables

- **A.6 Base legal de tratamiento:** consentimiento expreso al aceptar T&C / consentimiento expreso al registrarse en landing.
- **A.6 Plazo de conservación:** 12 meses desde último contacto si no se convierte en cliente.
- **A.6 Solicitudes ARCO:** formulario dedicado en el portal con SLA documentado.
- **A.6 Visibilidad limitada al embajador:** afecta el caso de oposición específica del referido.
- **B-10 Aviso visible al referido:** documentado en el formulario de registro original.
- **B-16 Designación de responsable funcional:** Product Owner en MVP, sujeto a validación con legal externo.

---

## SLA del Journey

**Plazo objetivo de respuesta:** 15 días hábiles desde la recepción de la solicitud.

Justificación: la Ley 172-13 establece plazos generales que típicamente se interpretan entre 10 y 30 días hábiles según el caso. 15 días hábiles es un balance entre cumplimiento legal y capacidad operativa con un solo responsable funcional.

**Casos urgentes:** si el titular indica urgencia justificada (ej. está siendo perjudicado activamente por información incorrecta), el SLA puede acelerarse a 7 días hábiles a discreción del responsable.

**Casos complejos:** si la solicitud requiere investigación extensa o consulta legal, se puede extender hasta 30 días hábiles, notificando al titular previamente.

---

## Métricas y Eventos a Trackear

- **Cantidad de solicitudes ARCO por mes** (por tipo de derecho).
- **Tiempo promedio de respuesta** vs SLA.
- **Tasa de cumplimiento del SLA.**
- **Distribución por tipo de derecho** (Acceso / Rectificación / Cancelación / Oposición).
- **Distribución por tipo de titular** (Embajador / Referido).
- **Tasa de solicitudes que requieren consulta legal.**
- **Tasa de reclamaciones externas** (objetivo: cero).
- **Razones documentadas de cancelación** (cuando se entregan).
- **Patrones de oposición** (a qué finalidades se oponen más).

---

## Casos Especiales y Excepciones

### Solicitud de cancelación total de un referido con recompensa al embajador en consolidación

Caso ya cubierto en Paso 9. Resumen: se evalúa caso por caso. Posible que la atribución se anonimice pero la recompensa siga su curso, dependiendo de cuándo está la consolidación.

### Solicitud de acceso de un titular que ya fue eliminado

Si el titular pide acceso pero su perfil ya fue eliminado por solicitud previa o por cumplimiento de plazo de conservación, se le responde formalmente: "Sus datos ya no se encuentran en nuestros sistemas. Le adjuntamos la última constancia de eliminación si está disponible."

### Solicitud sin documento de identidad adjunto

La verificación de identidad es no negociable. Si el titular no adjunta documento, se le solicita complementar la solicitud. El SLA empieza a contar desde que la solicitud está completa.

### Solicitud presentada por un tercero (ej. abogado o representante)

Se requiere poder legal o autorización expresa del titular. Sin documentación de representación, no se procesa.

### Solicitud de un menor de edad o persona protegida

Se procesa con representante legal. La verificación de la representación es crítica.

### Solicitud cuyo cumplimiento afectaría derechos de terceros

Si un titular pide eliminación de datos que están vinculados a otros titulares (ej. embajador pide cancelar pero tiene referidos en proceso), se procesa con cuidado para no afectar derechos de los referidos. Coordinación con legal.

### Solicitud que oculta intento de evadir investigación por fraude

Si un embajador bajo investigación J08 solicita cancelación ARCO total, el caso se eleva inmediatamente al departamento legal. La cancelación NO procede automáticamente: hay obligaciones legales que pueden requerir conservación de datos durante una investigación. La respuesta al titular se manejaría con cuidado para no afectar la investigación pero respetar el debido proceso.

### Solicitud múltiple del mismo titular en corto plazo

Si un titular hace varias solicitudes seguidas (3 o más en un mes), el responsable evalúa si hay mala fe o uso indebido del canal. Sin embargo, el derecho de ARCO es individual y reiterado, no se puede negar por frecuencia salvo casos extremos documentados.

### Eliminación que afecta cumplimiento fiscal

Si la eliminación de datos del embajador afecta documentación fiscal asociada a recompensas entregadas, esos datos específicos se conservan por el plazo legal fiscal (típicamente 10 años en RD), independientemente de la solicitud de cancelación. Se le informa al titular esta excepción.

---

## Banderas del Marco Vinculadas

- **B-15:** validación final integral de los T&C por asesor legal externo. La política de privacidad y los procedimientos ARCO deben ser parte de esa validación.
- **B-16:** designación formal de responsable de privacidad. Crítico para este journey. Aunque el rol no se publique como cargo formal, debe estar documentado internamente.
- **B-10:** aviso visible al referido sobre visibilidad de datos. Relevante si el referido ejerce oposición específica sobre esta visibilidad.
- **A.6 Plazo de conservación 12 meses:** referencia para determinar si la cancelación es necesaria o si los datos ya estaban siendo eliminados por proceso normal.
- **C-12:** changelog de cualquier cambio en la política de privacidad o procedimientos ARCO.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[TITULAR ACCEDE A FORMULARIO ARCO]
            │
            ▼
┌────────────────────────────────────┐
│ FORMULARIO DE SOLICITUD ARCO       │
├────────────────────────────────────┤
│ Tipo: [Embajador/Referido ▼]       │
│ Nombre completo: [______]          │
│ Cédula: [______]                   │
│ Correo: [______]                   │
│ [Adjuntar documento]                │
│                                    │
│ Derecho a ejercer:                 │
│ [✓] Acceso                          │
│ [ ] Rectificación                  │
│ [ ] Cancelación                    │
│ [ ] Oposición                      │
│                                    │
│ Detalles específicos:              │
│ [______]                           │
│                                    │
│ [✓] Confirmo identidad             │
│ [✓] Entiendo SLA y excepciones     │
│                                    │
│ [ ENVIAR SOLICITUD ]               │
└──────────────┬─────────────────────┘
               │
               ▼
[ACUSE AUTOMÁTICO + CASO ID ARCO-2026-XXX]
               │
               ▼
[RESPONSABLE FUNCIONAL EVALÚA]
               │
   ┌───────────┼────────────┬───────────┐
   │           │            │           │
   ▼           ▼            ▼           ▼
Acceso     Rectifi-     Cancela-    Oposi-
(genera    cación       ción        ción
reporte)   (corrige)    (elimina)   (ajusta
                                    listas)
   │           │            │           │
   │           │      ┌─────┼──────┐
   │           │      │     │      │
   │           │   Total  Parcial Excep-
   │           │   sin    según   ciones
   │           │   excep- caso    legales
   │           │   ciones
   │           │      │     │      │
   ▼           ▼      ▼     ▼      ▼
COORDINACIÓN CON SISTEMAS EXTERNOS
(HubSpot, Brevo, Monetiza, BD propia)
   │
   ▼
RESPUESTA FORMAL AL TITULAR
   │
   ▼
DOCUMENTACIÓN COMPLETA + CIERRE
```

---

**Fin de Journey J10**
