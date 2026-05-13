# Journey J05 · Administración y Aprobación de Cierres

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Operación administrativa y de gobernanza  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir cómo el administrador del programa (Product Owner en MVP) revisa los cierres reportados desde HubSpot, valida la atribución, autoriza el inicio del período de consolidación de 60 días, escala al comité los casos que superan el umbral autónomo, y mantiene la integridad operativa del sistema. Es el journey de gobernanza más importante del programa.

## Actores Involucrados

- **Administrador del programa:** Product Owner inicialmente. Responsable primario de aprobar cierres y supervisar operación.
- **Comité administrador:** marketing (Product Owner), comercial, finanzas, legal, gerencia general. Reactivo, solo cuando hay casos pendientes (Marco A.5).
- **Sistema:** detecta cierres en HubSpot, presenta panel de aprobación, gestiona escalamiento por umbral.
- **Equipo de servicio al cliente:** primera línea de atención (no decide aprobaciones).

## Pre-condiciones

- Referidos atribuidos correctamente en J03 y trabajados en J04.
- Sincronización HubSpot ↔ aplicación propia operativa.
- Panel administrativo desarrollado en la aplicación propia.
- Comité conformado y disponible para casos escalados.
- Tabla de recompensas por segmento cargada en el sistema (al menos referencial).

---

## Flujo Paso a Paso

### Paso 1 · Detección del Cierre

Cuando un asesor mueve un lead VIP a estado **"Contrato firmado"** en HubSpot (J04, paso 8), se dispara sincronización inmediata con la aplicación propia. La aplicación propia recibe el evento y:

1. Marca al referido como "Contrato firmado" en su base de datos.
2. Genera **Solicitud de Aprobación** en el panel administrativo.
3. Notifica al administrador (correo y portal) que hay un cierre pendiente de revisión.
4. **NO inicia automáticamente el período de consolidación.** Requiere aprobación humana primero.

### Paso 2 · Acceso al Panel Administrativo

El administrador inicia sesión en el panel administrativo de la aplicación propia. La autenticación incluye:

- Correo y contraseña.
- **2FA obligatorio para administradores** (Marco C-04).
- Logs auditables de cada login con IP, timestamp, dispositivo.

### Paso 3 · Vista del Panel Administrativo

El panel muestra:

#### Bloque superior · Resumen del programa

- Cantidad de embajadores activos.
- Cantidad de referidos en pipeline.
- Cantidad de cierres del mes.
- Cantidad de recompensas en consolidación.
- Cantidad de recompensas listas para entrega.
- Alertas antifraude pendientes.

#### Bloque medio · Bandeja de Aprobaciones Pendientes

Lista de cierres pendientes de aprobación, con columnas:

| Embajador | Referido | Proyecto | Recompensa Estimada | Marca | Fecha de Firma | Acción |
| --------- | -------- | -------- | ------------------- | ----- | -------------- | ------ |

Cada fila tiene botón **"Revisar"** que abre el detalle.

#### Bloque inferior · Acciones secundarias

- Bandeja de alertas antifraude.
- Bandeja de disputas abiertas (J07).
- Bandeja de investigaciones (J08).
- Bandeja de solicitudes ARCO (J10).
- Histórico de aprobaciones.
- Reportes para alta gerencia.

### Paso 4 · Revisión Detallada del Cierre

Al hacer clic en "Revisar", el administrador ve:

- **Datos del referido:** nombre, cédula, correo, teléfono, proyecto, fecha de firma.
- **Datos del embajador:** nombre, marca, proyecto donde compró, antigüedad en el programa.
- **Trazabilidad completa:**
  - Fecha y hora del primer clic en el enlace.
  - IP y dispositivo del referido al registrarse.
  - Fecha del registro en J03.
  - Fecha de cada cambio de estado.
  - Tiempo total entre registro y firma.
- **Recompensa propuesta:**
  - Tipo (nota de crédito por defecto, según J03 marco A.3).
  - Monto en USD según segmento del proyecto (Marco A.3).
  - Equivalente en DOP a la fecha (referencial, conversión efectiva al momento de entrega).
- **Alertas asociadas (si las hay):**
  - Coincidencias de IP, apellido, domicilio.
  - Patrones detectados durante el flujo.
- **Validaciones del marco:**
  - ¿El embajador estaba activo al momento del registro del referido?
  - ¿El embajador sigue activo al momento del cierre?
  - ¿Hay disputa abierta sobre este referido?
  - ¿Hay investigación abierta sobre este embajador?

### Paso 5 · Decisión del Administrador

Tres caminos posibles según el monto y las alertas:

#### Caso A · Aprobación autónoma

Si el monto de la recompensa es **menor a USD 1,000** (Marco A.5) y no hay alertas críticas, el administrador puede aprobar de manera autónoma.

Hace clic en **"Aprobar e iniciar consolidación"**. El sistema:

1. Cambia el estado de la recompensa a "En consolidación 60 días".
2. Inicia countdown automático de 60 días desde la firma de contrato.
3. Notifica al embajador (J04 paso 8 ya disparó la notificación inicial; aquí se confirma el inicio formal).
4. Registra la decisión en logs auditables: quién aprobó, cuándo, monto, justificación si hubo nota.
5. El cierre pasa a J06 (Consolidación y Entrega de Recompensa).

#### Caso B · Escalamiento al comité por monto

Si el monto de la recompensa es **igual o superior a USD 1,000** (Marco A.5), el administrador no puede aprobar solo. Debe escalar al comité.

Hace clic en **"Escalar al comité"**. El sistema:

1. Cambia el estado a "Pendiente de aprobación del comité".
2. Genera notificación al comité por correo, con resumen del caso y enlace al panel.
3. Espera deliberación del comité.

El comité (compuesto por marketing, comercial, finanzas, legal y gerencia general) revisa el caso. Su frecuencia es reactiva, no calendarizada (Marco A.5). Cada miembro puede aprobar, rechazar o pedir más información desde el panel.

Cuando todos los miembros relevantes responden o cuando hay quórum suficiente (definido internamente, no en el marco), se toma decisión.

#### Caso C · Escalamiento al comité por alerta

Si hay alertas antifraude críticas o disputa abierta sobre el referido, el administrador escala al comité **independientemente del monto**. El flujo es similar al Caso B.

### Paso 6 · Decisión del Comité

El comité tiene varios outcomes posibles:

- **Aprobar:** la recompensa pasa a estado "En consolidación 60 días" y el cierre continúa a J06.
- **Aprobar con modificación:** ajusta monto, tipo de recompensa, o condiciones especiales. Se documenta el motivo en la base de conocimiento interna (Marco A.5).
- **Rechazar:** la recompensa se anula. Se notifica al embajador con explicación clara y derecho a apelación si aplica (J08).
- **Suspender pendiente investigación:** si hay sospecha de fraude no concluyente. Pasa el caso a J08.
- **Pedir más información:** el caso vuelve al administrador para complementar.

### Paso 7 · Comunicación de la Decisión al Embajador

Una vez tomada la decisión:

**Si fue aprobada:**

> "¡Excelente, [Embajador]! Tu recompensa por referir a [Nombre] está oficialmente en consolidación. Si todo continúa según lo previsto, recibirás [Tipo y monto] el [Fecha estimada de entrega = fecha de firma + 60 días + tiempo operativo]."

**Si fue aprobada con modificación:**

> "Tu recompensa por referir a [Nombre] ha sido aprobada con ajustes. [Explicación clara]. La nueva recompensa es [Tipo y monto]. Cualquier duda, contáctanos."

**Si fue rechazada:**

> "Lamentamos informarte que tu recompensa por [Nombre] no podrá procesarse. [Explicación honesta]. Si consideras que hay un error, puedes apelar dentro de los próximos 15 días enviando tu evidencia a [correo del programa]."

**Si fue suspendida pendiente investigación:**

> "Tu recompensa por [Nombre] está temporalmente en revisión. Te avisaremos en cuanto tengamos el resultado."

### Paso 8 · Sincronización del Estado al Portal del Embajador

Cualquier decisión actualiza el estado en el portal del embajador (J02) en tiempo real, no esperando ciclo semanal:

- "Recompensa en consolidación, [N] días restantes" + barra de progreso.
- "Recompensa rechazada" con razón disponible al hacer clic.
- "Recompensa en revisión" con mensaje de espera.

### Paso 9 · Documentación del Caso

Toda decisión, autónoma o de comité, queda documentada en la **base de conocimiento interna** (Marco A.5) con:

- Caso ID.
- Fecha y decisión.
- Quiénes participaron.
- Resumen del caso.
- Justificación.
- Vínculo con casos similares previos.

Esta base sirve como referencia para criterios futuros, sin pretensión de generar reglas automáticas (Marco A.5).

---

## Estados del Sistema y Transiciones

| Estado de la Recompensa            | Acción que dispara la transición        | Estado siguiente                    |
| ---------------------------------- | --------------------------------------- | ----------------------------------- |
| Cierre detectado                   | Sincronización desde HubSpot            | Pendiente de aprobación             |
| Pendiente de aprobación            | Aprobación autónoma del administrador   | En consolidación 60 días            |
| Pendiente de aprobación            | Escalamiento por monto o alerta         | Pendiente de aprobación del comité  |
| Pendiente de aprobación del comité | Comité aprueba                          | En consolidación 60 días            |
| Pendiente de aprobación del comité | Comité aprueba con modificación         | En consolidación 60 días con ajuste |
| Pendiente de aprobación del comité | Comité rechaza                          | Rechazada                           |
| Pendiente de aprobación del comité | Comité suspende pendiente investigación | En investigación (J08)              |
| En consolidación 60 días           | Termina countdown sin cancelación       | Lista para entrega (J06)            |
| En consolidación 60 días           | Referido cancela durante consolidación  | Anulada (J09)                       |

---

## Comunicaciones del Journey

| Momento                      | Canal                      | Destinatario        | Plantilla                           |
| ---------------------------- | -------------------------- | ------------------- | ----------------------------------- |
| Detección del cierre         | Correo (Brevo) + Portal    | Administrador       | Cierre pendiente de revisión        |
| Escalamiento al comité       | Correo (Brevo)             | Miembros del comité | Caso pendiente de deliberación      |
| Aprobación autónoma          | WhatsApp + Correo + Portal | Embajador           | Inicio de consolidación             |
| Aprobación del comité        | WhatsApp + Correo + Portal | Embajador           | Inicio de consolidación             |
| Aprobación con modificación  | Correo (Brevo) + Portal    | Embajador           | Recompensa ajustada con explicación |
| Rechazo                      | Correo (Brevo) + Portal    | Embajador           | Rechazo con derecho a apelación     |
| Suspensión por investigación | Portal                     | Embajador           | Aviso de revisión en curso          |

---

## Reglas del Marco Teórico Aplicables

- **A.5 Comité reactivo:** se reúne solo cuando hay casos pendientes.
- **A.5 Composición del comité:** marketing, comercial, finanzas, legal, gerencia general.
- **A.5 Umbral de USD 1,000:** límite de aprobación autónoma del administrador.
- **A.5 Decisiones del comité:** no requieren acta firmada formal por cada caso.
- **A.5 Base de conocimiento interna:** documenta casos para referencia futura.
- **A.3 Recompensas por segmento:** tabla aplicada según el proyecto del referido.
- **A.3 Hito de consolidación:** firma de contrato + 60 días sin cancelación.
- **A.4 Escalamiento por alertas:** independiente del monto si hay alertas críticas.

---

## Métricas y Eventos a Trackear

- **Tiempo promedio de aprobación** desde detección hasta decisión.
- **Tasa de aprobaciones autónomas** vs escaladas al comité.
- **Tasa de aprobación del comité** (aprueba, modifica, rechaza, suspende).
- **Tiempo promedio de respuesta del comité.**
- **Casos rechazados y motivos** de rechazo.
- **Casos modificados y tipos de modificación.**
- **Cantidad de cierres por mes, por marca, por proyecto.**
- **Volumen de recompensas en consolidación** (presupuesto comprometido).
- **Volumen de recompensas listas para entrega** (presupuesto a ejecutar).
- **Alertas antifraude pendientes de procesar.**

---

## Casos Especiales y Excepciones

### Cierre detectado pero embajador suspendido durante el flujo

Si el embajador está suspendido al momento del cierre del referido (J08), la recompensa **NO se acredita**. El administrador documenta el caso, no escala al comité, y notifica al embajador suspendido si aplica:

> "El cierre de [Referido] no genera recompensa debido a tu situación actual con el programa."

El cierre del referido sigue su curso comercial normal.

### Cierre con disputa abierta

Si hay disputa abierta sobre el referido (J07), la recompensa queda **congelada hasta resolución** (Marco A.5). El administrador documenta y espera. El comité se activa según protocolo de disputa, no de aprobación de cierre.

### Cierre fuera de tabla estándar

Si el cierre involucra recompensa solicitada fuera de la tabla estándar (caso especial autorizado por gerencia), se escala al comité **siempre**, independientemente del monto.

### Múltiples cierres del mismo embajador en corto tiempo

Si un embajador genera múltiples cierres en un mes (más de 3 en 30 días, por ejemplo), el sistema marca este patrón. No es alerta de fraude per se, pero merece revisión adicional. El administrador valida que la operativa esté limpia y, si supera tope anual referencial (bandera B-02), escala al comité para evaluar implicaciones fiscales.

### Cierre en proyecto de la constructora hermana

Si el referido firma en BDREX cuando el embajador es de BDCG (o viceversa), la recompensa se acredita completa al embajador (Marco A.2). El administrador valida que la atribución se mantuvo correctamente durante el flujo.

### Falla técnica en sincronización

Si la sincronización HubSpot ↔ aplicación propia falla por X tiempo, el administrador detecta cierres no procesados en su revisión. La aplicación tiene panel de "Cierres no sincronizados" con flag de alerta. El administrador puede ejecutar sincronización manual.

### Comité que no logra quórum

Si el comité no logra responder en plazo razonable (no definido en marco, sugerido máximo 7 días), el administrador escala a gerencia general directamente como árbitro final (Marco A.5).

---

## Banderas del Marco Vinculadas

- **B-02:** tope anual por embajador para evitar reclasificación fiscal. Se valida en este journey si supera referencial USD 5,000 anuales.
- **B-04:** tratamiento contable de bienes físicos. Se aplica al determinar tipo de recompensa.
- **B-12:** acuse de recibo digital del embajador (relevante en J06, no en este).
- **C-02:** mantenimiento reactivo del sistema. Sincronización ad-hoc puede requerir intervención técnica.
- **C-03:** runbooks operativos para que cualquier persona pueda procesar aprobaciones si el Product Owner no está disponible.
- **C-04:** 2FA obligatorio para administradores como mínimo de seguridad.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[CIERRE DETECTADO EN HUBSPOT]
            │
            ▼
[Sincronización inmediata]
            │
            ▼
┌─────────────────────────────────────────┐
│ PANEL ADMINISTRATIVO                    │
├─────────────────────────────────────────┤
│ Bandeja de Aprobaciones Pendientes (3) │
│ ┌─────────────────────────────────────┐│
│ │ Juan P. → Carlos P.                  ││
│ │ Torre Horizonte · USD 2,000 · BDCG  ││
│ │ Firmado: 06/05/2026                  ││
│ │ [Revisar →]                          ││
│ └─────────────────────────────────────┘│
└──────────────┬──────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────┐
│ DETALLE DEL CIERRE                      │
├─────────────────────────────────────────┤
│ Embajador: Juan Pérez (BDCG)            │
│ Referido: Carlos Pérez                  │
│ Proyecto: Torre Horizonte                │
│ Recompensa propuesta: USD 2,000          │
│ Tipo: Nota de crédito                    │
│                                         │
│ Trazabilidad:                           │
│ · Clic: 12/03/2026                      │
│ · Registro: 14/03/2026                  │
│ · Firma: 06/05/2026                     │
│ · Tiempo total: 55 días                  │
│                                         │
│ Validaciones:                           │
│ ✓ Embajador activo al registrar         │
│ ✓ Embajador activo al cerrar            │
│ ✓ Sin disputas abiertas                 │
│ ✓ Sin investigaciones                   │
│ ✓ Sin alertas antifraude                │
│                                         │
│ Monto USD 2,000 ≥ 1,000 → ESCALA        │
│                                         │
│ [APROBAR (no disponible)]               │
│ [ESCALAR AL COMITÉ]                     │
│ [RECHAZAR]                              │
│ [SUSPENDER PENDIENTE INVESTIGACIÓN]     │
└─────────────────────────────────────────┘
            │
            ▼
   [Decisión tomada]
            │
            ▼
┌─────────────────────────────────────────┐
│ COMUNICACIÓN AUTOMÁTICA                 │
│ · Embajador (WhatsApp + Correo)         │
│ · Estado en portal embajador            │
│ · Documentación en base interna         │
└──────────────┬──────────────────────────┘
               │
               ▼
        [Continúa en J06]
```

---

**Fin de Journey J05**
