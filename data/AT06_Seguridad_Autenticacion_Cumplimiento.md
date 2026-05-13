# AT06 · Seguridad, Autenticación y Cumplimiento Técnico

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica de seguridad  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documentos previos:** AT01-AT05

---

## Propósito de Este Documento

Especificar las medidas técnicas de seguridad del sistema: autenticación robusta, autorización por roles, encriptación de datos sensibles, protección contra ataques comunes, implementación técnica de derechos ARCO, y cumplimiento técnico de la Ley 172-13.

Este documento es **crítico**. Un fallo en seguridad puede:

- Exponer datos personales de embajadores y referidos (responsabilidad legal directa).
- Permitir manipulación fraudulenta del programa (riesgo financiero).
- Comprometer la integridad de los registros auditables (riesgo legal).
- Generar pérdida de confianza irreparable.

**Lectura obligatoria antes de implementar cualquier endpoint o flujo de autenticación.**

---

## 1 · Modelo de Amenazas

### 1.1. Actores Maliciosos Considerados

| Actor                       | Capacidad                                 | Objetivo plausible                              |
| --------------------------- | ----------------------------------------- | ----------------------------------------------- |
| Atacante externo anónimo    | Acceso a internet, conocimiento básico    | Robar credenciales, acceder a datos, vandalizar |
| Embajador malicioso         | Cuenta legítima, conocimiento del sistema | Manipular atribuciones, fraude de recompensas   |
| Referido malicioso          | Acceso a landing pública                  | Inundar sistema, scrape de embajadores          |
| Empleado interno con acceso | Credenciales de admin                     | Robo de datos, manipulación                     |
| Atacante avanzado           | Recursos significativos                   | Compromiso completo del sistema                 |

### 1.2. Vectores de Ataque Priorizados

| Vector                                         | Probabilidad | Impacto | Prioridad de mitigación |
| ---------------------------------------------- | ------------ | ------- | ----------------------- |
| Brute force en login                           | Alta         | Medio   | ALTA                    |
| Inyección SQL                                  | Media        | Alto    | ALTA                    |
| XSS (Cross-Site Scripting)                     | Media        | Alto    | ALTA                    |
| CSRF                                           | Media        | Medio   | MEDIA                   |
| Robo de tokens (XSS, sniffing)                 | Media        | Alto    | ALTA                    |
| Manipulación de URLs (IDOR)                    | Alta         | Alto    | ALTA                    |
| DDoS                                           | Media        | Alto    | MEDIA                   |
| Compromiso de credenciales externas (API keys) | Baja         | Alto    | ALTA                    |
| Webhooks maliciosos no autenticados            | Alta         | Medio   | ALTA                    |
| Ingeniería social a admin                      | Media        | Crítico | ALTA                    |

### 1.3. Lo que NO se Cubre en MVP

Por restricciones de un solo desarrollador, NO se cubren en MVP (quedan para fase 2):

- Pentesting profesional.
- WAF (Web Application Firewall) avanzado.
- Detección de intrusiones (IDS/IPS).
- Análisis de comportamiento anómalo con IA.
- Bug bounty program.

Se cubren con buenas prácticas básicas de desarrollo y configuración.

---

## 2 · Autenticación

### 2.1. Esquema General

Sistema de autenticación basado en **JWT (JSON Web Tokens)** con:

- **Access token:** vida corta (1 hora), enviado en cada request.
- **Refresh token:** vida larga (30 días), solo para renovar access token.
- **Rotación de refresh tokens:** cada renovación genera nuevo refresh token e invalida el anterior.
- **2FA obligatorio:** para administradores, comité y gerencia (Bandera C-04 del marco, decisión confirmada).
- **2FA opcional:** para embajadores en MVP, con plan de hacerlo obligatorio en fase 2.

### 2.2. Política de Contraseñas

Requisitos mínimos:

```typescript
const PASSWORD_POLICY = {
  minLength: 8,
  maxLength: 128,
  requireUppercase: true,
  requireLowercase: true,
  requireNumber: true,
  requireSpecialChar: false, // No exigir, complica para usuarios menos técnicos
  preventCommonPasswords: true, // Bloquear top 1000 contraseñas comunes
  preventEmailAsPassword: true,
  preventNameAsPassword: true,
};
```

**Hash:** bcrypt con cost factor 12.

```typescript
import bcrypt from 'bcrypt';

const BCRYPT_ROUNDS = 12;

async function hashPassword(password: string): Promise<string> {
  return bcrypt.hash(password, BCRYPT_ROUNDS);
}

async function verifyPassword(password: string, hash: string): Promise<boolean> {
  return bcrypt.compare(password, hash);
}
```

**No alternativas:** NO usar SHA, NO usar MD5, NO almacenar en plano nunca.

### 2.3. Implementación de JWT

```typescript
// shared/auth/jwt.service.ts
import jwt from 'jsonwebtoken';

class JwtService {
  private accessSecret = process.env.JWT_ACCESS_SECRET;
  private refreshSecret = process.env.JWT_REFRESH_SECRET;

  generateTokenPair(user: User): TokenPair {
    const payload = {
      sub: user.externalId,
      email: user.email,
      role: user.role,
      brandId: user.brandId,
      ambassadorId: user.ambassadorId, // Solo si es embajador
    };

    const accessToken = jwt.sign(payload, this.accessSecret, {
      expiresIn: '1h',
      issuer: 'embajadores-bdcg-bdrex',
      audience: 'embajadores-app',
    });

    const refreshToken = jwt.sign(
      { sub: user.externalId, jti: generateUuid() }, // jti único para rotación
      this.refreshSecret,
      { expiresIn: '30d' },
    );

    return { accessToken, refreshToken };
  }

  verifyAccessToken(token: string): JwtPayload {
    try {
      return jwt.verify(token, this.accessSecret, {
        issuer: 'embajadores-bdcg-bdrex',
        audience: 'embajadores-app',
      }) as JwtPayload;
    } catch (error) {
      if (error.name === 'TokenExpiredError') {
        throw new TokenExpiredError();
      }
      throw new InvalidTokenError();
    }
  }
}
```

**Secrets:** mínimo 32 caracteres aleatorios. Generar con:

```bash
openssl rand -base64 32
```

Almacenar en variables de entorno, NO en código.

### 2.4. Almacenamiento de Tokens en Cliente

**Decisión crítica para producción:**

| Opción                     | Pro                    | Contra                   | Recomendación        |
| -------------------------- | ---------------------- | ------------------------ | -------------------- |
| localStorage               | Fácil de implementar   | Vulnerable a XSS         | **NO en producción** |
| sessionStorage             | Se borra al cerrar tab | Vulnerable a XSS         | NO                   |
| Cookie httpOnly + Secure   | Protegida contra XSS   | Requiere CSRF protection | **SÍ en producción** |
| Memory + IndexedDB cifrado | Más seguro             | Más complejo             | Considerar           |

**Recomendación final para MVP:**

- **Access token:** en memoria (Zustand store no persistido).
- **Refresh token:** en cookie `httpOnly`, `Secure`, `SameSite=Strict`.

```typescript
// Configuración de cookie de refresh
res.cookie('refresh_token', refreshToken, {
  httpOnly: true,
  secure: process.env.NODE_ENV === 'production',
  sameSite: 'strict',
  maxAge: 30 * 24 * 60 * 60 * 1000, // 30 días
  path: '/api/v1/auth/refresh', // Solo se envía a este endpoint
});
```

### 2.5. Implementación de 2FA con TOTP

**TOTP (Time-based One-Time Password)** según RFC 6238. Compatible con Google Authenticator, Authy, 1Password, etc.

```typescript
// shared/auth/totp.service.ts
import * as speakeasy from 'speakeasy';
import * as qrcode from 'qrcode';

class TotpService {
  generateSecret(userEmail: string): TotpSetup {
    const secret = speakeasy.generateSecret({
      name: `Embajadores (${userEmail})`,
      issuer: 'BDCG-BDREX',
      length: 32,
    });

    return {
      secret: secret.base32, // Encriptar antes de guardar
      otpauthUrl: secret.otpauth_url,
    };
  }

  async generateQrCode(otpauthUrl: string): Promise<string> {
    return qrcode.toDataURL(otpauthUrl);
  }

  verifyToken(secret: string, token: string): boolean {
    return speakeasy.totp.verify({
      secret,
      encoding: 'base32',
      token,
      window: 1, // Aceptar 1 ventana antes/después (~30s) por desfase de reloj
    });
  }

  generateBackupCodes(count: number = 8): string[] {
    return Array.from({ length: count }, () => crypto.randomBytes(4).toString('hex').toUpperCase());
  }
}
```

**Encriptación del secret:** el secret de TOTP en BD se almacena encriptado con clave del servidor (KMS o variable de entorno):

```typescript
// shared/crypto/encryption.service.ts
import crypto from 'crypto';

class EncryptionService {
  private algorithm = 'aes-256-gcm';
  private key = Buffer.from(process.env.FIELD_ENCRYPTION_KEY!, 'hex'); // 32 bytes

  encrypt(plaintext: string): string {
    const iv = crypto.randomBytes(12);
    const cipher = crypto.createCipheriv(this.algorithm, this.key, iv);

    let encrypted = cipher.update(plaintext, 'utf8', 'hex');
    encrypted += cipher.final('hex');

    const authTag = cipher.getAuthTag();

    // Formato: iv:authTag:encrypted
    return `${iv.toString('hex')}:${authTag.toString('hex')}:${encrypted}`;
  }

  decrypt(ciphertext: string): string {
    const [ivHex, authTagHex, encrypted] = ciphertext.split(':');
    const iv = Buffer.from(ivHex, 'hex');
    const authTag = Buffer.from(authTagHex, 'hex');

    const decipher = crypto.createDecipheriv(this.algorithm, this.key, iv);
    decipher.setAuthTag(authTag);

    let decrypted = decipher.update(encrypted, 'hex', 'utf8');
    decrypted += decipher.final('utf8');

    return decrypted;
  }
}
```

### 2.6. Backup Codes

Al activar 2FA, se generan 8 códigos de respaldo de un solo uso. El usuario los descarga/guarda. Si pierde acceso al autenticador, puede usar un código de respaldo para entrar.

Cada código se hashea (bcrypt) antes de guardar. Al usarse, se marca como consumido.

```sql
CREATE TABLE backup_codes (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(id),
  code_hash VARCHAR(500) NOT NULL,
  used_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

### 2.7. Protección Contra Brute Force

**Lockout incremental:**

```typescript
async function recordFailedLogin(userId: number): Promise<void> {
  const user = await this.repo.getUserById(userId);
  const newCount = user.failed_login_attempts + 1;

  let lockUntil: Date | null = null;

  if (newCount >= 10) {
    lockUntil = new Date(Date.now() + 60 * 60 * 1000); // 1 hora
  } else if (newCount >= 5) {
    lockUntil = new Date(Date.now() + 15 * 60 * 1000); // 15 minutos
  } else if (newCount >= 3) {
    lockUntil = new Date(Date.now() + 60 * 1000); // 1 minuto
  }

  await this.repo.updateLoginFailure(userId, newCount, lockUntil);

  if (newCount === 5) {
    // Notificar al usuario por email
    await this.notifyAccountLocked(user);
  }
}
```

**Reseteo:** cualquier login exitoso resetea el contador a 0.

**Rate limiting adicional por IP:** además del lockout por usuario, limitar intentos por IP.

### 2.8. Verificación de Correo

Al registrarse, el usuario recibe correo con enlace de verificación. No puede usar el sistema completo hasta verificar.

```typescript
async function sendVerificationEmail(user: User) {
  const token = generateSecureToken(64);
  const tokenHash = hashToken(token);

  await this.repo.storeVerificationToken(user.id, tokenHash, 24 * 60 * 60); // 24h

  const verifyUrl = `${baseUrl}/verificar?token=${token}`;

  await this.emailService.sendTemplatedEmail({
    templateCode: 'auth.email_verification',
    recipientEmail: user.email,
    variables: { firstName: user.firstName, verifyUrl },
  });
}
```

### 2.9. Recuperación de Contraseña

Flujo seguro:

1. Usuario solicita recuperación con su email.
2. **Respuesta siempre exitosa** (no revelar si el email existe).
3. Si el email existe en BD, generar token, enviar correo con enlace.
4. El enlace tiene token de un solo uso, expira en 1 hora.
5. Al hacer clic, usuario establece nueva contraseña.
6. Todas las sesiones del usuario se invalidan tras cambio de contraseña.

```typescript
async function requestPasswordReset(email: string): Promise<void> {
  const user = await this.repo.findUserByEmail(email);

  if (!user) {
    // Espera artificial para evitar timing attack
    await sleep(randomBetween(50, 200));
    return; // Respuesta exitosa siempre
  }

  const token = generateSecureToken(64);
  const tokenHash = hashToken(token);
  const expiresAt = new Date(Date.now() + 60 * 60 * 1000); // 1h

  await this.repo.storePasswordResetToken(user.id, tokenHash, expiresAt);

  await this.emailService.sendTemplatedEmail({
    templateCode: 'auth.password_reset',
    recipientEmail: user.email,
    variables: {
      firstName: user.firstName,
      resetUrl: `${baseUrl}/recuperar/cambiar?token=${token}`,
      expiresIn: '1 hora',
    },
  });
}
```

### 2.10. Sesiones y Logout

Tabla `sessions` (definida en AT02) registra cada login. Al hacer logout, se invalida la sesión específica. Al cambiar contraseña o suspender usuario, se invalidan todas las sesiones.

**Logout en todos los dispositivos:** opción visible en configuración del usuario.

---

## 3 · Autorización · Roles y Permisos

### 3.1. Modelo Basado en Roles (RBAC)

5 roles definidos en AT02:

- `ambassador`
- `administrator`
- `committee`
- `management`
- `system`

Cada endpoint declara qué roles pueden acceder.

### 3.2. Matriz Detallada de Permisos

| Recurso/Acción                           | embajador (sus datos) | administrator | committee | management |
| ---------------------------------------- | --------------------- | ------------- | --------- | ---------- |
| **Embajadores**                          |                       |               |           |            |
| Ver propio perfil                        | ✓                     | ✗             | ✗         | ✗          |
| Editar propio perfil                     | ✓                     | ✗             | ✗         | ✗          |
| Ver perfil de cualquier embajador        | ✗                     | ✓             | ✓         | ✓          |
| Editar perfil de embajador               | ✗                     | ✓             | ✗         | ✓          |
| Ver datos sensibles (cédula completa)    | ✗                     | ✓             | ✓         | ✓          |
| Suspender temporalmente                  | ✗                     | ✗             | ✓         | ✓          |
| Suspender definitivamente                | ✗                     | ✗             | ✓         | ✓          |
| Restablecer suspendido                   | ✗                     | ✗             | ✗         | ✓          |
| **Referidos**                            |                       |               |           |            |
| Ver lista propia (datos limitados)       | ✓                     | -             | -         | -          |
| Ver cualquier referido (datos completos) | ✗                     | ✓             | ✓         | ✓          |
| Editar datos de referido                 | ✗                     | ✓             | ✗         | ✗          |
| **Recompensas**                          |                       |               |           |            |
| Ver recompensas propias                  | ✓                     | -             | -         | -          |
| Solicitar acumulación                    | ✓                     | -             | -         | -          |
| Firmar acuse de recibo                   | ✓                     | -             | -         | -          |
| Ver pendientes de aprobación             | ✗                     | ✓             | ✓         | ✓          |
| Aprobar < umbral USD 1000                | ✗                     | ✓             | ✓         | ✓          |
| Aprobar >= umbral USD 1000               | ✗                     | ✗             | ✓         | ✓          |
| Rechazar                                 | ✗                     | ✓             | ✓         | ✓          |
| Modificar entregada                      | ✗                     | ✗             | ✓         | ✓          |
| **Disputas**                             |                       |               |           |            |
| Ver disputas                             | ✗                     | ✓             | ✓         | ✓          |
| Resolver disputa                         | ✗                     | ✓             | ✓         | ✓          |
| Decidir apelación de disputa             | ✗                     | ✗             | ✗         | ✓          |
| **Investigaciones**                      |                       |               |           |            |
| Ver investigaciones                      | ✗                     | ✓             | ✓         | ✓          |
| Abrir investigación                      | ✗                     | ✓             | ✓         | ✓          |
| Resolver investigación                   | ✗                     | ✗             | ✓         | ✓          |
| Decidir apelación de investigación       | ✗                     | ✗             | ✗         | ✓          |
| **ARCO**                                 |                       |               |           |            |
| Procesar solicitud ARCO                  | ✗                     | ✓             | ✗         | ✓          |
| Ejecutar cancelación de datos            | ✗                     | ✓             | ✗         | ✓          |
| **Configuración**                        |                       |               |           |            |
| Ver configuración                        | ✗                     | ✓             | ✓         | ✓          |
| Cambiar parámetros operativos            | ✗                     | ✓             | ✗         | ✓          |
| Cambiar parámetros financieros           | ✗                     | ✗             | ✗         | ✓          |
| **Auditoría**                            |                       |               |           |            |
| Ver logs de auditoría                    | ✗                     | ✓ (limitado)  | ✓         | ✓          |
| Exportar logs                            | ✗                     | ✗             | ✗         | ✓          |
| **Reportes**                             |                       |               |           |            |
| Ver dashboard ejecutivo                  | ✗                     | ✓             | ✓         | ✓          |
| Ver reportes mensuales                   | ✗                     | ✓             | ✓         | ✓          |
| Generar reportes ad-hoc                  | ✗                     | ✓             | ✗         | ✓          |

### 3.3. Implementación de Guards

```typescript
// shared/auth/guards.ts
export function requireAuth(req: Request, res: Response, next: NextFunction) {
  const token = extractTokenFromHeader(req);

  if (!token) {
    return res.status(401).json({ error: { code: 'AUTHENTICATION_REQUIRED' } });
  }

  try {
    const payload = jwtService.verifyAccessToken(token);
    req.user = payload;
    next();
  } catch (error) {
    if (error instanceof TokenExpiredError) {
      return res.status(401).json({ error: { code: 'TOKEN_EXPIRED' } });
    }
    return res.status(401).json({ error: { code: 'INVALID_TOKEN' } });
  }
}

export function requireRole(...roles: UserRole[]) {
  return (req: Request, res: Response, next: NextFunction) => {
    if (!req.user) {
      return res.status(401).json({ error: { code: 'AUTHENTICATION_REQUIRED' } });
    }

    if (!roles.includes(req.user.role)) {
      return res.status(403).json({
        error: { code: 'INSUFFICIENT_PERMISSIONS' },
      });
    }

    next();
  };
}

// Uso
router.post(
  '/admin/approvals/:id/approve',
  requireAuth,
  requireRole('administrator', 'committee', 'management'),
  approvalController.approve,
);
```

### 3.4. Validación de Ownership

Para endpoints donde el embajador accede a sus propios datos, validar ownership:

```typescript
export function requireOwnership(getOwnerId: (req: Request) => Promise<string>) {
  return async (req: Request, res: Response, next: NextFunction) => {
    const ownerId = await getOwnerId(req);

    if (ownerId !== req.user.sub) {
      return res.status(403).json({
        error: { code: 'INSUFFICIENT_PERMISSIONS' },
      });
    }

    next();
  };
}

// Uso
router.get(
  '/ambassadors/me/rewards/:rewardId',
  requireAuth,
  requireRole('ambassador'),
  requireOwnership(async (req) => {
    const reward = await rewardRepo.findByExternalId(req.params.rewardId);
    return reward?.ambassador.user.externalId;
  }),
  rewardController.getOne,
);
```

### 3.5. Validación de Permisos por Monto

Los umbrales financieros (USD 1000 para autonomía del admin) se leen de configuración:

```typescript
async function approveReward(rewardId: string, userId: string): Promise<void> {
  const reward = await rewardRepo.findById(rewardId);
  const user = await userRepo.findById(userId);
  const threshold = await configRepo.get('admin.autonomous_threshold_usd');

  // Si supera umbral, requiere committee o management
  if (reward.amount_usd >= threshold && user.role === 'administrator') {
    throw new BusinessRuleError(
      'INSUFFICIENT_PERMISSIONS',
      `Monto supera umbral autónomo. Debe escalar al comité.`,
    );
  }

  // Proceder con aprobación
  // ...
}
```

---

## 4 · Encriptación de Campos Sensibles

### 4.1. Qué se Encripta y Qué No

| Campo                | Tratamiento                  | Justificación                          |
| -------------------- | ---------------------------- | -------------------------------------- |
| Contraseñas          | Hash bcrypt                  | Nunca se necesita el plaintext         |
| TOTP secrets         | Encriptación AES-256-GCM     | Necesitamos descifrar para validar     |
| Document_id (cédula) | Encriptación reversible      | Necesario para mostrar/imprimir        |
| Email                | NO encriptado                | Necesario para queries y comparaciones |
| Phone                | NO encriptado                | Necesario para WhatsApp                |
| Tokens de reset      | Hash SHA-256                 | Solo necesitamos verificar, no leer    |
| Refresh tokens       | Hash                         | Mismo razonamiento                     |
| Direcciones          | Encriptación si se almacenan | Datos sensibles según uso              |

### 4.2. Implementación de Encriptación a Nivel de Campo

Para campos como `document_id`:

```typescript
// modules/ambassador/ambassador.repository.ts
class AmbassadorRepository {
  async create(data: AmbassadorData): Promise<Ambassador> {
    return this.prisma.ambassador.create({
      data: {
        ...data,
        document_id: encryptionService.encrypt(data.document_id),
      },
    });
  }

  async findById(id: string): Promise<Ambassador | null> {
    const ambassador = await this.prisma.ambassador.findUnique({ where: { id } });
    if (!ambassador) return null;

    return {
      ...ambassador,
      document_id: encryptionService.decrypt(ambassador.document_id),
    };
  }

  // Para búsquedas por document_id (raras), comparar hash
  async findByDocumentHash(documentHash: string): Promise<Ambassador | null> {
    return this.prisma.ambassador.findFirst({
      where: { document_id_hash: documentHash },
    });
  }
}
```

**Patrón hash + cipher para búsquedas:**

```sql
ALTER TABLE ambassadors
ADD COLUMN document_id_hash VARCHAR(64);

CREATE INDEX idx_ambassadors_doc_hash ON ambassadors(document_id_hash);
```

Al guardar: `document_id_encrypted` y `document_id_hash` (SHA-256 del original).
Al buscar: hashear el query y buscar por hash.

### 4.3. Gestión de Claves de Encriptación

**Decisión MVP:** clave única en variable de entorno (`FIELD_ENCRYPTION_KEY`).

**Decisión fase 2:** considerar AWS KMS, Google Cloud KMS, o Hashicorp Vault para gestión de claves rotables.

**Rotación de clave:**

- Procedimiento documentado: nueva clave, re-encriptar todos los campos en lote, retirar clave anterior.
- Frecuencia: anual o ante sospecha de compromiso.
- Mantener clave anterior por 30 días tras rotación para casos de emergencia.

### 4.4. Encriptación en Tránsito

**Obligatorio:**

- HTTPS/TLS 1.2+ en toda comunicación HTTP.
- HSTS habilitado en producción.
- Certificados Let's Encrypt vía Cloudways (renovación automática).

**Verificación:**

```javascript
// Middleware que rechaza HTTP en producción
app.use((req, res, next) => {
  if (process.env.NODE_ENV === 'production' && req.protocol !== 'https') {
    return res.redirect(`https://${req.host}${req.url}`);
  }
  next();
});

app.use(
  helmet({
    hsts: {
      maxAge: 31536000, // 1 año
      includeSubDomains: true,
      preload: true,
    },
  }),
);
```

---

## 5 · Protección Contra Ataques Comunes

### 5.1. SQL Injection

**Mitigación principal:** Prisma ORM. Prisma usa parámetros preparados nativamente. NO se construyen queries SQL con concatenación de strings.

```typescript
// CORRECTO con Prisma
const user = await prisma.user.findUnique({
  where: { email: userInput.email },
});

// NUNCA hacer raw queries con concatenación
// ❌ INCORRECTO
const user = await prisma.$queryRaw`
  SELECT * FROM users WHERE email = '${userInput.email}'
`;

// ✅ Si necesitas raw query, usar parámetros
const user = await prisma.$queryRaw`
  SELECT * FROM users WHERE email = ${userInput.email}
`;
```

### 5.2. XSS (Cross-Site Scripting)

**Mitigaciones:**

1. **React escapa automáticamente** todo output salvo `dangerouslySetInnerHTML`.

2. **Content Security Policy (CSP):**

```typescript
import helmet from 'helmet';

app.use(
  helmet.contentSecurityPolicy({
    directives: {
      defaultSrc: ["'self'"],
      scriptSrc: ["'self'", "'strict-dynamic'"],
      styleSrc: ["'self'", "'unsafe-inline'"], // Tailwind requiere unsafe-inline
      imgSrc: ["'self'", 'data:', 'https:'],
      connectSrc: ["'self'", 'https://api.brevo.com', 'https://api.hubapi.com'],
      fontSrc: ["'self'"],
      objectSrc: ["'none'"],
      mediaSrc: ["'self'"],
      frameSrc: ["'none'"],
    },
  }),
);
```

3. **Validación de inputs con Zod** previene la mayoría de payloads maliciosos.

4. **Sanitización de HTML** si en algún punto aceptamos HTML del usuario (no es el caso en MVP, pero si se agrega):

```typescript
import DOMPurify from 'isomorphic-dompurify';

const cleanHtml = DOMPurify.sanitize(userInput);
```

### 5.3. CSRF (Cross-Site Request Forgery)

**Mitigaciones:**

1. **JWT en header `Authorization`** (no en cookie automática) para la mayoría de requests. Esto previene CSRF naturalmente.

2. **SameSite cookies** para refresh token:

```typescript
res.cookie('refresh_token', token, {
  httpOnly: true,
  secure: true,
  sameSite: 'strict', // Cookie nunca se envía en cross-site requests
});
```

3. **CSRF tokens** para endpoints sensibles que sí usan cookies (raro, pero por si acaso):

```typescript
import csrf from 'csurf';
const csrfProtection = csrf({ cookie: true });

router.post('/sensitive-endpoint', csrfProtection, controller.handle);
```

### 5.4. IDOR (Insecure Direct Object Reference)

Vulnerabilidad clásica: un usuario cambia el ID en la URL para acceder a recursos de otro usuario.

**Mitigación:** validación de ownership en cada endpoint que recibe un ID.

```typescript
router.get(
  '/embajadores/me/referidos/:referralId',
  requireAuth,
  requireRole('ambassador'),
  async (req, res, next) => {
    // Verificar que este referido pertenece al embajador autenticado
    const referral = await referralRepo.findByExternalId(req.params.referralId);

    if (!referral) {
      return res.status(404).json({ error: { code: 'RESOURCE_NOT_FOUND' } });
    }

    if (referral.ambassador.user.externalId !== req.user.sub) {
      return res.status(403).json({ error: { code: 'INSUFFICIENT_PERMISSIONS' } });
    }

    req.referral = referral;
    next();
  },
  controller.getOne,
);
```

### 5.5. Mass Assignment

Riesgo: el cliente envía campos no deseados que terminan en BD.

**Mitigación:** validación con Zod whitelist de campos permitidos.

```typescript
const updateProfileSchema = z
  .object({
    phone: z.string().optional(),
    preferred_contact_time: z.string().optional(),
    // NO incluir: role, is_active, ambassador_code, etc.
  })
  .strict(); // strict() rechaza campos no listados
```

### 5.6. DDoS y Rate Limiting

**Implementación con Redis:**

```typescript
import rateLimit from 'express-rate-limit';
import RedisStore from 'rate-limit-redis';

const authLimiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutos
  max: 5, // 5 intentos
  store: new RedisStore({ client: redisClient }),
  message: { error: { code: 'RATE_LIMIT_EXCEEDED' } },
  standardHeaders: true,
  legacyHeaders: false,
  keyGenerator: (req) => req.ip,
});

router.post('/auth/login', authLimiter, controller.login);
```

**Límites por endpoint:**

| Endpoint                  | Límite                          |
| ------------------------- | ------------------------------- |
| `/auth/login`             | 5 por 15 min por IP             |
| `/auth/forgot-password`   | 3 por hora por IP               |
| `/auth/refresh`           | 10 por minuto por refresh token |
| `/referrals/register`     | 10 por hora por IP              |
| `/api/v1/*` (autenticado) | 100 por minuto por usuario      |

### 5.7. Open Redirect

Si el sistema redirige según parámetro de URL, validar que el destino sea interno:

```typescript
function safeRedirect(url: string, defaultPath: string): string {
  const allowedDomains = ['embajadores.dominio.com'];

  try {
    const parsed = new URL(url, 'https://embajadores.dominio.com');
    if (allowedDomains.includes(parsed.hostname)) {
      return parsed.pathname + parsed.search;
    }
  } catch {
    // URL inválida
  }

  return defaultPath;
}
```

### 5.8. Validación de Webhooks

Implementación detallada en AT05. Resumen:

- Validar firma HMAC.
- Idempotencia con event_id.
- Rate limit por origen.

---

## 6 · Logs Auditables

### 6.1. Eventos que SIEMPRE se Loguean

Tabla `audit_logs` (definida en AT02). Eventos críticos:

- Login exitoso y fallido.
- Cambio de contraseña.
- Activación/desactivación de 2FA.
- Cambios de estado del embajador (suspensión, restablecimiento).
- Aprobación, escalamiento, rechazo de cierres.
- Entrega de recompensa.
- Apertura, resolución y apelación de disputas.
- Apertura, resolución y apelación de investigaciones.
- Solicitudes ARCO recibidas y resueltas.
- Cambios en configuración del programa.
- Acciones administrativas sensibles.
- Acceso a datos de otros usuarios por administradores.

### 6.2. Estructura del Log

```typescript
interface AuditLogEntry {
  event_type: AuditEventType;
  actor_user_id: number | null;
  actor_role: UserRole | null;
  actor_ip: string;
  actor_user_agent: string;
  target_entity_type: string;
  target_entity_id: number;
  target_entity_external_id: string;
  description: string;
  before_state: Record<string, any> | null; // Estado antes del cambio
  after_state: Record<string, any> | null; // Estado después
  context_data: Record<string, any>; // Datos adicionales
  occurred_at: Date;
}
```

### 6.3. Helper para Logging

```typescript
// shared/audit/audit-logger.ts
class AuditLogger {
  async log(event: AuditLogInput): Promise<void> {
    const entry = {
      event_type: event.eventType,
      actor_user_id: event.actor?.userId,
      actor_role: event.actor?.role,
      actor_ip: event.actor?.ip,
      actor_user_agent: event.actor?.userAgent,
      target_entity_type: event.target.type,
      target_entity_id: event.target.id,
      target_entity_external_id: event.target.externalId,
      description: event.description,
      before_state: event.beforeState ?? null,
      after_state: event.afterState ?? null,
      context_data: event.context ?? {},
      occurred_at: new Date(),
    };

    // Insertar SIN await en hot path crítico, o con try-catch que no rompa
    try {
      await this.repo.insert(entry);
    } catch (error) {
      // Log a archivo como fallback
      logger.error('Audit log failed', { entry, error });
    }
  }
}

// Uso
await auditLogger.log({
  eventType: 'reward_approved',
  actor: {
    userId: req.user.id,
    role: req.user.role,
    ip: req.ip,
    userAgent: req.headers['user-agent'],
  },
  target: { type: 'reward', id: reward.id, externalId: reward.externalId },
  description: `Recompensa aprobada por monto USD ${reward.amount_usd}`,
  beforeState: { status: 'pending_approval' },
  afterState: { status: 'in_consolidation', consolidation_ends_at: reward.consolidation_ends_at },
  context: { ambassador_id: reward.ambassador_id, referral_id: reward.referral_id },
});
```

### 6.4. Inmutabilidad

Los logs auditables **nunca se modifican ni se borran**. Restricciones:

```sql
-- Trigger que previene UPDATE y DELETE en audit_logs
CREATE OR REPLACE FUNCTION prevent_audit_modification()
RETURNS TRIGGER AS $$
BEGIN
  RAISE EXCEPTION 'Audit logs are immutable';
END;
$$ language 'plpgsql';

CREATE TRIGGER prevent_audit_update
BEFORE UPDATE ON audit_logs
FOR EACH ROW EXECUTE FUNCTION prevent_audit_modification();

CREATE TRIGGER prevent_audit_delete
BEFORE DELETE ON audit_logs
FOR EACH ROW EXECUTE FUNCTION prevent_audit_modification();
```

### 6.5. Acceso a Logs

Solo `committee` y `management` pueden ver logs sin restricción. `administrator` ve solo los relacionados a operaciones que tiene autorizadas.

Endpoint con paginación, filtros y exportación:

```typescript
GET /api/v1/admin/audit-logs?
  event_type=reward_approved&
  actor_id=123&
  from=2026-01-01&
  to=2026-01-31&
  page=1&per_page=50
```

---

## 7 · Implementación Técnica de Derechos ARCO

### 7.1. Acceso (A)

**Endpoint:** procesa solicitud ARCO de tipo `access`.

**Acción técnica:**

```typescript
async function processAccessRequest(arcoRequest: ArcoRequest): Promise<AccessReport> {
  const titular = await this.identifyTitular(arcoRequest);

  const report = {
    personal_data: await this.gatherPersonalData(titular),
    processing_purposes: this.getProcessingPurposes(titular.type),
    retention_period: this.getRetentionPeriod(titular.type),
    third_parties: this.getThirdPartiesSharing(titular),
    consent_history: await this.gatherConsentHistory(titular),
    data_modifications: await this.gatherDataModifications(titular),
    arco_rights_explanation: this.getArcoRightsExplanation(),
  };

  const pdfUrl = await this.generatePdfReport(report, arcoRequest.case_number);

  await this.emailService.sendAccessReport(arcoRequest.requester_email, pdfUrl);

  return report;
}
```

### 7.2. Rectificación (R)

```typescript
async function processRectification(arcoRequest: ArcoRequest): Promise<void> {
  const titular = await this.identifyTitular(arcoRequest);
  const changes = this.parseRectificationRequest(arcoRequest.request_details);

  // Validar cambios
  for (const change of changes) {
    await this.validateChange(change);
  }

  // Aplicar en transacción
  await this.prisma.$transaction(async (tx) => {
    for (const change of changes) {
      // Cambio en BD propia
      await tx.ambassador.update({
        where: { id: titular.id },
        data: { [change.field]: change.newValue },
      });

      // Log auditable
      await this.auditLogger.log({
        eventType: 'arco_rectification',
        actor: {
          /* ... */
        },
        target: { type: 'ambassador', id: titular.id },
        beforeState: { [change.field]: change.oldValue },
        afterState: { [change.field]: change.newValue },
      });
    }

    // Marcar ARCO como ejecutado
    await tx.arcoRequest.update({
      where: { id: arcoRequest.id },
      data: { status: 'completed', resolved_at: new Date() },
    });
  });

  // Sincronizar con sistemas externos (HubSpot)
  await this.outboxRepo.enqueue({
    event_type: 'ambassador.rectified_external_sync',
    payload: { titular_id: titular.id, changes },
  });

  // Confirmación al titular
  await this.emailService.sendRectificationConfirmation(arcoRequest);
}
```

### 7.3. Cancelación (C)

El más complejo técnicamente. Tres niveles de cancelación:

**Nivel 1 · Anonimización (preferido para cumplir con auditoría):**

```typescript
async function anonymizeAmbassador(ambassadorId: number): Promise<void> {
  await this.prisma.$transaction(async (tx) => {
    // Reemplazar campos identificables con valores anónimos
    await tx.ambassador.update({
      where: { id: ambassadorId },
      data: {
        // Datos personales anonimizados
        // Pero mantener IDs y atribuciones para auditoría
      },
    });

    await tx.user.update({
      where: { id: user.id },
      data: {
        email: `deleted_${ambassadorId}@anonymized.local`,
        full_name: '[Datos eliminados a solicitud del titular]',
        password_hash: 'INVALID_LOGIN_BLOCKED',
        is_active: false,
        deleted_at: new Date(),
      },
    });

    // Auditoría
    await this.auditLogger.log({
      eventType: 'arco_cancellation_executed',
      // ...
    });
  });
}
```

**Nivel 2 · Eliminación física (cuando legalmente requerido):**

```typescript
async function physicallyDeleteAmbassadorData(ambassadorId: number): Promise<void> {
  // Verificar primero que no hay obligaciones legales activas
  const activeContracts = await this.checkActiveContracts(ambassadorId);
  if (activeContracts.length > 0) {
    throw new BusinessRuleError(
      'CANNOT_DELETE_WITH_ACTIVE_CONTRACTS',
      'No se puede eliminar mientras existan contratos comerciales activos',
    );
  }

  // Eliminar campos personales pero mantener registros con UUID anónimo
  // Conservar solo lo legalmente requerido (montos, fechas, eventos abstractos)

  await this.prisma.$transaction(async (tx) => {
    await tx.ambassador.update({
      where: { id: ambassadorId },
      data: {
        document_id: encryptionService.encrypt('DELETED'),
        phone: 'DELETED',
        // Mantener: ambassador_code, brand_id, totales agregados, audit_logs
      },
    });

    // Las recompensas, referidos y disputas mantienen su registro
    // pero con datos personales anonimizados
  });
}
```

**Reglas críticas:**

- Auditoría legal: NUNCA borrar `audit_logs`. Anonimizar referencias dentro si es necesario.
- Datos fiscales: conservar por plazo legal aunque se solicite cancelación.
- Datos contractuales: conservar mientras haya contrato activo.

### 7.4. Oposición (O)

```typescript
async function processOpposition(arcoRequest: ArcoRequest): Promise<void> {
  const titular = await this.identifyTitular(arcoRequest);
  const oppositions = this.parseOppositionRequest(arcoRequest);

  await this.prisma.$transaction(async (tx) => {
    for (const opposition of oppositions) {
      switch (opposition.target) {
        case 'marketing_communications':
          await tx.user.update({
            where: { id: titular.userId },
            data: { metadata: { ...titular.metadata, opposed_to_marketing: true } },
          });
          break;

        case 'analytics_metrics':
          // Marcar para excluir de métricas
          break;

        case 'visibility_to_ambassador':
          // Caso especial: oposición del referido a visibilidad
          await this.handleReferralVisibilityOpposition(titular, tx);
          break;
      }
    }
  });
}
```

### 7.5. Plazo de Respuesta y Reclamación

- **Plazo:** 15 días hábiles según marco A.6.
- Si no se responde en plazo, generar alerta automática al admin.
- Si el titular no queda satisfecho, derecho a reclamación ante autoridad nacional. Documentar canal de contacto.

---

## 8 · Otros Aspectos de Cumplimiento Técnico

### 8.1. Consentimiento Informado · Evidencia Técnica

Cada consentimiento (T&C, Política de Privacidad, visibilidad) genera registro:

```typescript
{
  user_id: number,
  consent_type: 'terms' | 'privacy' | 'visibility',
  version: '1.0',
  granted_at: Date,
  ip: string,
  user_agent: string,
  // Hash del documento aceptado para evidencia legal
  document_hash: string,
  signature_method: 'checkbox_explicit',
}
```

### 8.2. Versionado de Documentos Legales

Cada vez que se actualiza T&C o Política de Privacidad:

1. Guardar versión anterior en archivo histórico.
2. Generar nuevo hash.
3. Notificar a usuarios existentes (Cláusula 13 de T&C: 10 días de aviso).
4. Al primer login post-actualización, requerir aceptación explícita de nueva versión.

### 8.3. Registro de Procesamiento de Datos

Mantener registro centralizado de **qué datos se procesan, con qué finalidad, base legal, plazo de conservación**. Esto es exigible por la autoridad de protección de datos.

Documento separado: `/docs/legal/data-processing-record.md`. Mantenerlo actualizado al agregar campos o procesos nuevos.

### 8.4. Anonimización para Reportes Internos

Cuando se generan reportes internos para alta gerencia (que no requieren identidades individuales), se anonimizan:

```typescript
function anonymizeAmbassadorForReport(ambassador: Ambassador): AnonymizedAmbassador {
  return {
    id_hash: hashId(ambassador.external_id),
    brand: ambassador.brand,
    project_segment: ambassador.primary_project.segment,
    total_referrals: ambassador.total_referrals,
    closed_count: ambassador.total_closed_referrals,
    // SIN nombre, cédula, contacto
  };
}
```

---

## 9 · Headers de Seguridad HTTP

Configurar `helmet` en Express:

```typescript
import helmet from 'helmet';

app.use(
  helmet({
    contentSecurityPolicy: {
      /* configurada arriba */
    },
    hsts: { maxAge: 31536000, includeSubDomains: true, preload: true },
    frameguard: { action: 'deny' }, // X-Frame-Options: DENY
    noSniff: true, // X-Content-Type-Options: nosniff
    xssFilter: true, // X-XSS-Protection
    referrerPolicy: { policy: 'strict-origin-when-cross-origin' },
  }),
);
```

---

## 10 · Manejo de Secretos en CI/CD

### 10.1. NUNCA en Repositorio

- NUNCA commitear `.env` con valores reales.
- `.env.example` con placeholders es OK.
- `.gitignore` debe incluir todos los archivos `.env*` excepto `.env.example`.

### 10.2. Secrets en Cloudways

Variables de entorno se configuran en panel de Cloudways. Acceso restringido a Product Owner.

### 10.3. Auditoría de Accesos

Quien tenga acceso al panel de Cloudways tiene acceso a todos los secretos. Limitar este acceso al mínimo necesario.

---

## 11 · Plan de Respuesta a Incidentes de Seguridad

### 11.1. Tipos de Incidentes

| Incidente                      | Severidad | Tiempo de respuesta          |
| ------------------------------ | --------- | ---------------------------- |
| Compromiso de credenciales     | CRÍTICA   | Inmediato                    |
| Acceso no autorizado detectado | CRÍTICA   | Inmediato                    |
| Brute force masivo             | ALTA      | < 1 hora                     |
| Vulnerabilidad reportada       | ALTA      | < 24h                        |
| Webhook con firma inválida     | MEDIA     | < 24h                        |
| Patrón sospechoso en logs      | BAJA      | Revisar en próxima auditoría |

### 11.2. Procedimiento de Respuesta

**Para incidente crítico:**

1. **Contener:** invalidar credenciales comprometidas, suspender cuentas afectadas, bloquear IPs si aplica.
2. **Investigar:** revisar logs auditables, identificar alcance.
3. **Erradicar:** remover causa raíz (parche, cambio de configuración, etc.).
4. **Recuperar:** restablecer servicio normal.
5. **Documentar:** post-mortem detallado en `/docs/security/incidents/`.
6. **Notificar:** si afecta datos personales según Ley 172-13, notificar a la autoridad y a los titulares afectados.

### 11.3. Comunicación a Usuarios

Si se confirma exposición de datos personales:

- Notificación clara a usuarios afectados (correo).
- Explicación de qué datos.
- Acciones que el usuario debe tomar (cambiar contraseña, revisar transacciones, etc.).
- Compromiso de la empresa en remediar.

---

## 12 · Decisiones Pendientes y Banderas Vinculadas

| Tema                                            | Decisión            | Bandera del marco |
| ----------------------------------------------- | ------------------- | ----------------- |
| 2FA obligatorio admins                          | Implementado en MVP | C-04 (resuelta)   |
| Notificación previa al investigado              | A definir con legal | B-07              |
| Marcado anónimo de dispositivos                 | A definir con legal | B-08              |
| Designación formal de responsable de privacidad | A definir           | B-16              |
| Validación legal final de procedimientos ARCO   | A definir           | B-15              |
| KMS gestionado vs clave en ENV                  | Considerar fase 2   | (técnica)         |

---

## 13 · Cómo Trabajar Este Documento con Claude Code

```
Contexto cargado:
- AT01 a AT05
- AT06_Seguridad_Autenticacion_Cumplimiento.md (este doc)

Tarea: implementar el módulo de autenticación completo.
Incluir: registro, login con bcrypt, JWT con access+refresh, 2FA con TOTP,
lockout incremental, recuperación de contraseña, verificación de correo,
guards de autorización, audit logs de todos los eventos de auth.
Stack: TypeScript, Express, Prisma, jsonwebtoken, bcrypt, speakeasy, qrcode.
Tests obligatorios: lockout, JWT expirado, TOTP con desfase de reloj,
ownership en endpoints sensibles.
```

---

**Fin de AT06 · Seguridad, Autenticación y Cumplimiento Técnico**

_Próximo documento recomendado: AT07 · Observabilidad, Backups y DevOps._
