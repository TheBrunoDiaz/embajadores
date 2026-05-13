# AT03 · API Backend y Endpoints

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica de API REST  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documentos previos:** AT01 (Visión General), AT02 (Modelo de Datos)

---

## Propósito de Este Documento

Especificar todos los endpoints del backend Node.js que el frontend Next.js, los sistemas externos y los jobs internos consumen. Define contratos de entrada y salida, validaciones, códigos de error, paginación y autenticación por endpoint.

Este documento es la "guía oficial" para desarrollar y consumir la API. Cada vez que necesites implementar un endpoint nuevo o un componente que llame al backend, este documento es la fuente de verdad.

---

## 1 · Convenciones Generales de la API

### 1.1. Versionado

Todos los endpoints viven bajo el prefijo `/api/v1`. Esto permite migrar a `/api/v2` en el futuro sin romper clientes existentes.

### 1.2. Formato de Respuesta

**Respuesta exitosa estándar:**

```json
{
  "success": true,
  "data": { ... },
  "meta": {
    "request_id": "req_abc123",
    "timestamp": "2026-05-06T15:30:00Z"
  }
}
```

**Respuesta de error estándar:**

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "El correo electrónico es inválido",
    "details": {
      "field": "email",
      "constraint": "format"
    }
  },
  "meta": {
    "request_id": "req_abc123",
    "timestamp": "2026-05-06T15:30:00Z"
  }
}
```

**Respuesta paginada:**

```json
{
  "success": true,
  "data": [ ... ],
  "pagination": {
    "page": 1,
    "per_page": 20,
    "total": 145,
    "total_pages": 8,
    "has_next": true,
    "has_prev": false
  },
  "meta": { ... }
}
```

### 1.3. Códigos de Estado HTTP

| Código                    | Uso                                         |
| ------------------------- | ------------------------------------------- |
| 200 OK                    | GET, PUT, PATCH exitoso                     |
| 201 Created               | POST que crea recurso                       |
| 204 No Content            | DELETE exitoso                              |
| 400 Bad Request           | Error de validación                         |
| 401 Unauthorized          | Sin autenticación                           |
| 403 Forbidden             | Sin permisos                                |
| 404 Not Found             | Recurso no encontrado                       |
| 409 Conflict              | Conflicto de estado (ej. correo duplicado)  |
| 422 Unprocessable Entity  | Datos válidos pero violan reglas de negocio |
| 429 Too Many Requests     | Rate limit excedido                         |
| 500 Internal Server Error | Error inesperado del servidor               |
| 502 Bad Gateway           | Falla en integración externa                |
| 503 Service Unavailable   | Mantenimiento o sobrecarga                  |

### 1.4. Códigos de Error de Negocio

Lista no exhaustiva de códigos de error usados en `error.code`:

| Código                     | Significado                            |
| -------------------------- | -------------------------------------- |
| `VALIDATION_ERROR`         | Input inválido                         |
| `AUTHENTICATION_REQUIRED`  | Falta token de autenticación           |
| `INVALID_CREDENTIALS`      | Credenciales incorrectas               |
| `ACCOUNT_LOCKED`           | Cuenta bloqueada por intentos fallidos |
| `EMAIL_NOT_VERIFIED`       | Correo no verificado                   |
| `INSUFFICIENT_PERMISSIONS` | Rol no autorizado                      |
| `RESOURCE_NOT_FOUND`       | Recurso no existe                      |
| `RESOURCE_ALREADY_EXISTS`  | Conflicto con recurso existente        |
| `INELIGIBLE_USER`          | Usuario no cumple requisitos           |
| `INVALID_STATE_TRANSITION` | Transición de estado no permitida      |
| `EXPIRED_TOKEN`            | Token expirado                         |
| `RATE_LIMIT_EXCEEDED`      | Demasiadas requests                    |
| `EXTERNAL_SERVICE_ERROR`   | Falla en servicio externo              |
| `BUSINESS_RULE_VIOLATION`  | Regla de negocio impide la operación   |

### 1.5. Headers Estándar

**Request headers comunes:**

```
Content-Type: application/json
Authorization: Bearer {token}
X-Request-ID: req_abc123 (opcional, generado si no llega)
Accept-Language: es-DO
```

**Response headers comunes:**

```
Content-Type: application/json
X-Request-ID: req_abc123
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1715123456
```

### 1.6. Autenticación

Salvo endpoints públicos explícitamente marcados, todos requieren autenticación vía JWT en header `Authorization: Bearer {token}`. El token contiene:

```json
{
  "sub": "user_external_id_uuid",
  "email": "user@example.com",
  "role": "ambassador",
  "ambassador_id": "amb_external_id_uuid",
  "iat": 1715123456,
  "exp": 1715209856
}
```

**Duración del token:**

- Access token: 1 hora.
- Refresh token: 30 días, con rotación.

### 1.7. Rate Limiting

| Tipo de cliente       | Límite por minuto | Notas                |
| --------------------- | ----------------- | -------------------- |
| Anónimo (landing)     | 30 requests       | Por IP               |
| Autenticado embajador | 60 requests       | Por usuario          |
| Autenticado admin     | 120 requests      | Por usuario          |
| Webhook desde HubSpot | 200 requests      | Por IP de HubSpot    |
| Internal jobs         | Sin límite        | Por X-Internal-Token |

Implementación con Redis para tracking distribuido.

### 1.8. Idempotencia

Endpoints `POST` que crean recursos críticos (recompensas, registros) aceptan header `Idempotency-Key`. Si llega el mismo key dos veces en 24 horas, retorna la respuesta del primer intento sin crear duplicado.

### 1.9. Validación de Entrada

Toda validación se hace con **Zod** schemas. Errores de validación retornan 400 con detalle del campo problemático.

---

## 2 · Endpoints de Autenticación · `/api/v1/auth`

### 2.1. POST `/api/v1/auth/login`

**Descripción:** autentica usuario con email y contraseña.

**Acceso:** público.

**Request:**

```json
{
  "email": "victor@bdcg.com",
  "password": "password123",
  "totp_code": "123456"
}
```

**Response 200:**

```json
{
  "success": true,
  "data": {
    "access_token": "eyJhbGciOiJIUzI1NiIs...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIs...",
    "token_type": "Bearer",
    "expires_in": 3600,
    "user": {
      "external_id": "uuid",
      "email": "victor@bdcg.com",
      "full_name": "Victor Olivero",
      "role": "ambassador",
      "totp_enabled": true
    }
  }
}
```

**Errores:**

- `INVALID_CREDENTIALS` (401): credenciales incorrectas.
- `ACCOUNT_LOCKED` (403): cuenta bloqueada por intentos fallidos.
- `TOTP_REQUIRED` (401): contraseña correcta pero falta código 2FA.
- `INVALID_TOTP` (401): código 2FA inválido.

**Lógica:**

1. Buscar usuario por email.
2. Verificar `password_hash` con bcrypt.
3. Si `totp_enabled = true`, requerir y validar `totp_code`.
4. Si falla, incrementar `failed_login_attempts`. Si llega a 5, bloquear con `locked_until = now() + 15 min`.
5. Si exitoso, resetear contador y crear sesión.
6. Generar JWTs y devolver.

### 2.2. POST `/api/v1/auth/refresh`

**Descripción:** renueva access token usando refresh token.

**Acceso:** público (con refresh token).

**Request:**

```json
{
  "refresh_token": "eyJhbGciOiJIUzI1NiIs..."
}
```

**Response 200:** mismo formato que login.

### 2.3. POST `/api/v1/auth/logout`

**Descripción:** invalida sesión actual.

**Acceso:** autenticado.

**Response 204.**

### 2.4. POST `/api/v1/auth/forgot-password`

**Descripción:** solicita correo de recuperación de contraseña.

**Acceso:** público.

**Request:**

```json
{
  "email": "victor@bdcg.com"
}
```

**Response 200:** siempre éxito (no revela si el correo existe).

```json
{
  "success": true,
  "data": {
    "message": "Si el correo existe en nuestros sistemas, recibirás instrucciones."
  }
}
```

### 2.5. POST `/api/v1/auth/reset-password`

**Descripción:** restablece contraseña con token recibido por correo.

**Acceso:** público (con token).

**Request:**

```json
{
  "reset_token": "abc123def456...",
  "new_password": "NewPassword123!"
}
```

**Response 200.**

### 2.6. POST `/api/v1/auth/totp/setup`

**Descripción:** genera secret 2FA y QR para configurar autenticador.

**Acceso:** autenticado.

**Response 200:**

```json
{
  "success": true,
  "data": {
    "secret": "BASE32_ENCODED_SECRET",
    "qr_code_url": "data:image/png;base64,...",
    "backup_codes": ["12345678", "87654321", ...]
  }
}
```

### 2.7. POST `/api/v1/auth/totp/verify`

**Descripción:** verifica código 2FA y activa.

**Acceso:** autenticado.

**Request:**

```json
{
  "totp_code": "123456"
}
```

**Response 200:** confirma activación de 2FA.

### 2.8. POST `/api/v1/auth/totp/disable`

**Descripción:** desactiva 2FA (requiere contraseña).

**Acceso:** autenticado.

**Request:**

```json
{
  "password": "currentPassword"
}
```

---

## 3 · Endpoints de Embajador · `/api/v1/ambassadors`

### 3.1. POST `/api/v1/ambassadors/register`

**Descripción:** registra un cliente elegible como embajador.

**Acceso:** público (cliente debe estar en CRM como elegible).

**Request:**

```json
{
  "email": "cliente@example.com",
  "password": "Password123!",
  "full_name": "Juan Pérez",
  "document_id": "001-1234567-8",
  "phone": "+1 809 555 1234",
  "preferred_brand": "BDCG",
  "client_reference_id": "abc123",
  "terms_version": "1.0",
  "privacy_version": "1.0",
  "terms_accepted": true,
  "privacy_accepted": true
}
```

**Response 201:**

```json
{
  "success": true,
  "data": {
    "ambassador": {
      "external_id": "uuid",
      "ambassador_code": "EMB_BDCG_001050",
      "full_name": "Juan Pérez",
      "brand": "BDCG",
      "unique_link": "https://embajadores.bdcg.com/invitacion/u?id=EMB_BDCG_001050",
      "qr_code_url": "https://...",
      "status": "active",
      "primary_project": {
        "external_id": "uuid",
        "name": "Torre Horizonte"
      }
    },
    "access_token": "...",
    "refresh_token": "..."
  }
}
```

**Errores:**

- `RESOURCE_ALREADY_EXISTS` (409): correo ya registrado.
- `INELIGIBLE_USER` (422): cliente no cumple requisitos.
- `VALIDATION_ERROR` (400): datos inválidos.
- `BUSINESS_RULE_VIOLATION` (422): T&C no aceptados.

**Lógica:**

1. Validar inputs con Zod.
2. Verificar checkboxes de T&C aceptados.
3. Buscar cliente en CRM por `client_reference_id` y `document_id`.
4. Verificar elegibilidad: contrato firmado o entrega completada.
5. Crear `users` con rol `ambassador`.
6. Crear `ambassadors` con código generado.
7. Generar `unique_link` y QR.
8. Capturar `enrollment_signature_data` con IP, user agent, versiones de T&C.
9. Crear `audit_log` de tipo `ambassador_registered`.
10. Encolar notificaciones de bienvenida (email + WhatsApp).
11. Retornar tokens y datos.

### 3.2. GET `/api/v1/ambassadors/me`

**Descripción:** obtiene perfil del embajador autenticado.

**Acceso:** autenticado, rol `ambassador`.

**Response 200:**

```json
{
  "success": true,
  "data": {
    "ambassador": {
      "external_id": "uuid",
      "ambassador_code": "EMB_BDCG_001050",
      "full_name": "Juan Pérez",
      "email": "juan@example.com",
      "phone": "+1 809 555 1234",
      "brand": "BDCG",
      "unique_link": "https://...",
      "qr_code_url": "https://...",
      "status": "active",
      "primary_project": {
        "external_id": "uuid",
        "name": "Torre Horizonte",
        "segment": "middle"
      },
      "stats": {
        "total_clicks": 12,
        "total_referrals": 3,
        "total_closed_referrals": 1,
        "total_rewards_earned_usd": 2000.0,
        "influence_wall_count": 2
      },
      "totp_enabled": false,
      "created_at": "2026-01-15T10:30:00Z"
    }
  }
}
```

### 3.3. PATCH `/api/v1/ambassadors/me`

**Descripción:** actualiza datos editables del embajador.

**Acceso:** autenticado, rol `ambassador`.

**Request:**

```json
{
  "phone": "+1 809 555 9999",
  "preferred_contact_time": "morning"
}
```

**Response 200.**

**Notas:** solo campos editables. No se puede cambiar `email` (usar flujo separado), `document_id`, `ambassador_code`, `brand`.

### 3.4. GET `/api/v1/ambassadors/me/dashboard`

**Descripción:** datos consolidados del dashboard del embajador.

**Acceso:** autenticado, rol `ambassador`.

**Response 200:**

```json
{
  "success": true,
  "data": {
    "summary": {
      "total_clicks": 12,
      "total_clicks_last_30d": 8,
      "total_referrals": 3,
      "total_active_referrals": 2,
      "total_closed_referrals": 1
    },
    "rewards": {
      "in_consolidation": [
        {
          "external_id": "uuid",
          "referral_name": "Carlos P.",
          "amount_usd": 2000,
          "consolidation_ends_at": "2026-07-05T00:00:00Z",
          "days_remaining": 45
        }
      ],
      "ready_for_delivery": [],
      "delivered_total_usd": 4500,
      "annulled_count": 1
    },
    "influence_wall": {
      "count": 2,
      "rank_percentile": 15
    },
    "next_actions": [
      {
        "type": "share_link",
        "label": "Comparte tu enlace con un amigo nuevo"
      }
    ]
  }
}
```

### 3.5. GET `/api/v1/ambassadors/me/referrals`

**Descripción:** lista paginada de referidos del embajador.

**Acceso:** autenticado, rol `ambassador`.

**Query params:**

- `status`: filtrar por estado (opcional).
- `page`: número de página, default 1.
- `per_page`: items por página, default 20, max 50.

**Response 200:**

```json
{
  "success": true,
  "data": [
    {
      "external_id": "uuid",
      "first_name": "Carlos",
      "last_name_initial": "P.",
      "status": "appointment_set",
      "status_display": "Cita agendada",
      "project_name": "Torre Horizonte",
      "last_status_change": "2026-04-15T14:00:00Z",
      "reward_status": null
    },
    {
      "external_id": "uuid",
      "first_name": "María",
      "last_name_initial": "G.",
      "status": "contract_signed",
      "status_display": "Contrato firmado",
      "project_name": "Torre Horizonte",
      "last_status_change": "2026-05-06T11:00:00Z",
      "reward_status": "in_consolidation",
      "reward_consolidation_days_remaining": 45,
      "reward_amount_usd": 2000
    }
  ],
  "pagination": { ... }
}
```

**Notas importantes:**

- El embajador NO ve `email`, `phone`, `document_id` del referido (Marco A.6).
- `last_name_initial` muestra solo la primera letra del apellido (variante adicional de privacidad).

### 3.6. GET `/api/v1/ambassadors/me/rewards`

**Descripción:** lista de recompensas del embajador.

**Acceso:** autenticado, rol `ambassador`.

**Query params:**

- `status`: filtrar por estado.
- `page`, `per_page`.

**Response 200:**

```json
{
  "success": true,
  "data": [
    {
      "external_id": "uuid",
      "referral_first_name": "María",
      "amount_usd": 2000,
      "amount_dop_at_delivery": null,
      "reward_type": "credit_note",
      "status": "in_consolidation",
      "consolidation_ends_at": "2026-07-05T00:00:00Z",
      "delivered_at": null
    }
  ],
  "pagination": { ... }
}
```

### 3.7. POST `/api/v1/ambassadors/me/rewards/{reward_id}/accumulate`

**Descripción:** marca recompensa para acumulación.

**Acceso:** autenticado, rol `ambassador`.

**Response 200:** confirma marcado.

### 3.8. POST `/api/v1/ambassadors/me/rewards/{reward_id}/acknowledge`

**Descripción:** firma digital de acuse de recibo.

**Acceso:** autenticado, rol `ambassador`.

**Request:**

```json
{
  "confirm": true,
  "signature_text": "Confirmo haber recibido la recompensa..."
}
```

**Response 200:** registra acuse con IP, timestamp, dispositivo.

### 3.9. GET `/api/v1/ambassadors/me/materials`

**Descripción:** lista materiales del banco aprobado.

**Acceso:** autenticado, rol `ambassador`.

**Query params:**

- `category`: renders, videos, flyers, templates, brochures.
- `project_id`: filtrar por proyecto.

**Response 200:**

```json
{
  "success": true,
  "data": [
    {
      "external_id": "uuid",
      "title": "Torre Horizonte - Render Fachada",
      "description": "Render frontal del proyecto",
      "category": "renders",
      "file_url": "https://...",
      "thumbnail_url": "https://...",
      "file_type": "image/jpeg"
    }
  ]
}
```

### 3.10. POST `/api/v1/ambassadors/me/share/whatsapp`

**Descripción:** registra que el embajador compartió por WhatsApp (para analytics).

**Acceso:** autenticado, rol `ambassador`.

**Request:**

```json
{
  "channel": "whatsapp",
  "template_used": "default"
}
```

**Response 200.**

### 3.11. POST `/api/v1/ambassadors/me/optout`

**Descripción:** solicita baja del programa.

**Acceso:** autenticado, rol `ambassador`.

**Request:**

```json
{
  "reason": "No tengo tiempo para participar",
  "confirm": true
}
```

**Response 200:** marca embajador como `opted_out`. Pendientes pasan a evaluación administrativa.

---

## 4 · Endpoints Públicos de Referido · `/api/v1/referrals`

### 4.1. GET `/api/v1/referrals/landing/:ambassador_code`

**Descripción:** obtiene datos para renderizar la landing personalizada.

**Acceso:** público.

**Response 200:**

```json
{
  "success": true,
  "data": {
    "ambassador": {
      "first_name": "Juan",
      "ambassador_code": "EMB_BDCG_001050"
    },
    "brand": {
      "code": "BDCG",
      "display_name": "Blue Diamond Construction Group",
      "primary_color": "#0066CC",
      "logo_url": "https://..."
    },
    "primary_project": {
      "external_id": "uuid",
      "name": "Torre Horizonte",
      "segment": "middle",
      "city": "Santo Domingo",
      "description": "...",
      "renders": ["https://..."]
    },
    "referral_benefit": {
      "type": "ac_preinstalled",
      "display_text": "Aires acondicionados pre-instalados"
    },
    "disclaimers": {
      "bono_vivienda": "Los beneficios estatales como Bono Vivienda y CONFOTUR..."
    },
    "consent_version": "1.0",
    "visibility_consent_version": "1.0"
  }
}
```

**Lógica:**

1. Buscar embajador por `ambassador_code`.
2. Verificar que esté activo (no suspendido).
3. Si está suspendido, retornar landing genérica sin atribución.
4. Registrar clic en `link_clicks`.
5. Retornar datos de la marca, proyecto y consentimientos.

### 4.2. POST `/api/v1/referrals/register`

**Descripción:** registra un nuevo referido.

**Acceso:** público.

**Request:**

```json
{
  "ambassador_code": "EMB_BDCG_001050",
  "full_name": "Carlos Pérez",
  "document_id": "002-3456789-1",
  "email": "carlos@example.com",
  "phone": "+1 809 555 4321",
  "project_id": "uuid",
  "preferred_contact_time": "morning",
  "consent_version": "1.0",
  "visibility_consent_version": "1.0",
  "consent_data_processing": true,
  "consent_visibility_to_ambassador": true,
  "click_tracking_id": "click_uuid"
}
```

**Response 201:**

```json
{
  "success": true,
  "data": {
    "referral": {
      "external_id": "uuid",
      "status": "attributed_active",
      "next_steps": "Un asesor te contactará en las próximas 24-48 horas hábiles."
    },
    "ambassador_first_name": "Juan"
  }
}
```

**Errores:**

- `VALIDATION_ERROR` (400): datos inválidos.
- `BUSINESS_RULE_VIOLATION` (422): consentimientos no aceptados.
- `RESOURCE_ALREADY_EXISTS` (409): referido ya registrado.

**Lógica completa:**

1. Validar inputs con Zod (incluyendo formato de cédula RD).
2. Verificar que ambos checkboxes de consentimiento están marcados.
3. Verificar que el embajador existe y está activo.
4. **Validaciones antifraude (Marco A.4):**
   - ¿Misma IP con múltiples registros recientes?
   - ¿Mismo apellido que el embajador?
   - ¿Mismo dominio de correo desechable?
   - Si alguna alerta, marcar `pending_review`.
5. **Verificación de duplicados:** buscar por email y cédula.
6. **Verificación de lead frío (Marco A.2):** si existe en HubSpot como lead inactivo de menos de 90 días, prevalece origen original.
7. **Verificación de campaña pagada (Marco A.2):** si llegó por campaña, prevalece la campaña.
8. **Detección de múltiples toques:** si la persona ya hizo clic en otros enlaces de embajadores, presentar pantalla de elección (no en este endpoint, en uno separado).
9. Crear `referrals` con datos.
10. Registrar `referral_status_history` con estado inicial.
11. Capturar `registration_signature_data`.
12. Encolar `outbox_event` para sincronizar con HubSpot.
13. Encolar notificación a embajador (WhatsApp).
14. Encolar correo de confirmación al referido.
15. Crear `audit_log`.

### 4.3. POST `/api/v1/referrals/multi-touch-resolve`

**Descripción:** cuando un referido tiene clics en múltiples embajadores, decide cuál lo refirió.

**Acceso:** público (con token de sesión temporal).

**Request:**

```json
{
  "session_id": "temp_session_id",
  "selected_ambassador_code": "EMB_BDCG_001050"
}
```

**Response 200:** procede al registro normal con la atribución elegida.

### 4.4. GET `/api/v1/referrals/multi-touch-options`

**Descripción:** obtiene la lista de embajadores cuyos enlaces tocó este referido.

**Acceso:** público (con session token).

**Response 200:**

```json
{
  "success": true,
  "data": {
    "options": [
      {
        "ambassador_code": "EMB_BDCG_001050",
        "ambassador_first_name": "Juan",
        "project_name": "Torre Horizonte",
        "first_click_at": "2026-04-15T14:00:00Z"
      },
      {
        "ambassador_code": "EMB_BDCG_001076",
        "ambassador_first_name": "María",
        "project_name": "Vista Mar",
        "first_click_at": "2026-04-20T10:00:00Z"
      }
    ]
  }
}
```

---

## 5 · Endpoints Administrativos · `/api/v1/admin`

Todos requieren rol `administrator`, `committee` o `management` según matriz de permisos (AT06).

### 5.1. GET `/api/v1/admin/dashboard`

**Descripción:** dashboard ejecutivo del programa.

**Acceso:** rol admin/committee/management.

**Response 200:**

```json
{
  "success": true,
  "data": {
    "current_metrics": {
      "active_ambassadors": 234,
      "active_referrals": 89,
      "monthly_closed_referrals": 12,
      "monthly_rewards_total_usd": 24000,
      "rewards_in_consolidation_total_usd": 18000
    },
    "alerts": {
      "fraud_alerts_pending": 3,
      "approvals_pending": 5,
      "disputes_open": 1,
      "investigations_open": 2,
      "arco_pending": 0
    },
    "trends": {
      "referrals_growth_30d_percent": 15,
      "closure_rate_percent": 8.5,
      "average_close_time_days": 45
    }
  }
}
```

### 5.2. GET `/api/v1/admin/approvals/pending`

**Descripción:** lista de cierres pendientes de aprobación.

**Acceso:** rol admin/committee.

**Response 200:** lista paginada de cierres con detalles para revisión.

### 5.3. GET `/api/v1/admin/approvals/:reward_id`

**Descripción:** detalle completo de un cierre para revisión.

**Acceso:** rol admin/committee.

**Response 200:** detalle con trazabilidad, alertas, datos del embajador y referido.

### 5.4. POST `/api/v1/admin/approvals/:reward_id/approve`

**Descripción:** aprueba el cierre y inicia consolidación.

**Acceso:** rol admin (si monto < umbral) o committee (si supera umbral).

**Request:**

```json
{
  "approval_notes": "Cierre validado, sin alertas",
  "modify_amount": null
}
```

**Response 200:** estado pasa a `in_consolidation`.

**Lógica:**

1. Verificar permisos según monto y umbral configurado.
2. Validar que recompensa esté en estado `pending_approval` o `pending_committee`.
3. Calcular `consolidation_ends_at = contract_signed_at + 60 días`.
4. Cambiar estado a `in_consolidation`.
5. Crear `audit_log`.
6. Encolar notificación al embajador.

### 5.5. POST `/api/v1/admin/approvals/:reward_id/escalate`

**Descripción:** escala al comité.

**Acceso:** rol admin.

**Request:**

```json
{
  "reason": "Monto supera umbral autónomo",
  "notes": "..."
}
```

**Response 200:** estado pasa a `pending_committee`.

### 5.6. POST `/api/v1/admin/approvals/:reward_id/reject`

**Descripción:** rechaza el cierre.

**Acceso:** rol admin/committee según monto.

**Request:**

```json
{
  "reason": "Detectada colusión con referido",
  "notify_ambassador": true,
  "open_investigation": true
}
```

**Response 200.**

### 5.7. GET `/api/v1/admin/ambassadors`

**Descripción:** lista paginada de embajadores con filtros.

**Acceso:** rol admin/committee/management.

**Query params:**

- `status`, `brand`, `search`, `page`, `per_page`.

**Response 200:** lista de embajadores.

### 5.8. GET `/api/v1/admin/ambassadors/:ambassador_id`

**Descripción:** detalle completo de un embajador para administradores.

**Acceso:** rol admin/committee/management.

**Response 200:** datos completos incluyendo logs, historial, alertas, etc.

### 5.9. POST `/api/v1/admin/ambassadors/:ambassador_id/suspend`

**Descripción:** suspende a un embajador.

**Acceso:** rol committee/management.

**Request:**

```json
{
  "suspension_type": "permanent",
  "reason": "Colusión confirmada en investigación INV-2026-005",
  "investigation_id": "uuid",
  "notify": true
}
```

**Response 200.**

### 5.10. POST `/api/v1/admin/ambassadors/:ambassador_id/restore`

**Descripción:** restablece embajador suspendido (post-apelación favorable).

**Acceso:** rol management.

### 5.11. GET `/api/v1/admin/disputes`

**Descripción:** lista de disputas.

**Acceso:** rol admin/committee.

### 5.12. POST `/api/v1/admin/disputes/:dispute_id/resolve`

**Descripción:** resuelve disputa.

**Acceso:** rol admin (si no requiere comité) o committee.

**Request:**

```json
{
  "winner_ambassador_id": "uuid",
  "justification": "Evidencia digital muestra primer clic 3 días antes",
  "method": "admin_decision"
}
```

### 5.13. GET `/api/v1/admin/investigations`

**Descripción:** lista investigaciones activas.

### 5.14. POST `/api/v1/admin/investigations`

**Descripción:** abre investigación manual.

**Request:**

```json
{
  "ambassador_id": "uuid",
  "trigger_type": "asesor_report",
  "severity": "level_2_pattern",
  "details": "Asesor reportó comportamiento sospechoso en cierre"
}
```

### 5.15. POST `/api/v1/admin/investigations/:investigation_id/resolve`

**Descripción:** cierra investigación con decisión.

**Acceso:** rol committee.

### 5.16. POST `/api/v1/admin/appeals/:case_id/decide`

**Descripción:** decide apelación.

**Acceso:** rol management exclusivamente.

### 5.17. GET `/api/v1/admin/arco`

**Descripción:** lista solicitudes ARCO.

**Acceso:** rol admin con permiso de privacidad.

### 5.18. POST `/api/v1/admin/arco/:case_id/process`

**Descripción:** procesa solicitud ARCO.

**Request:**

```json
{
  "action": "execute_cancellation",
  "scope": "full",
  "notes": "..."
}
```

### 5.19. GET `/api/v1/admin/config`

**Descripción:** lee configuración del programa.

**Acceso:** rol admin/management.

### 5.20. PUT `/api/v1/admin/config/:key`

**Descripción:** actualiza valor de configuración.

**Acceso:** rol admin (algunos keys requieren management).

**Request:**

```json
{
  "value": 90,
  "notes": "Cambio de período de consolidación a 90 días por decisión del comité"
}
```

### 5.21. GET `/api/v1/admin/audit-logs`

**Descripción:** consulta logs de auditoría.

**Query params:**

- `event_type`, `actor_id`, `target_entity_type`, `from`, `to`, `page`, `per_page`.

### 5.22. GET `/api/v1/admin/reports/monthly`

**Descripción:** reporte mensual ejecutivo.

**Query params:**

- `month`, `year`, `brand`.

**Response 200:** datos consolidados para reporte a alta gerencia.

---

## 6 · Endpoints Públicos · `/api/v1/public`

### 6.1. POST `/api/v1/public/arco/submit`

**Descripción:** envía solicitud ARCO sin autenticación.

**Acceso:** público.

**Request:**

```json
{
  "requester_full_name": "Carlos Pérez",
  "requester_document_id": "001-1234567-8",
  "requester_email": "carlos@example.com",
  "requester_type": "referral",
  "rights_requested": ["cancellation"],
  "request_details": "Quiero que eliminen mis datos del programa.",
  "identity_proof_base64": "..."
}
```

**Response 201:**

```json
{
  "success": true,
  "data": {
    "case_number": "ARCO-2026-001",
    "deadline": "2026-05-27T00:00:00Z"
  }
}
```

### 6.2. GET `/api/v1/public/arco/status/:case_number`

**Descripción:** consulta estado de solicitud ARCO con validación de identidad.

**Request:** requiere email + documento.

---

## 7 · Endpoints de Webhooks Internos

### 7.1. POST `/api/v1/webhooks/hubspot`

**Descripción:** recibe webhooks de HubSpot.

**Acceso:** público con validación HMAC.

**Headers:** `X-HubSpot-Signature` validado.

**Lógica:** procesa eventos de cambio de estado de leads y los aplica a la BD propia.

### 7.2. POST `/api/v1/webhooks/internal/sync-trigger`

**Descripción:** dispara sincronización manual con HubSpot (admin).

**Acceso:** rol admin con header de seguridad adicional.

---

## 8 · Estructura de Validación con Zod

Cada endpoint tiene su schema de validación. Ejemplo para registro de embajador:

```typescript
// ambassador.validator.ts
import { z } from 'zod';

export const registerAmbassadorSchema = z.object({
  email: z.string().email().toLowerCase(),
  password: z
    .string()
    .min(8)
    .max(128)
    .regex(/[A-Z]/, 'Debe contener mayúscula')
    .regex(/[a-z]/, 'Debe contener minúscula')
    .regex(/[0-9]/, 'Debe contener número'),
  full_name: z.string().min(3).max(500),
  document_id: z.string().regex(/^\d{3}-\d{7}-\d$/, 'Formato de cédula RD inválido'),
  phone: z.string().regex(/^\+?[\d\s-]{8,20}$/, 'Teléfono inválido'),
  preferred_brand: z.enum(['BDCG', 'BDREX']),
  client_reference_id: z.string().min(1),
  terms_version: z.string(),
  privacy_version: z.string(),
  terms_accepted: z.literal(true, {
    errorMap: () => ({ message: 'Debe aceptar los Términos y Condiciones' }),
  }),
  privacy_accepted: z.literal(true, {
    errorMap: () => ({ message: 'Debe aceptar la Política de Privacidad' }),
  }),
});

export type RegisterAmbassadorInput = z.infer<typeof registerAmbassadorSchema>;
```

---

## 9 · Manejo de Errores

### 9.1. Middleware Global de Errores

```typescript
// shared/middleware/error-handler.ts
export const errorHandler = (err, req, res, next) => {
  const requestId = req.headers['x-request-id'] || generateRequestId();

  if (err instanceof ZodError) {
    return res.status(400).json({
      success: false,
      error: {
        code: 'VALIDATION_ERROR',
        message: 'Datos de entrada inválidos',
        details: err.errors,
      },
      meta: { request_id: requestId, timestamp: new Date() },
    });
  }

  if (err instanceof BusinessRuleError) {
    return res.status(422).json({
      success: false,
      error: {
        code: err.code,
        message: err.message,
        details: err.details,
      },
      meta: { request_id: requestId, timestamp: new Date() },
    });
  }

  // Log error completo internamente
  logger.error('Unhandled error', { error: err, requestId, url: req.url });

  // Respuesta genérica al cliente
  return res.status(500).json({
    success: false,
    error: {
      code: 'INTERNAL_ERROR',
      message: 'Ocurrió un error inesperado. Si persiste, contacta soporte.',
    },
    meta: { request_id: requestId, timestamp: new Date() },
  });
};
```

### 9.2. Clases de Error Personalizadas

```typescript
// shared/errors.ts
export class BusinessRuleError extends Error {
  constructor(
    public code: string,
    message: string,
    public details?: any,
  ) {
    super(message);
  }
}

export class ResourceNotFoundError extends BusinessRuleError {
  constructor(resource: string) {
    super('RESOURCE_NOT_FOUND', `${resource} no encontrado`);
  }
}

export class UnauthorizedError extends Error {
  constructor(message = 'No autorizado') {
    super(message);
  }
}

// ... más clases según necesidad
```

---

## 10 · Documentación con OpenAPI

Se recomienda mantener especificación OpenAPI 3.0 (`/docs/api/openapi.yaml`) generada automáticamente o mantenida manualmente. Esto permite:

- Documentación interactiva con Swagger UI.
- Generación de clientes en distintos lenguajes.
- Tests automatizados de contratos.

Implementación con `zod-to-openapi` para generar OpenAPI desde los schemas de Zod.

---

## 11 · Testing de Endpoints

Cada endpoint debe tener:

- **Unit tests** del controller y service (con mocks).
- **Integration tests** que prueban flujo completo contra BD de test.
- **End-to-end tests** críticos con Playwright contra ambiente de staging.

Cobertura objetivo: 70% en MVP, 85% en fase 2.

---

## 12 · Cómo Trabajar Este Documento con Claude Code

Cuando vayas a implementar un endpoint específico:

```
Contexto cargado:
- AT01_Vision_General_Arquitectura.md
- AT02_Modelo_Datos.md
- AT03_API_Backend_Endpoints.md (este doc)
- [Journey relacionado al endpoint]

Tarea: implementar el endpoint POST /api/v1/ambassadors/register
Incluir: validator (Zod), controller, service, repository, audit log,
notificaciones encoladas, manejo de errores, tests unitarios.
Stack: TypeScript, Express, Prisma.
```

---

**Fin de AT03 · API Backend y Endpoints**

_Próximo documento recomendado: AT04 · Frontend, Portales y UX Técnica._
