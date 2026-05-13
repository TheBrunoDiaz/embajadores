# AT05 · Integraciones Externas

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica de integraciones  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documentos previos:** AT01 (Visión General), AT02 (Datos), AT03 (API), AT04 (Frontend)

---

## Propósito de Este Documento

Especificar cómo el sistema se integra con servicios externos: HubSpot (CRM operacional), Brevo (correo transaccional), Monetiza App (WhatsApp Business). Define contratos de integración, manejo de fallos, sincronización, idempotencia y patrones que garantizan que el sistema sea resiliente cuando estos servicios fallen.

Este documento es crítico porque las integraciones externas son **el principal punto de fragilidad** del sistema. Una llamada a HubSpot puede tardar 10 segundos, fallar con un 503, devolver datos inconsistentes, o estar caída completamente. El sistema debe seguir funcionando.

---

## 1 · Principios Generales de Integración

### 1.1. Aplicación Propia es Fuente de Verdad

Reiterando del AT01: la base de datos PostgreSQL es la fuente de verdad. Las integraciones externas son **canales operativos**, no fuentes de datos críticos.

Implicación práctica: si HubSpot pierde un dato, lo recuperamos desde nuestra BD. Si nuestra BD pierde un dato, no podemos recuperarlo desde HubSpot porque allá está incompleto.

### 1.2. Diseño para Falla

Toda integración externa **va a fallar** en algún momento. Diseñamos asumiéndolo:

- **Timeouts agresivos:** ningún call externo bloquea más de 10 segundos.
- **Reintentos con backoff exponencial:** 3 reintentos con 1s, 2s, 4s.
- **Circuit breaker:** si 5 calls consecutivos fallan, se abre el circuito por 1 minuto.
- **Outbox pattern:** eventos críticos se persisten antes de intentar enviarlos al servicio externo.
- **Cola de jobs:** sincronizaciones pesadas corren en background.

### 1.3. Idempotencia en Ambos Sentidos

- **Hacia afuera:** cada operación enviada a un servicio externo lleva un `idempotency_key`. Si el sistema reintenta, el servicio externo no duplica.
- **Hacia adentro:** webhooks entrantes traen un identificador único. Si el sistema recibe el mismo evento dos veces, no procesa dos veces.

### 1.4. Capa de Abstracción

Cada integración vive detrás de una **interface abstracta** (Marco AT01.3.2):

```typescript
interface CrmService {
  createContact(data: ContactData): Promise<CrmContact>;
  updateContactStatus(externalId: string, status: ContactStatus): Promise<void>;
  getContactById(externalId: string): Promise<CrmContact | null>;
  // ... más operaciones
}

interface EmailService {
  sendTemplatedEmail(params: EmailParams): Promise<EmailResult>;
  // ... más operaciones
}

interface WhatsAppService {
  sendTemplatedMessage(params: WaParams): Promise<WaResult>;
  // ... más operaciones
}
```

Las implementaciones concretas (`HubSpotCrmService`, `BrevoEmailService`, `MonetizaWhatsAppService`) viven en `/integrations`. El código de negocio depende solo de las interfaces. Si en el futuro se cambia HubSpot por Pipedrive, se reemplaza la implementación, no la lógica de negocio.

---

## 2 · Outbox Pattern · El Patrón Central de Resiliencia

### 2.1. Problema que Resuelve

Cuando un referido se registra exitosamente en nuestra BD, hay que:

1. Crearlo en HubSpot.
2. Notificar al embajador por WhatsApp.
3. Enviar correo de confirmación al referido.

Si hacemos los 3 pasos en serie y el call a HubSpot falla:

- El referido está en nuestra BD pero no en HubSpot.
- Nunca se envió el WhatsApp ni el correo.
- El usuario ve un error y no sabe si el registro pasó o no.

### 2.2. Solución con Outbox

```
┌────────────────────────────────────────────┐
│ 1. TRANSACCIÓN ATÓMICA EN BD PROPIA        │
│                                            │
│ - INSERT INTO referrals                    │
│ - INSERT INTO outbox_events (3 eventos)    │
│   * sync_to_hubspot                        │
│   * notify_ambassador_whatsapp             │
│   * send_referral_confirmation_email       │
│                                            │
│ COMMIT                                     │
└─────────────────┬──────────────────────────┘
                  │
                  ▼
┌────────────────────────────────────────────┐
│ 2. RESPUESTA AL USUARIO: 201 CREATED       │
│ El usuario ve confirmación inmediata       │
└────────────────────────────────────────────┘

                  ⋮ (asíncrono)

┌────────────────────────────────────────────┐
│ 3. WORKER PROCESA OUTBOX                   │
│                                            │
│ Cada 10 segundos:                          │
│ SELECT * FROM outbox_events                │
│ WHERE status = 'pending'                   │
│ AND scheduled_for <= NOW()                 │
│ LIMIT 100;                                 │
│                                            │
│ Por cada evento:                           │
│ - Llamar al servicio externo               │
│ - Si OK: status = 'processed'              │
│ - Si falla: incrementar retry_count,       │
│   reschedule con backoff exponencial       │
│ - Si supera max_retries: status = 'failed' │
│   y alerta al admin                        │
└────────────────────────────────────────────┘
```

### 2.3. Implementación del Worker

```typescript
// jobs/outbox-processor.ts
import { OutboxEvent } from '@/types';

class OutboxProcessor {
  private handlers: Map<string, EventHandler> = new Map();

  registerHandler(eventType: string, handler: EventHandler) {
    this.handlers.set(eventType, handler);
  }

  async processBatch() {
    const events = await this.repo.getPendingEvents(100);

    await Promise.allSettled(events.map((event) => this.processSingleEvent(event)));
  }

  private async processSingleEvent(event: OutboxEvent) {
    const handler = this.handlers.get(event.event_type);
    if (!handler) {
      logger.error('No handler for event type', { type: event.event_type });
      await this.repo.markAsFailed(event.id, 'NO_HANDLER');
      return;
    }

    try {
      await handler.handle(event.payload);
      await this.repo.markAsProcessed(event.id);
    } catch (error) {
      const retryCount = event.retry_count + 1;

      if (retryCount >= event.max_retries) {
        await this.repo.markAsFailed(event.id, error.message);
        await this.alertAdmin(event, error);
      } else {
        const backoffSeconds = Math.pow(2, retryCount) * 30; // 30s, 60s, 120s, 240s
        const nextAttempt = new Date(Date.now() + backoffSeconds * 1000);

        await this.repo.scheduleRetry(event.id, retryCount, nextAttempt, error.message);
      }
    }
  }

  private async alertAdmin(event: OutboxEvent, error: Error) {
    // Notificar al admin que un evento crítico falló definitivamente
  }
}
```

### 2.4. Eventos del Outbox

| Evento                          | Propósito                             | Target   |
| ------------------------------- | ------------------------------------- | -------- |
| `referral.sync_to_crm`          | Crear contacto en HubSpot             | hubspot  |
| `referral.update_status_in_crm` | Actualizar estado en HubSpot          | hubspot  |
| `ambassador.sync_to_crm`        | Marcar contacto como embajador        | hubspot  |
| `notification.send_email`       | Enviar email vía Brevo                | brevo    |
| `notification.send_whatsapp`    | Enviar WhatsApp vía Monetiza          | monetiza |
| `reward.notify_finance`         | Email a finanzas con orden de entrega | brevo    |
| `audit.export_to_archive`       | Exportar logs antiguos a archivo      | (futuro) |

### 2.5. Garantías y Limitaciones

**Garantizamos:**

- "At-least-once delivery": el evento se entrega al menos una vez (puede repetirse si hay falla parcial).
- Orden NO garantizado entre eventos diferentes.
- Recuperación tras caída del worker: al reiniciar, retoma eventos pendientes.

**No garantizamos:**

- "Exactly-once delivery": confiamos en la idempotencia del servicio externo.
- Tiempo máximo de entrega: en condiciones normales segundos, en condiciones adversas minutos.

---

## 3 · Integración con HubSpot

### 3.1. Plan y Limitaciones

**Decisión del marco:** se usa **HubSpot Free**. Antes de cerrar la integración, validar limitaciones reales (Bandera C-06).

**Puntos a validar empíricamente con cuenta gratuita:**

| Aspecto               | Plan Free típico (verificar)   |
| --------------------- | ------------------------------ |
| Contactos máximos     | 1 millón total                 |
| Custom properties     | Limitadas (~10 personalizadas) |
| API calls por día     | 250,000                        |
| API calls por segundo | 100 (burst), 10 sostenido      |
| Workflows automáticos | NO disponibles en Free         |
| Webhooks salientes    | Limitados o pago               |
| Custom objects        | NO en Free                     |
| Pipelines             | 1 sola pipeline por hub        |

**Acción inmediata sugerida:** crear cuenta de prueba, hacer audit empírico de límites antes de profundizar en código de integración. Documentar en `/docs/integrations/hubspot-limits.md`.

### 3.2. Modelo de Datos en HubSpot

**Contacts (uno por persona):**

| Campo HubSpot                        | Campo en BD propia                           | Notas                                            |
| ------------------------------------ | -------------------------------------------- | ------------------------------------------------ |
| `email`                              | `referrals.email` o `ambassadors.user.email` | Llave natural                                    |
| `firstname`                          | (parsed de `full_name`)                      |                                                  |
| `lastname`                           | (parsed de `full_name`)                      |                                                  |
| `phone`                              | `phone`                                      |                                                  |
| `dr_cedula` (custom)                 | `document_id`                                | Custom property                                  |
| `embajadores_role` (custom)          | `'ambassador'` o `'referral'`                | Custom property                                  |
| `embajadores_external_id` (custom)   | `external_id` (UUID)                         | Custom property, llave foránea a nuestro sistema |
| `embajadores_brand` (custom)         | `brand`                                      | Custom property                                  |
| `embajadores_attributed_to` (custom) | `ambassador_code`                            | Solo en referidos                                |
| `embajadores_status` (custom)        | `referral_status`                            | Solo en referidos                                |
| `embajadores_project` (custom)       | `project.name`                               | Custom property                                  |

**Deals (uno por referido convertido):**

Se crea solo cuando el referido pasa a "Reservation signed" o más adelante. Antes es solo un contacto en pipeline.

**Pipeline Sugerida:**

```
[Lead atribuído] → [Contactado] → [Cita agendada] →
[Visita realizada] → [Reserva firmada] → [Contrato firmado] →
[Cancelado]
```

### 3.3. Operaciones Implementadas

**Salientes (de nosotros a HubSpot):**

```typescript
interface CrmService {
  // Crear contacto cuando se registra embajador o referido
  createContact(data: ContactData): Promise<CrmContact>;

  // Actualizar estado del referido cuando cambia en nuestra BD
  updateContactProperty(externalId: string, prop: string, value: string): Promise<void>;

  // Buscar contacto por email (verificación de duplicados)
  findContactByEmail(email: string): Promise<CrmContact | null>;

  // Verificar si existe lead frío (Marco A.2)
  findStaleContact(email: string, daysAgo: number): Promise<CrmContact | null>;

  // Verificar si llegó por campaña pagada (Marco A.2)
  findContactBySource(email: string, source: 'paid_campaign'): Promise<CrmContact | null>;
}
```

**Entrantes (de HubSpot a nosotros vía webhook):**

- Cambio de etapa del contacto en pipeline.
- Marcado como cancelado.

**Decisión sobre webhooks de HubSpot Free:** si HubSpot Free no soporta webhooks salientes en el plan, recurrimos a **polling cada 24 horas** (frecuencia del marco) para detectar cambios. La decisión final se toma tras la validación de C-06.

### 3.4. Implementación de HubSpotCrmService

```typescript
// integrations/hubspot/hubspot-crm.service.ts
import { Client as HubSpotClient } from '@hubspot/api-client';

class HubSpotCrmService implements CrmService {
  private client: HubSpotClient;
  private circuitBreaker: CircuitBreaker;

  constructor(apiKey: string) {
    this.client = new HubSpotClient({ accessToken: apiKey });
    this.circuitBreaker = new CircuitBreaker({
      failureThreshold: 5,
      resetTimeout: 60_000, // 1 minuto
    });
  }

  async createContact(data: ContactData): Promise<CrmContact> {
    return this.circuitBreaker.execute(async () => {
      const properties = this.mapToHubSpotProperties(data);

      try {
        const response = await this.withTimeout(
          this.client.crm.contacts.basicApi.create({
            properties,
            associations: [],
          }),
          10_000,
        );

        return {
          externalId: response.id,
          properties: response.properties,
        };
      } catch (error) {
        if (this.isDuplicateError(error)) {
          // Si ya existe, lo buscamos y actualizamos
          return this.upsertContact(data);
        }
        throw new IntegrationError('hubspot.create_contact_failed', error.message);
      }
    });
  }

  // ... más métodos
}
```

### 3.5. Sincronización Periódica

Job programado cada 24 horas (configurable en `program_config`):

```
┌──────────────────────────────────────────────────┐
│ JOB: sync-hubspot-states                          │
│                                                  │
│ 1. Obtener referidos activos en nuestra BD       │
│    (status NOT IN ['cancelled', 'expired'])      │
│                                                  │
│ 2. Para cada uno:                                │
│    - Consultar estado actual en HubSpot          │
│    - Comparar con estado en nuestra BD           │
│    - Si difieren:                                │
│      * HubSpot tiene estado más avanzado:        │
│        actualizar nuestra BD                     │
│      * Nuestra BD tiene estado más avanzado:     │
│        actualizar HubSpot                        │
│      * Caso ambiguo: log y alerta admin          │
│                                                  │
│ 3. Eventos críticos detectados                   │
│    (firma contrato, cancelación):                │
│    disparar lógica de negocio asociada           │
└──────────────────────────────────────────────────┘
```

### 3.6. Mapeo de Estados

```typescript
const STATE_MAPPING: Record<string, ReferralStatus> = {
  lead_atribuido: 'attributed_active',
  contactado: 'contacted',
  cita_agendada: 'appointment_set',
  visita_realizada: 'visit_done',
  reserva_firmada: 'reservation_signed',
  contrato_firmado: 'contract_signed',
  cancelado: 'cancelled',
};
```

Si HubSpot retorna un valor desconocido, log el error y no actualices. Alerta al admin si esto ocurre repetidamente (puede indicar cambio en la pipeline de HubSpot que rompe la integración).

### 3.7. Eventos Críticos · Sincronización Inmediata

Algunos eventos NO esperan al job periódico. Cuando HubSpot envía webhook (o cuando lo detectamos por polling más frecuente), los procesamos inmediatamente:

- **Cambio a "Contrato firmado":** dispara creación de Reward en estado `pending_approval` (Marco A.5).
- **Cambio a "Cancelado":** si el referido tenía Reward, activa flujo J09.

### 3.8. Manejo de Custom Properties

Las custom properties listadas se crean **una sola vez al setup inicial** del programa (script de migración). Si HubSpot Free limita las custom properties, priorizamos:

1. `embajadores_external_id` (CRÍTICA, sin esto no podemos correlacionar).
2. `embajadores_role` (CRÍTICA, distingue ambassador de referral).
3. `embajadores_attributed_to` (ALTA, sin esto no se sabe quién refirió).
4. `embajadores_status` (ALTA).
5. `embajadores_brand` (MEDIA, podemos inferirla del project).
6. Resto: opcionales.

---

## 4 · Integración con Brevo (Email)

### 4.1. Plan y Capacidades

**Brevo (anteriormente Sendinblue):** se usa para todo el correo transaccional del programa.

**Capacidades necesarias:**

- Envío vía API REST.
- Plantillas con variables dinámicas (gestionadas en Brevo o localmente).
- Tracking de entrega, apertura, clic.
- Manejo de bounces y unsubscribes.
- Listas separadas por marca (BDCG, BDREX).

### 4.2. Decisión sobre Plantillas

**Opción A (recomendada):** plantillas en Brevo, identificadas por ID, con variables enviadas en el call.

**Ventajas:**

- Marketing puede editar contenido sin tocar código.
- Mejor para A/B testing si surge.

**Desventajas:**

- Si Brevo cambia o se corta el servicio, hay que migrar plantillas.
- Versionado más difícil.

**Opción B:** plantillas locales en archivos `.html` o tablas `notification_templates`, enviadas como "raw HTML" a Brevo.

**Ventajas:**

- Mayor control y versionado en Git.
- Migración a otro proveedor más sencilla.

**Desventajas:**

- Marketing depende de desarrollo para cambios.

**Decisión recomendada:** **Opción B** en MVP por la independencia del proveedor. Si Marketing necesita autonomía después, migrar plantillas a Brevo.

### 4.3. Implementación de BrevoEmailService

```typescript
// integrations/brevo/brevo-email.service.ts
class BrevoEmailService implements EmailService {
  private apiKey: string;
  private circuitBreaker: CircuitBreaker;

  async sendTemplatedEmail(params: EmailParams): Promise<EmailResult> {
    const template = await this.loadLocalTemplate(params.templateCode, params.brandCode);
    const renderedHtml = this.renderTemplate(template.html, params.variables);
    const renderedSubject = this.renderTemplate(template.subject, params.variables);

    return this.circuitBreaker.execute(async () => {
      const response = await this.withTimeout(
        fetch('https://api.brevo.com/v3/smtp/email', {
          method: 'POST',
          headers: {
            'api-key': this.apiKey,
            'content-type': 'application/json',
          },
          body: JSON.stringify({
            sender: {
              name: template.fromName,
              email: template.fromEmail,
            },
            to: [{ email: params.recipientEmail, name: params.recipientName }],
            subject: renderedSubject,
            htmlContent: renderedHtml,
            tags: [params.templateCode, params.brandCode],
            messageId: params.idempotencyKey,
          }),
        }),
        10_000,
      );

      if (!response.ok) {
        const error = await response.text();
        throw new IntegrationError('brevo.send_failed', error);
      }

      const result = await response.json();
      return {
        externalMessageId: result.messageId,
        sentAt: new Date(),
      };
    });
  }
}
```

### 4.4. Plantillas Críticas

**Mínimas para MVP (12 plantillas):**

1. `ambassador.welcome` - Bienvenida al programa.
2. `ambassador.email_verify` - Verificación de correo.
3. `ambassador.password_reset` - Reset de contraseña.
4. `ambassador.referral_registered` - Notificación al embajador (también vía WhatsApp).
5. `referral.confirmation` - Confirmación al referido tras registro.
6. `referral.followup_when_no_progress` - Seguimiento si no avanza en X días.
7. `reward.consolidation_started` - Inicio del período de 60 días.
8. `reward.delivery_confirmation` - Confirmación de entrega.
9. `reward.annulled` - Anulación por cancelación del referido.
10. `dispute.opened` - Aviso al embajador sobre disputa.
11. `arco.acknowledgment` - Acuse de solicitud ARCO.
12. `arco.resolution` - Resolución de solicitud ARCO.

**Adicionales para fase 2 (~10 plantillas más):**

- Notificaciones de inactividad.
- Resumen mensual al embajador.
- Notificaciones administrativas.
- Alertas a finanzas.

### 4.5. Variables y Personalización

Cada plantilla declara sus variables:

```typescript
// notification-templates/ambassador.welcome.ts
export const ambassadorWelcomeTemplate: NotificationTemplate = {
  code: 'ambassador.welcome',
  channel: 'email',
  variables: ['firstName', 'ambassadorCode', 'uniqueLink', 'qrCodeUrl', 'brandName'],
  subject: '¡Bienvenido al Programa Embajadores de {{brandName}}!',
  fromName: '{{brandName}} - Programa Embajadores',
  fromEmail: 'embajadores@{{brandDomain}}',
  html: `
    <html>
      <body>
        <h1>¡Bienvenido, {{firstName}}!</h1>
        <p>Tu código de embajador es: <strong>{{ambassadorCode}}</strong></p>
        <p>Tu enlace único: <a href="{{uniqueLink}}">{{uniqueLink}}</a></p>
        <img src="{{qrCodeUrl}}" alt="Tu QR" />
        ...
      </body>
    </html>
  `,
};
```

El renderer es simple (Handlebars o reemplazos de Mustache) para evitar dependencias pesadas.

### 4.6. Manejo de Bounces y Unsubscribes

Brevo permite webhook entrante para bounces y unsubscribes. Configurar:

```
URL: https://embajadores.dominio/api/v1/webhooks/brevo
Eventos: bounce, hard_bounce, unsubscribe
```

Al recibir webhook:

- **Bounce permanente (hard bounce):** marcar el correo como inválido en BD propia. No reintentar.
- **Bounce temporal:** ignorar (Brevo reintenta solo).
- **Unsubscribe:** marcar oposición a comunicaciones secundarias en perfil del usuario.

---

## 5 · Integración con Monetiza App (WhatsApp)

### 5.1. Sobre Monetiza App

Monetiza App es la decisión confirmada del marco para envío de WhatsApp Business. Antes de implementar, validar:

**Validación necesaria (similar a HubSpot):**

- Tipos de mensaje soportados (templated, free-form).
- Plantillas pre-aprobadas por WhatsApp Business.
- Rate limit.
- Costo por mensaje.
- Webhooks entrantes (estado de entrega, lecturas, respuestas).
- API documentation.

**Acción:** validar empíricamente antes de profundizar. Documentar en `/docs/integrations/monetiza-spec.md`.

### 5.2. Reglas de WhatsApp Business

WhatsApp Business tiene reglas estrictas:

**Mensajes templated (24h+ después del último contacto):**

- Solo plantillas pre-aprobadas por WhatsApp.
- Categorías: utility, marketing, authentication.
- Variables limitadas a tipos específicos.

**Mensajes free-form (dentro de ventana de 24h):**

- Solo en respuesta a mensaje del usuario en últimas 24h.
- Más flexibles.

**Implicación práctica:** todas nuestras notificaciones desde el sistema son **templated** (no hay ventana de 24h). Necesitamos plantillas pre-aprobadas para cada tipo.

### 5.3. Plantillas WhatsApp Necesarias

Plantillas pre-aprobadas a coordinar con Monetiza App:

1. `wa.ambassador.welcome` - Bienvenida con enlace único.
2. `wa.ambassador.referral_registered` - "Tu amigo X se registró".
3. `wa.ambassador.referral_progress` - Cambio de estado del referido.
4. `wa.ambassador.reward_consolidation_50` - Recordatorio día 50 del countdown.
5. `wa.ambassador.reward_consolidation_60` - Período completado.
6. `wa.ambassador.reward_delivered` - Recompensa entregada.
7. `wa.referral.confirmation` - "Recibimos tu solicitud, asesor te contactará".

**Categoría sugerida:** la mayoría son `utility` (notificaciones operativas), no `marketing`.

### 5.4. Implementación de MonetizaWhatsAppService

```typescript
// integrations/monetiza/monetiza-whatsapp.service.ts
class MonetizaWhatsAppService implements WhatsAppService {
  async sendTemplatedMessage(params: WaParams): Promise<WaResult> {
    return this.circuitBreaker.execute(async () => {
      const response = await this.withTimeout(
        fetch(`${this.baseUrl}/messages/template`, {
          method: 'POST',
          headers: {
            Authorization: `Bearer ${this.apiKey}`,
            'Content-Type': 'application/json',
            'X-Idempotency-Key': params.idempotencyKey,
          },
          body: JSON.stringify({
            to: this.formatPhone(params.recipientPhone),
            template: {
              name: params.templateCode,
              language: 'es',
              components: this.buildComponents(params.variables),
            },
          }),
        }),
        10_000,
      );

      if (!response.ok) {
        const error = await response.text();
        throw new IntegrationError('monetiza.send_failed', error);
      }

      const result = await response.json();
      return {
        externalMessageId: result.messageId,
        sentAt: new Date(),
      };
    });
  }

  private formatPhone(phone: string): string {
    // Formato E.164: +18095551234
    return phone.startsWith('+') ? phone : `+1${phone.replace(/\D/g, '')}`;
  }
}
```

### 5.5. Manejo de Errores Específicos

**Errores comunes y su tratamiento:**

| Error                  | Causa                             | Tratamiento                                 |
| ---------------------- | --------------------------------- | ------------------------------------------- |
| `INVALID_PHONE`        | Formato incorrecto del número     | No reintentar, marcar inválido              |
| `USER_NOT_ON_WHATSAPP` | El número no está en WhatsApp     | No reintentar, fallback a SMS o solo correo |
| `TEMPLATE_REJECTED`    | Plantilla no aprobada o bloqueada | Alertar admin urgente, no reintentar        |
| `RATE_LIMIT`           | Excedimos límite                  | Reintentar con backoff                      |
| `SERVICE_UNAVAILABLE`  | Caída temporal                    | Reintentar con backoff                      |

### 5.6. Webhooks de WhatsApp (Estado de Entrega)

Configurar webhook entrante:

```
URL: https://embajadores.dominio/api/v1/webhooks/monetiza
Eventos: message.sent, message.delivered, message.read, message.failed
```

Al recibir, actualizar tabla `notifications`:

- `delivered_at` cuando llega `message.delivered`.
- `read_at` cuando llega `message.read` (útil para analytics).
- `failed_at` con razón cuando llega `message.failed`.

### 5.7. Fallback Cuando WhatsApp Falla

Si después de 3 reintentos un WhatsApp no llega:

- Marcar como fallido en BD.
- Disparar email equivalente con la misma información.
- Alertar al admin si esto pasa repetidamente para detectar problemas sistémicos.

---

## 6 · Webhooks Entrantes · Patrones de Recepción

### 6.1. Estructura Estándar de Endpoint Webhook

```typescript
// modules/webhooks/webhooks.controller.ts
@Post('/webhooks/hubspot')
async handleHubSpotWebhook(req: Request, res: Response) {
  // 1. VALIDAR FIRMA
  const signature = req.headers['x-hubspot-signature'];
  if (!this.verifyHubSpotSignature(req.rawBody, signature)) {
    return res.status(401).send('Invalid signature');
  }

  // 2. RESPONDER 200 INMEDIATAMENTE
  res.status(200).send('OK');

  // 3. PROCESAR ASÍNCRONO
  // El webhook source espera respuesta rápida.
  // Procesamos después para no bloquear.
  setImmediate(async () => {
    try {
      await this.webhookProcessor.processHubSpotEvents(req.body);
    } catch (error) {
      logger.error('Webhook processing failed', { error });
      // No retornamos error al webhook source, ya respondimos 200
      // El error se maneja con alertas internas
    }
  });
}
```

### 6.2. Idempotencia de Webhooks

Cada webhook trae un `event_id` único. Verificamos antes de procesar:

```typescript
async processWebhookEvent(event: WebhookEvent) {
  // Verificar si ya procesamos este evento
  const existing = await this.repo.findProcessedEvent(event.eventId);
  if (existing) {
    logger.info('Event already processed, skipping', { eventId: event.eventId });
    return;
  }

  // Procesar
  await this.processEventLogic(event);

  // Marcar como procesado
  await this.repo.markEventAsProcessed(event.eventId, event);
}
```

Tabla auxiliar:

```sql
CREATE TABLE processed_webhook_events (
  id BIGSERIAL PRIMARY KEY,
  source VARCHAR(50) NOT NULL,
  event_id VARCHAR(255) NOT NULL,
  processed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  payload JSONB,
  UNIQUE(source, event_id)
);

CREATE INDEX idx_processed_webhooks ON processed_webhook_events(source, event_id);
```

Limpiar eventos de más de 30 días con job nocturno (no se necesitan eternamente).

### 6.3. Validación de Firma HMAC

Cada provider firma el body del webhook. Verificamos:

```typescript
verifyHubSpotSignature(rawBody: string, signature: string): boolean {
  const computed = crypto
    .createHmac('sha256', process.env.HUBSPOT_WEBHOOK_SECRET)
    .update(rawBody)
    .digest('hex');

  return crypto.timingSafeEqual(
    Buffer.from(signature),
    Buffer.from(computed)
  );
}
```

**Importante:** usar `timingSafeEqual` para evitar timing attacks.

---

## 7 · Circuit Breaker · Protección Contra Servicios Caídos

### 7.1. Por Qué se Necesita

Si HubSpot está caído, intentar llamarlo cada vez es:

- Costoso (cada call gasta tiempo).
- Inútil (todos van a fallar).
- Puede causar nuestro propio servicio se sature esperando timeouts.

### 7.2. Implementación Simple

```typescript
class CircuitBreaker {
  private state: 'closed' | 'open' | 'half-open' = 'closed';
  private failures = 0;
  private lastFailureTime: Date | null = null;

  constructor(
    private config: {
      failureThreshold: number;
      resetTimeout: number; // ms
    },
  ) {}

  async execute<T>(operation: () => Promise<T>): Promise<T> {
    if (this.state === 'open') {
      if (this.shouldAttemptReset()) {
        this.state = 'half-open';
      } else {
        throw new CircuitBreakerOpenError();
      }
    }

    try {
      const result = await operation();
      this.onSuccess();
      return result;
    } catch (error) {
      this.onFailure();
      throw error;
    }
  }

  private onSuccess() {
    this.failures = 0;
    this.state = 'closed';
  }

  private onFailure() {
    this.failures++;
    this.lastFailureTime = new Date();

    if (this.failures >= this.config.failureThreshold) {
      this.state = 'open';
      logger.warn('Circuit breaker opened', { failures: this.failures });
    }
  }

  private shouldAttemptReset(): boolean {
    if (!this.lastFailureTime) return false;
    return Date.now() - this.lastFailureTime.getTime() >= this.config.resetTimeout;
  }
}
```

### 7.3. Respuesta Cuando el Circuito Está Abierto

Cuando una integración tiene el circuito abierto:

- **HubSpot:** marcar el evento del outbox como pendiente, reintentar en próximo ciclo.
- **Brevo:** mismo tratamiento.
- **Monetiza:** mismo tratamiento.

El flujo de negocio NO se bloquea. La operación crítica se completó en BD propia. Las notificaciones se entregarán cuando el servicio se recupere.

---

## 8 · Manejo de Credenciales y Secrets

### 8.1. Variables de Entorno

```bash
# .env.production (NO commitear)

# HubSpot
HUBSPOT_API_KEY=xxx
HUBSPOT_PORTAL_ID=xxx
HUBSPOT_WEBHOOK_SECRET=xxx

# Brevo
BREVO_API_KEY=xxx
BREVO_WEBHOOK_SECRET=xxx

# Monetiza App
MONETIZA_API_KEY=xxx
MONETIZA_BASE_URL=xxx
MONETIZA_WEBHOOK_SECRET=xxx
```

### 8.2. Rotación de Credenciales

Procedimiento documentado para rotar cada credencial:

1. Generar nueva credencial en el provider.
2. Actualizar variable de entorno en Cloudways.
3. Redeploy.
4. Verificar que el sistema sigue operativo.
5. Revocar credencial anterior en el provider.

**Frecuencia recomendada:** cada 6 meses, o inmediatamente si hay sospecha de compromiso.

### 8.3. Nunca en Logs

Los logs NUNCA deben contener:

- API keys.
- Tokens.
- Webhook secrets.
- Información personal sensible (cédulas, etc.).

Implementar redactor de logs:

```typescript
const SENSITIVE_KEYS = ['api_key', 'token', 'password', 'secret', 'authorization'];

function redactLog(obj: any): any {
  if (typeof obj !== 'object' || obj === null) return obj;

  return Object.fromEntries(
    Object.entries(obj).map(([key, value]) => [
      key,
      SENSITIVE_KEYS.some((s) => key.toLowerCase().includes(s)) ? '[REDACTED]' : redactLog(value),
    ]),
  );
}
```

---

## 9 · Testing de Integraciones

### 9.1. Niveles de Test

| Nivel       | Tecnología             | Propósito                                |
| ----------- | ---------------------- | ---------------------------------------- |
| Unit        | Vitest + mocks         | Lógica de servicios sin red              |
| Integration | Vitest + nock/MSW      | Servicios mockeados HTTP                 |
| Contract    | Pact (futuro)          | Verificar contratos con providers        |
| E2E         | Playwright + sandboxes | Flujos reales contra ambientes de prueba |

### 9.2. Sandboxes Necesarias

Crear cuentas de prueba:

- **HubSpot:** cuenta de testing aislada de producción.
- **Brevo:** cuenta dedicada con dominio de testing.
- **Monetiza App:** ambiente sandbox si lo proveen.

### 9.3. Testing Manual de Webhooks

Para desarrollar localmente y probar webhooks entrantes, usar `ngrok`:

```bash
ngrok http 3001
# Usar la URL de ngrok como webhook destination en HubSpot/Brevo/Monetiza
```

---

## 10 · Monitoreo de Integraciones

### 10.1. Métricas a Trackear

**Por integración (HubSpot, Brevo, Monetiza):**

- Tasa de éxito (% de calls que retornan 2xx).
- Latencia P50, P95, P99.
- Tasa de errores por tipo (4xx vs 5xx).
- Estado del circuit breaker (closed/open/half-open).
- Cantidad de retries en outbox.

**Globales:**

- Eventos en outbox pendientes (alerta si >100).
- Eventos en outbox fallidos (alerta si >0 sin resolver).
- Webhooks entrantes recibidos por hora.

### 10.2. Alertas Críticas

Disparar alerta inmediata al admin cuando:

- Circuit breaker se abre (servicio externo caído).
- Más de 50 eventos de outbox fallidos sin procesar.
- Tasa de error de cualquier integración >10% en últimos 5 minutos.
- Webhook con firma inválida (posible intento de ataque).

Más detalle en AT07.

---

## 11 · Plan de Migración de Integraciones

Si en el futuro se necesita cambiar de proveedor (ej. HubSpot por Pipedrive):

1. Implementar nueva implementación de la interface (`PipedriveCrmService`).
2. Mantener ambas implementaciones funcionando en paralelo (feature flag).
3. Migrar contactos existentes de HubSpot a Pipedrive (script one-time).
4. Switch del feature flag para usar nueva implementación.
5. Verificar funcionamiento durante 1-2 semanas.
6. Decommissionar implementación anterior.

Esto es viable gracias a la capa de abstracción del principio 1.4.

---

## 12 · Decisiones Pendientes

| Tema                                        | Decisión pendiente             | Impacto                                     |
| ------------------------------------------- | ------------------------------ | ------------------------------------------- |
| Validación empírica de límites HubSpot Free | Crear cuenta y testear         | Bloquea diseño definitivo de sincronización |
| Capacidades reales de Monetiza App          | Validar con vendor             | Bloquea diseño de plantillas WhatsApp       |
| Plantillas WhatsApp aprobadas por Meta      | Coordinar con Monetiza         | Bloquea envíos en producción                |
| Plan Brevo (Free vs Starter)                | Decidir según volumen esperado | Impacta costos y límites                    |
| Aliados externos para bienes físicos        | Bandera B-04 del marco         | Impacta integración futura                  |

---

## 13 · Cómo Trabajar Este Documento con Claude Code

```
Contexto cargado:
- AT01_Vision_General_Arquitectura.md
- AT02_Modelo_Datos.md
- AT03_API_Backend_Endpoints.md
- AT05_Integraciones_Externas.md (este doc)

Tarea: implementar el módulo de integración con HubSpot.
Incluir: HubSpotCrmService con CrmService interface, circuit breaker,
mapper de propiedades, manejo de errores, tests unitarios con nock.
Stack: TypeScript, @hubspot/api-client, Vitest, nock.
```

---

**Fin de AT05 · Integraciones Externas**

_Próximo documento recomendado: AT06 · Seguridad, Autenticación y Cumplimiento Técnico._
