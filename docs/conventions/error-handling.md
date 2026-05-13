# Manejo de Errores — Programa Embajadores

---

## Jerarquía de Clases de Error

```
Error (nativo)
└── AppError                    ← base de todos los errores de la app
    ├── NotFoundError           → 404
    ├── ValidationError         → 400
    ├── AuthError               → 401
    ├── ForbiddenError          → 403
    ├── ConflictError           → 409
    ├── IntegrationError        → 502  (fallo de servicio externo)
    └── InternalError           → 500  (error inesperado)
```

Cada clase tiene `statusCode` HTTP asociado, `code` de máquina (string), y `message` legible.

```typescript
// Uso típico
throw new NotFoundError('Ambassador', ambassadorId);
// → { status: 404, code: 'NOT_FOUND', message: 'Ambassador abc123 not found' }

throw new ValidationError('Invalid referral data', zodError.issues);
// → { status: 400, code: 'VALIDATION_ERROR', message: '...', details: [...] }

throw new IntegrationError('HubSpot', 'create-contact', originalError);
// → { status: 502, code: 'INTEGRATION_ERROR', message: 'HubSpot create-contact failed' }
```

---

## Dónde Atrapar Errores

**Regla:** dejar que los errores suban hasta el boundary correcto. No atrapar dentro de servicios salvo que se pueda recuperar o enriquecer el error con contexto.

| Layer               | Boundary                  | Acción                                                    |
| ------------------- | ------------------------- | --------------------------------------------------------- |
| API (Express)       | `errorHandler` middleware | Mapear `AppError` → respuesta JSON; loggear con contexto  |
| Frontend            | `ErrorBoundary` React     | Mostrar UI de error; reportar a logs                      |
| Outbox worker       | Handler del job           | Reintentar o mover a DLQ; loggear                         |
| Integración externa | Adaptador del servicio    | Convertir error externo → `IntegrationError`; dejar subir |

---

## Propagación de Causa (`error.cause`)

Usar `{ cause: originalError }` en Node 16+ para preservar el stack trace original:

```typescript
try {
  await hubspotClient.createContact(data);
} catch (err) {
  throw new IntegrationError('HubSpot', 'create-contact', { cause: err });
}
```

---

## Lo Que Nunca Se Hace

```typescript
// ✗ Atrapar y silenciar
try {
  await riskyOperation();
} catch (_e) {}

// ✗ Lanzar strings
throw 'Something went wrong';

// ✗ Loggear console.error en producción
console.error('Failed:', err);

// ✗ Retornar null para indicar error (excepto en findXxx que devuelve null si no existe)
if (error) return null;
```

---

## errorHandler Middleware (Express)

El middleware centralizado en `apps/api/src/middleware/error-handler.ts` (SP04):

1. Si `err` es `AppError`: usar su `statusCode` y serializar con `err.toJSON()`.
2. Si `err` es `ZodError`: convertir a `ValidationError` y procesar igual.
3. Cualquier otro error: loggear completo con Pino (incluyendo stack), responder con `500` genérico sin exponer detalles internos al cliente.
4. En todos los casos: incluir `requestId` en la respuesta (trazabilidad).

---

## Errores de Integración

Los adaptadores de servicios externos (HubSpot, Brevo, Monetiza) siempre:

1. Capturan errores del SDK externo.
2. Los envuelven en `IntegrationError` con el nombre del servicio y la operación.
3. Dejan que `IntegrationError` suba al outbox worker o al handler de ruta.
4. El outbox worker decide si reintentar (errores transitorios) o mover a DLQ (errores permanentes).

```typescript
// En HubSpotAdapter.createContact()
try {
  return await this.client.crm.contacts.basicApi.create(properties);
} catch (err) {
  // ASSUMED [VD-018] — HubSpot mock en dev; error real solo en SP08+
  throw new IntegrationError('HubSpot', 'createContact', { cause: err });
}
```
