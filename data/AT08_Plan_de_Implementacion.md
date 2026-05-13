# AT08 · Plan de Implementación por Fases

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Plan de ejecución técnica  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documentos previos:** AT01-AT07

---

## Propósito de Este Documento

Definir el orden de construcción del sistema, qué entra en MVP y qué queda para fases posteriores, dependencias entre módulos, hitos críticos y un cronograma realista.

Este documento responde a preguntas operativas:

- ¿Por dónde empezar?
- ¿Qué construir primero?
- ¿Cuánto tiempo va a tomar honestamente?
- ¿Cómo saber que estamos progresando?

**Aviso de honestidad sobre cronogramas (Bandera C-01 del marco):** el marco identificó que el plazo de 1-3 meses para lanzamiento con un solo desarrollador es probablemente irreal. Este documento renegocia el cronograma con base en la complejidad real revelada por los AT01-AT07. La nueva estimación es **6-9 meses** para MVP funcional, con escalonamiento por fases.

---

## 1 · Visión General de Fases

```
┌────────────────────────────────────────────────────────────────┐
│ FASE 0 · PRE-TRABAJO                                           │
│ 2-3 semanas                                                    │
│ Validaciones críticas y configuración base                     │
└────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────┐
│ FASE 1 · MVP CERRADO PERO FUNCIONAL                            │
│ 4-5 meses                                                      │
│ Sistema operativo end-to-end con embajadores piloto           │
└────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────┐
│ FASE 2 · LANZAMIENTO CONTROLADO                                │
│ 1-2 meses                                                      │
│ Onboarding masivo, ajustes basados en feedback real           │
└────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────┐
│ FASE 3 · OPERACIÓN PLENA + MEJORAS                             │
│ Ongoing                                                        │
│ Optimizaciones, features adicionales, mejora continua         │
└────────────────────────────────────────────────────────────────┘
```

**Total a MVP en producción real:** 6-9 meses desde el día 1.

---

## 2 · Fase 0 · Pre-Trabajo (2-3 semanas)

### 2.1. Objetivo

Tener todas las cuentas, accesos, validaciones externas y decisiones cerradas que necesitas para no toparte con bloqueos sorpresivos durante la construcción.

### 2.2. Hitos de la Fase 0

#### H0.1 · Validaciones Externas (Banderas del Marco)

Antes de programar, cerrar las banderas que bloquean diseño:

- [ ] **B-15:** asesor legal externo revisa T&C, Política de Privacidad, Aviso del Referido. Recibe feedback.
- [ ] **B-02 a B-06:** finanzas confirma tope anual fiscal, tratamiento contable de notas de crédito, retención fiscal, comprobantes. Recibe definiciones.
- [ ] **B-17:** alta gerencia define recompensas específicas por proyecto.
- [ ] **B-04:** decisión sobre si bienes físicos van en MVP o quedan para fase 2.
- [ ] **B-07:** legal define si se notifica al embajador investigado previamente.
- [ ] **B-16:** designación formal de responsable funcional de privacidad.
- [ ] **B-18:** renegociación del plazo de lanzamiento con alta gerencia, basado en este documento.

#### H0.2 · Validaciones Técnicas

- [ ] **C-06:** crear cuenta HubSpot Free de prueba, validar empíricamente:
  - Cantidad real de custom properties permitidas.
  - Soporte de webhooks salientes (probable que NO en Free).
  - Rate limit real.
  - Decidir si HubSpot Free es viable o se requiere upgrade a Starter.
- [ ] Crear cuenta Brevo, validar API y plantillas.
- [ ] Validar capacidades de Monetiza App con vendor:
  - Plantillas WhatsApp pre-aprobadas.
  - Webhook de estado de entrega.
  - Pricing real.
- [ ] Configurar cuenta Cloudways con plan adecuado.
- [ ] Validar disponibilidad de Redis en Cloudways.
- [ ] Configurar dominio y subdominio (`embajadores.dominio.com`).

#### H0.3 · Configuración del Repositorio

- [ ] Crear repo en GitHub (privado).
- [ ] Estructura inicial según AT01 (monorepo con apps/ y packages/).
- [ ] Configurar `.gitignore`, `.editorconfig`, ESLint, Prettier.
- [ ] Configurar TypeScript estricto.
- [ ] README con instrucciones de setup.
- [ ] CHANGELOG.md inicial.
- [ ] Configurar GitHub Actions con pipeline básico.
- [ ] Configurar protección de rama `main`.

#### H0.4 · Ambiente Local de Desarrollo

- [ ] `docker-compose.yml` para PostgreSQL + Redis local.
- [ ] Seeds iniciales (brands, projects, admin user).
- [ ] Scripts npm: `dev`, `build`, `test`, `lint`, `migrate`.
- [ ] Verificar que el ambiente local funciona end-to-end (incluso con código mínimo).

#### H0.5 · Documentación Técnica Cargada

- [ ] Todos los AT01-AT08 en `/docs/architecture/`.
- [ ] Marco maestro y journeys también en `/docs/`.
- [ ] T&C y Política de Privacidad en `/docs/legal/`.

### 2.3. Criterio de Salida de Fase 0

Solo se puede pasar a Fase 1 cuando:

- Banderas B críticas (B-04, B-15, B-17) están cerradas.
- C-06 tiene validación empírica.
- Pipeline básico funciona (push, test, deploy a staging vacío).
- Ambiente local funciona.
- Cronograma renegociado con stakeholders.

### 2.4. Riesgo Más Probable de Fase 0

**Bandera C-01 confirmada:** la fase 0 ya tarda más de lo esperado por las validaciones externas. Es normal. Es preferible perder 4 semanas aquí que perder 4 meses de desarrollo construyendo sobre supuestos errados.

---

## 3 · Fase 1 · MVP Cerrado pero Funcional (4-5 meses)

### 3.1. Objetivo

Sistema completo, end-to-end, funcionando con un grupo controlado de embajadores piloto (10-30 embajadores). Todos los journeys del marco operan, aunque algunos con UX simplificada.

### 3.2. Sub-fases Recomendadas

```
1.1  Core técnico        (4 sem)
1.2  Embajador end-to-end (5 sem)
1.3  Referido y atribución (3 sem)
1.4  Recompensas y consolidación (3 sem)
1.5  Administración y casos (4 sem)
1.6  Hardening y QA      (2 sem)
```

### 3.3. Sub-fase 1.1 · Core Técnico (4 semanas)

**Objetivo:** infraestructura básica del backend y frontend funcionando.

**Entregables:**

- [ ] **Schema Prisma completo** según AT02 (todas las tablas).
- [ ] **Migrations** ejecutándose en local y staging.
- [ ] **Seeds** de datos básicos (brands, projects, configuración).
- [ ] **Sistema de auth completo:**
  - Registro de usuario.
  - Login con bcrypt.
  - JWT access + refresh.
  - Recuperación de contraseña.
  - Verificación de correo.
  - 2FA con TOTP.
  - Lockout incremental.
- [ ] **Estructura de Express:**
  - Middleware de request ID.
  - Middleware de logging (Pino).
  - Middleware de error handling.
  - Middleware de validation (Zod).
  - Guards de autorización.
- [ ] **Estructura de Next.js:**
  - App Router configurado.
  - Layouts diferenciados (público, portal, admin, auth).
  - Tema con CSS variables por marca.
  - Configuración de i18n con next-intl.
  - Cliente HTTP centralizado.
  - Stores de Zustand para auth.
  - TanStack Query configurado.
- [ ] **Páginas básicas:**
  - Landing genérica.
  - Login.
  - Recuperación de contraseña.
- [ ] **Pipeline CI/CD funcional:**
  - Tests pasando en cada PR.
  - Deploy automático a staging.
  - Deploy manual a producción (todavía sin uso real).

**Bloqueos típicos:**

- Configuración inicial de Prisma con PostgreSQL.
- Manejo de cookies httpOnly cross-domain.
- 2FA con desfase de reloj entre dispositivos.

**Criterio de salida:** un usuario puede registrarse, verificar correo, hacer login con 2FA, y ver una página vacía después del login.

### 3.4. Sub-fase 1.2 · Embajador End-to-End (5 semanas)

**Objetivo:** un embajador puede registrarse al programa y usar su portal completo.

**Entregables:**

- [ ] **Registro de embajador (`POST /ambassadors/register`):**
  - Validación de elegibilidad contra HubSpot.
  - Generación de `ambassador_code`.
  - Generación de `unique_link` y QR.
  - Captura de consentimientos firmados.
  - Audit log.
  - Email + WhatsApp de bienvenida.
- [ ] **Portal del embajador:**
  - Dashboard con resumen y métricas.
  - Lista de referidos con visibilidad limitada.
  - Lista de recompensas (vacía inicialmente).
  - Módulo de compartir (botones WhatsApp, copiar enlace, descargar QR).
  - Banco de materiales (hardcoded mínimo en MVP).
  - Configuración del perfil.
  - Logout y revocación de sesiones.
- [ ] **Integración con HubSpot (parcial):**
  - Crear contacto en HubSpot al registrar embajador.
  - Mapeo básico de propiedades.
  - Outbox pattern para resiliencia.
- [ ] **Notificaciones:**
  - Worker de cola con BullMQ.
  - Plantillas de email iniciales.
  - Plantillas de WhatsApp iniciales.
- [ ] **Tests:**
  - E2E del flujo de registro completo.
  - Unit tests del módulo Ambassador.

**Criterio de salida:** un embajador real puede registrarse, recibir su welcome email y WhatsApp, hacer login, ver su portal, copiar su enlace.

### 3.5. Sub-fase 1.3 · Referido y Atribución (3 semanas)

**Objetivo:** la landing del referido funciona, atribución es correcta, antifraude básico opera.

**Entregables:**

- [ ] **Landing dinámica del referido (`GET /referrals/landing/:ambassador_code`):**
  - Render personalizado por marca y proyecto.
  - Disclaimer de Bono Vivienda visible.
  - Aviso de privacidad con dos checkboxes.
  - Modal de visibilidad ampliada.
  - Tracking de clic.
- [ ] **Registro de referido (`POST /referrals/register`):**
  - Validación de inputs.
  - Validación de consentimientos obligatorios.
  - Verificación de duplicados.
  - Detección de lead frío (vs HubSpot).
  - Detección de campañas pagadas.
  - Detección de múltiples toques.
  - Aplicación de patrones antifraude (5 del marco).
  - Creación en BD propia.
  - Sincronización a HubSpot.
  - Notificaciones (email al referido, WhatsApp al embajador).
- [ ] **Resolución de múltiples toques:**
  - Pantalla intermedia con lista de embajadores.
  - Endpoint de resolución.
  - Registro en multi_touch_records.
  - Muro de Influencia se actualiza.
- [ ] **Visualización en portal del embajador:**
  - Lista de referidos refleja nuevos registros.
  - Estados se actualizan visiblemente.
  - Muro de Influencia muestra contadores.
- [ ] **Detección de alertas antifraude:**
  - 5 patrones del marco implementados.
  - Alertas creadas en `fraud_alerts`.
  - Dashboard admin muestra alertas.

**Criterio de salida:** un referido puede llegar a la landing por el enlace de un embajador, completar el formulario con consentimientos, recibir confirmación, y aparecer en el portal del embajador.

### 3.6. Sub-fase 1.4 · Recompensas y Consolidación (3 semanas)

**Objetivo:** el ciclo completo de recompensa, desde detección de cierre hasta entrega, funciona.

**Entregables:**

- [ ] **Detección de cierre desde HubSpot:**
  - Sincronización periódica (job diario) o webhook si HubSpot Free lo permite.
  - Detección de cambio a "Contrato firmado".
  - Creación automática de `Reward` en estado `pending_approval`.
- [ ] **Bandeja de aprobaciones admin:**
  - Lista paginada con filtros.
  - Detalle de cierre con trazabilidad completa.
  - Validaciones del marco (checks visuales).
  - Botones: aprobar, escalar, rechazar.
- [ ] **Aprobación con umbral:**
  - Validación de monto vs `admin.autonomous_threshold_usd`.
  - Si supera, escalamiento al comité (estado `pending_committee`).
- [ ] **Inicio de consolidación:**
  - Cálculo de `consolidation_ends_at`.
  - Notificación al embajador.
  - Visualización en portal con countdown.
- [ ] **Job de monitoreo de consolidación:**
  - Diario, verifica recompensas en consolidación.
  - Notificaciones en hitos (día 30, 50, 60).
  - Detección de cancelaciones del referido durante consolidación.
- [ ] **Día 60 · Listo para entrega:**
  - Job que detecta consolidación completada.
  - Estado pasa a `ready_for_delivery`.
  - Notificación a finanzas (email con orden interna).
  - Notificación al embajador.
- [ ] **Ejecución de entrega (manual por finanzas):**
  - Panel admin permite marcar como entregada.
  - Captura de número de transacción, fecha, etc.
  - Notificación al embajador.
- [ ] **Acuse de recibo digital:**
  - Embajador firma desde portal.
  - Captura de IP, timestamp, dispositivo.
  - Estado pasa a `closed`.
- [ ] **Anulación por cancelación:**
  - Si referido cancela durante consolidación, recompensa se anula.
  - Notificación empática al embajador.
- [ ] **Acumulación opcional:**
  - Embajador puede solicitar acumular recompensas.
  - Lógica de liberación al alcanzar 2-3 cierres o 12 meses.

**Criterio de salida:** un cierre completo (de firma a entrega) puede procesarse end-to-end. Una cancelación durante consolidación anula correctamente.

### 3.7. Sub-fase 1.5 · Administración y Casos Especiales (4 semanas)

**Objetivo:** disputas, investigaciones y ARCO operan completamente.

**Entregables:**

- [ ] **Disputas entre embajadores:**
  - Recepción por correo (manual al inicio o con form admin).
  - Caso ID generado.
  - Congelamiento de recompensa.
  - Notificación al embajador atribuido (sin revelar reclamante).
  - Bandeja admin de disputas.
  - Resolución por admin o escalamiento al comité.
  - Aplicación de tiebreaker automático al día 7.
  - Apelación a gerencia general.
  - Muro de Influencia se actualiza.
- [ ] **Investigaciones antifraude:**
  - Bandeja de alertas pendientes.
  - Apertura manual o automática (cuando alertas se acumulan).
  - Suspensión preventiva en niveles 2-3.
  - Resolución por comité (sobreseimiento, sanción leve, suspensión definitiva).
  - Comunicación formal de sanción.
  - Apelación con nueva evidencia.
- [ ] **Solicitudes ARCO:**
  - Formulario público (`/privacidad/arco`).
  - Recepción y caso ID.
  - Acuse al solicitante.
  - Bandeja admin para procesar.
  - Implementación técnica de los 4 derechos:
    - Acceso (genera reporte PDF).
    - Rectificación (actualiza BD propia y HubSpot).
    - Cancelación (anonimización o eliminación).
    - Oposición (ajusta listas).
  - Respuesta formal con SLA de 15 días.
- [ ] **Configuración del programa:**
  - Panel para editar valores de `program_config`.
  - Cambios reflejados inmediatamente con cache invalidation.
  - Audit log de cambios.
- [ ] **Reportes:**
  - Dashboard ejecutivo.
  - Reporte mensual generable bajo demanda.
- [ ] **Audit logs accesibles:**
  - Endpoint con filtros y paginación.
  - Visualización en panel admin.

**Criterio de salida:** todos los journeys (J01-J10) operan técnicamente. Casos especiales pueden procesarse sin necesidad de tocar BD directamente.

### 3.8. Sub-fase 1.6 · Hardening y QA (2 semanas)

**Objetivo:** sistema robusto y listo para usuarios reales.

**Entregables:**

- [ ] **QA exhaustivo:**
  - Cada journey probado manualmente en staging.
  - Casos edge identificados y corregidos.
  - UX revisada en mobile y desktop.
- [ ] **Performance:**
  - Métricas P95 de latencia bajo umbrales razonables.
  - Optimización de queries lentas.
  - Cache donde sea apropiado.
- [ ] **Seguridad:**
  - Helmet configurado.
  - CSP estricta.
  - Rate limiting funcionando.
  - Headers de seguridad verificados.
  - Tests de IDOR pasados.
- [ ] **Observabilidad:**
  - Logs estructurados en todos los endpoints críticos.
  - Métricas expuestas.
  - Alertas configuradas y probadas.
  - Health check funcional.
- [ ] **Backups:**
  - Script de backup automatizado y probado.
  - Almacenamiento en S3 verificado.
  - Prueba de restauración exitosa.
- [ ] **Documentación:**
  - README actualizado.
  - Runbooks completos.
  - CHANGELOG.
  - Notas de operación para Product Owner.
- [ ] **Capacitación:**
  - Sesión con asesores comerciales sobre cómo el sistema afecta su trabajo en HubSpot.
  - Sesión con departamento de finanzas sobre flujo de entregas.
  - Sesión con comité administrador sobre uso del panel.

**Criterio de salida:** el sistema puede recibir 10-30 embajadores reales sin que algo crítico falle.

---

## 4 · Fase 2 · Lanzamiento Controlado (1-2 meses)

### 4.1. Objetivo

Onboardear 100-300 embajadores reales en lotes pequeños, identificar problemas reales, ajustar.

### 4.2. Estrategia de Onboarding

**Semana 1-2:** 10-30 embajadores piloto seleccionados (clientes con buena relación, dispuestos a dar feedback).

**Semana 3-4:** evaluación de feedback, ajustes técnicos y operativos.

**Semana 5-6:** ampliación a 100 embajadores.

**Semana 7-8:** ampliación a 300 embajadores.

### 4.3. Entregables Adicionales en Esta Fase

- [ ] **Mejoras de UX** basadas en feedback real.
- [ ] **Mejoras de comunicación** (plantillas de email/WhatsApp ajustadas).
- [ ] **Optimizaciones de performance** según patrones de uso reales.
- [ ] **Documentación operativa actualizada** con casos reales encontrados.
- [ ] **Banco de materiales completo** con renders, videos, flyers reales.

### 4.4. Métricas de Éxito de Fase 2

| Métrica                          | Objetivo               |
| -------------------------------- | ---------------------- |
| Embajadores activos              | >50 al cierre de fase  |
| Referidos generados              | >100 al cierre de fase |
| Tasa de cierre                   | >5%                    |
| Tickets de soporte por embajador | <1 mensual             |
| Disputas                         | <5 totales             |
| Casos de fraude detectados       | <3                     |
| Tiempo de respuesta de admin     | <48h promedio          |
| Errores 5xx                      | <0.5% del total        |

---

## 5 · Fase 3 · Operación Plena + Mejoras (Ongoing)

### 5.1. Objetivo

Sistema operando con cientos a miles de embajadores. Mejoras incrementales basadas en datos.

### 5.2. Mejoras Recomendadas para Fase 3

**Técnicas:**

- [ ] PWA (Progressive Web App): instalable como app en celulares.
- [ ] Notificaciones push.
- [ ] Mejoras de SEO en landing pública.
- [ ] APM (New Relic, Datadog) para observabilidad avanzada.
- [ ] Replicación de BD para reducir RPO.
- [ ] Particionado de tablas grandes (`audit_logs`, `link_clicks`).

**Funcionales:**

- [ ] Gamificación más rica (badges, niveles, ranking público con permiso).
- [ ] Plantillas WhatsApp personalizadas por proyecto.
- [ ] Integración con redes sociales (compartir directo a Instagram, Facebook).
- [ ] Dashboard con gráficos avanzados.
- [ ] Programa de "embajador top" con beneficios extra.
- [ ] Eventos presenciales de embajadores con coordinación desde el sistema.

**Organizacionales:**

- [ ] Contratación de segundo desarrollador (mitigar Bandera C-02).
- [ ] Roles diferenciados de administración (separar carga del Product Owner).
- [ ] Auditoría de seguridad externa.

### 5.3. Banderas Pendientes a Cerrar

Banderas que no estaban en MVP pero deberían atenderse en fase 3:

- [ ] **B-08:** marcado anónimo de dispositivos (más sofisticado).
- [ ] **B-13:** flujo formal de recuperación de recompensas en bienes físicos.
- [ ] **C-05:** complementar métrica única con métrica de outcome (engagement profundo).
- [ ] **C-08:** banco de materiales como activo gestionado (proceso de aprobación de nuevos materiales).

---

## 6 · Dependencias Entre Módulos

Diagrama de dependencias para guiar el orden:

```
auth ─────────────────────────────────────────┐
  │                                            │
  ├─→ user-management ─→ ambassador            │
  │                          │                  │
  │                          ├─→ referral ────┐│
  │                          │      │          ││
  │                          │      ├─→ reward ││
  │                          │      │     │   ││
  │                          │      │     ↓   ↓│
  │                          │      │   admin-approval
  │                          │      │           │
  │                          │      ↓           │
  │                          │   dispute        │
  │                          │      │           │
  │                          ↓      ↓           │
  │                       investigation         │
  │                          │                  │
  │                          ↓                  │
  │                       arco ─────────────────┘
  │
  ├─→ notifications (transversal)
  ├─→ outbox (transversal)
  ├─→ audit-log (transversal)
  └─→ config (transversal)

integrations:
  hubspot ── usado por: ambassador, referral, reward
  brevo ──── usado por: notifications
  monetiza ─ usado por: notifications
```

**Reglas:**

- No se puede construir `referral` sin `ambassador`.
- No se puede construir `reward` sin `referral` y `auth`.
- `notifications`, `outbox`, `audit-log`, `config` son transversales: construir como dependencias compartidas desde el inicio.

---

## 7 · Cronograma Detallado · Vista de Calendario

Asumiendo arranque el 1 de Junio 2026:

```
2026-06  ████████████ Fase 0
2026-07  ████████████ Fase 1.1 (Core técnico)
2026-08  ████████████ Fase 1.2 (Embajador) + Fase 1.3 (Referido)
2026-09  ████████████ Fase 1.3 (cont.) + Fase 1.4 (Recompensas)
2026-10  ████████████ Fase 1.5 (Administración y casos)
2026-11  ████████████ Fase 1.5 (cont.) + Fase 1.6 (Hardening)
2026-12  ████████░░░░ Fase 2 inicio (10-30 embajadores piloto)
2027-01  ████████████ Fase 2 (escalamiento gradual)
2027-02  ████████░░░░ Fase 2 cierre + transición a Fase 3
2027-03+ ░░░░░░░░░░░░ Fase 3 (operación plena)
```

**Total estimado: ~7-8 meses desde día 1 hasta operación plena con embajadores en producción.**

### 7.1. Bandera de Honestidad

Este cronograma asume:

- 1 desarrollador a tiempo completo.
- Sin distracciones mayores.
- Decisiones de stakeholders en plazos razonables.
- Validaciones legales no toman más de 2-3 semanas.

**Variaciones probables:**

- Si finanzas tarda en definir: +2-4 semanas.
- Si legal pide cambios mayores a T&C: +1-2 semanas.
- Si Cloudways tiene problemas técnicos: +1 semana.
- Si HubSpot Free no funciona como esperado: +1-3 semanas.

**Cronograma realista con buffers:** 8-10 meses al lanzamiento abierto.

---

## 8 · Hitos Críticos y Comunicación a Stakeholders

### 8.1. Hitos Visibles para Alta Gerencia

| Hito                          | Fecha aprox. | Demo                                     |
| ----------------------------- | ------------ | ---------------------------------------- |
| Fase 0 completada             | Mes 1        | Documentación lista, accesos confirmados |
| Auth funcional                | Mes 2        | Demo de login con 2FA                    |
| Embajador end-to-end          | Mes 3        | Demo de registro y portal                |
| Referido y atribución         | Mes 4        | Demo de landing y captura                |
| Cierre completo               | Mes 5        | Demo de aprobación a entrega             |
| MVP completo                  | Mes 6        | Demo de todos los journeys               |
| Piloto con embajadores reales | Mes 7        | Reporte de primeros datos                |
| Operación plena               | Mes 8        | Reporte ejecutivo mensual                |

### 8.2. Comunicación Recomendada

- **Semanal interno:** check-in del Product Owner con sí mismo, revisión de avance.
- **Quincenal con stakeholders:** demo de avance, identificación de bloqueos.
- **Mensual con alta gerencia:** reporte ejecutivo, decisiones requeridas.
- **Trimestral:** evaluación de fase y ajustes al plan.

---

## 9 · Gestión de Riesgos

### 9.1. Riesgos Identificados

| Riesgo                                                              | Probabilidad | Impacto | Mitigación                                                |
| ------------------------------------------------------------------- | ------------ | ------- | --------------------------------------------------------- |
| Plazo se extiende más allá de 8 meses                               | Alta         | Medio   | Renegociación temprana con stakeholders, MVP más reducido |
| HubSpot Free tiene limitaciones bloqueantes                         | Media        | Alto    | Plan B: upgrade a Starter (costo bajo) o usar otro CRM    |
| Asesor legal pide cambios mayores a T&C                             | Media        | Medio   | Validación temprana, no esperar al final                  |
| Finanzas no define tope anual                                       | Alta         | Alto    | Definir defaults razonables, ajustar después              |
| Product Owner se enferma o ausenta                                  | Baja         | Crítico | Runbooks documentados, accesos compartidos                |
| Cliente da feedback contradictorio en piloto                        | Alta         | Medio   | Documentar feedback, priorizar con datos                  |
| Bug crítico en producción tras lanzamiento                          | Media        | Alto    | QA exhaustivo, lanzamiento gradual, rollback plan         |
| Volumen de embajadores supera capacidad operativa del Product Owner | Media        | Alto    | Considerar admin secundario antes de escalar              |

### 9.2. Plan de Contingencia para Cronograma

Si en mes 4 se ve que el cronograma se desvía significativamente:

**Opción A (recomendada):** reducir alcance de MVP.

- Postergar bienes físicos a fase 3.
- Postergar reportes avanzados a fase 3.
- Postergar gamificación profunda a fase 3.
- Mantener: auth, embajador, referido, recompensa básica, admin básico, ARCO mínimo.

**Opción B:** contratar segundo desarrollador para acelerar.

**Opción C:** extender cronograma con comunicación clara a stakeholders.

---

## 10 · Recomendaciones Operativas Críticas

### 10.1. Antes de Empezar a Programar

- [ ] **Cargar TODA la documentación** (marco, journeys, AT01-AT08) en el repositorio.
- [ ] **Configurar Claude Code** con prompt inicial que incluye contexto.
- [ ] **Tomar decisiones técnicas** que aún están abiertas (Express vs Fastify, etc.).
- [ ] **Validar empíricamente** los servicios externos.
- [ ] **Comunicar el cronograma realista** a alta gerencia y obtener buy-in.

### 10.2. Durante el Desarrollo

- [ ] **Commitear frecuente** (al menos diario).
- [ ] **No hacer merge a main directo** (siempre vía develop y staging).
- [ ] **Probar en staging antes de producción** sin excepciones.
- [ ] **Mantener logs de decisiones** en el repositorio (`/docs/decisions/`).
- [ ] **Actualizar runbooks** cuando se resuelve un problema nuevo.
- [ ] **No saltar tests** aunque parezca tentador.

### 10.3. Después del Lanzamiento

- [ ] **Ejecutar prueba de restauración trimestral** sin falta.
- [ ] **Revisar dashboard de métricas semanal.**
- [ ] **Atender alertas críticas inmediatamente.**
- [ ] **Documentar incidentes** con post-mortems.
- [ ] **Revisar satisfacción de embajadores** regularmente (encuesta trimestral).

---

## 11 · Cómo Usar Este Documento

### 11.1. Como Hoja de Ruta del Product Owner

Tener este documento abierto durante el desarrollo. Marcar cada hito completado. Si hay desvío significativo, evaluar causa y comunicar.

### 11.2. Como Herramienta de Comunicación

Compartir secciones relevantes con stakeholders. La sección 7 (cronograma) y 8 (hitos) son especialmente útiles para alta gerencia.

### 11.3. Como Guía para Claude Code

Cuando vayas a empezar una sub-fase específica:

```
Contexto cargado:
- Marco maestro
- Todos los journeys
- AT01 a AT08
- Sub-fase actual: 1.2 (Embajador end-to-end)

Tarea: implementar el módulo Ambassador completo según AT02 (modelo)
y AT03 (endpoints). Incluir: registro, get me, dashboard, lista de
referidos con visibilidad limitada, recompensas, materiales, share,
optout. Tests obligatorios para registro y ownership.
```

---

## 12 · Cierre del Paquete Documental

Este documento (AT08) cierra el paquete completo de documentación del Programa Embajadores BDCG-BDREX. El paquete consta de:

**Marco conceptual y operativo (12 documentos):**

1. Marco Teórico Maestro.
   2-11. Journeys J01 a J10.
2. Términos y Condiciones.

**Marco legal y privacidad (2 documentos):** 13. Política de Privacidad. 14. Aviso de Privacidad del Referido.

**Arquitectura técnica (8 documentos):** 15. AT01 · Visión General. 16. AT02 · Modelo de Datos. 17. AT03 · API Backend. 18. AT04 · Frontend. 19. AT05 · Integraciones Externas. 20. AT06 · Seguridad. 21. AT07 · Observabilidad y DevOps. 22. AT08 · Plan de Implementación (este documento).

**Total: 22 documentos, ~700+ KB de especificación.**

Esto es más documentación de la que la mayoría de programas de referidos del sector inmobiliario en RD tienen al lanzar. La inversión en documentación reduce drásticamente el riesgo durante desarrollo y permite que el sistema sea defensible legalmente desde el día uno.

---

## 13 · Próximos Pasos Sugeridos para el Product Owner

Una vez recibida toda la documentación:

1. **Lectura completa** del paquete en orden recomendado:

   - Marco maestro primero.
   - Journeys en orden secuencial (J01 a J10).
   - T&C, Política de Privacidad, Aviso del Referido.
   - AT01 a AT08 en orden.

2. **Reunión con alta gerencia** presentando:

   - El alcance completo del programa.
   - El cronograma realista (8-10 meses).
   - Las banderas que requieren decisión.

3. **Reunión con departamento legal interno** entregando:

   - T&C, Política de Privacidad, Aviso del Referido.
   - Lista de banderas legales (B-07, B-15, B-16).
   - Pedido de validación con asesor externo.

4. **Reunión con departamento de finanzas** entregando:

   - Sección financiera del marco (A.3).
   - Lista de banderas financieras (B-02 a B-06).
   - Pedido de definiciones específicas.

5. **Validación técnica externa:**

   - Probar HubSpot Free.
   - Validar Monetiza App.
   - Validar Brevo.
   - Configurar Cloudways.

6. **Iniciar Fase 0** una vez cerradas las decisiones bloqueantes.

---

**Fin de AT08 · Plan de Implementación por Fases**

_Fin del paquete documental completo del Programa Embajadores BDCG-BDREX._
