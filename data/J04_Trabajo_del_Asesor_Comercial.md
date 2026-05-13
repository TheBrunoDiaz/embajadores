# Journey J04 · Trabajo del Asesor Comercial

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Operación comercial sobre lead VIP  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir cómo el asesor comercial trabaja al referido VIP desde el momento en que el lead se inyecta en HubSpot hasta que el referido firma contrato (o cancela definitivamente). El journey vive principalmente dentro de HubSpot, ya que el equipo comercial no opera en la aplicación propia. La aplicación propia se sincroniza con HubSpot semanalmente para reflejar estados en el portal del embajador.

## Actores Involucrados

- **Asesor comercial:** trabajador primario del lead. Pertenece al equipo comercial de BDCG o BDREX según la marca del lead.
- **Referido (lead VIP):** receptor del contacto comercial.
- **Sistema (HubSpot):** plataforma operativa del asesor.
- **Sistema (aplicación propia):** sincroniza estados periódicamente con HubSpot.
- **Administrador del programa:** supervisa la sincronización y el avance general (su trabajo se describe en J05).
- **Embajador:** indirectamente involucrado, no participa del flujo comercial pero recibe notificaciones de avance.

## Pre-condiciones

- Referido completó J03 exitosamente y fue inyectado en HubSpot con etiqueta "REFERIDO VIP - Embajador: [Nombre]".
- Asesor comercial está capacitado en el programa Embajadores y conoce el script especial.
- Asesor tiene acceso a HubSpot con permisos sobre leads VIP.
- Capacitación del asesor incluye: qué puede y no puede prometer (especialmente Bono Vivienda y CONFOTUR), cómo mencionar al embajador, cómo manejar expectativas del beneficio del referido.

---

## Flujo Paso a Paso

### Paso 1 · Recepción del Lead en HubSpot

El asesor recibe asignación de lead nuevo VIP. La asignación se realiza por reglas internas de HubSpot (rotación, especialización por proyecto, capacidad disponible). El asesor ve en su pipeline:

- **Etiqueta destacada:** "REFERIDO VIP - Embajador: Juan Pérez."
- **Datos del referido:** nombre, cédula, correo, teléfono, proyecto de interés, mejor horario.
- **Origen registrado como:** "Programa Embajadores."
- **Notas internas pre-cargadas:** breve resumen del beneficio que se le prometió al referido (ej. "Acceso a aires acondicionados pre-instalados").
- **Información del embajador:** nombre completo y proyecto donde compró, para contexto del asesor.

### Paso 2 · Primer Contacto

Dentro del SLA de 24-48 horas hábiles (Marco A.8), el asesor contacta al referido. Canal preferido: WhatsApp si el referido lo permitió, llamada como segundo recurso.

**Script especial sugerido:**

> "Hola [Nombre], te llamo de [BDCG/BDREX]. [Embajador] nos pidió que te contactáramos con un trato preferencial. Me comentó que estás interesado en [Proyecto]. ¿Es buen momento para conversar unos minutos?"

El script enfatiza:

- Reconocimiento del embajador como referente real y legítimo.
- Trato preferencial pero sin promesas exageradas.
- Validación inicial del interés.

**Lo que el asesor NO debe decir** (Marco A.6 y B-11):

- Que el Bono Vivienda está garantizado.
- Que el CONFOTUR aplica con seguridad.
- Promesas de descuentos no autorizados.
- Información financiera precisa sin haber validado capacidad de compra del referido.

### Paso 3 · Actualización de Estado a "Contactado por Asesor"

Tras el primer contacto exitoso (no necesariamente con interés confirmado, simplemente haber establecido conversación), el asesor mueve el lead al estado **"Contactado por asesor"** en HubSpot.

Este cambio de estado:

- Queda registrado en HubSpot con timestamp.
- Se sincroniza con la aplicación propia en el siguiente ciclo (mínimo semanal).
- Una vez sincronizado, se refleja en el portal del embajador como "Contactado por asesor" (Marco A.5).

### Paso 4 · Calificación del Lead

El asesor evalúa interés real, capacidad de compra, alineación con el proyecto, y necesidades específicas. Esto puede tomar una o varias conversaciones. Posibles resultados:

- **Lead calificado:** continúa al paso 5.
- **Lead no calificado pero interesado en otro proyecto:** redirección. Si el otro proyecto es de la constructora hermana (Marco A.2), la atribución del embajador se mantiene completa.
- **Lead no calificado:** se mueve a estado "Cancelado o no procede" con razón documentada.

### Paso 5 · Agendamiento de Cita

Si el lead califica, el asesor agenda visita a la obra. Mueve el lead a estado **"Cita agendada"** en HubSpot. La sincronización refleja este estado en el portal del embajador.

El sistema dispara notificación al embajador (vía Monetiza App):

> "[Embajador], tu amigo [Referido] tiene cita programada el [Fecha] para visitar [Proyecto]. ¡Buena noticia!"

### Paso 6 · Visita a la Obra

El asesor recibe al referido en la obra. Tras la visita exitosa, mueve el lead a estado **"Visita realizada"**. Si el referido no asiste, queda en "Cita agendada" y el asesor lo reagenda.

### Paso 7 · Reserva o Separación

Si tras la visita el referido decide avanzar, paga reserva o separación inicial. El asesor mueve el lead a estado **"Reserva o separación firmada"**.

Notificación al embajador:

> "¡Excelente progreso! [Referido] firmó separación en [Proyecto]. Estás cada vez más cerca de tu recompensa."

### Paso 8 · Firma de Contrato

El referido firma contrato definitivo. El asesor mueve el lead a estado **"Contrato firmado"**.

Este es el evento más importante del journey. Dispara:

1. **Sincronización inmediata** con la aplicación propia (no espera al ciclo semanal).
2. **Inicio del período de consolidación de 60 días** (Marco A.3) en el portal del embajador.
3. **Notificación al embajador:**
   > "¡Felicidades! [Referido] firmó contrato en [Proyecto]. Tu recompensa entró en período de consolidación de 60 días. Si no hay cancelación, recibirás [Tipo y monto de recompensa] el [Fecha estimada]."
4. **Notificación al administrador del programa** para inicio del proceso de aprobación (J05).

A partir de aquí, el journey del asesor termina parcialmente. Su tarea continúa con el seguimiento normal del cliente, pero el flujo del programa Embajadores pasa a J05 y luego J06.

### Paso 9 · Casos de Cancelación o No Concreción

Si en cualquier punto el referido decide no continuar, el asesor mueve el lead a estado **"Cancelado o no procede"** con razón documentada. Esto:

- Sincroniza al portal del embajador.
- Dispara notificación empática al embajador:
  > "Lamentablemente [Referido] decidió no continuar con [Proyecto]. Sigue compartiendo con otros amigos."
- Si la cancelación ocurre después de firma de contrato pero dentro del período de consolidación, el flujo continúa en J09 (Cancelación del Referido).

---

## Estados del Sistema y Transiciones (HubSpot)

| Estado en HubSpot          | Equivalente visible al embajador | Acción que dispara la transición |
| -------------------------- | -------------------------------- | -------------------------------- |
| Lead nuevo VIP             | Contactado por asesor pendiente  | Inyección desde J03              |
| Contactado por asesor      | Contactado por asesor            | Primer contacto exitoso          |
| Cita agendada              | Cita agendada                    | Asesor agenda visita             |
| Visita realizada           | Visita realizada                 | Cliente asiste a la obra         |
| Reserva separación firmada | Reserva o separación firmada     | Cliente paga reserva             |
| Contrato firmado           | Contrato firmado                 | Cliente firma contrato           |
| Cancelado no procede       | Cancelado o no procede           | Cliente desiste o no califica    |

La aplicación propia mantiene un mapeo de estos estados pero la **fuente de verdad operacional vive en HubSpot**, y la **fuente de verdad de atribución vive en la aplicación propia** (Marco A.7).

---

## Sincronización HubSpot ↔ Aplicación Propia

**Frecuencia:** mínimo semanal en MVP (Marco A.5). El administrador del programa ejecuta la sincronización de manera supervisada.

**Mecanismo:**

1. El administrador (o cron job programado) consulta HubSpot vía API por leads VIP cuyo estado cambió desde la última sincronización.
2. La aplicación propia recibe los cambios y actualiza los estados de los referidos correspondientes.
3. Se disparan notificaciones pendientes al embajador según los nuevos estados.
4. El log de sincronización queda registrado para auditoría.

**Eventos críticos que NO esperan al ciclo semanal:**

- Firma de contrato (Marco A.5): sincronización inmediata para iniciar consolidación.
- Cancelación del referido tras contrato firmado: sincronización inmediata.

Estos eventos críticos requieren que el asesor o el sistema disparen una sincronización ad-hoc al moverlos en HubSpot.

---

## Comunicaciones del Journey

| Momento                     | Canal                            | Destinatario     | Plantilla               |
| --------------------------- | -------------------------------- | ---------------- | ----------------------- |
| Asignación interna del lead | HubSpot workflow                 | Asesor comercial | Lead VIP nuevo          |
| Cita agendada               | WhatsApp (Monetiza App)          | Embajador        | Avance positivo         |
| Visita realizada            | Portal (sin push)                | Embajador        | Cambio de estado        |
| Reserva firmada             | WhatsApp (Monetiza App) + Correo | Embajador        | Avance significativo    |
| Contrato firmado            | WhatsApp + Correo + Portal       | Embajador        | Inicio de consolidación |
| Cancelación o no procede    | Correo (Brevo) + Portal          | Embajador        | Comunicación empática   |

---

## Reglas del Marco Teórico Aplicables

- **A.5 SLA del referido:** 24-48 horas hábiles para primer contacto.
- **A.5 Estados visibles al embajador:** los 7 estados confirmados se reflejan en su portal.
- **A.5 Sincronización mínima semanal:** entre HubSpot y aplicación propia.
- **A.5 Constructora hermana:** si el referido compra en la marca hermana, la recompensa se acredita completa al embajador.
- **A.6 No promesas exageradas:** especialmente sobre Bono Vivienda y CONFOTUR.
- **A.7 HubSpot como CRM operacional:** no como fuente de verdad de atribución.

---

## Métricas y Eventos a Trackear

- **Tiempo de respuesta inicial** desde inyección hasta primer contacto.
- **Tasa de conversión por etapa:**
  - Contactado a Cita agendada.
  - Cita agendada a Visita realizada.
  - Visita realizada a Reserva.
  - Reserva a Contrato.
- **Tiempo promedio entre etapas.**
- **Tasa de calificación** de leads VIP vs leads orgánicos.
- **Tasa de cancelación** por etapa.
- **Tasa de cierre referidos** (referido firma contrato) vs tasa de cierre orgánica.
- **Razones documentadas** de cancelación o no procede.
- **Cumplimiento del SLA** de respuesta inicial.

---

## Casos Especiales y Excepciones

### Asesor que detecta sospecha de fraude

Si durante el contacto el asesor detecta que el referido podría no ser un prospecto real (es claramente un familiar bajo el mismo techo del embajador, no tiene capacidad de compra ni interés genuino, hay señales de colusión), el asesor reporta al administrador del programa. El caso pasa a J08 (Investigación por Sospecha de Fraude).

### Asesor que recibe queja del referido sobre el embajador

Si el referido reporta que el embajador le hizo promesas exageradas o falsas (Bono Vivienda garantizado, descuentos inexistentes), el asesor:

1. Aclara la situación sin desautorizar al embajador frente al referido.
2. Reporta el incidente al administrador del programa.
3. El administrador documenta el caso. Si hay reincidencia, escala al comité para sanción al embajador.

### Asesor que recibe lead cuyo embajador fue suspendido durante el flujo

Si el embajador del lead se suspende mientras el referido está en pipeline, el referido continúa siendo trabajado normalmente como lead VIP, pero el sistema marca que la atribución se anuló. Si el referido firma contrato, no se acredita recompensa al embajador suspendido (Marco A.1).

### Asesor que detecta interés del referido en proyecto distinto

Si el referido firmó interés en el proyecto del embajador pero conversando se descubre interés en otro proyecto, el asesor puede reorientar al referido. La atribución se mantiene siempre que el cierre ocurra dentro del programa, incluyendo proyectos de la constructora hermana (Marco A.2).

### Asesor que pierde la trazabilidad del lead

Si el lead VIP "se pierde" en HubSpot por error de etiquetado o reasignación incorrecta, el embajador ve el referido detenido en su último estado conocido. El administrador del programa, en su revisión semanal (J05), detecta inconsistencias y las reporta para corrección.

### Asesor que queda fuera de capacidad

Si el asesor se va de vacaciones, está enfermo o pasa límite de capacidad, HubSpot reasigna el lead automáticamente según reglas internas. El embajador no se entera del cambio de asesor (no es relevante para él).

---

## Banderas del Marco Vinculadas

- **B-11:** capacitación obligatoria del asesor sobre disclaimer de Bono Vivienda y CONFOTUR.
- **C-06:** verificación de límites reales de HubSpot Free para confirmar que las etiquetas, propiedades personalizadas y workflows requeridos caben en el plan actual.
- **C-12:** documentar en changelog interno cualquier cambio en estados o workflows de HubSpot.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[LEAD VIP INYECTADO EN HUBSPOT]
            │
            ▼
┌───────────────────────────────────────┐
│ HUBSPOT · VISTA DEL ASESOR            │
├───────────────────────────────────────┤
│ 🏷️ REFERIDO VIP - Emb: Juan Pérez    │
│                                       │
│ Carlos Pérez                          │
│ carlos@ejemplo.com · 809-555-1234    │
│ Proyecto: Torre Horizonte             │
│ Mejor horario: Mañana                 │
│                                       │
│ Beneficio prometido:                  │
│ Aires acondicionados pre-instalados   │
│                                       │
│ [Llamar] [WhatsApp] [Email]           │
│                                       │
│ Pipeline:                             │
│ ● Lead nuevo VIP                      │
│ ○ Contactado                          │
│ ○ Cita agendada                       │
│ ○ Visita realizada                    │
│ ○ Reserva firmada                     │
│ ○ Contrato firmado                    │
└───────────────────────────────────────┘
            │
            ▼
   Asesor avanza el lead por etapas
            │
            ▼
   [Sincronización semanal con app]
            │
            ▼
   [Embajador ve estado en J02]
            │
   Al alcanzar "Contrato firmado"
            │
            ▼
[Continúa en J05 · Aprobación de Cierres]
            │
            ▼
[Continúa en J06 · Consolidación]
```

---

**Fin de Journey J04**
