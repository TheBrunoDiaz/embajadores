# Journey J02 · Vida del Embajador en su Portal

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de Journey:** Experiencia recurrente del usuario activo  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito del Journey

Definir la experiencia day-to-day del embajador ya activo en su portal privado: cómo accede, qué ve, cómo comparte, cómo monitorea sus referidos, cómo descubre el estado de sus recompensas y cómo recibe reconocimiento por su actividad. Es el centro de operación del embajador y el journey con mayor frecuencia de uso del programa.

## Actores Involucrados

- **Embajador:** usuario primario y activo del portal.
- **Sistema:** entrega información en tiempo real desde la base de datos propia, sincroniza estados desde HubSpot semanalmente, dispara notificaciones.
- **Equipo de servicio al cliente:** atiende consultas operativas con SLA 24–48 horas hábiles.

## Pre-condiciones

- Embajador debe estar en estado **Activo** (J01 completado).
- Embajador debe tener credenciales de acceso (correo + contraseña).
- Banco de materiales aprobados disponible y actualizado.
- Sincronización con HubSpot operativa (mínimo semanal).

---

## Flujo Paso a Paso

### Paso 1 · Acceso al Portal

El embajador llega al portal de tres maneras posibles:

- Desde el correo de bienvenida o notificaciones (link directo).
- Desde su WhatsApp con enlace al portal.
- Tipeando directamente la URL en su navegador.

URL base: `embajadores.[dominio]`.

### Paso 2 · Login

Pantalla de login con:

- **Campo de correo electrónico.**
- **Campo de contraseña.**
- **"¿Olvidaste tu contraseña?"** con flujo de recuperación por correo.
- **Opción de 2FA** si el embajador la activó previamente (no obligatoria en MVP, pero invitada).
- **Recordatorio de seguridad:** "Tu portal contiene datos personales. Te recomendamos activar verificación en dos pasos."

### Paso 3 · Pantalla de Inicio (Dashboard)

Al ingresar, el embajador ve un dashboard mobile-first con:

#### Bloque superior · Resumen rápido

- **Saludo personalizado:** "Hola, [Nombre]."
- **Identidad de marca** (BDCG o BDREX) según su perfil.
- **Indicador grande de impacto:**
  - "Has compartido tu enlace [X] veces."
  - "[Y] amigos han hecho clic."
  - "[Z] amigos se han registrado."

#### Bloque medio · Estado de recompensas

- **Recompensas ganadas en consolidación:** monto USD pendiente, fecha estimada de entrega.
- **Recompensas consolidadas listas para entrega:** monto USD, tipo (nota de crédito / electrodoméstico / descuento de cuota).
- **Recompensas entregadas (histórico):** monto acumulado USD.
- Cada recompensa con detalle clickeable que lleva a su trazabilidad.

#### Bloque inferior · Acciones rápidas

- **Botón principal:** "Compartir mi enlace" → abre módulo de distribución (paso 4).
- **Botón secundario:** "Ver mis referidos" → tabla de referidos (paso 5).
- **Botón secundario:** "Banco de materiales" → galería (paso 6).
- **Indicador del Muro de Influencia:** "Has influido en [N] conversaciones aunque no se hayan acreditado a ti."

### Paso 4 · Módulo de Distribución (Compartir)

El módulo central del programa. El embajador encuentra opciones a un clic:

- **Botón WhatsApp.** Abre WhatsApp del dispositivo con texto pre-redactado y enlace incluido. Texto de ejemplo: "Hola! Compré mi apartamento en [Proyecto] con [Constructora] y me ha ido excelente. Si te registras con mi enlace VIP recibes [Beneficio del Referido]: [Su Enlace]". El embajador puede personalizar antes de enviar.
- **Botón Correo.** Abre app de correo con asunto y cuerpo pre-redactados.
- **Copiar Enlace.** Copia al portapapeles. Muestra confirmación visual.
- **Descargar mi QR.** Descarga la imagen del QR personalizado.
- **Descargar mi Pase VIP.** Genera al instante un flyer en formato JPG o PDF que incluye nombre del embajador, beneficio para el amigo y QR incrustado. Útil para compartir en cenas, redes sociales o impreso.

Importante: las plantillas de mensaje pre-redactado son **guías recomendadas**, no obligatorias (decisión del marco A.6). El embajador puede editar antes de enviar.

### Paso 5 · Tabla de Referidos

Listado paginado de los referidos del embajador, con columnas:

| Nombre del Referido | Estado Actual | Fecha del último avance | Proyecto de Interés |
| ------------------- | ------------- | ----------------------- | ------------------- |

Estados visibles (confirmados en marco A.5):

- Contactado por asesor.
- Cita agendada.
- Visita realizada.
- Reserva o separación firmada.
- Contrato firmado.
- Cancelado o no procede.

**Importante (Marco A.6):** el embajador ve **solo nombre y estado del referido**, más el proyecto de interés para contexto. NO ve cédula, teléfono ni correo del referido.

Cuando un referido alcanza estado "Contrato firmado", la fila muestra adicionalmente:

- "Recompensa en consolidación, [N] días restantes" con barra de progreso de 60 días.

Cuando un referido cancela:

- La fila se mueve a sección "Referidos no concretados" con mensaje empático: "Este referido decidió no continuar. Sigue compartiendo con otros amigos."

### Paso 6 · Banco de Materiales Aprobados

Galería de materiales que el embajador puede descargar y usar libremente en sus comunicaciones personales (siempre dentro de las reglas de uso aprobadas).

Categorías mínimas:

- **Renders y fotos** del proyecto donde compró el embajador.
- **Videos cortos** con drones o tour del proyecto.
- **Flyers compartibles** diseñados para WhatsApp e Instagram.
- **Plantillas de mensaje** para distintos contextos (presentación, recordatorio, urgencia por etapa).

Cada material tiene botón de **"Descargar"** y de **"Compartir directo"** que lo envía con el enlace del embajador embebido.

**Importante (Marco A.6):** el embajador NO puede usar imágenes oficiales libres del sitio web corporativo. Solo puede usar materiales del banco. Esto se refuerza en T&C y en mensaje informativo dentro del banco.

### Paso 7 · Muro de Influencia

Sección visual donde se le muestra al embajador su impacto secundario (cuando ha sido "el otro" en una disputa, o cuando un prospecto interactuó con su contenido pero terminó atribuido a otra persona).

Visualización:

- Contador grande: "Has influido en [N] conversaciones."
- Subtexto: "Tu trabajo importa aunque no siempre se acredite a ti."
- Eventualmente, ranking interno mensual: "Estás en el top [X%] de embajadores del mes."

Esta sección no genera recompensa material, pero refuerza la motivación y reduce la percepción punitiva de no-atribuciones.

### Paso 8 · Notificaciones del Embajador

El embajador recibe notificaciones en tres canales según el evento:

| Evento                                 | Canal                      | Mensaje                                                                                           |
| -------------------------------------- | -------------------------- | ------------------------------------------------------------------------------------------------- |
| Amigo hace clic en su enlace           | Portal (no push)           | Solo refleja en contador del dashboard                                                            |
| Amigo se registra como referido        | WhatsApp + Portal          | "¡Buenas noticias! Tu amigo [Nombre] acaba de solicitar información."                             |
| Asesor contacta al referido            | Portal                     | Cambio de estado en tabla                                                                         |
| Referido agenda cita                   | WhatsApp + Portal          | "Tu amigo [Nombre] tiene cita programada con un asesor."                                          |
| Referido firma contrato                | WhatsApp + Correo + Portal | "¡Excelente! Tu recompensa entró en período de consolidación."                                    |
| Recompensa consolidada (60 días)       | WhatsApp + Correo          | "¡Recompensa lista! Tu nota de crédito por USD [X] será aplicada esta semana."                    |
| Referido cancela durante consolidación | Correo + Portal            | "Lamentablemente tu amigo [Nombre] decidió cancelar. La recompensa no se entregará en este caso." |
| Disputa abierta sobre referido         | Correo                     | "Hay una situación con [Nombre]. El equipo está evaluando."                                       |
| Disputa resuelta                       | Correo + Portal            | Resolución y acción siguiente.                                                                    |

### Paso 9 · Configuración de Cuenta

El embajador puede acceder a su configuración para:

- **Cambiar contraseña.**
- **Activar 2FA.**
- **Editar datos de contacto** (correo y teléfono).
- **Descargar sus datos** (derecho ARCO de acceso).
- **Solicitar baja del programa** (link al journey J10).
- **Ver sus T&C aceptados** y la fecha en que los aceptó.
- **Ver historial de cambios de T&C** si los hubo.

---

## Estados del Sistema y Transiciones

| Estado del Embajador | Acción que dispara la transición | Estado siguiente                           |
| -------------------- | -------------------------------- | ------------------------------------------ |
| Activo               | Login exitoso                    | Sesión activa                              |
| Activo               | Sin login en 30 días             | Inactivo (con bandera de reactivación)     |
| Activo               | Sin compartir en 30 días         | Activo con bandera de baja actividad       |
| Activo               | Solicita baja voluntaria         | En proceso de baja (J10)                   |
| Activo               | Sancionado por fraude            | Suspendido (J08)                           |
| Activo               | Cancela su contrato original     | Suspendido (referidos pendientes anulados) |
| Inactivo             | Vuelve a hacer login             | Activo                                     |

---

## Comunicaciones del Journey

| Momento                               | Canal                   | Plantilla                        |
| ------------------------------------- | ----------------------- | -------------------------------- |
| Login fallido (3 intentos)            | Correo (Brevo)          | Alerta de seguridad              |
| Login exitoso desde dispositivo nuevo | Correo (Brevo)          | Aviso informativo de acceso      |
| Inactividad 14 días                   | WhatsApp (Monetiza App) | Recordatorio amable              |
| Inactividad 30 días                   | Correo (Brevo)          | Reactivación con tip de difusión |
| Cambio de contraseña                  | Correo (Brevo)          | Confirmación                     |
| Activación de 2FA                     | Correo (Brevo)          | Confirmación                     |

---

## Reglas del Marco Teórico Aplicables

- **A.6 Visibilidad limitada:** embajador ve solo nombre y estado del referido.
- **A.6 Sin uso libre de imágenes oficiales:** banco de materiales como única fuente.
- **A.3 Transparencia total:** monto y tipo de recompensa siempre visibles.
- **A.3 Recompensas acumulables:** dashboard refleja acumulación a solicitud del embajador.
- **A.3 Muro de Influencia desde MVP:** sección visible y operativa desde el día uno.
- **A.7 Mobile-first:** diseño primario para dispositivos móviles.
- **A.7 Logs auditables:** todas las acciones del embajador en su portal quedan registradas.

---

## Métricas y Eventos a Trackear

- **Frecuencia de login** por embajador (semanal, mensual).
- **Tiempo promedio en sesión.**
- **Tasa de uso del módulo de distribución** (cuántos embajadores comparten al menos una vez por semana).
- **Materiales más descargados** del banco.
- **Tasa de uso del flyer personalizado.**
- **Embajadores con cero actividad en 30 días** (métrica del dashboard ejecutivo).
- **Tasa de activación de 2FA** voluntaria.
- **Frecuencia de cambios de datos de contacto.**

---

## Casos Especiales y Excepciones

### Embajador con varios proyectos

Si el embajador tiene contratos en múltiples proyectos (incluso entre BDCG y BDREX), su dashboard muestra una sección por marca o por proyecto, con su enlace asociado a cada uno. Su perfil principal se asocia a una sola marca, pero puede generar enlaces específicos.

**Bandera del marco:** la decisión de enlaces específicos por proyecto quedó como "a definir más adelante" en el Cuestionario 2. Mi recomendación es implementar un solo enlace universal en MVP que apunta al proyecto principal del embajador, y dejar enlaces específicos como mejora de fase 2 una vez se vea el comportamiento real de uso.

### Embajador con problemas de acceso

Si el embajador olvida su contraseña, el flujo de recuperación envía un correo con enlace de un solo uso, válido por 1 hora. Si no puede recuperar, el equipo de servicio al cliente lo asiste vía WhatsApp con verificación de identidad por contrato firmado.

### Embajador con referido en disputa

Si uno de los referidos del embajador entra en disputa, el portal muestra ese referido con etiqueta visible "En revisión administrativa" y el estado de la recompensa correspondiente queda **congelado** hasta resolución (Marco A.5).

### Embajador que ha sido sancionado pero sigue logueado

Al detectarse la sanción, su sesión activa se cierra automáticamente y el siguiente intento de login muestra mensaje formal: "Tu cuenta ha sido suspendida. Para más información, revisa tu correo."

---

## Banderas del Marco Vinculadas

- **C-04:** invitar a activar 2FA es obligatorio en pantalla de configuración. 2FA forzosa solo para administradores en MVP, no para embajadores.
- **C-07:** mobile-first desde wireframe.
- **C-08:** banco de materiales aprobados es activo crítico, no opcional.
- **C-11:** considerar encuesta corta automatizada al cierre de cada referido exitoso (futuro NPS).

---

## Wireframes Conceptuales (Pseudo-Diagrama)

```
┌─────────────────────────────────────────────┐
│  PANTALLA DE INICIO / DASHBOARD             │
├─────────────────────────────────────────────┤
│  Hola, Juan Pérez · BDCG                    │
│                                             │
│  ▓▓▓▓▓ Has compartido 12 veces              │
│  ▓▓▓░░ 8 amigos hicieron clic               │
│  ▓░░░░ 3 amigos se registraron              │
├─────────────────────────────────────────────┤
│  RECOMPENSAS                                │
│  · 1 en consolidación: USD 2,000 (45 días) │
│  · Total entregado: USD 4,500              │
├─────────────────────────────────────────────┤
│  [    COMPARTIR MI ENLACE    ]              │
│  [  Ver mis Referidos  ] [ Materiales ]    │
├─────────────────────────────────────────────┤
│  MURO DE INFLUENCIA                         │
│  Has influido en 5 conversaciones           │
│  Estás en el top 15% del mes                │
└─────────────────────────────────────────────┘

      ┌────────────────────────┐
      │ MÓDULO DE DISTRIBUCIÓN │
      ├────────────────────────┤
      │ [📱 WhatsApp]          │
      │ [✉️  Correo]            │
      │ [🔗 Copiar Enlace]     │
      │ [📥 Descargar QR]       │
      │ [🎴 Generar Pase VIP]   │
      └────────────────────────┘

      ┌────────────────────────────────────────┐
      │ TABLA DE REFERIDOS                     │
      ├────────────────────────────────────────┤
      │ Nombre   | Estado          | Días | Proyecto │
      ├────────────────────────────────────────┤
      │ Carlos P | Cita Agendada   | 3    | Torre H │
      │ María G  | Contrato Firmado| -    | Torre H │
      │   ↳ Recompensa: 45 días restantes     │
      └────────────────────────────────────────┘
```

---

**Fin de Journey J02**
