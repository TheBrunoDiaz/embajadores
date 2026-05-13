# AT07 · Observabilidad, Backups y DevOps

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica de operaciones  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documentos previos:** AT01-AT06

---

## Propósito de Este Documento

Especificar cómo el sistema se monitorea, cómo se respalda, cómo se despliega y cómo se mantiene en producción. Cubre logging estructurado, métricas técnicas y de negocio, alertas, estrategia de backups con prueba de restauración, pipeline de releases, ambiente de staging y procedimiento de respuesta a incidentes.

Este documento es crítico porque con un solo desarrollador (Bandera C-02 del marco), las decisiones operativas deben estar documentadas para que sean ejecutables incluso cuando el Product Owner no esté disponible. **Cada procedimiento operativo debe tener un runbook** (Bandera C-03).

---

## 1 · Filosofía Operativa

### 1.1. Mantenimiento Reactivo Documentado

El marco confirmó (A.7) que el mantenimiento es reactivo, no proactivo: "se actúa cuando algo se rompe". Esto es viable únicamente si:

1. **Detección temprana:** alertas que avisan antes de que el usuario lo note.
2. **Diagnóstico rápido:** logs estructurados que permiten identificar la causa.
3. **Recuperación documentada:** runbooks que cualquier persona técnica pueda seguir.
4. **Backups confiables:** si todo falla, tenemos forma de restaurar.

Sin estos cuatro pilares, "reactivo" se convierte en "caótico".

### 1.2. Observabilidad de Tres Capas

| Capa         | Pregunta que responde                         |
| ------------ | --------------------------------------------- |
| **Logs**     | ¿Qué pasó exactamente?                        |
| **Métricas** | ¿Cuántas veces? ¿Con qué tendencia?           |
| **Alertas**  | ¿Hay algo que requiera atención humana ahora? |

### 1.3. Single Point of Failure Reconocido

Bandera C-02 del marco: el Product Owner es punto único de falla. Mitigación parcial:

- Runbooks completos (Bandera C-03).
- Backups automáticos sin intervención humana.
- Documentación de procedimientos críticos.
- Acceso compartido al panel de Cloudways con al menos una persona de confianza.

NO se considera mitigación completa hasta tener un segundo desarrollador en fase 2.

---

## 2 · Logging Estructurado

### 2.1. Tecnología Recomendada

**Pino** para Node.js. Es rápido, estructurado y tiene buen ecosistema.

```typescript
// shared/logging/logger.ts
import pino from 'pino';

export const logger = pino({
  level: process.env.LOG_LEVEL || 'info',
  formatters: {
    level: (label) => ({ level: label }),
  },
  timestamp: pino.stdTimeFunctions.isoTime,
  base: {
    service: 'embajadores-api',
    env: process.env.NODE_ENV,
  },
  redact: {
    paths: [
      'password',
      'password_hash',
      'token',
      'access_token',
      'refresh_token',
      'api_key',
      'authorization',
      'cookie',
      '*.password',
      '*.token',
      'req.headers.authorization',
      'req.headers.cookie',
    ],
    censor: '[REDACTED]',
  },
});
```

### 2.2. Niveles de Log

| Nivel   | Uso                                                                       |
| ------- | ------------------------------------------------------------------------- |
| `error` | Errores que requieren atención (excepción no manejada, integración caída) |
| `warn`  | Situaciones inusuales pero no críticas (rate limit hit, retry exitoso)    |
| `info`  | Eventos de negocio normales (login, registro, aprobación)                 |
| `debug` | Información útil para debugging (solo en dev/staging)                     |
| `trace` | Detalle máximo (no usar en producción)                                    |

**Política:** producción nivel `info`. Staging `debug`. Local libre.

### 2.3. Estructura de Log

Cada log debe ser un objeto JSON estructurado:

```typescript
// CORRECTO
logger.info('Reward approved', {
  rewardId: reward.externalId,
  ambassadorId: reward.ambassador_id,
  approverId: req.user.sub,
  amountUsd: reward.amount_usd,
});

// INCORRECTO (string interpolado)
logger.info(`Reward ${reward.externalId} approved by ${req.user.sub}`);
```

### 2.4. Request ID

Cada request HTTP recibe un `request_id` único que se propaga a todos los logs relacionados:

```typescript
// middleware/request-id.ts
import { v4 as uuidv4 } from 'uuid';

export function requestIdMiddleware(req, res, next) {
  const requestId = req.headers['x-request-id'] || uuidv4();
  req.requestId = requestId;
  res.setHeader('x-request-id', requestId);

  // Logger contextualizado para esta request
  req.logger = logger.child({ requestId });

  next();
}
```

Esto permite trazar una request completa siguiendo el `requestId` a través de todos los logs.

### 2.5. Logs por Capa

**Capa HTTP (middleware):**

```typescript
import pinoHttp from 'pino-http';

app.use(
  pinoHttp({
    logger,
    customLogLevel: (req, res, err) => {
      if (res.statusCode >= 500 || err) return 'error';
      if (res.statusCode >= 400) return 'warn';
      return 'info';
    },
    serializers: {
      req: (req) => ({
        method: req.method,
        url: req.url,
        ip: req.ip,
        userId: req.user?.sub,
      }),
      res: (res) => ({
        statusCode: res.statusCode,
      }),
    },
  }),
);
```

**Capa de servicios:**

```typescript
class RewardService {
  async approve(rewardId: string, approverId: string): Promise<Reward> {
    const log = logger.child({ rewardId, approverId, action: 'approve' });

    log.info('Approval started');

    try {
      const reward = await this.repo.findById(rewardId);
      log.info('Reward loaded', { currentStatus: reward.status });

      // ... lógica

      log.info('Approval completed', { newStatus: 'in_consolidation' });
      return reward;
    } catch (error) {
      log.error('Approval failed', { error: error.message, stack: error.stack });
      throw error;
    }
  }
}
```

### 2.6. Almacenamiento y Retención

**MVP:** logs en archivos rotados localmente en Cloudways.

```yaml
# logrotate config
/var/log/embajadores-api/*.log {
daily
rotate 30
compress
delaycompress
missingok
notifempty
create 0640 nodejs nodejs
}
```

**Retención:**

- Logs operativos: 30 días en disco.
- Logs de error: 90 días.
- Logs auditables (en BD): por requisito legal, mínimo 5 años.

**Fase 2:** considerar agregador externo (Datadog, Loggly, ELK self-hosted) cuando el volumen lo justifique.

---

## 3 · Métricas

### 3.1. Métricas Técnicas

Recopilar y exponer:

| Métrica                        | Objetivo                            |
| ------------------------------ | ----------------------------------- |
| Latencia HTTP (P50, P95, P99)  | Detectar degradación de performance |
| Tasa de errores HTTP (5xx)     | Detectar problemas críticos         |
| Throughput (requests/min)      | Tendencia de uso                    |
| Conexiones activas a BD        | Detectar fugas de conexión          |
| Tiempo de queries lentas (>1s) | Identificar queries problemáticas   |
| Memoria del proceso Node.js    | Detectar leaks                      |
| CPU del proceso                | Detectar saturación                 |
| Estado de circuit breakers     | HubSpot, Brevo, Monetiza            |
| Eventos de outbox pendientes   | Detectar atascos                    |
| Eventos de outbox fallidos     | Detectar fallas persistentes        |

### 3.2. Métricas de Negocio

| Métrica                                  | Objetivo                           |
| ---------------------------------------- | ---------------------------------- |
| Embajadores activos (últimos 30 días)    | Métrica única de salud (Marco A.7) |
| Embajadores que generan referidos        | Métrica de outcome (Bandera C-05)  |
| Referidos nuevos por día                 | Pulso del programa                 |
| Tasa de cierre (cierres/registros)       | Eficiencia del programa            |
| Recompensas entregadas (mes)             | Salud financiera                   |
| Cancelaciones post-firma                 | Riesgo de fraude                   |
| Tiempo promedio entre firma y aprobación | SLA interno                        |
| Disputas abiertas                        | Carga administrativa               |
| Investigaciones abiertas                 | Carga del comité                   |
| ARCO pendientes                          | Riesgo legal                       |
| Tasa de bounce de correos                | Calidad del canal email            |
| Tasa de fallas de WhatsApp               | Calidad del canal WhatsApp         |

### 3.3. Implementación con prom-client

Aunque MVP no requiere Prometheus completo, exponer métricas en formato compatible facilita futura integración:

```typescript
// shared/metrics/registry.ts
import { register, Counter, Histogram, Gauge } from 'prom-client';

export const httpRequestsTotal = new Counter({
  name: 'http_requests_total',
  help: 'Total HTTP requests',
  labelNames: ['method', 'route', 'status_code'],
});

export const httpRequestDuration = new Histogram({
  name: 'http_request_duration_seconds',
  help: 'HTTP request duration in seconds',
  labelNames: ['method', 'route'],
  buckets: [0.01, 0.05, 0.1, 0.5, 1, 2, 5, 10],
});

export const ambassadorsActive = new Gauge({
  name: 'ambassadors_active_total',
  help: 'Total ambassadors active in last 30 days',
});

// Endpoint para scraping
app.get('/metrics', async (req, res) => {
  res.set('Content-Type', register.contentType);
  res.end(await register.metrics());
});
```

### 3.4. Dashboard Técnico

**MVP:** dashboard simple en panel admin del programa, llamando a endpoints internos:

```typescript
GET / api / v1 / admin / metrics / system;
```

Respuesta:

```json
{
  "uptime_seconds": 3600,
  "memory_mb": 256,
  "cpu_percent": 12,
  "db_connections": 5,
  "circuit_breakers": {
    "hubspot": "closed",
    "brevo": "closed",
    "monetiza": "closed"
  },
  "outbox": {
    "pending": 3,
    "failed": 0
  },
  "last_24h": {
    "http_requests": 1245,
    "errors_5xx": 0,
    "p95_latency_ms": 250
  }
}
```

**Fase 2:** integrar Grafana o similar.

### 3.5. Dashboard de Negocio

Endpoint `GET /api/v1/admin/dashboard` definido en AT03. Datos consolidados para Product Owner.

Adicionalmente, **reporte mensual exportable** (PDF o Excel) generado automáticamente el día 1 de cada mes y enviado por correo a alta gerencia.

---

## 4 · Alertas

### 4.1. Filosofía de Alertas

**Solo alertar lo accionable.** Una alerta debe responder a tres preguntas:

1. ¿Hay un problema real?
2. ¿Requiere acción humana?
3. ¿La acción debe ser inmediata?

Si alguna respuesta es "no", probablemente sea una métrica para revisar, no una alerta.

### 4.2. Alertas Críticas (Inmediatas)

Notificación al Product Owner por **WhatsApp + correo** cuando:

| Condición                                       | Mensaje                            |
| ----------------------------------------------- | ---------------------------------- |
| API caída (3 health checks consecutivos fallan) | "Servicio caído desde HH:MM"       |
| BD inaccesible                                  | "Conexión a BD perdida"            |
| Tasa de error 5xx >5% en últimos 5 min          | "Tasa de errores alta: X%"         |
| Backup nocturno falló                           | "Backup falló en ambiente prod"    |
| Circuit breaker abierto >15 min                 | "Integración con [servicio] caída" |
| Outbox events fallidos >10 sin resolver         | "Eventos pendientes acumulándose"  |

### 4.3. Alertas Importantes (Email)

Notificación solo por correo, revisión en horario laboral:

| Condición                                           | Mensaje                                    |
| --------------------------------------------------- | ------------------------------------------ |
| ARCO request a >12 días sin resolver (deadline 15)  | "ARCO próximo a vencer"                    |
| Disputa abierta a >5 días sin resolver (deadline 7) | "Disputa próxima a vencer"                 |
| Investigación abierta >20 días                      | "Investigación prolongada"                 |
| Tasa de error 4xx >20% en últimos 30 min            | "Posible problema de UX o input malicioso" |
| Login fallido masivo (>50 desde misma IP en 1h)     | "Posible brute force desde [IP]"           |
| Embajador activo cae >20% mes a mes                 | "Métrica de salud en declive"              |

### 4.4. Implementación de Alertas

**Sistema simple para MVP:**

```typescript
// shared/alerting/alerter.service.ts
class AlerterService {
  async sendCritical(message: string, context: any): Promise<void> {
    // Por WhatsApp al Product Owner
    await this.whatsappService.sendMessage({
      to: process.env.PRODUCT_OWNER_PHONE,
      text: `🚨 CRÍTICA: ${message}`,
    });

    // Por correo
    await this.emailService.sendEmail({
      to: process.env.PRODUCT_OWNER_EMAIL,
      subject: `[CRÍTICA] ${message}`,
      body: this.formatContext(context),
    });

    // Log siempre
    logger.error('Critical alert fired', { message, context });
  }

  async sendWarning(message: string, context: any): Promise<void> {
    await this.emailService.sendEmail({
      to: process.env.PRODUCT_OWNER_EMAIL,
      subject: `[Atención] ${message}`,
      body: this.formatContext(context),
    });
  }
}
```

**Health check endpoint:**

```typescript
app.get('/health', async (req, res) => {
  const checks = {
    db: await checkDatabase(),
    redis: await checkRedis(),
    timestamp: new Date().toISOString(),
  };

  const allHealthy = Object.values(checks).every((c) => c === true);

  res.status(allHealthy ? 200 : 503).json({
    status: allHealthy ? 'healthy' : 'unhealthy',
    checks,
  });
});
```

**Monitoreo externo (UptimeRobot o similar):** configurar ping al `/health` cada 5 minutos. Si falla 3 veces seguidas, alertar al Product Owner.

### 4.5. Anti-fatiga de Alertas

- **Deduplicación:** misma alerta no se repite en 1 hora.
- **Resolución automática:** si la condición vuelve a normalidad, enviar mensaje "Resuelto".
- **Escalamiento:** si una alerta crítica no se acusa en 30 min, escalar a un contacto secundario (segundo número o email del comité).

---

## 5 · Backups

### 5.1. Estrategia de Backup

**Tres capas:**

1. **Backups gestionados por Cloudways:**

   - Frecuencia según plan (típicamente diario).
   - Retención según plan (típicamente 7-30 días).
   - Restauración rápida desde panel.

2. **Backups propios automáticos:**

   - Frecuencia diaria (durante madrugada).
   - Retención: últimos 7 daily, últimos 4 weekly, últimos 12 monthly.
   - Almacenamiento: bucket S3-compatible o ubicación segura fuera de Cloudways.

3. **Snapshot manual antes de cambios riesgosos:**
   - Antes de migraciones grandes.
   - Antes de cambios masivos de configuración.
   - Antes de upgrades de PostgreSQL.

### 5.2. Implementación de Backup Diario

```bash
#!/bin/bash
# scripts/backup-db.sh

set -e

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILENAME="embajadores_db_${TIMESTAMP}.sql.gz"
BACKUP_PATH="/backups/${BACKUP_FILENAME}"

# Dump comprimido
PGPASSWORD=$DB_PASSWORD pg_dump \
  -h $DB_HOST \
  -U $DB_USER \
  -d $DB_NAME \
  --no-owner \
  --clean \
  --if-exists \
  | gzip > $BACKUP_PATH

# Verificar que el dump no esté vacío
if [ ! -s $BACKUP_PATH ]; then
  echo "ERROR: Backup file is empty"
  # Disparar alerta
  curl -X POST $ALERT_WEBHOOK -d '{"message":"Backup failed: empty file"}'
  exit 1
fi

# Subir a S3
aws s3 cp $BACKUP_PATH s3://embajadores-backups/daily/$BACKUP_FILENAME

# Limpiar backups locales antiguos (mantener solo últimos 7 días)
find /backups -name "embajadores_db_*.sql.gz" -mtime +7 -delete

echo "Backup completed: $BACKUP_FILENAME"
```

**Programar con cron:**

```cron
# Backup diario a las 3 AM
0 3 * * * /home/user/scripts/backup-db.sh >> /var/log/backup.log 2>&1
```

### 5.3. Backup de Archivos

Además de la BD, respaldar:

- Carpeta de uploads (QR generados, materiales del banco).
- Archivos de configuración no en repositorio.
- Variables de entorno (de manera segura, encriptadas).

### 5.4. Prueba de Restauración Trimestral

**Bandera C-10 del marco.** Es la diferencia entre tener backups y tener backups confiables.

**Procedimiento documentado (`runbooks/quarterly-backup-test.md`):**

1. **Reservar tiempo:** 2 horas.
2. **Crear ambiente de prueba:** instancia limpia, separada de staging.
3. **Descargar backup más reciente:** desde S3.
4. **Restaurar:** ejecutar dump.
5. **Verificar:**
   - Tablas críticas tienen datos.
   - Conteos coinciden con métricas conocidas.
   - Queries de smoke test funcionan.
6. **Documentar:** tiempo de restauración, problemas encontrados, acciones correctivas.
7. **Destruir ambiente de prueba.**

**Calendario:** primer lunes de marzo, junio, septiembre, diciembre.

### 5.5. RTO y RPO Objetivos

| Métrica                        | Objetivo MVP | Objetivo fase 2 |
| ------------------------------ | ------------ | --------------- |
| RPO (Recovery Point Objective) | 24 horas     | 1 hora          |
| RTO (Recovery Time Objective)  | 4 horas      | 1 hora          |

**Realidad:** con backups diarios, RPO máximo es 24h. Si se necesita RPO menor, considerar replicación streaming en fase 2.

---

## 6 · Ambientes

### 6.1. Tres Ambientes Confirmados

| Ambiente   | URL                           | Propósito              |
| ---------- | ----------------------------- | ---------------------- |
| Local      | `localhost:3000`              | Desarrollo             |
| Staging    | `staging.embajadores.dominio` | Testing pre-producción |
| Producción | `embajadores.dominio`         | Sistema real           |

### 6.2. Configuración Diferenciada

Variables de entorno por ambiente:

```bash
# .env.local (no commitear)
NODE_ENV=development
LOG_LEVEL=debug
DB_HOST=localhost
HUBSPOT_API_KEY=test_key
# ...

# .env.staging (configurado en Cloudways)
NODE_ENV=staging
LOG_LEVEL=debug
DB_HOST=staging-db.cloudways
# Credenciales separadas de prod

# .env.production (configurado en Cloudways)
NODE_ENV=production
LOG_LEVEL=info
DB_HOST=prod-db.cloudways
# Credenciales reales
```

### 6.3. Datos en Cada Ambiente

**Local:** datos sintéticos generados por seeders.

**Staging:** datos sintéticos similares a producción en volumen, pero SIN datos reales de personas. Si se necesita simular casos reales, anonimizar.

**Producción:** datos reales.

**Regla crítica:** datos personales reales NUNCA en staging o local. Si se necesita debuggear con datos reales, hacerlo en producción o con dump anonimizado.

### 6.4. Validación Antes de Cada Release

Cualquier cambio sigue el flujo:

```
local → push a feature branch → tests pasan →
PR a main → merge → deploy auto a staging →
QA en staging → deploy manual a prod
```

NUNCA deploy directo a producción sin pasar por staging (Marco A.7).

---

## 7 · CI/CD Pipeline

### 7.1. Tecnología

**MVP:** GitHub Actions (gratuito para repos privados con límites razonables).

### 7.2. Pipeline Básico

```yaml
# .github/workflows/ci-cd.yml
name: CI/CD

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_PASSWORD: test
        ports: ['5432:5432']
      redis:
        image: redis:7
        ports: ['6379:6379']

    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'

      - run: npm ci
      - run: npm run lint
      - run: npm run type-check
      - run: npx prisma migrate deploy
      - run: npm test

      - run: npm run build

  deploy-staging:
    needs: test
    if: github.ref == 'refs/heads/develop'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Deploy to Cloudways Staging
        # SSH a Cloudways y ejecutar git pull + restart
        run: |
          ssh ${{ secrets.STAGING_SSH }} '
            cd /home/master/applications/embajadores/public_html &&
            git pull origin develop &&
            npm ci --production &&
            npx prisma migrate deploy &&
            pm2 reload all
          '

  deploy-production:
    needs: test
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    environment: production # Requiere aprobación manual
    steps:
      - uses: actions/checkout@v4
      - name: Backup before deploy
        run: |
          ssh ${{ secrets.PROD_SSH }} '/scripts/backup-db.sh pre-deploy'

      - name: Deploy to Cloudways Production
        run: |
          ssh ${{ secrets.PROD_SSH }} '
            cd /home/master/applications/embajadores/public_html &&
            git pull origin main &&
            npm ci --production &&
            npx prisma migrate deploy &&
            pm2 reload all
          '

      - name: Smoke test
        run: |
          curl -f https://embajadores.dominio/health || exit 1
```

### 7.3. Reglas del Pipeline

- **Tests deben pasar** antes de cualquier deploy.
- **Linting estricto:** errores rompen el pipeline.
- **Migrations automáticas** en deploy. Si fallan, rollback automático.
- **Backup pre-deploy** en producción.
- **Smoke test post-deploy.**
- **Aprobación manual** para producción (mecanismo de GitHub Environments).

### 7.4. Estrategia de Branching

```
main          ────●─────●─────●  (producción, solo merges desde develop)
                  │     │     │
develop  ────●────●──●──●─────●  (staging, integración continua)
             │       │
feature      └───●───┘  (rama por feature, PR a develop)
```

**Reglas:**

- `main` representa lo que está en producción.
- `develop` representa lo que está en staging.
- Feature branches se mergean a `develop` vía PR con revisión.
- Promoción `develop` → `main` con PR explícito tras QA en staging.

### 7.5. Estrategia de Versionado

**Semantic Versioning** en `package.json`:

- `1.0.0` - Release inicial.
- `1.0.1` - Bug fix.
- `1.1.0` - Feature menor (compatible).
- `2.0.0` - Breaking change.

**Tags Git** automáticos en cada deploy a producción:

```bash
git tag -a v1.2.3 -m "Release v1.2.3"
git push origin v1.2.3
```

---

## 8 · Manejo de Releases

### 8.1. Tipos de Release

| Tipo   | Cuándo                    | Frecuencia                 |
| ------ | ------------------------- | -------------------------- |
| Hotfix | Bug crítico en producción | Cuando ocurra              |
| Patch  | Bug fixes acumulados      | Semanal o quincenal        |
| Minor  | Nueva funcionalidad menor | Mensual                    |
| Major  | Cambios estructurales     | Trimestral o por necesidad |

### 8.2. Checklist Pre-Release

Antes de promover `develop` a `main`:

- [ ] Todos los tests pasan en staging.
- [ ] QA manual de flujos críticos en staging completado.
- [ ] Migraciones de BD probadas en staging.
- [ ] Documentación actualizada.
- [ ] Changelog actualizado.
- [ ] Notificación a stakeholders si hay cambios visibles para usuarios.
- [ ] Ventana de release programada (idealmente fuera de horas pico).
- [ ] Plan de rollback documentado.
- [ ] Backup pre-release verificado.

### 8.3. Plan de Rollback

Si un deploy a producción tiene problemas críticos en los primeros 30 minutos:

**Rollback rápido:**

```bash
# 1. Volver a la versión anterior
ssh prod-server '
  cd /home/master/applications/embajadores/public_html &&
  git checkout v1.2.2 &&  # versión anterior
  npm ci --production &&
  pm2 reload all
'

# 2. Restaurar BD si las migraciones causaron problema
# (procedimiento separado, depende del cambio)

# 3. Verificar
curl -f https://embajadores.dominio/health
```

**Rollback con migración de BD reversible:**

Algunas migraciones son destructivas (DROP COLUMN). Política:

- En MVP, evitar migraciones destructivas. Usar enfoque **expand/migrate/contract**:
  1. **Expand:** agregar nueva estructura sin remover la antigua.
  2. **Migrate:** migrar datos.
  3. **Contract:** después de varios releases, remover estructura antigua.

Esto permite rollback sin perder datos.

### 8.4. Comunicación de Releases

**Cambios visibles a usuarios:**

- Banner en el portal con notas de actualización.
- Email opcional si el cambio es significativo.

**Cambios solo internos:**

- Solo en changelog interno.

**Mantenimiento programado:**

- Aviso 48h antes a embajadores activos.
- Página de "mantenimiento" durante la ventana.

---

## 9 · Operación del Día a Día

### 9.1. Tareas Diarias del Product Owner

- [ ] Revisar bandeja de aprobaciones (cierres pendientes).
- [ ] Revisar alertas activas.
- [ ] Verificar que backup nocturno se completó.

### 9.2. Tareas Semanales

- [ ] Revisar dashboard de métricas de negocio.
- [ ] Revisar disputas y casos abiertos.
- [ ] Revisar errores acumulados (5xx) de la semana.

### 9.3. Tareas Mensuales

- [ ] Generar reporte ejecutivo para alta gerencia.
- [ ] Revisar tasa de bounce/falla de comunicaciones.
- [ ] Revisar uso de límites de servicios externos.
- [ ] Auditoría de accesos al panel admin.

### 9.4. Tareas Trimestrales

- [ ] **Prueba de restauración de backups (CRÍTICO).**
- [ ] Auditoría de seguridad básica (revisión de logs sospechosos).
- [ ] Revisión de plantillas legales (T&C, privacidad) por si hay cambios necesarios.
- [ ] Reunión de comité con datos consolidados.

### 9.5. Tareas Anuales

- [ ] Rotación de credenciales de servicios externos.
- [ ] Rotación de claves de encriptación.
- [ ] Auditoría completa de seguridad (idealmente con asesor externo).
- [ ] Revisión de plan de continuidad de negocio.

---

## 10 · Runbooks Críticos

Cada uno debería ser un documento separado en `/docs/runbooks/`. Aquí los enumero con resumen:

### 10.1. `service-down.md` · Servicio Caído

1. Verificar `https://embajadores.dominio/health`.
2. Si responde: problema en frontend o ruta específica. Investigar logs.
3. Si no responde:
   - SSH a Cloudways.
   - `pm2 status` para ver estado del proceso Node.
   - `pm2 logs` para ver errores.
   - `pm2 restart all` si está crashed.
4. Si DB inaccesible:
   - Verificar estado de PostgreSQL en panel Cloudways.
   - Restart de instancia si necesario.
5. Comunicar a usuarios si caída supera 15 min.

### 10.2. `database-corruption.md` · Corrupción de BD

1. **NO entrar en pánico, NO hacer cambios sin pensar.**
2. Hacer snapshot inmediato del estado actual (incluso si está corrupto).
3. Identificar alcance: qué tablas, cuántos registros.
4. Si corrupción es localizada: restaurar tablas afectadas desde backup más reciente.
5. Si corrupción es generalizada: restaurar BD completa.
6. Verificar integridad post-restauración.
7. Documentar caso, identificar causa raíz.

### 10.3. `integration-down.md` · Integración Externa Caída

1. Verificar status page del provider (HubSpot, Brevo, Monetiza).
2. Si confirmado caído: monitorear, los reintentos del outbox manejarán recuperación automática.
3. Si lleva >2 horas: comunicar a usuarios afectados.
4. Si lleva >24 horas: contactar al provider.
5. Documentar incidente.

### 10.4. `data-leak.md` · Exposición de Datos

1. **Contener inmediatamente:** revocar credenciales comprometidas, suspender cuentas afectadas.
2. **Investigar:** revisar logs auditables, identificar alcance.
3. **Notificar internamente:** Product Owner, gerencia general, departamento legal.
4. **Notificar externamente según Ley 172-13:**
   - Autoridad nacional de protección de datos.
   - Titulares afectados.
5. **Documentar:** post-mortem completo.
6. **Remediar:** parchear vulnerabilidad, fortalecer controles.

### 10.5. `arco-deadline-approaching.md` · Solicitud ARCO Vencida

1. Identificar causa de retraso.
2. Si es complejidad legítima, comunicar al titular pidiendo extensión.
3. Si es por desatención, escalar a procesamiento prioritario.
4. Documentar para evitar repetición.

### 10.6. `mass-failure-notifications.md` · Fallo Masivo de Notificaciones

1. Verificar estado de Brevo y Monetiza.
2. Si solo Brevo falla: WhatsApp puede compensar.
3. Si ambos fallan: priorizar comunicación crítica por canal alterno (llamada manual a casos urgentes).
4. Investigar causa: límite alcanzado, plantilla rechazada, problema de credenciales.

### 10.7. `password-database-compromise.md` · Compromiso de Hashes de Contraseña

(Caso extremo, ojalá nunca usado.)

1. Forzar reset de contraseña a TODOS los usuarios.
2. Invalidar todas las sesiones activas.
3. Notificar a usuarios sobre la situación.
4. Investigar vector de compromiso.
5. Reportar a autoridad si aplica.

---

## 11 · Documentación Operativa

### 11.1. Documentos a Mantener Vivos

- `/docs/runbooks/*.md` - Procedimientos operativos.
- `/docs/security/incidents/*.md` - Post-mortems de incidentes.
- `/docs/architecture/*.md` - Esta documentación técnica AT01-AT08.
- `/docs/api/openapi.yaml` - Especificación de API.
- `/docs/legal/data-processing-record.md` - Registro de procesamiento de datos.
- `/CHANGELOG.md` - Cambios por versión.
- `/README.md` - Cómo arrancar el proyecto en local.

### 11.2. Cultura de Documentación

**Principio:** "si no está documentado, no existe".

Cuando se resuelve un incidente nuevo, agregar runbook. Cuando se decide algo importante, agregar al doc relevante. La documentación crece con el proyecto.

### 11.3. Knowledge Transfer Hipotético

Si el Product Owner se ausenta, otra persona técnica con esta documentación debe poder:

1. Entender el sistema (AT01).
2. Hacer un cambio simple (AT02-AT04).
3. Diagnosticar un problema (AT07 + runbooks).
4. Restaurar un backup (procedimiento documentado).
5. Manejar un incidente menor (runbooks).

Es la mitigación realista para single-point-of-failure.

---

## 12 · Costos Operativos Estimados

Para que la operación sea sostenible, estimación inicial mensual:

| Item                                 | Costo estimado USD/mes |
| ------------------------------------ | ---------------------- |
| Cloudways (servidor + BD)            | 50-100                 |
| Backups en S3 (espacio + transfer)   | 5-15                   |
| Brevo (plan según volumen)           | 0-30                   |
| Monetiza App (según mensajes)        | Variable               |
| HubSpot Free                         | 0                      |
| Dominio y SSL (Let's Encrypt)        | 1-2                    |
| Monitoreo externo (UptimeRobot Free) | 0                      |
| **Subtotal infraestructura**         | **~60-150**            |

Costos no técnicos (no incluidos):

- Recompensas a embajadores (presupuesto separado).
- Tiempo del Product Owner.
- Asesoría legal externa.

---

## 13 · Decisiones Pendientes

| Tema                               | Decisión                             |
| ---------------------------------- | ------------------------------------ |
| Agregador de logs externo          | Decidir cuando volumen lo justifique |
| Monitoreo APM (New Relic, Datadog) | Considerar fase 2                    |
| Replicación de BD (RPO < 24h)      | Considerar fase 2                    |
| Disaster Recovery completo         | Documentar en fase 2                 |

---

## 14 · Cómo Trabajar Este Documento con Claude Code

```
Contexto cargado:
- AT01 a AT06
- AT07_Observabilidad_Backups_DevOps.md (este doc)

Tarea: implementar el sistema de logging y métricas básicas.
Incluir: pino logger configurado con redaction, request ID middleware,
métricas de prom-client expuestas en /metrics, health check endpoint,
script de backup automatizado.
Stack: TypeScript, Express, pino, pino-http, prom-client.
```

---

**Fin de AT07 · Observabilidad, Backups y DevOps**

_Próximo y último documento: AT08 · Plan de Implementación por Fases._
