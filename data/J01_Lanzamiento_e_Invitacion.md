# Journey J01 · Lanzamiento e Invitación al Programa

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Onboarding inicial / Captación de embajadores  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Convertir a clientes actuales (con contrato firmado o apartamento entregado) de Blue Diamond Construction Group y BDREX en embajadores registrados, activos y con su kit digital generado (perfil, enlace único, código QR, dashboard inicial). Es el embudo de entrada al programa.

## Actores Involucrados

- **Equipo de marketing:** dispara la campaña inicial y campañas recurrentes de invitación.
- **Cliente actual (futuro embajador):** recibe la invitación, decide inscribirse.
- **Sistema:** valida elegibilidad, registra firma electrónica, crea perfil y materiales digitales.
- **Equipo de servicio al cliente:** atiende dudas operativas (SLA 24–48 horas hábiles).

## Pre-condiciones

- Cliente debe tener contrato firmado o apartamento entregado en al menos un proyecto activo de BDCG o BDREX.
- Cliente debe tener correo electrónico y número de WhatsApp registrado en el CRM.
- T&C revisados y aprobados por asesor legal externo (bandera B-15 cerrada).
- Recompensas por segmento confirmadas por alta gerencia (bandera B-17 cerrada o con tabla referencial cargada).
- Banco de materiales aprobados disponible en el portal (bandera C-08 cerrada).

---

## Flujo Paso a Paso

### Paso 1 · Preparación de la Campaña

El equipo de marketing prepara una campaña coordinada en dos canales:

**Por correo (Brevo).** Plantilla diseñada con identidad de la marca correspondiente del cliente (BDCG o BDREX). Asunto enfocado en el beneficio: "Tu inversión en [Nombre del Proyecto] ahora te paga a ti." Cuerpo con propuesta clara, beneficio destacado, llamada a la acción con botón al portal de registro.

**Por WhatsApp (Monetiza App).** Mensaje personalizado con nombre del cliente y proyecto. Tono cálido, cercano, identificable como comunicación legítima de la constructora. Incluye enlace de registro acortado.

Las plantillas se segmentan por marca. Un cliente de BDCG nunca recibe comunicación con identidad de BDREX, ni viceversa.

### Paso 2 · Recepción y Clic

El cliente recibe la invitación. Si hace clic en el enlace o el botón, llega a la página de registro: `embajadores.[dominio]/registro?marca=BDCG&id=cliente_xxxx`.

El sistema reconoce dos parámetros del enlace:

- **Marca:** BDCG o BDREX, para personalizar la experiencia visual y el contenido.
- **ID interno del cliente:** para pre-cargar datos disponibles del CRM y agilizar el registro.

### Paso 3 · Pantalla de Registro

La pantalla de registro muestra:

- **Identidad de marca correspondiente** (logo, paleta, tipografía).
- **Bienvenida personalizada:** "Hola [Nombre], bienvenido al Club de Embajadores."
- **Resumen del programa:** qué es, cómo funciona, qué gana al referir.
- **Recompensa esperada:** se muestra la recompensa correspondiente al proyecto del cliente. Si tiene varios proyectos, se muestra la tabla referencial completa.
- **Datos pre-cargados:** nombre, correo, teléfono, proyecto. El cliente puede confirmar o corregir.
- **Datos a completar (si faltan):** documento de identidad si no está en CRM.
- **Casilla de aceptación de T&C:** checkbox obligatorio con texto: "He leído y acepto los Términos y Condiciones del Programa Embajadores. Entiendo que no soy corredor inmobiliario, empleado ni representante de la empresa, y que las implicaciones fiscales de las recompensas son de mi responsabilidad."
- **Enlace al documento completo de T&C** (descargable como PDF).
- **Botón:** "Activar mi cuenta de Embajador."

### Paso 4 · Firma Electrónica y Validación

Al hacer clic en "Activar mi cuenta de Embajador", el sistema:

1. Valida que la casilla de T&C esté marcada.
2. Captura **IP, fecha, hora exacta y dispositivo** del registro (Ley 126-02).
3. Verifica unicidad: que el correo no esté ya registrado como embajador.
4. Valida elegibilidad cruzando contra CRM: contrato firmado o apartamento entregado.
5. Si pasa todas las validaciones, crea el perfil y avanza al paso 5.

Si falla alguna validación, muestra mensaje claro y orienta al cliente:

- Correo ya registrado: invitar a iniciar sesión.
- Cliente no elegible: redirigir a página informativa con criterios de elegibilidad.
- Datos incompletos: pedir corrección con campo específico marcado.

### Paso 5 · Generación del Kit del Embajador

El sistema crea automáticamente:

- **Perfil del embajador** en la base de datos propia con marca asociada (BDCG o BDREX).
- **ID único del embajador** (ej. `EMB_BDCG_001050`).
- **Enlace único del embajador:** `embajadores.[dominio]/invitacion/u?id=EMB_BDCG_001050`. El enlace pasa por un redirector propio para resistir cambios futuros de dominio.
- **Código QR único** generado al momento, guardado en base de datos como imagen, apuntando al enlace anterior. Sin personalización visual en MVP.
- **Dashboard inicial** vacío con contadores en cero.
- **Banco de materiales aprobados** disponible para descarga.
- **Estructura del Muro de Influencia** lista para registrar impactos secundarios.

### Paso 6 · Pantalla de Confirmación y Onboarding Visual

Al completarse la creación, el embajador ve:

- **Mensaje de bienvenida:** "¡Felicidades, ya eres Embajador BDCG!"
- **Su QR grande, descargable** como imagen.
- **Su enlace único** copiable con un solo clic.
- **Tour breve del portal:** 4–5 pantallas con "qué puedes hacer aquí." Skipeable.
- **Botón:** "Ir a mi Portal."

### Paso 7 · Comunicación de Bienvenida

El sistema envía dos mensajes simultáneos:

**Correo de bienvenida (Brevo).** Resumen del programa, su enlace único, su QR adjunto como imagen, recordatorio de la recompensa esperada, link al portal y al documento de T&C.

**WhatsApp de bienvenida (Monetiza App).** Mensaje corto: "¡Bienvenido al Club, [Nombre]! Aquí tienes tu enlace VIP: [enlace]. Compártelo con tus amigos y familiares. Cualquier duda, escríbenos."

### Paso 8 · Embajador Activo

El embajador queda en estado **Activo** en la base de datos. A partir de este momento puede:

- Iniciar sesión en su portal.
- Compartir su enlace o QR.
- Recibir notificaciones de impacto.
- Ver su panel de referidos (vacío al inicio).

---

## Estados del Sistema y Transiciones

| Estado del Cliente     | Acción que dispara la transición | Estado siguiente                                     |
| ---------------------- | -------------------------------- | ---------------------------------------------------- |
| Cliente regular en CRM | Recibe campaña de invitación     | Cliente invitado                                     |
| Cliente invitado       | Hace clic en enlace              | Cliente en registro                                  |
| Cliente en registro    | Acepta T&C y completa registro   | Embajador activo                                     |
| Cliente en registro    | Abandona el formulario           | Cliente invitado (con bandera de retargeting)        |
| Embajador activo       | Inactivo más de 30 días          | Embajador con bandera de inactividad                 |
| Embajador activo       | Cancela su contrato original     | Embajador suspendido (referidos pendientes anulados) |

---

## Comunicaciones del Journey

| Momento                                 | Canal                   | Plantilla                      |
| --------------------------------------- | ----------------------- | ------------------------------ |
| Lanzamiento de campaña                  | Correo (Brevo)          | Invitación inicial al programa |
| Lanzamiento de campaña                  | WhatsApp (Monetiza App) | Invitación corta personalizada |
| Post-registro inmediato                 | Correo (Brevo)          | Bienvenida con kit completo    |
| Post-registro inmediato                 | WhatsApp (Monetiza App) | Bienvenida corta con enlace    |
| 7 días después de invitación sin acción | Correo (Brevo)          | Recordatorio único             |
| 30 días de inactividad post-registro    | WhatsApp (Monetiza App) | Reactivación suave             |

Las plantillas tienen versiones por marca (BDCG y BDREX) y son configurables sin tocar código.

---

## Reglas del Marco Teórico Aplicables

- **A.1 Elegibilidad:** solo clientes con contrato firmado o apartamento entregado.
- **A.1 Multi-marca:** invitación segmentada y experiencia personalizada por marca.
- **A.6 Firma electrónica:** captura de IP, fecha, hora y dispositivo conforme Ley 126-02.
- **A.6 Cláusulas obligatorias:** checkbox de T&C debe incluir negación expresa de figura de corredor, empleado o representante.
- **A.3 Transparencia de recompensa:** valor exacto y tipo se muestran desde el registro.
- **A.7 Stack:** Brevo para correos, Monetiza App para WhatsApp, base de datos propia como fuente de verdad.

---

## Métricas y Eventos a Trackear

- **Invitaciones enviadas** (por marca, por canal).
- **Tasa de apertura** de correo y de WhatsApp.
- **Tasa de clic** en el enlace de registro.
- **Tasa de conversión registro:** clic → registro completado.
- **Tiempo promedio** entre clic e inscripción completada.
- **Tasa de abandono** del formulario.
- **Embajadores activos** vs invitados sin registro.
- **Distribución de embajadores** por marca y por proyecto.

---

## Casos Especiales y Excepciones

### Cliente con proyectos en ambas marcas

Si el cliente tiene contratos en BDCG y BDREX, recibe **una sola invitación con experiencia consolidada**. Su perfil de embajador queda asociado a su marca primaria (donde tiene mayor inversión o donde firmó primero), pero puede generar enlaces para proyectos de ambas. Esto se valida en arquitectura.

### Cliente que ya recibió la invitación pero no completó registro

Si vuelve a hacer clic, el sistema reconoce el ID, pre-carga sus datos y le permite completar el registro sin pedirle todo de nuevo. No se le considera "doble invitado".

### Cliente que rechaza explícitamente unirse

Botón "No deseo participar" en el correo y en el formulario. Si lo selecciona, queda marcado como **Opted-out** y no recibe más comunicaciones del programa salvo invitación reactivada explícitamente por marketing pasados 6 meses.

### Cliente que cancela su contrato durante el flujo de registro

El sistema, al validar elegibilidad en el paso 4, detecta la cancelación y bloquea el registro con mensaje claro: "Tu cuenta no puede activarse en este momento. Contáctanos si crees que hay un error."

### Múltiples intentos de registro con datos diferentes

Si una persona intenta crear varios perfiles desde la misma IP en corto tiempo (alerta antifraude desde día uno, marco A.4), el sistema permite el registro pero lo marca como **pendiente de revisión por administrador**.

---

## Banderas del Marco Vinculadas

- **B-15:** los T&C deben estar revisados por asesor legal externo antes de poder ejecutar este journey en producción.
- **B-17:** las recompensas mostradas en pantalla de registro dependen de tabla cargada por alta gerencia. En MVP se carga tabla referencial.
- **C-04:** el flujo de registro NO incluye 2FA en MVP, pero el portal post-registro debe ofrecerlo como opción visible al embajador.
- **C-07:** todas las pantallas de este journey deben ser mobile-first desde el primer wireframe.
- **C-08:** el banco de materiales debe estar listo antes del lanzamiento, no como mejora futura.

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
┌─────────────────────────────────────┐
│  CORREO/WHATSAPP DE INVITACIÓN      │
│  "Tu inversión te paga a ti"        │
│  [BOTÓN: Activar mi cuenta VIP]     │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│  PANTALLA DE REGISTRO               │
│  · Logo BDCG/BDREX                  │
│  · Bienvenida con nombre            │
│  · Datos pre-cargados editables     │
│  · Recompensa esperada visible      │
│  · [✓] Acepto T&C (obligatorio)     │
│  · [BOTÓN: Activar Cuenta]          │
└──────────────┬──────────────────────┘
               │
       Validación elegibilidad
               │
       ┌───────┴───────┐
       │               │
   Aprobada         Rechazada
       │               │
       ▼               ▼
┌──────────────┐  ┌─────────────────┐
│ KIT GENERADO │  │ MSG INFORMATIVO │
│ · Perfil     │  │ Ayuda al usuario│
│ · Enlace     │  └─────────────────┘
│ · QR         │
│ · Dashboard  │
└──────┬───────┘
       │
       ▼
┌─────────────────────────────────────┐
│  PANTALLA DE BIENVENIDA AL PORTAL   │
│  · Tour breve                        │
│  · QR descargable                    │
│  · Enlace copiable                   │
│  · [BOTÓN: Ir a mi Portal]           │
└─────────────────────────────────────┘
       │
       ▼
   [Continúa en J02 · Vida del Embajador]
```

---

**Fin de Journey J01**
