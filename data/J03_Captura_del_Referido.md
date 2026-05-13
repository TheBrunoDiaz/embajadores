# Journey J03 · Captura del Referido

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Conversión de prospecto a lead validado  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Capturar al prospecto que llega al sistema mediante el enlace o QR de un embajador (o que llega sin enlace y declara haber sido referido), validar su identidad, registrar el consentimiento explícito conforme Ley 172-13, y atribuirlo correctamente al embajador correspondiente para luego inyectar el lead a HubSpot con etiqueta VIP. Es el punto más crítico de trazabilidad del programa.

## Actores Involucrados

- **Referido (prospecto):** persona externa que decide iniciar contacto formal con la constructora.
- **Embajador:** indirectamente involucrado al haber compartido el enlace o QR.
- **Sistema:** gestiona la atribución, valida los datos, dispara comunicaciones.
- **Asesor comercial:** receptor final del lead en HubSpot, aunque su trabajo se describe en J04.

## Pre-condiciones

- Embajador debe estar activo (J02 en operación).
- Disclaimer obligatorio sobre Bono Vivienda y CONFOTUR aprobado por legal (bandera B-11 cerrada).
- Aviso visible al referido sobre visibilidad de sus datos al embajador aprobado (bandera B-10 cerrada).
- T&C de privacidad para referido revisados por asesor legal externo (bandera B-15 cerrada).
- Integración con HubSpot operativa para inyección de leads.
- Integración con Monetiza App operativa para notificación al embajador.

---

## Flujo Paso a Paso

### Paso 1 · Disparador

El prospecto recibe el contenido compartido por el embajador en uno de tres formatos posibles:

1. **Enlace por WhatsApp.** Mensaje con texto y URL: `embajadores.[dominio]/invitacion/u?id=EMB_BDCG_001050`.
2. **QR escaneado en una conversación presencial** (cena, reunión, evento). El QR apunta al mismo enlace.
3. **Enlace por correo o redes sociales** (Instagram, Facebook).

### Paso 2 · Aterrizaje en la Landing Dinámica

El prospecto hace clic o escanea. Llega a la landing personalizada. La página detecta el ID del embajador del parámetro de URL (`?id=EMB_BDCG_001050`) y carga dinámicamente:

- **Identidad de marca correspondiente** (BDCG o BDREX) según el embajador.
- **Saludo personalizado:** "¡Hola! [Nombre del Embajador] te ha invitado a conocer [Proyecto]."
- **Beneficio destacado para el referido:** "Por venir de su parte, accedes a [Beneficio del Referido]."
- **Información del proyecto** donde compró el embajador: renders, ubicación, precios desde, características clave.
- **Disclaimer obligatorio sobre Bono Vivienda:** texto visible y destacado: "Los beneficios estatales como Bono Vivienda y CONFOTUR están sujetos a aprobación gubernamental y no son garantizados por la constructora." (Marco B-11).

La landing **no tiene menú de navegación al sitio corporativo principal** para preservar trazabilidad. Sin embargo, sí ofrece botones específicos: "Ver más fotos", "Conocer otros proyectos", "Hablar con un asesor", todos manteniendo el ID del embajador en el flujo.

### Paso 3 · Llamada a la Acción

La landing incluye llamadas a la acción claras, cualquiera de las cuales lleva al formulario:

- **Botón principal:** "Solicitar más información."
- **Botón secundario:** "Agendar visita a la obra."
- **Botón terciario:** "Descargar brochure completo."

Para cualquiera de estas acciones, el referido debe completar el formulario (paso 4). No hay descarga libre del brochure ni navegación libre que lo deje escapar.

### Paso 4 · Formulario de Registro del Referido

El formulario es la pieza más cuidadosamente diseñada del journey. Solicita:

- **Nombre completo** (obligatorio).
- **Cédula o documento de identidad** (obligatorio).
- **Correo electrónico** (obligatorio).
- **Teléfono de contacto / WhatsApp** (obligatorio).
- **Proyecto de interés** (preseleccionado con el del embajador, pero modificable).
- **Mejor horario para que un asesor te contacte** (opcional, dropdown).

Antes del botón de envío, se muestran **dos checkboxes obligatorios**:

**Checkbox 1 · Aceptación de tratamiento de datos:**

> "Acepto que mis datos sean tratados conforme a la Política de Privacidad del programa para fines de contacto comercial y seguimiento. [Ver política completa]"

**Checkbox 2 · Aviso de visibilidad al embajador (Marco B-10):**

> "Entiendo que [Nombre del Embajador] podrá ver mi nombre y el estado de mi proceso de contacto en su panel privado. No tendrá acceso a mis datos de contacto."

El botón "Enviar" solo se habilita cuando ambos checkboxes están marcados.

### Paso 5 · Validación Automática

Al enviar el formulario, el sistema realiza validaciones automáticas:

1. **Formato válido** de correo, teléfono y cédula.
2. **Verificación contra lista negra** de correos desechables o dominios temporales.
3. **Detección de patrones antifraude** (Marco A.4):
   - Misma IP con múltiples registros recientes.
   - Coincidencia de apellido con el embajador.
   - Coincidencia de domicilio con el embajador.
   - Cancelaciones recurrentes de referidos del mismo embajador.
4. **Verificación de duplicados:** ¿este referido ya está en la base de datos?
5. **Verificación de lead frío preexistente** (Marco A.2): si la persona ya estaba en CRM como lead inactivo de menos de 90 días, prevalece el origen original; si tiene más de 90 días, se reasigna al embajador.
6. **Verificación de origen previo de campaña pagada** (Marco A.2): si el lead llegó originalmente por campaña, prevalece la atribución a la campaña.

### Paso 6 · Atribución al Embajador

Si todas las validaciones pasan limpias, el sistema:

1. Crea registro del referido en la base de datos propia.
2. Lo atribuye al embajador del enlace original.
3. Genera ID único del referido (ej. `REF_BDCG_010567`).
4. Marca el referido como **Activo - Atribuido**.

Si alguna alerta antifraude se dispara, el registro se crea pero queda marcado como **Activo - Pendiente de Revisión**, y se notifica al administrador para revisión humana antes de cualquier acción comercial.

### Paso 7 · Disputa Múltiple Detectada en Registro

Caso especial: si el sistema detecta que la persona (por correo o cédula) ya había hecho clic en enlaces de **otros embajadores** previamente, se activa la mecánica del Marco A.2:

- El referido decide al registrarse cuál embajador lo refirió.
- Se le presenta una pantalla intermedia: "Notamos que tienes contacto previo con otros embajadores. Por favor, indica quién te recomendó esta oportunidad."
- Lista de los embajadores cuyos enlaces tocó, con nombre y proyecto.
- El referido selecciona uno y confirma.
- El embajador no seleccionado queda registrado en su **Muro de Influencia** y recibe notificación de no atribución.

### Paso 8 · Pantalla de Confirmación al Referido

Tras envío exitoso, el referido ve:

- **Mensaje de confirmación:** "¡Gracias [Nombre]! Hemos recibido tu solicitud."
- **Próximos pasos:** "Un asesor de [Constructora] te contactará en las próximas 24-48 horas hábiles."
- **Información adicional:** descarga del brochure, materiales del proyecto.
- **Recordatorio del beneficio:** "Recuerda que tienes acceso a [Beneficio del Referido] por venir de parte de [Embajador]."

### Paso 9 · Comunicaciones Disparadas

Simultáneamente con la confirmación al referido, el sistema dispara:

**Notificación al embajador (vía Monetiza App / WhatsApp):**

> "¡Buenas noticias, [Embajador]! Tu amigo [Nombre del Referido] acaba de solicitar información sobre [Proyecto]. Te avisaremos cuando haya avances."

**Inyección a HubSpot:**

- Crea contacto con datos del referido.
- Etiqueta visual: **"REFERIDO VIP - Embajador: [Nombre]"**.
- Asigna asesor según reglas internas de HubSpot.
- Dispara workflow interno de asignación y seguimiento.

**Correo al referido (Brevo):**

- Confirmación con resumen de su solicitud.
- Brochure adjunto.
- Aviso de privacidad y derecho a ejercer ARCO en cualquier momento.

**Registro de auditoría completo:**

- IP del registro.
- Timestamp exacto.
- Tipo de dispositivo y navegador.
- Si fue por enlace o por QR.
- Tiempo entre clic y registro completado.

### Paso 10 · Estado del Referido

El referido queda en estado inicial **Contactado por asesor pendiente** (o equivalente en HubSpot: "Lead nuevo - VIP"). A partir de aquí, el flujo continúa en **J04 · Trabajo del Asesor Comercial**.

---

## Estados del Sistema y Transiciones

| Estado del Referido          | Acción que dispara la transición | Estado siguiente                          |
| ---------------------------- | -------------------------------- | ----------------------------------------- |
| Anónimo (clic en enlace)     | Llega a landing                  | Visitante registrado en analytics         |
| Visitante registrado         | Completa formulario y envía      | Lead pendiente de validación              |
| Lead pendiente de validación | Pasa validaciones automáticas    | Lead atribuido activo                     |
| Lead pendiente de validación | Falla validación antifraude      | Lead pendiente de revisión administrativa |
| Lead atribuido activo        | Asesor comercial inicia contacto | Contactado por asesor (J04)               |
| Lead atribuido activo        | Solicita borrado bajo ARCO       | En proceso de baja (J10)                  |

---

## Comunicaciones del Journey

| Momento                           | Canal                   | Destinatario              | Plantilla                     |
| --------------------------------- | ----------------------- | ------------------------- | ----------------------------- |
| Confirmación de registro          | Pantalla web            | Referido                  | Confirmación inmediata        |
| Confirmación de registro          | Correo (Brevo)          | Referido                  | Resumen + brochure            |
| Notificación de nuevo referido    | WhatsApp (Monetiza App) | Embajador                 | Aviso de impacto              |
| Asignación interna                | HubSpot workflow        | Asesor comercial          | Lead VIP nuevo                |
| Detección de alerta antifraude    | Correo interno          | Administrador             | Caso pendiente de revisión    |
| Disputa por elección de embajador | Correo (Brevo)          | Embajador no seleccionado | Notificación de no atribución |

---

## Reglas del Marco Teórico Aplicables

- **A.2 Identificación múltiple:** acepta enlace, QR o declaración formal.
- **A.2 Consentimiento explícito obligatorio:** dos checkboxes con texto específico.
- **A.2 Datos mínimos:** nombre completo, cédula, correo, teléfono, proyecto de interés.
- **A.2 Lead frío 90 días:** ventana de prevalencia del origen original.
- **A.2 Campañas pagadas prevalecen:** sin acreditación al embajador.
- **A.2 Decisión del referido en disputas:** mecánica de selección al registrar.
- **A.2 Muro de Influencia:** registro automático de embajadores no atribuidos.
- **A.4 Patrones antifraude:** validación automática con marca no bloqueante.
- **A.6 Firma electrónica:** captura de IP, timestamp y dispositivo.
- **A.6 Visibilidad limitada al embajador:** solo nombre y estado.
- **B-10 Aviso visible:** checkbox específico sobre visibilidad de datos.
- **B-11 Disclaimer Bono Vivienda:** visible en landing.

---

## Métricas y Eventos a Trackear

- **Clics en enlaces de embajadores** (con UTMs si aplica).
- **Visitantes únicos a la landing dinámica.**
- **Tasa de conversión clic a registro.**
- **Tasa de abandono del formulario** (campos completados sin envío).
- **Tiempo promedio entre clic y registro.**
- **Origen geográfico aproximado** del clic.
- **Dispositivo del clic** (móvil vs escritorio).
- **Tasa de detección de patrones antifraude** (cuántos registros marcados como pendiente revisión).
- **Tasa de atribución exitosa** (registros completos vs registros con alerta).
- **Tasa de elección en disputa múltiple** (% de referidos con múltiples toques).

---

## Casos Especiales y Excepciones

### Referido sin enlace que declara haber sido referido

Caso del Marco A.2: prospecto llega sin enlace y declara verbalmente al asesor o en formulario que un cliente lo refirió. Flujo:

1. El asesor o el referido completa formulario digital con declaración expresa: "Indica el nombre del cliente que te refirió."
2. El sistema busca al embajador en la base.
3. El registro se marca automáticamente como **pendiente de revisión por administrador**.
4. El administrador evalúa caso por caso. Si valida, atribuye al embajador. Si rechaza, mantiene como lead orgánico.

### Referido familiar directo del embajador

Si el sistema detecta coincidencia de apellido o domicilio (ambas son alertas antifraude del Marco A.4), el registro se marca como **pendiente de revisión** automáticamente. El comité administrativo evalúa con verificación adicional (Marco A.2).

### Referido que ya estaba en HubSpot como cliente perdido

Si la cédula o el correo ya existen en HubSpot como cliente que firmó y canceló previamente, el sistema lo trata como caso especial. No genera lead duplicado, pero alerta al administrador para evaluar si corresponde considerar como referido o no.

### Referido que abandona el formulario a medio camino

Se conserva el progreso parcial en el navegador con cookie de sesión válida por 30 días. Si vuelve, retoma donde quedó. El embajador NO es notificado hasta que se complete el envío. No se genera lead por abandono.

### Múltiples envíos del mismo formulario por el mismo referido

El sistema detecta el correo o cédula y muestra mensaje: "Ya tenemos tu información registrada. Un asesor te contactará pronto." No se duplica el lead.

### Referido que llega por enlace de embajador suspendido

Si el embajador del enlace fue suspendido por fraude (Marco A.4), el enlace permanece funcional pero el lead se atribuye como **lead orgánico** sin embajador. El referido recibe la misma experiencia de captura, pero ningún embajador es acreditado.

---

## Banderas del Marco Vinculadas

- **B-10:** aviso visible al referido sobre visibilidad de datos al embajador, implementado como checkbox específico (recomendación elevada del marco).
- **B-11:** disclaimer obligatorio sobre Bono Vivienda y CONFOTUR en la landing.
- **B-09:** mecánica de cancelación de embajador por parte del referido aún pendiente de definición. En MVP, el referido puede solicitar baja vía J10 (ARCO) pero no cambio de embajador.
- **C-07:** mobile-first como requerimiento de diseño desde wireframe.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
[CLIC EN ENLACE / ESCANEO QR]
            │
            ▼
┌──────────────────────────────────────┐
│  LANDING DINÁMICA                    │
├──────────────────────────────────────┤
│  Logo BDCG · Hola!                   │
│  Juan Pérez te invitó a conocer      │
│  Torre Horizonte                     │
│                                      │
│  Tu beneficio: Aires acondicionados  │
│  pre-instalados                      │
│                                      │
│  [Renders del proyecto]              │
│  [Ubicación]                         │
│  [Precios desde]                     │
│                                      │
│  ⚠️ Bono Vivienda y CONFOTUR sujetos │
│     a aprobación del Estado          │
│                                      │
│  [SOLICITAR INFORMACIÓN]             │
└──────────────────┬───────────────────┘
                   │
                   ▼
┌──────────────────────────────────────┐
│  FORMULARIO                          │
├──────────────────────────────────────┤
│  Nombre completo: [______]           │
│  Cédula: [______]                    │
│  Correo: [______]                    │
│  Teléfono: [______]                  │
│  Proyecto: [Torre Horizonte ▼]       │
│  Mejor horario: [Mañana ▼]           │
│                                      │
│  [✓] Acepto tratamiento de datos     │
│  [✓] Entiendo visibilidad al         │
│      embajador                       │
│                                      │
│  [ ENVIAR ]                          │
└──────────────────┬───────────────────┘
                   │
            Validación automática
                   │
        ┌──────────┼──────────┐
        │          │          │
    Limpia   Disputa     Alerta
                Múltiple    Antifraude
        │          │          │
        ▼          ▼          ▼
   Atribuido  Selección  Pendiente
                Manual    Revisión
        │          │          │
        └──────────┴──────────┘
                   │
                   ▼
┌──────────────────────────────────────┐
│  CONFIRMACIÓN AL REFERIDO            │
│  + Notificación al Embajador         │
│  + Inyección a HubSpot               │
│  + Registro de auditoría             │
└──────────────────┬───────────────────┘
                   │
                   ▼
            [Continúa en J04]
```

---

**Fin de Journey J03**
