# AT02 · Modelo de Datos y Base de Datos

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica de persistencia  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documento técnico previo:** AT01 · Visión General de la Arquitectura

---

## Propósito de Este Documento

Especificar la estructura completa de la base de datos PostgreSQL: tablas, campos, relaciones, índices, restricciones, enumeraciones y migraciones iniciales. Este es el documento más prescriptivo de toda la arquitectura técnica, porque cambios al modelo de datos después de tener datos en producción son costosos y arriesgados.

El modelo está alineado con todas las decisiones del marco teórico v1.0 y de los 10 journeys.

---

## 1 · Principios del Modelo de Datos

### 1.1. Normalización Pragmática

Tercera forma normal donde tenga sentido. JSON columns donde la flexibilidad es valiosa (configuración, metadatos contextuales de logs). NO hay duplicación significativa de datos.

### 1.2. Soft Delete por Defecto

Las entidades importantes no se borran físicamente. Se marcan con `deleted_at` (timestamp). Esto permite auditoría, recuperación accidental, y cumplimiento de obligaciones de conservación. Excepción: las solicitudes ARCO de cancelación pueden requerir eliminación física (decisión por entidad).

### 1.3. Timestamps Estándar

Toda tabla tiene como mínimo:

- `created_at` (timestamp con timezone, default now()).
- `updated_at` (timestamp con timezone, actualizado vía trigger).
- `deleted_at` (timestamp con timezone, nullable).

### 1.4. UUIDs como IDs Externos

Todas las tablas tienen:

- `id` interno (BIGSERIAL) para joins eficientes.
- `external_id` (UUID) como identificador público que se expone en URLs y APIs.

Razón: los UUIDs no revelan información sobre el volumen del sistema y son seguros de exponer públicamente.

### 1.5. Multi-Marca Nativo

Las tablas relevantes (ambassadors, referrals, projects, rewards) tienen campo `brand` desde el inicio. Toda query de negocio filtra por marca cuando aplique.

### 1.6. Auditoría Granular

Operaciones críticas (creación de embajador, cierre, sanción, entrega de recompensa, ARCO) se registran en `audit_logs` con detalle suficiente para reconstruir el evento legalmente.

---

## 2 · Tipos Enumerados (ENUMs)

PostgreSQL soporta tipos enum nativos. Los siguientes enums se definen al inicio:

```sql
-- Marcas del programa
CREATE TYPE brand_enum AS ENUM ('BDCG', 'BDREX');

-- Estados del embajador
CREATE TYPE ambassador_status AS ENUM (
  'active',           -- Operando normalmente
  'inactive',         -- Sin actividad por 30+ días
  'suspended_temp',   -- Suspendido temporalmente (sanción leve)
  'suspended_perm',   -- Suspendido definitivamente
  'opted_out',        -- Renuncia voluntaria
  'lost_eligibility'  -- Perdió condición de cliente
);

-- Estados del referido
CREATE TYPE referral_status AS ENUM (
  'pending_review',     -- Pendiente revisión administrativa
  'attributed_active',  -- Atribuido y en pipeline
  'contacted',          -- Contactado por asesor
  'appointment_set',    -- Cita agendada
  'visit_done',         -- Visita realizada
  'reservation_signed', -- Reserva firmada
  'contract_signed',    -- Contrato firmado
  'cancelled',          -- Cancelado
  'expired'             -- Expirado por inactividad
);

-- Tipos de recompensa
CREATE TYPE reward_type AS ENUM (
  'credit_note',        -- Nota de crédito al estado de cuenta
  'installment_discount', -- Descuento en cuotas
  'physical_good'       -- Bien físico
);

-- Estados de la recompensa
CREATE TYPE reward_status AS ENUM (
  'pending_approval',   -- Cierre detectado, pendiente aprobación
  'pending_committee',  -- Escalado al comité
  'in_consolidation',   -- 60 días corriendo
  'frozen',             -- Congelada por disputa o investigación
  'ready_for_delivery', -- 60 días completados
  'accumulated',        -- Acumulada por solicitud del embajador
  'in_delivery',        -- En proceso de entrega
  'delivered',          -- Entregada
  'closed',             -- Acuse firmado, caso cerrado
  'annulled',           -- Anulada por cancelación durante consolidación
  'reverted'            -- Revertida post-entrega por fraude
);

-- Segmentos de proyecto
CREATE TYPE project_segment AS ENUM (
  'affordable',  -- Vivienda asequible
  'middle',      -- Intermedio
  'premium'      -- Lujo
);

-- Tipos de evento auditable
CREATE TYPE audit_event_type AS ENUM (
  'ambassador_registered',
  'ambassador_suspended',
  'ambassador_restored',
  'referral_registered',
  'referral_status_changed',
  'reward_approved',
  'reward_consolidated',
  'reward_delivered',
  'reward_annulled',
  'dispute_opened',
  'dispute_resolved',
  'investigation_opened',
  'investigation_resolved',
  'arco_request_submitted',
  'arco_request_resolved',
  'config_changed',
  'login_success',
  'login_failed',
  'admin_action'
);

-- Roles de usuario
CREATE TYPE user_role AS ENUM (
  'ambassador',
  'administrator',
  'committee',
  'management',
  'system'
);

-- Tipos de derecho ARCO
CREATE TYPE arco_right_type AS ENUM (
  'access',
  'rectification',
  'cancellation',
  'opposition'
);

-- Estados de caso ARCO
CREATE TYPE arco_status AS ENUM (
  'submitted',
  'under_review',
  'in_execution',
  'completed',
  'rejected',
  'requires_clarification'
);

-- Estados de disputa
CREATE TYPE dispute_status AS ENUM (
  'open',
  'under_review',
  'pending_committee',
  'resolved_by_admin',
  'resolved_by_committee',
  'resolved_by_tiebreaker',
  'in_appeal',
  'closed'
);

-- Niveles de severidad de investigación
CREATE TYPE investigation_severity AS ENUM (
  'level_1_isolated',
  'level_2_pattern',
  'level_3_solid_evidence'
);

-- Estados de investigación
CREATE TYPE investigation_status AS ENUM (
  'gathering_evidence',
  'pending_committee',
  'dismissed',
  'sanctioned_minor',
  'sanctioned_permanent',
  'extended_investigation',
  'in_appeal',
  'closed'
);
```

---

## 3 · Tablas Principales

### 3.1. `brands` · Configuración de las Marcas

Tabla de referencia para BDCG y BDREX con configuración específica.

```sql
CREATE TABLE brands (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  code brand_enum NOT NULL UNIQUE,
  display_name VARCHAR(255) NOT NULL,
  legal_name VARCHAR(500) NOT NULL,
  rnc VARCHAR(50),
  primary_color VARCHAR(7),
  secondary_color VARCHAR(7),
  logo_url VARCHAR(1000),
  email_from_name VARCHAR(255),
  email_from_address VARCHAR(255),
  whatsapp_business_id VARCHAR(255),
  base_url VARCHAR(500),
  is_active BOOLEAN NOT NULL DEFAULT true,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_brands_code ON brands(code);
```

**Datos iniciales:** dos registros, uno por marca.

### 3.2. `projects` · Proyectos Inmobiliarios

Catálogo de proyectos donde aplica el programa.

```sql
CREATE TABLE projects (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  brand_id BIGINT NOT NULL REFERENCES brands(id),
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(500) NOT NULL,
  segment project_segment NOT NULL,
  city VARCHAR(255),
  province VARCHAR(255),
  description TEXT,
  status VARCHAR(50) NOT NULL DEFAULT 'active',
  hubspot_pipeline_id VARCHAR(100),
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_projects_brand ON projects(brand_id);
CREATE INDEX idx_projects_segment ON projects(segment);
CREATE INDEX idx_projects_status ON projects(status);
```

### 3.3. `users` · Usuarios del Sistema

Tabla central de autenticación. Cubre embajadores, administradores, comité y gerencia.

```sql
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  email VARCHAR(320) NOT NULL UNIQUE,
  password_hash VARCHAR(500) NOT NULL,
  full_name VARCHAR(500) NOT NULL,
  role user_role NOT NULL DEFAULT 'ambassador',
  brand_id BIGINT REFERENCES brands(id),
  is_active BOOLEAN NOT NULL DEFAULT true,
  email_verified_at TIMESTAMPTZ,
  totp_secret VARCHAR(500),
  totp_enabled BOOLEAN NOT NULL DEFAULT false,
  last_login_at TIMESTAMPTZ,
  last_login_ip VARCHAR(45),
  failed_login_attempts INT NOT NULL DEFAULT 0,
  locked_until TIMESTAMPTZ,
  password_reset_token VARCHAR(500),
  password_reset_expires TIMESTAMPTZ,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_brand ON users(brand_id);
CREATE INDEX idx_users_active ON users(is_active) WHERE deleted_at IS NULL;
```

**Notas:**

- `password_hash`: bcrypt con cost 12.
- `totp_secret`: para 2FA. Encriptado con clave del servidor (no en texto plano).
- `failed_login_attempts` y `locked_until`: protección contra brute force.

### 3.4. `ambassadors` · Datos del Embajador

Datos específicos del rol embajador. Un usuario con rol `ambassador` tiene exactamente un registro aquí.

```sql
CREATE TABLE ambassadors (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  user_id BIGINT NOT NULL UNIQUE REFERENCES users(id),
  brand_id BIGINT NOT NULL REFERENCES brands(id),
  ambassador_code VARCHAR(50) NOT NULL UNIQUE,
  document_id VARCHAR(50) NOT NULL,
  phone VARCHAR(50) NOT NULL,
  primary_project_id BIGINT REFERENCES projects(id),
  status ambassador_status NOT NULL DEFAULT 'active',
  unique_link VARCHAR(500) NOT NULL UNIQUE,
  qr_code_url VARCHAR(1000),
  enrollment_ip VARCHAR(45) NOT NULL,
  enrollment_user_agent VARCHAR(1000),
  enrollment_signature_data JSONB NOT NULL,
  terms_version VARCHAR(50) NOT NULL,
  privacy_version VARCHAR(50) NOT NULL,
  total_clicks INT NOT NULL DEFAULT 0,
  total_referrals INT NOT NULL DEFAULT 0,
  total_closed_referrals INT NOT NULL DEFAULT 0,
  total_rewards_earned_usd NUMERIC(12, 2) NOT NULL DEFAULT 0,
  influence_wall_count INT NOT NULL DEFAULT 0,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_ambassadors_user ON ambassadors(user_id);
CREATE INDEX idx_ambassadors_brand ON ambassadors(brand_id);
CREATE INDEX idx_ambassadors_status ON ambassadors(status);
CREATE INDEX idx_ambassadors_code ON ambassadors(ambassador_code);
CREATE INDEX idx_ambassadors_document ON ambassadors(document_id);
CREATE UNIQUE INDEX idx_ambassadors_unique_link ON ambassadors(unique_link);
```

**Notas:**

- `ambassador_code`: código legible tipo `EMB_BDCG_001050`. Se usa en URLs y comunicaciones.
- `unique_link`: URL completa del enlace único.
- `enrollment_signature_data`: JSON con timestamp, IP, user agent, versiones de T&C y privacidad aceptadas. Evidencia legal de Ley 126-02.
- Campos de totales son cache calculado, no fuente de verdad. Las queries reales se hacen sobre tablas de referidos y recompensas.

### 3.5. `referrals` · Datos del Referido

```sql
CREATE TABLE referrals (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  brand_id BIGINT NOT NULL REFERENCES brands(id),
  project_id BIGINT REFERENCES projects(id),
  full_name VARCHAR(500) NOT NULL,
  document_id VARCHAR(50) NOT NULL,
  email VARCHAR(320) NOT NULL,
  phone VARCHAR(50) NOT NULL,
  preferred_contact_time VARCHAR(100),
  status referral_status NOT NULL DEFAULT 'pending_review',
  hubspot_contact_id VARCHAR(100),
  hubspot_deal_id VARCHAR(100),
  attribution_method VARCHAR(50) NOT NULL,
  registration_ip VARCHAR(45) NOT NULL,
  registration_user_agent VARCHAR(1000),
  registration_geo_country VARCHAR(10),
  registration_geo_region VARCHAR(100),
  registration_signature_data JSONB NOT NULL,
  privacy_version VARCHAR(50) NOT NULL,
  visibility_consent_version VARCHAR(50) NOT NULL,
  contract_signed_at TIMESTAMPTZ,
  cancelled_at TIMESTAMPTZ,
  cancellation_reason VARCHAR(500),
  has_active_dispute BOOLEAN NOT NULL DEFAULT false,
  fraud_alert_count INT NOT NULL DEFAULT 0,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_referrals_ambassador ON referrals(ambassador_id);
CREATE INDEX idx_referrals_brand ON referrals(brand_id);
CREATE INDEX idx_referrals_project ON referrals(project_id);
CREATE INDEX idx_referrals_status ON referrals(status);
CREATE INDEX idx_referrals_email ON referrals(email);
CREATE INDEX idx_referrals_document ON referrals(document_id);
CREATE INDEX idx_referrals_hubspot ON referrals(hubspot_contact_id) WHERE hubspot_contact_id IS NOT NULL;
CREATE INDEX idx_referrals_signed ON referrals(contract_signed_at) WHERE contract_signed_at IS NOT NULL;
```

**Notas:**

- `attribution_method`: `direct_link`, `qr_scan`, `formal_declaration`.
- Campos `geo_*`: solo país y región aproximada, NO ubicación precisa (privacidad).
- Campos `visibility_consent_version`: versión específica del aviso B-10 que aceptó el referido.

### 3.6. `referral_status_history` · Trazabilidad de Estados

Cada cambio de estado del referido se registra. Esto es lo que hace que el portal del embajador pueda mostrar trazabilidad.

```sql
CREATE TABLE referral_status_history (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  referral_id BIGINT NOT NULL REFERENCES referrals(id),
  previous_status referral_status,
  new_status referral_status NOT NULL,
  changed_by_user_id BIGINT REFERENCES users(id),
  changed_by_system BOOLEAN NOT NULL DEFAULT false,
  source VARCHAR(50) NOT NULL,
  notes TEXT,
  metadata JSONB DEFAULT '{}'::jsonb,
  changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_referral_status_history_referral ON referral_status_history(referral_id);
CREATE INDEX idx_referral_status_history_changed ON referral_status_history(changed_at);
```

**Notas:**

- `source`: `hubspot_sync`, `admin_manual`, `system_auto`, etc.
- Esta tabla NUNCA se borra (es trazabilidad).

### 3.7. `link_clicks` · Tracking de Clics

Cada clic en un enlace del embajador se registra para analytics.

```sql
CREATE TABLE link_clicks (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  ip_address VARCHAR(45) NOT NULL,
  user_agent VARCHAR(1000),
  device_type VARCHAR(50),
  geo_country VARCHAR(10),
  geo_region VARCHAR(100),
  referrer_url VARCHAR(1000),
  utm_source VARCHAR(255),
  utm_medium VARCHAR(255),
  utm_campaign VARCHAR(255),
  resulted_in_referral_id BIGINT REFERENCES referrals(id),
  clicked_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_link_clicks_ambassador ON link_clicks(ambassador_id);
CREATE INDEX idx_link_clicks_clicked_at ON link_clicks(clicked_at);
CREATE INDEX idx_link_clicks_resulted ON link_clicks(resulted_in_referral_id) WHERE resulted_in_referral_id IS NOT NULL;
```

### 3.8. `multi_touch_records` · Muro de Influencia

Cuando un referido tuvo contacto con múltiples embajadores, se registran los embajadores no atribuidos.

```sql
CREATE TABLE multi_touch_records (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  referral_id BIGINT NOT NULL REFERENCES referrals(id),
  influencing_ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  attributed_ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  click_at TIMESTAMPTZ,
  notification_sent_at TIMESTAMPTZ,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_multi_touch_referral ON multi_touch_records(referral_id);
CREATE INDEX idx_multi_touch_influencing ON multi_touch_records(influencing_ambassador_id);
```

### 3.9. `rewards` · Recompensas

Centro del modelo financiero del programa.

```sql
CREATE TABLE rewards (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  referral_id BIGINT NOT NULL REFERENCES referrals(id),
  brand_id BIGINT NOT NULL REFERENCES brands(id),
  project_id BIGINT NOT NULL REFERENCES projects(id),
  reward_type reward_type NOT NULL,
  amount_usd NUMERIC(12, 2) NOT NULL,
  amount_dop_at_delivery NUMERIC(15, 2),
  exchange_rate_at_delivery NUMERIC(10, 4),
  status reward_status NOT NULL DEFAULT 'pending_approval',
  consolidation_starts_at TIMESTAMPTZ,
  consolidation_ends_at TIMESTAMPTZ,
  approved_by_user_id BIGINT REFERENCES users(id),
  approved_at TIMESTAMPTZ,
  approval_committee_decision JSONB,
  delivered_at TIMESTAMPTZ,
  delivery_method VARCHAR(255),
  delivery_reference VARCHAR(255),
  receipt_acknowledgment_data JSONB,
  acknowledged_at TIMESTAMPTZ,
  is_accumulated BOOLEAN NOT NULL DEFAULT false,
  accumulation_group_id UUID,
  fiscal_document_url VARCHAR(1000),
  fiscal_document_number VARCHAR(255),
  notes TEXT,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_rewards_ambassador ON rewards(ambassador_id);
CREATE INDEX idx_rewards_referral ON rewards(referral_id);
CREATE INDEX idx_rewards_status ON rewards(status);
CREATE INDEX idx_rewards_consolidation_ends ON rewards(consolidation_ends_at) WHERE status = 'in_consolidation';
CREATE INDEX idx_rewards_accumulation ON rewards(accumulation_group_id) WHERE accumulation_group_id IS NOT NULL;
```

**Notas:**

- `amount_usd`: monto base en USD, fijo desde el momento de aprobación.
- `amount_dop_at_delivery`: equivalente DOP calculado al momento de la entrega efectiva.
- `consolidation_ends_at`: timestamp calculado como `contract_signed_at + 60 días`.
- `approval_committee_decision`: JSON con detalle de quién aprobó, votos, justificación.
- `accumulation_group_id`: UUID compartido por recompensas que el embajador eligió acumular.

### 3.10. `disputes` · Disputas Entre Embajadores

```sql
CREATE TABLE disputes (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  case_number VARCHAR(50) NOT NULL UNIQUE,
  referral_id BIGINT NOT NULL REFERENCES referrals(id),
  claimant_ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  attributed_ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  claim_description TEXT NOT NULL,
  claim_evidence_data JSONB,
  status dispute_status NOT NULL DEFAULT 'open',
  opened_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deadline_at TIMESTAMPTZ NOT NULL,
  resolved_at TIMESTAMPTZ,
  resolution_method VARCHAR(100),
  resolution_winner_id BIGINT REFERENCES ambassadors(id),
  resolution_justification TEXT,
  resolution_decided_by BIGINT REFERENCES users(id),
  appeal_submitted_at TIMESTAMPTZ,
  appeal_decision_at TIMESTAMPTZ,
  appeal_outcome VARCHAR(50),
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_disputes_case_number ON disputes(case_number);
CREATE INDEX idx_disputes_referral ON disputes(referral_id);
CREATE INDEX idx_disputes_status ON disputes(status);
CREATE INDEX idx_disputes_deadline ON disputes(deadline_at) WHERE status IN ('open', 'under_review', 'pending_committee');
```

**Notas:**

- `case_number`: legible tipo `DISP-2026-001`.
- `deadline_at`: calculado como `opened_at + 7 días hábiles` para activar tiebreaker automático.
- `resolution_method`: `admin_decision`, `committee_decision`, `tiebreaker_first_click`, `referee_decision`.

### 3.11. `investigations` · Investigaciones Antifraude

```sql
CREATE TABLE investigations (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  case_number VARCHAR(50) NOT NULL UNIQUE,
  ambassador_id BIGINT NOT NULL REFERENCES ambassadors(id),
  related_referral_id BIGINT REFERENCES referrals(id),
  trigger_type VARCHAR(100) NOT NULL,
  trigger_details TEXT,
  severity investigation_severity NOT NULL,
  status investigation_status NOT NULL DEFAULT 'gathering_evidence',
  evidence_data JSONB DEFAULT '[]'::jsonb,
  has_preventive_suspension BOOLEAN NOT NULL DEFAULT false,
  preventive_suspension_started_at TIMESTAMPTZ,
  opened_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  resolved_at TIMESTAMPTZ,
  resolution VARCHAR(100),
  resolution_justification TEXT,
  resolution_decided_by BIGINT REFERENCES users(id),
  appeal_submitted_at TIMESTAMPTZ,
  appeal_decision_at TIMESTAMPTZ,
  appeal_outcome VARCHAR(50),
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_investigations_case_number ON investigations(case_number);
CREATE INDEX idx_investigations_ambassador ON investigations(ambassador_id);
CREATE INDEX idx_investigations_status ON investigations(status);
CREATE INDEX idx_investigations_severity ON investigations(severity);
```

### 3.12. `fraud_alerts` · Alertas Antifraude Detectadas

Tabla de alertas individuales detectadas por el sistema. Múltiples alertas pueden agruparse en una investigación.

```sql
CREATE TABLE fraud_alerts (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  alert_type VARCHAR(100) NOT NULL,
  ambassador_id BIGINT REFERENCES ambassadors(id),
  referral_id BIGINT REFERENCES referrals(id),
  severity VARCHAR(50) NOT NULL,
  details JSONB NOT NULL,
  is_resolved BOOLEAN NOT NULL DEFAULT false,
  resolution VARCHAR(100),
  resolved_at TIMESTAMPTZ,
  resolved_by_user_id BIGINT REFERENCES users(id),
  related_investigation_id BIGINT REFERENCES investigations(id),
  detected_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_fraud_alerts_ambassador ON fraud_alerts(ambassador_id);
CREATE INDEX idx_fraud_alerts_referral ON fraud_alerts(referral_id);
CREATE INDEX idx_fraud_alerts_type ON fraud_alerts(alert_type);
CREATE INDEX idx_fraud_alerts_unresolved ON fraud_alerts(is_resolved) WHERE is_resolved = false;
CREATE INDEX idx_fraud_alerts_detected ON fraud_alerts(detected_at);
```

**Tipos de alerta:** `same_ip_multiple_registrations`, `same_lastname`, `same_address`, `disposable_email`, `recurring_cancellations`.

### 3.13. `arco_requests` · Solicitudes ARCO

```sql
CREATE TABLE arco_requests (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  case_number VARCHAR(50) NOT NULL UNIQUE,
  requester_full_name VARCHAR(500) NOT NULL,
  requester_document_id VARCHAR(50) NOT NULL,
  requester_email VARCHAR(320) NOT NULL,
  requester_type VARCHAR(50) NOT NULL,
  associated_user_id BIGINT REFERENCES users(id),
  associated_referral_id BIGINT REFERENCES referrals(id),
  rights_requested arco_right_type[] NOT NULL,
  request_details TEXT,
  identity_proof_url VARCHAR(1000),
  status arco_status NOT NULL DEFAULT 'submitted',
  submitted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  submission_ip VARCHAR(45),
  deadline_at TIMESTAMPTZ NOT NULL,
  resolved_at TIMESTAMPTZ,
  resolution_summary TEXT,
  resolution_actions JSONB,
  resolved_by_user_id BIGINT REFERENCES users(id),
  formal_response_url VARCHAR(1000),
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_arco_case_number ON arco_requests(case_number);
CREATE INDEX idx_arco_email ON arco_requests(requester_email);
CREATE INDEX idx_arco_status ON arco_requests(status);
CREATE INDEX idx_arco_deadline ON arco_requests(deadline_at) WHERE status NOT IN ('completed', 'rejected');
```

### 3.14. `audit_logs` · Log Auditable General

Tabla central de auditoría legal. Eventos críticos del sistema.

```sql
CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  event_type audit_event_type NOT NULL,
  actor_user_id BIGINT REFERENCES users(id),
  actor_role user_role,
  actor_ip VARCHAR(45),
  actor_user_agent VARCHAR(1000),
  target_entity_type VARCHAR(100),
  target_entity_id BIGINT,
  target_entity_external_id UUID,
  description TEXT,
  before_state JSONB,
  after_state JSONB,
  context_data JSONB,
  occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_audit_logs_event_type ON audit_logs(event_type);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_user_id);
CREATE INDEX idx_audit_logs_target ON audit_logs(target_entity_type, target_entity_id);
CREATE INDEX idx_audit_logs_occurred ON audit_logs(occurred_at);
```

**Notas:**

- Esta tabla **nunca se borra**. Crece indefinidamente.
- Particionar por mes en el futuro si crece mucho.
- `before_state` y `after_state`: para diffs de cambios.
- `context_data`: información contextual relevante (IDs relacionados, razones, etc.).

### 3.15. `program_config` · Configuración del Programa

Tabla clave-valor para configuración dinámica del programa.

```sql
CREATE TABLE program_config (
  id BIGSERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value JSONB NOT NULL,
  description TEXT,
  data_type VARCHAR(50) NOT NULL,
  is_sensitive BOOLEAN NOT NULL DEFAULT false,
  last_modified_by BIGINT REFERENCES users(id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_program_config_key ON program_config(config_key);
```

**Claves esperadas:**

```
reward.consolidation_days = 60
reward.cold_lead_days = 90
reward.tiers.affordable.min_usd = 1000
reward.tiers.affordable.max_usd = 1500
reward.tiers.middle.min_usd = 2000
reward.tiers.middle.max_usd = 2500
reward.tiers.premium.min_usd = 4000
reward.tiers.premium.max_usd = 5000
reward.default_type = "credit_note"
admin.autonomous_threshold_usd = 1000
ambassador.annual_cap_usd = 5000
ambassador.inactive_threshold_days = 30
dispute.deadline_hours = 168
arco.deadline_business_days = 15
appeal.deadline_days = 15
fraud.alert_thresholds.same_ip_per_hour = 3
fraud.alert_thresholds.recurring_cancellations = 3
sla.ambassador_response_hours = 48
sla.referral_response_hours = 48
sync.hubspot.frequency_hours = 24
notifications.consolidation_reminder_days = [30, 50, 60]
```

### 3.16. `notifications` · Cola de Notificaciones

```sql
CREATE TABLE notifications (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  user_id BIGINT REFERENCES users(id),
  recipient_email VARCHAR(320),
  recipient_phone VARCHAR(50),
  channel VARCHAR(50) NOT NULL,
  template_code VARCHAR(255) NOT NULL,
  template_data JSONB NOT NULL,
  brand_id BIGINT REFERENCES brands(id),
  status VARCHAR(50) NOT NULL DEFAULT 'pending',
  scheduled_for TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  sent_at TIMESTAMPTZ,
  failed_at TIMESTAMPTZ,
  failure_reason TEXT,
  retry_count INT NOT NULL DEFAULT 0,
  external_message_id VARCHAR(255),
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_notifications_status ON notifications(status, scheduled_for);
CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_notifications_template ON notifications(template_code);
```

**Canales:** `email`, `whatsapp`, `portal_inapp`.

### 3.17. `notification_templates` · Plantillas de Comunicación

```sql
CREATE TABLE notification_templates (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  template_code VARCHAR(255) NOT NULL UNIQUE,
  channel VARCHAR(50) NOT NULL,
  brand_id BIGINT REFERENCES brands(id),
  language VARCHAR(10) NOT NULL DEFAULT 'es-DO',
  subject VARCHAR(500),
  body TEXT NOT NULL,
  variables JSONB NOT NULL,
  version VARCHAR(50) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_notification_templates_code ON notification_templates(template_code);
CREATE INDEX idx_notification_templates_brand ON notification_templates(brand_id);
```

### 3.18. `materials_library` · Banco de Materiales

```sql
CREATE TABLE materials_library (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  brand_id BIGINT NOT NULL REFERENCES brands(id),
  project_id BIGINT REFERENCES projects(id),
  title VARCHAR(500) NOT NULL,
  description TEXT,
  category VARCHAR(100) NOT NULL,
  file_url VARCHAR(1000) NOT NULL,
  file_type VARCHAR(50) NOT NULL,
  file_size_kb INT,
  thumbnail_url VARCHAR(1000),
  is_active BOOLEAN NOT NULL DEFAULT true,
  display_order INT NOT NULL DEFAULT 0,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_materials_brand ON materials_library(brand_id);
CREATE INDEX idx_materials_project ON materials_library(project_id);
CREATE INDEX idx_materials_category ON materials_library(category);
CREATE INDEX idx_materials_active ON materials_library(is_active) WHERE deleted_at IS NULL;
```

**Categorías:** `renders`, `videos`, `flyers`, `templates`, `brochures`.

### 3.19. `sessions` · Sesiones Activas

```sql
CREATE TABLE sessions (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  user_id BIGINT NOT NULL REFERENCES users(id),
  session_token_hash VARCHAR(500) NOT NULL UNIQUE,
  ip_address VARCHAR(45) NOT NULL,
  user_agent VARCHAR(1000),
  expires_at TIMESTAMPTZ NOT NULL,
  revoked_at TIMESTAMPTZ,
  revoked_reason VARCHAR(255),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_sessions_user ON sessions(user_id);
CREATE INDEX idx_sessions_token ON sessions(session_token_hash);
CREATE INDEX idx_sessions_active ON sessions(expires_at) WHERE revoked_at IS NULL;
```

**Notas:**

- `session_token_hash`: el token real nunca se guarda en BD, solo su hash.
- Las sesiones se invalidan al cambiar contraseña o suspender al usuario.

### 3.20. `outbox_events` · Eventos para Sincronización

Patrón outbox para asegurar que eventos críticos lleguen a sistemas externos incluso si fallan en el primer intento.

```sql
CREATE TABLE outbox_events (
  id BIGSERIAL PRIMARY KEY,
  external_id UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  event_type VARCHAR(255) NOT NULL,
  payload JSONB NOT NULL,
  target_system VARCHAR(100) NOT NULL,
  status VARCHAR(50) NOT NULL DEFAULT 'pending',
  scheduled_for TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  processed_at TIMESTAMPTZ,
  failed_at TIMESTAMPTZ,
  failure_reason TEXT,
  retry_count INT NOT NULL DEFAULT 0,
  max_retries INT NOT NULL DEFAULT 5,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_outbox_status_scheduled ON outbox_events(status, scheduled_for) WHERE status = 'pending';
CREATE INDEX idx_outbox_target ON outbox_events(target_system);
```

**Targets:** `hubspot`, `brevo`, `monetiza`.

---

## 4 · Triggers y Funciones de Base de Datos

### 4.1. Trigger de `updated_at` Automático

```sql
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Aplicar a todas las tablas con updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Repetir para todas las tablas relevantes
```

### 4.2. Función para Generar Códigos Legibles

```sql
CREATE OR REPLACE FUNCTION generate_ambassador_code(brand_code TEXT)
RETURNS TEXT AS $$
DECLARE
  next_num INT;
  formatted_code TEXT;
BEGIN
  SELECT COALESCE(MAX(CAST(SUBSTRING(ambassador_code FROM '\d+$') AS INT)), 0) + 1
  INTO next_num
  FROM ambassadors
  WHERE ambassador_code LIKE 'EMB_' || brand_code || '_%';

  formatted_code := 'EMB_' || brand_code || '_' || LPAD(next_num::TEXT, 6, '0');
  RETURN formatted_code;
END;
$$ language 'plpgsql';
```

---

## 5 · Restricciones de Integridad Importantes

```sql
-- Un embajador solo puede tener un usuario
ALTER TABLE ambassadors ADD CONSTRAINT unique_ambassador_user UNIQUE (user_id);

-- Un referido tiene atribución única
ALTER TABLE referrals ADD CONSTRAINT unique_referral_attribution
  UNIQUE (email, ambassador_id) WHERE deleted_at IS NULL;

-- Una recompensa se asocia a un único referido
ALTER TABLE rewards ADD CONSTRAINT unique_reward_per_referral
  UNIQUE (referral_id) WHERE deleted_at IS NULL;

-- Validar que consolidación end > start
ALTER TABLE rewards ADD CONSTRAINT check_consolidation_dates
  CHECK (consolidation_ends_at IS NULL OR consolidation_ends_at > consolidation_starts_at);

-- Validar que monto USD sea positivo
ALTER TABLE rewards ADD CONSTRAINT check_amount_positive
  CHECK (amount_usd > 0);
```

---

## 6 · Seeds Iniciales (Datos Mínimos)

```sql
-- Marcas
INSERT INTO brands (code, display_name, legal_name, primary_color, secondary_color)
VALUES
  ('BDCG', 'Blue Diamond Construction Group', 'Blue Diamond Construction Group, S.R.L.', '#0066CC', '#FFFFFF'),
  ('BDREX', 'BDREX', 'BDREX, S.R.L.', '#003366', '#F0F0F0');

-- Usuario administrador inicial
INSERT INTO users (email, password_hash, full_name, role, is_active, email_verified_at)
VALUES (
  'admin@embajadores.local',
  '$2a$12$EXAMPLE_HASH_REPLACE_IN_PROD',
  'Administrador Inicial',
  'administrator',
  true,
  NOW()
);

-- Configuración base del programa
INSERT INTO program_config (config_key, config_value, description, data_type) VALUES
  ('reward.consolidation_days', '60', 'Días de consolidación post-firma', 'integer'),
  ('reward.cold_lead_days', '90', 'Días para considerar lead frío', 'integer'),
  ('reward.tiers', '{"affordable":{"min":1000,"max":1500},"middle":{"min":2000,"max":2500},"premium":{"min":4000,"max":5000}}', 'Tabla de recompensas por segmento', 'json'),
  ('admin.autonomous_threshold_usd', '1000', 'Umbral de aprobación autónoma', 'integer'),
  ('ambassador.annual_cap_usd', '5000', 'Tope anual referencial por embajador', 'integer'),
  ('dispute.deadline_hours', '168', 'Plazo en horas para resolver disputa', 'integer'),
  ('arco.deadline_business_days', '15', 'Días hábiles para responder ARCO', 'integer'),
  ('appeal.deadline_days', '15', 'Días para presentar y responder apelación', 'integer');
```

---

## 7 · Estrategia de Migraciones

### 7.1. Herramienta: Prisma Migrate

Prisma genera migraciones SQL automáticamente desde cambios en `schema.prisma`. Es el approach recomendado.

### 7.2. Orden de Migraciones Iniciales

1. `0001_initial_enums` - Crea tipos enum.
2. `0002_initial_brands_and_projects` - Marcas y proyectos.
3. `0003_users_and_authentication` - Usuarios, sesiones, autenticación.
4. `0004_ambassadors` - Tabla de embajadores.
5. `0005_referrals_and_history` - Referidos y trazabilidad de estados.
6. `0006_link_clicks_and_multi_touch` - Tracking de clics y muro de influencia.
7. `0007_rewards` - Recompensas.
8. `0008_disputes` - Disputas.
9. `0009_investigations_and_fraud` - Investigaciones y alertas antifraude.
10. `0010_arco` - Solicitudes ARCO.
11. `0011_audit_logs` - Logs auditables.
12. `0012_program_config` - Configuración del programa.
13. `0013_notifications` - Notificaciones y plantillas.
14. `0014_materials_library` - Banco de materiales.
15. `0015_outbox_events` - Outbox pattern.
16. `0016_seeds_initial_data` - Datos iniciales.

### 7.3. Reglas de Migración

- Nunca borrar columnas en migración inicial. Para cambios destructivos, usar enfoque de "expand, migrate, contract".
- Cada migración debe ser idempotente cuando sea posible.
- Backups automáticos antes de cada migración en producción.
- Migraciones en producción solo desde rama `main` y tras pasar tests en staging.

---

## 8 · Consideraciones de Performance

### 8.1. Tablas con Mayor Crecimiento

Las siguientes tablas crecen más rápido y requieren atención:

| Tabla                     | Tasa estimada (año 1) | Estrategia                                                       |
| ------------------------- | --------------------- | ---------------------------------------------------------------- |
| `link_clicks`             | 50,000 - 200,000      | Particionar por mes en fase 2                                    |
| `audit_logs`              | 100,000 - 500,000     | Particionar por mes desde el inicio o cuando supere 1M registros |
| `notifications`           | 30,000 - 100,000      | Limpiar registros enviados de más de 90 días                     |
| `referral_status_history` | 10,000 - 50,000       | Mantener completo, no crece tanto                                |

### 8.2. Índices Críticos

Los índices ya están definidos en cada tabla. Los más críticos para performance son:

- `idx_ambassadors_unique_link` (búsqueda por enlace al hacer clic).
- `idx_referrals_status` (queries del dashboard administrativo).
- `idx_rewards_consolidation_ends` (countdown automático de 60 días).
- `idx_disputes_deadline` (tiebreaker automático).
- `idx_audit_logs_occurred` (búsquedas históricas).

### 8.3. Query Patterns Esperados

Las queries más frecuentes serán:

1. Búsqueda de embajador por enlace (al hacer clic).
2. Lista de referidos del embajador (dashboard).
3. Recompensas en consolidación (jobs automáticos).
4. Bandejas administrativas (pendientes de aprobación, alertas, disputas).
5. Analytics agregados (semanal, mensual).

Diseñar queries con `EXPLAIN ANALYZE` cuando se duden de performance, especialmente en agregaciones.

---

## 9 · Backup y Recuperación

### 9.1. Estrategia de Backup

- **Backups gestionados por Cloudways:** según plan, típicamente diarios.
- **Backups propios adicionales:** semanales mínimo (Marco A.7), idealmente diarios.
- **Retención:** 30 días mínimo, 90 días deseable.
- **Pruebas de restauración:** trimestrales (Bandera C-10).

### 9.2. Datos Críticos

En caso de corrupción parcial, el orden de prioridad de recuperación es:

1. `audit_logs` (legalmente irrecuperable si se pierde).
2. `users` y `ambassadors` (cuentas de los usuarios).
3. `referrals` y `rewards` (atribuciones y recompensas).
4. `disputes`, `investigations`, `arco_requests` (casos legales activos).
5. Resto del modelo.

---

## 10 · Schema Prisma de Referencia

A continuación, una versión inicial del archivo `schema.prisma` para Prisma. Sirve como punto de partida; los detalles se ajustan al implementar.

```prisma
// schema.prisma — versión inicial

generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// Enums

enum BrandCode {
  BDCG
  BDREX
}

enum AmbassadorStatus {
  active
  inactive
  suspended_temp
  suspended_perm
  opted_out
  lost_eligibility
}

enum ReferralStatus {
  pending_review
  attributed_active
  contacted
  appointment_set
  visit_done
  reservation_signed
  contract_signed
  cancelled
  expired
}

enum RewardType {
  credit_note
  installment_discount
  physical_good
}

enum RewardStatus {
  pending_approval
  pending_committee
  in_consolidation
  frozen
  ready_for_delivery
  accumulated
  in_delivery
  delivered
  closed
  annulled
  reverted
}

// ... (otros enums)

// Modelos

model Brand {
  id              BigInt    @id @default(autoincrement())
  externalId      String    @unique @default(uuid()) @map("external_id")
  code            BrandCode @unique
  displayName     String    @map("display_name")
  legalName       String    @map("legal_name")
  // ... resto de campos

  ambassadors     Ambassador[]
  referrals       Referral[]
  projects        Project[]

  @@map("brands")
}

model Ambassador {
  id              BigInt    @id @default(autoincrement())
  externalId      String    @unique @default(uuid()) @map("external_id")
  userId          BigInt    @unique @map("user_id")
  brandId         BigInt    @map("brand_id")
  ambassadorCode  String    @unique @map("ambassador_code")
  // ... resto de campos

  user            User      @relation(fields: [userId], references: [id])
  brand           Brand     @relation(fields: [brandId], references: [id])
  referrals       Referral[]
  rewards         Reward[]

  @@map("ambassadors")
  @@index([brandId])
  @@index([status])
  @@index([documentId])
}

// ... (resto de modelos siguiendo el mismo patrón)
```

El schema completo se construirá iterativamente al implementar cada módulo. Lo importante es que la estructura SQL definida en este documento sea respetada.

---

## 11 · Validaciones y Decisiones Pendientes

| Tema                                               | Decisión pendiente                                             | Bloqueante para                            |
| -------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------ |
| Catálogo de proveedores externos                   | Si bienes físicos van en MVP, falta tabla `external_providers` | Tabla `rewards` (depende de catálogo)      |
| Tope anual fiscal exacto                           | Depende de finanzas                                            | Validaciones en aprobación de recompensa   |
| Comprobantes fiscales por monto                    | Depende de finanzas                                            | Tabla `tax_documents` (a crear)            |
| Versionado de plantillas legales (T&C, privacidad) | Diseño del esquema de versiones                                | Campos `terms_version` y `privacy_version` |

---

## 12 · Cómo Trabajar Este Documento con Claude Code

Cuando vayas a programar el módulo de embajadores, por ejemplo:

```
Contexto cargado:
- AT01_Vision_General_Arquitectura.md
- AT02_Modelo_Datos.md (este documento)
- J01_Lanzamiento_e_Invitacion.md
- J02_Vida_del_Embajador.md

Tarea: implementar el módulo Ambassador en el backend (Node.js + Prisma + Express).
Incluir: modelo Prisma, repositorio, servicio, controlador, validador con Zod.
Stack: TypeScript, idioma de código en inglés.
```

Con eso, Claude Code tiene toda la información estructural para generar código alineado.

---

**Fin de AT02 · Modelo de Datos y Base de Datos**

_Próximo documento recomendado: AT03 · API Backend y Endpoints._
