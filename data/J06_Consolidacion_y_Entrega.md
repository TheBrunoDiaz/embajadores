# Journey J06 · Consolidación y Entrega de Recompensa

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Operación financiera y entrega al embajador  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir el ciclo completo entre la aprobación de un cierre (J05) y la entrega efectiva de la recompensa al embajador. Cubre el período de consolidación de 60 días, la conversión de moneda, la coordinación con finanzas y proveedores externos según el tipo de recompensa, el acuse de recibo, y la actualización contable. Es el journey que materializa la promesa del programa.

## Actores Involucrados

- **Embajador:** receptor final de la recompensa.
- **Administrador del programa:** supervisa el countdown y coordina la entrega.
- **Departamento de finanzas:** ejecuta notas de crédito, descuentos en cuotas o pagos a proveedores.
- **Proveedores externos:** tiendas o aliados cuando la recompensa es bien físico (a definir según tipo de recompensa).
- **Sistema:** automatiza countdown, dispara alertas, registra transacciones.

## Pre-condiciones

- Cierre aprobado en J05 con estado "En consolidación 60 días".
- Recompensa definida (tipo y monto) en el momento de aprobación.
- Departamento de finanzas con procedimientos claros para cada tipo de recompensa (banderas B-03 y B-04 cerradas).
- Acuse de recibo digital configurado según validación legal (bandera B-12 cerrada).
- Catálogo de proveedores externos definido para bienes físicos (caso B-04).

---

## Flujo Paso a Paso

### Paso 1 · Inicio del Período de Consolidación

Al aprobarse el cierre en J05, el sistema:

1. Marca la recompensa con estado **"En consolidación"**.
2. Inicia countdown automático de 60 días desde la fecha de **firma de contrato** del referido (no desde la aprobación administrativa).
3. Calcula la **fecha estimada de entrega** = fecha de firma + 60 días + tiempo operativo estimado (3-5 días para nota de crédito, 7-15 días para bien físico).
4. Refleja la información en el portal del embajador (J02): "Recompensa en consolidación, [N] días restantes" con barra de progreso.
5. Notifica al embajador con detalle:
   > "Tu recompensa de [Tipo y monto] está en período de consolidación. Si todo continúa según lo previsto, será entregada el [Fecha estimada]."

### Paso 2 · Monitoreo del Período de Consolidación

Durante los 60 días, el sistema monitorea:

- **Estado del referido en HubSpot:** ¿sigue en "Contrato firmado"?
- **Cancelaciones:** si el referido cancela durante consolidación, dispara J09.
- **Disputas tardías:** si aparece disputa después de la aprobación (raro pero posible), congela la recompensa.
- **Investigaciones nuevas:** si surge sospecha de fraude sobre el embajador o referido, congela la recompensa.

El embajador puede consultar el estado en cualquier momento desde su portal. El countdown se actualiza diariamente.

### Paso 3 · Hitos Intermedios de Comunicación

Para mantener al embajador informado y construir confianza, el sistema envía recordatorios:

| Día desde firma | Mensaje                                                                                                 | Canal                   |
| --------------- | ------------------------------------------------------------------------------------------------------- | ----------------------- |
| Día 30          | "Tu recompensa está a la mitad del período de consolidación. Todo va según lo previsto."                | Portal (sin push)       |
| Día 50          | "Faltan 10 días para que tu recompensa esté lista. Pronto te enviaremos los detalles de la entrega."    | WhatsApp (Monetiza App) |
| Día 60          | "¡Período de consolidación completado! Tu recompensa será procesada por finanzas en los próximos días." | WhatsApp + Correo       |

### Paso 4 · Evento de Disparo · Día 60

Al completarse los 60 días sin cancelación, sin disputa abierta y sin investigación pendiente, el sistema:

1. Cambia el estado de la recompensa a **"Lista para entrega"**.
2. Mueve el caso a la bandeja de entregas pendientes en el panel administrativo.
3. Genera **orden interna** para finanzas con todos los datos necesarios:
   - Embajador: nombre, cédula, datos de cuenta si aplica, contrato del embajador donde se aplicará la nota de crédito.
   - Tipo de recompensa.
   - Monto en USD.
   - Conversión a DOP a la tasa del día (referencial; la tasa efectiva será la del día de la transacción).
   - Justificación: "Programa Embajadores - Cierre de [Referido] en [Proyecto]".
   - Caso ID para trazabilidad.
4. Notifica al departamento de finanzas para ejecución.
5. Notifica al embajador:
   > "¡Recompensa aprobada! Finanzas procesará tu [Tipo de recompensa] en los próximos [3-15 días según tipo]."

### Paso 5 · Ejecución por Tipo de Recompensa

A partir de aquí el flujo se bifurca según el tipo de recompensa.

#### Tipo 1 · Nota de Crédito al Estado de Cuenta

Es el tipo por defecto y el más simple operativamente.

1. Finanzas recibe la orden interna desde el panel.
2. Finanzas valida el monto y emite la nota de crédito en el sistema contable interno aplicada al estado de cuenta del embajador (proyecto donde compró).
3. Finanzas confirma ejecución en el panel administrativo con número de nota de crédito y fecha.
4. El sistema cambia el estado a **"Entregada"**.
5. El embajador recibe notificación:
   > "Tu nota de crédito de USD [Monto] ha sido aplicada a tu estado de cuenta. Puedes verificarla en tu próxima cuota o solicitando estado de cuenta actualizado."

#### Tipo 2 · Descuento en Cuotas Pendientes

Similar a la nota de crédito, pero específicamente reduce el monto de la próxima cuota o cuotas según el plan de pago del embajador.

1. Finanzas recibe orden interna.
2. Finanzas valida y aplica el descuento al plan de pagos del embajador.
3. Finanzas confirma en el panel con número de transacción y cuotas afectadas.
4. El sistema cambia estado a **"Entregada"**.
5. El embajador recibe notificación con detalle:
   > "Descuento de USD [Monto] aplicado. Tu próxima cuota del [Mes] será reducida en [Monto en DOP]. Detalle disponible en tu estado de cuenta."

#### Tipo 3 · Bien Físico (Electrodoméstico, Servicios)

Es el más complejo operativamente. La logística no está cerrada en MVP (bandera B-04 abierta).

**Flujo provisional propuesto:**

1. Finanzas recibe orden interna con tipo específico (ej. "Aire acondicionado 12,000 BTU").
2. Equipo operativo identifica proveedor aliado del catálogo (a definir).
3. Se contacta al embajador para confirmar:
   - Dirección de entrega.
   - Modelo o variante específica si hay opciones de igual valor.
   - Fecha y horario preferido.
4. Se coordina con el proveedor.
5. Proveedor entrega el bien al embajador.
6. Embajador firma acuse de recibo digital (ver Paso 6).
7. Finanzas cierra la transacción contable.
8. El sistema cambia estado a **"Entregada"**.

**Bandera C:** crear catálogo de proveedores aliados con condiciones comerciales pre-acordadas para acelerar este flujo. Sin catálogo, cada bien físico se gestiona caso por caso, lo que escala mal.

### Paso 6 · Acuse de Recibo Digital

Para todos los tipos de recompensa, el embajador firma digitalmente acuse de recibo. La forma del acuse depende del tipo:

- **Nota de crédito y descuento de cuotas:** acuse al confirmar visualización en el portal. El embajador hace clic en "Confirmar recepción" sobre la transacción específica. Se registra IP, timestamp, dispositivo.
- **Bien físico:** acuse en el momento de la entrega. El proveedor o el sistema dispara correo con enlace único al embajador para firmar digitalmente. Si el embajador no firma en X días, el sistema escala al administrador.

El acuse incluye texto:

> "Confirmo haber recibido [Tipo y monto/descripción] como recompensa por mi participación en el Programa Embajadores. Entiendo que esta recompensa corresponde a mi referido [Nombre del Referido] en [Proyecto] y que las implicaciones fiscales son de mi responsabilidad personal."

### Paso 7 · Documentación Fiscal

Si la recompensa supera el umbral definido por finanzas (bandera B-05) o si finanzas lo solicita, el sistema genera:

- Comprobante fiscal a nombre del embajador.
- Documento de respaldo del programa con caso ID.
- Vínculo al acuse de recibo firmado.

Esto se entrega al embajador por correo y queda archivado en su perfil.

### Paso 8 · Cierre del Caso

Una vez ejecutada la entrega y firmado el acuse, el sistema:

1. Marca la recompensa como **"Cerrada"**.
2. Mueve el caso al histórico del embajador en su portal.
3. Suma la recompensa al monto total acumulado del embajador (relevante para tope anual, bandera B-02).
4. Documenta el caso completo en la base de conocimiento.
5. Aplica métricas para el dashboard ejecutivo y reportes.

### Paso 9 · Acumulación a Solicitud del Embajador

Si el embajador prefiere acumular varias recompensas en una sola entrega (Marco A.3), puede solicitarlo desde su portal antes del paso 4.

Flujo de acumulación:

- El embajador marca recompensas elegibles en su portal: "Quiero acumular esta con futuras."
- El sistema retiene la entrega y la marca como "Acumulada - en espera."
- Al alcanzar 2-3 cierres acumulados o 12 meses (lo que ocurra primero, dentro del mismo año fiscal), se libera todo junto.
- Útil para embajadores que prefieren montos mayores en menos transacciones.

**Restricción:** acumulación solo permitida dentro del mismo año fiscal para evitar complicaciones fiscales.

---

## Estados del Sistema y Transiciones

| Estado de la Recompensa  | Acción que dispara la transición | Estado siguiente         |
| ------------------------ | -------------------------------- | ------------------------ |
| Aprobada en J05          | Inicio automático del countdown  | En consolidación 60 días |
| En consolidación 60 días | Cancelación del referido         | Anulada (J09)            |
| En consolidación 60 días | Disputa o investigación abierta  | Congelada                |
| En consolidación 60 días | Día 60 sin novedad               | Lista para entrega       |
| Lista para entrega       | Embajador solicita acumulación   | Acumulada en espera      |
| Lista para entrega       | Finanzas ejecuta                 | En entrega               |
| En entrega               | Embajador confirma recepción     | Entregada                |
| Entregada                | Embajador firma acuse            | Cerrada                  |
| Cerrada                  | (sin más transiciones)           | (estado final)           |

---

## Comunicaciones del Journey

| Momento                               | Canal                      | Destinatario | Plantilla                       |
| ------------------------------------- | -------------------------- | ------------ | ------------------------------- |
| Inicio de consolidación               | WhatsApp + Correo + Portal | Embajador    | Confirmación con fecha estimada |
| Día 30                                | Portal                     | Embajador    | Recordatorio mid-point          |
| Día 50                                | WhatsApp (Monetiza App)    | Embajador    | Pre-aviso                       |
| Día 60                                | WhatsApp + Correo          | Embajador    | Período completado              |
| Orden generada                        | Correo (Brevo)             | Finanzas     | Orden interna de entrega        |
| Coordinación de entrega (bien físico) | WhatsApp + Correo          | Embajador    | Confirmación de logística       |
| Entrega ejecutada                     | WhatsApp + Correo + Portal | Embajador    | Confirmación con detalles       |
| Acuse pendiente                       | WhatsApp recordatorio      | Embajador    | Solicitud de firma digital      |
| Documentación fiscal                  | Correo (Brevo)             | Embajador    | Comprobante adjunto             |

---

## Reglas del Marco Teórico Aplicables

- **A.3 Hito de consolidación:** firma de contrato + 60 días sin cancelación.
- **A.3 Anulación durante consolidación:** ver J09.
- **A.3 Sin garantía post-entrega:** una vez entregada, es definitiva salvo evidencia de fraude posterior.
- **A.3 Recompensas acumulables:** dentro del mismo año fiscal.
- **A.3 No transferibles:** solo el embajador titular puede recibir la recompensa.
- **A.3 Conversión USD a DOP:** al momento de entrega, no al de aprobación.
- **A.4 Logs auditables:** todas las acciones del journey quedan registradas.

---

## Métricas y Eventos a Trackear

- **Recompensas en consolidación** (cantidad y monto USD agregado).
- **Recompensas listas para entrega** pendientes de ejecución por finanzas.
- **Tiempo promedio de ejecución por tipo de recompensa.**
- **Tasa de acumulación solicitada** vs entrega individual.
- **Tasa de acuse de recibo firmado** dentro de los primeros X días.
- **Recompensas anuladas durante consolidación** (vincular con J09).
- **Volumen mensual de recompensas entregadas** por marca y por proyecto.
- **Tope anual acumulado por embajador** vs umbral de finanzas (bandera B-02).
- **Recompensas con tipo bien físico** vs nota de crédito vs descuento (distribución).

---

## Casos Especiales y Excepciones

### Cancelación del referido en día 59

La cancelación es válida hasta el día 60 inclusive. Si ocurre el día 59, la recompensa se anula completamente sin entrega (Marco A.3). El journey J09 toma el caso.

### Embajador que solicita acumulación pero luego pide entrega anticipada

Permitido. Si el embajador cambia de opinión antes de que el sistema libere la acumulación, puede solicitar entrega individual desde su portal. La solicitud pasa al panel administrativo para procesar.

### Recompensa con error contable detectado post-entrega

Si finanzas detecta un error en la nota de crédito ya aplicada (monto incorrecto, aplicada al embajador equivocado), debe corregirse. El sistema registra la corrección en logs auditables. El embajador es notificado con explicación clara y disculpa.

### Embajador que reclama no haber recibido la recompensa

Si el embajador reporta no haber recibido (especialmente bienes físicos), el administrador investiga: confirma con proveedor, verifica acuse, contacta al embajador. Si la entrega efectivamente no ocurrió, se reagenda. Si hay disputa, escala al comité.

### Bien físico rechazado por el embajador

Si el embajador rechaza el bien físico al momento de entrega (modelo equivocado, daño, no le sirve), el flujo se detiene. Se documenta la razón. Si es problema operativo, se reagenda. Si el embajador prefiere otro tipo de recompensa, el caso pasa al comité para excepción (ya que el marco define recompensa fija sin elección).

### Recompensa supera el tope anual del embajador

Si la entrega haría que el embajador supere el tope anual referencial (bandera B-02), el sistema alerta al administrador antes de ejecutar. El administrador escala al comité que evalúa: dividir la recompensa, diferir al siguiente año fiscal, o ajustar según política definida con finanzas.

### Embajador con cuenta suspendida después de día 60

Si el embajador es suspendido entre la finalización del countdown y la ejecución de la entrega, el comité evalúa caso por caso. Como regla general (Marco A.3), las recompensas ya consolidadas se entregan, salvo que la suspensión esté directamente relacionada con el cierre en cuestión.

### Referido recompensa para sí mismo (cuando el referido también recibe recompensa)

La recompensa al referido (Marco A.3) coexiste con la del embajador. El referido puede declinar la suya. Si la acepta, el flujo de entrega al referido es separado (no se documenta en este journey porque sigue mecánica del proyecto donde compró, no del programa Embajadores).

---

## Banderas del Marco Vinculadas

- **B-02:** tope anual por embajador. Se aplica en este journey al validar acumulado.
- **B-03:** tratamiento contable de notas de crédito. Define cómo finanzas registra la transacción.
- **B-04:** tratamiento contable de bienes físicos. Define cómo finanzas registra y catálogo de proveedores.
- **B-05:** comprobante fiscal por monto. Aplica en paso 7.
- **B-06:** retención fiscal en origen. Si aplica, se ejecuta en paso 5 antes de la entrega efectiva.
- **B-12:** acuse de recibo digital. Aplica en paso 6.
- **C-08:** banco de materiales aprobados. No directamente relevante a este journey, pero referenciado por consistencia de marca.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[CIERRE APROBADO EN J05]
       │
       ▼
[INICIO CONSOLIDACIÓN · DÍA 0]
       │
       ▼
┌──────────────────────────────┐
│ COUNTDOWN AUTOMÁTICO         │
│ ████░░░░░░ 25/60 días        │
│                              │
│ Estado en portal:            │
│ "En consolidación"            │
│ "35 días restantes"           │
└──────────────┬───────────────┘
               │
       Sin cancelación
       Sin disputa
       Sin investigación
               │
               ▼
[DÍA 60 · TRIGGER AUTOMÁTICO]
               │
               ▼
┌──────────────────────────────┐
│ ORDEN INTERNA A FINANZAS     │
├──────────────────────────────┤
│ Embajador: Juan Pérez        │
│ Caso: REF_BDCG_010567        │
│ Tipo: Nota de crédito        │
│ Monto: USD 2,000 (DOP TBD)   │
│ Aplicar a: Contrato 4A       │
└──────────────┬───────────────┘
               │
       ┌───────┼────────┬──────────┐
       │       │        │          │
       ▼       ▼        ▼          ▼
   Nota de  Descuento  Bien     Acumulada
   crédito  cuotas     físico   en espera
       │       │        │          │
       │       │   Coordinación
       │       │   con proveedor
       │       │        │
       │       │        ▼
       │       │   Entrega física
       │       │        │
       └───────┴────────┘
               │
               ▼
   ACUSE DE RECIBO DIGITAL
               │
               ▼
   ESTADO: ENTREGADA → CERRADA
               │
               ▼
   [Suma al acumulado anual]
   [Documentación en histórico]
```

---

**Fin de Journey J06**
