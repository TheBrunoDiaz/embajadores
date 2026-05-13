# AT01 · Visión General de la Arquitectura

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica fundamental  
**Documento maestro de referencia:** Marco Teórico v1.0

---

## Propósito de Este Documento

Establecer la visión técnica unificada del sistema completo: cómo se conectan las piezas, qué decisiones macro están tomadas, qué principios guían la implementación, y cómo los demás documentos técnicos (AT02 a AT08) se relacionan entre sí.

Este documento es el "mapa del territorio". Antes de implementar cualquier pieza específica, el desarrollador debe conocer lo que está aquí.

---

## 1 · Diagrama Conceptual del Sistema

```
                          ┌─────────────────────────────────────┐
                          │        USUARIOS DEL SISTEMA         │
                          ├─────────────────────────────────────┤
                          │                                     │
                          │  Embajador  Referido  Administrador │
                          │  (mobile)   (mobile)  (desktop)     │
                          │                                     │
                          └────────────────┬────────────────────┘
                                           │
                                           ▼
                          ┌─────────────────────────────────────┐
                          │     CAPA DE PRESENTACIÓN            │
                          │     Next.js (Frontend SSR/CSR)      │
                          ├─────────────────────────────────────┤
                          │                                     │
                          │  Portal     Landing      Panel      │
                          │  Embajador  Referido     Admin      │
                          │                                     │
                          └────────────────┬────────────────────┘
                                           │
                                  HTTPS / API REST
                                           │
                                           ▼
                          ┌─────────────────────────────────────┐
                          │     CAPA DE APLICACIÓN              │
                          │     Node.js + Express/Fastify       │
                          ├─────────────────────────────────────┤
                          │                                     │
                          │  Auth   Embajador   Referido        │
                          │  Recompensa   Disputa   ARCO        │
                          │  Antifraude   Sync   Notificaciones │
                          │                                     │
                          └────────────────┬────────────────────┘
                                           │
                                           ▼
              ┌────────────────────────────┼────────────────────────────┐
              │                            │                            │
              ▼                            ▼                            ▼
    ┌──────────────────┐      ┌────────────────────┐      ┌────────────────────┐
    │  CAPA DE DATOS   │      │  INTEGRACIONES     │      │  OBSERVABILIDAD    │
    │  PostgreSQL      │      │  EXTERNAS          │      │                    │
    ├──────────────────┤      ├────────────────────┤      ├────────────────────┤
    │                  │      │                    │      │                    │
    │  · Embajadores   │      │  · HubSpot (API)   │      │  · Logs            │
    │  · Referidos     │      │  · Brevo (Email)   │      │  · Alertas         │
    │  · Recompensas   │      │  · Monetiza App    │      │  · Métricas        │
    │  · Disputas      │      │    (WhatsApp)      │      │  · Dashboard       │
    │  · Investiga-    │      │                    │      │    técnico         │
    │    ciones        │      │                    │      │                    │
    │  · Logs auditab. │      │                    │      │                    │
    │  · ARCO          │      │                    │      │                    │
    │                  │      │                    │      │                    │
    └──────────────────┘      └────────────────────┘      └────────────────────┘
```

---

## 2 · Stack Técnico Confirmado

### 2.1. Lenguajes y Frameworks

| Capa              | Tecnología        | Versión recomendada          | Justificación                                                                        |
| ----------------- | ----------------- | ---------------------------- | ------------------------------------------------------------------------------------ |
| Frontend          | Next.js           | 14.x o superior (App Router) | SSR para landing pública, CSR para portales privados, mobile-first nativo            |
| Backend           | Node.js           | 20.x LTS                     | Estable, amplia comunidad, alineado con stack confirmado en marco                    |
| Framework backend | Express o Fastify | Express 4.x / Fastify 4.x    | Express por simplicidad y abundancia de ejemplos; Fastify si se prioriza performance |
| Base de datos     | PostgreSQL        | 15.x o 16.x                  | Soporte robusto a JSON, tipos avanzados, transacciones ACID, alineado con marco      |
| Cache             | Redis             | 7.x                          | Sesiones, rate limiting, jobs en cola                                                |
| ORM               | Prisma            | 5.x                          | Type-safe, migrations automáticas, productivo con Claude Code                        |

**Decisión:** Express se recomienda sobre Fastify para MVP porque Claude Code tiene mucho más material entrenado sobre Express, lo que reduce errores de generación. Fastify se puede considerar en fase 2 si surge necesidad de performance.

### 2.2. Hosting e Infraestructura

| Componente                 | Plataforma                                            | Notas                                                 |
| -------------------------- | ----------------------------------------------------- | ----------------------------------------------------- |
| Hosting de aplicación      | Cloudways (Ubuntu + Apache/Nginx)                     | Decisión del marco; evaluable si surgen limitaciones  |
| Base de datos              | PostgreSQL gestionada en Cloudways                    | Backups gestionados por proveedor más backups propios |
| Almacenamiento de archivos | Cloudways disk + considerar S3-compatible para fase 2 | QR, flyers generados, materiales del banco            |
| Cache Redis                | Cloudways add-on o instancia dedicada                 | Considerar si Cloudways no lo provee fácilmente       |
| Email transaccional        | Brevo                                                 | Vía SMTP o API                                        |
| WhatsApp                   | Monetiza App con WhatsApp Business API                | Vía API de Monetiza                                   |
| CRM operacional            | HubSpot Free                                          | Vía API REST                                          |

### 2.3. Herramientas de Desarrollo

| Herramienta       | Propósito                             |
| ----------------- | ------------------------------------- |
| Git + GitHub      | Control de versiones                  |
| Claude Code CLI   | Asistente principal de desarrollo     |
| ESLint + Prettier | Estandarización de código             |
| TypeScript        | Tipado estricto en backend y frontend |
| Jest o Vitest     | Testing unitario e integración        |
| Playwright        | Testing end-to-end                    |
| Postman / Bruno   | Testing manual de API                 |
| pgAdmin o DBeaver | Administración de PostgreSQL          |

**Decisión sobre TypeScript:** se recomienda firmemente usar TypeScript en todo el stack. Con un solo desarrollador y asistencia de IA, el tipado estricto previene una clase grande de errores que serían difíciles de detectar de otra forma.

---

## 3 · Principios Arquitectónicos Rectores

### 3.1. Aplicación Propia como Fuente de Verdad

La base de datos PostgreSQL en Cloudways es la **única fuente de verdad** para:

- Atribución embajador-referido.
- Estado de recompensas.
- Logs auditables.
- Casos ARCO, disputas, investigaciones.
- Configuración de parámetros del programa.

HubSpot es CRM operacional, **no fuente de verdad**. Todo lo que importa para la lógica del programa vive en la BD propia. HubSpot recibe datos de leads para que el equipo comercial trabaje, pero las decisiones del programa se toman con datos propios.

### 3.2. Capa CRM Reemplazable

La integración con HubSpot debe estar **detrás de una interfaz abstracta**. El código de negocio no conoce HubSpot directamente; conoce un servicio "CrmService" que encapsula las operaciones necesarias. Si en el futuro se cambia HubSpot por otro CRM, solo se reemplaza la implementación de CrmService, no la lógica de negocio.

```typescript
// Interface abstracta
interface CrmService {
  createLead(data: LeadData): Promise<CrmLead>;
  updateLeadStatus(externalId: string, status: LeadStatus): Promise<void>;
  getLeadById(externalId: string): Promise<CrmLead | null>;
  // ...
}

// Implementación concreta
class HubSpotCrmService implements CrmService {
  /* ... */
}

// En el futuro
class PipedriveCrmService implements CrmService {
  /* ... */
}
```

### 3.3. Sistema Configurable, No Hardcoded

Todas las reglas que potencialmente cambien deben vivir como **parámetros configurables**, no como constantes en el código:

- Tabla de recompensas por segmento.
- Plazos (60 días de consolidación, 90 días de lead frío, etc.).
- Umbrales (USD 1000 para escalamiento al comité, etc.).
- SLAs (24-48 horas, 15 días, etc.).
- Plantillas de comunicación (email y WhatsApp).
- Patrones antifraude habilitados.

**Implementación:** tabla `program_config` en PostgreSQL con clave-valor, leída con cache en Redis. El administrador puede actualizar valores desde panel administrativo sin tocar código.

### 3.4. Robustez Sobre Velocidad

Todas las decisiones técnicas privilegian **estabilidad y defensibilidad** sobre rapidez de implementación. En particular:

- **Validación exhaustiva** de inputs en cada endpoint.
- **Transacciones de base de datos** para operaciones críticas (firma de contrato, entrega de recompensa, etc.).
- **Idempotencia** en endpoints que pueden ser llamados múltiples veces.
- **Manejo explícito de errores** con logs estructurados.
- **Tests** para flujos críticos (atribución, consolidación, antifraude).

Esto significa que el MVP toma más tiempo, pero el sistema es defensible legalmente y resiste casos límite.

### 3.5. Multi-Marca Nativo

El sistema soporta nativamente BDCG y BDREX como marcas distintas. Toda entidad relevante (embajador, referido, proyecto, recompensa) tiene atributo `brand` o `brand_id` desde el día uno. Las experiencias visuales (correos, landing, portal) se personalizan por marca.

**Implementación:** tabla `brands` con configuración por marca (logo, paleta, dominio de correo, URLs específicas).

### 3.6. Trazabilidad Completa

Cada acción crítica del sistema queda registrada con:

- Timestamp exacto.
- Actor (usuario o sistema).
- Acción realizada.
- Datos antes y después (cuando aplique).
- IP y dispositivo (cuando aplique).

**Implementación:** tabla `audit_logs` general con estructura flexible (JSON para datos contextuales).

### 3.7. Mobile-First

El frontend se diseña primero para móvil (viewport ~360px). Los breakpoints suben desde ahí. NO se diseña para escritorio y se "adapta" a móvil. Esto facilita la migración a PWA en fase 2 y respeta la realidad de uso del embajador.

### 3.8. Diseño para Falla

Las integraciones externas (HubSpot, Brevo, Monetiza) **van a fallar** en algún momento. El sistema no asume que estén disponibles. Cuando una integración falla:

- El usuario no se queda esperando indefinidamente.
- La operación crítica se completa en la BD propia.
- La sincronización con el sistema externo se reintenta.
- El administrador es notificado si la falla persiste.

**Implementación:** patrón de **outbox pattern** para integraciones críticas. El evento se persiste en BD propia, un job en background lo procesa hacia el sistema externo con reintentos.

---

## 4 · Topología de Despliegue

### 4.1. Ambientes

El sistema vive en al menos **tres ambientes** desde el día uno:

| Ambiente   | URL ejemplo                 | Propósito                                           |
| ---------- | --------------------------- | --------------------------------------------------- |
| Local      | localhost:3000              | Desarrollo en máquina del Product Owner             |
| Staging    | staging.embajadores.dominio | Testing pre-producción, validación de integraciones |
| Producción | embajadores.dominio         | Sistema real con datos reales                       |

**Decisión:** staging es **no negociable** desde MVP. Marco A.7 lo confirmó como proceso formal de release. Sin staging, cualquier cambio puede romper producción y no hay vuelta atrás rápida.

### 4.2. Subdominios y Rutas

Estructura de URLs propuesta:

| URL                                         | Propósito                                 |
| ------------------------------------------- | ----------------------------------------- |
| `embajadores.[dominio]`                     | Portal del embajador (login + dashboard)  |
| `embajadores.[dominio]/registro`            | Pantalla de registro al programa          |
| `embajadores.[dominio]/invitacion/u?id=...` | Landing dinámica del referido             |
| `embajadores.[dominio]/admin`               | Panel administrativo (acceso restringido) |
| `embajadores.[dominio]/api/v1/*`            | API REST del backend                      |
| `embajadores.[dominio]/privacidad/arco`     | Formulario público de solicitudes ARCO    |

**Notas:**

- Todo bajo el mismo subdominio reduce complejidad de CORS y cookies.
- El path `/admin` está protegido por roles + 2FA obligatorio.
- El path `/api/v1` indica versionado para futuras migraciones.

### 4.3. Configuración de DNS y SSL

- Subdominio `embajadores` apuntando a Cloudways.
- SSL/TLS certificado (Let's Encrypt vía Cloudways o equivalente).
- HTTPS forzado, HTTP redirige a HTTPS.
- HSTS habilitado en producción.

---

## 5 · Modelo de Roles y Permisos

### 5.1. Roles del Sistema

| Rol             | Descripción                           | Acceso                                                   |
| --------------- | ------------------------------------- | -------------------------------------------------------- |
| `embajador`     | Cliente registrado en el programa     | Portal del embajador, sus propios datos                  |
| `administrador` | Product Owner u operador del programa | Panel admin, todos los datos, decisiones operativas      |
| `comite`        | Miembro del comité administrador      | Panel admin con permisos de aprobación, lectura ampliada |
| `gerencia`      | Gerencia general                      | Panel admin con permisos de apelación y vista global     |
| `system`        | Acciones automatizadas del sistema    | Logs auditables como actor del sistema                   |

### 5.2. Matriz Simplificada de Permisos

| Acción                          | embajador | administrador | comite | gerencia |
| ------------------------------- | --------- | ------------- | ------ | -------- |
| Ver su propio perfil            | ✓         | ✓             | ✓      | ✓        |
| Ver perfil de otros embajadores | ✗         | ✓             | ✓      | ✓        |
| Aprobar cierre < USD 1000       | ✗         | ✓             | ✓      | ✓        |
| Aprobar cierre >= USD 1000      | ✗         | ✗             | ✓      | ✓        |
| Suspender embajador             | ✗         | ✗             | ✓      | ✓        |
| Decidir apelación               | ✗         | ✗             | ✗      | ✓        |
| Cambiar parámetros del programa | ✗         | ✓             | ✗      | ✓        |
| Procesar solicitud ARCO         | ✗         | ✓             | ✗      | ✗        |

La matriz completa se detalla en AT06 (Seguridad).

---

## 6 · Convenciones de Código y Estructura del Proyecto

### 6.1. Estructura de Directorios Propuesta

Estructura monorepo simple para MVP:

```
embajadores/
├── apps/
│   ├── web/                    # Next.js (frontend)
│   │   ├── src/
│   │   │   ├── app/            # App Router
│   │   │   ├── components/
│   │   │   ├── hooks/
│   │   │   ├── lib/
│   │   │   └── styles/
│   │   ├── public/
│   │   └── package.json
│   │
│   └── api/                    # Node.js (backend)
│       ├── src/
│       │   ├── modules/        # Por dominio: embajador, referido, etc.
│       │   ├── shared/         # Utils, middlewares, errors
│       │   ├── integrations/   # HubSpot, Brevo, Monetiza
│       │   ├── jobs/           # Background jobs
│       │   └── server.ts
│       ├── prisma/
│       │   ├── schema.prisma
│       │   └── migrations/
│       └── package.json
│
├── packages/
│   ├── shared-types/           # Tipos compartidos frontend/backend
│   └── shared-utils/           # Helpers compartidos
│
├── docs/                       # Esta documentación técnica
├── scripts/                    # Scripts de utilidad (seed, deploy, etc.)
├── .env.example
├── docker-compose.yml          # Para desarrollo local
└── package.json                # Workspace root
```

**Decisión:** monorepo con workspaces de npm/pnpm. Simplifica desarrollo con un solo desarrollador y permite compartir tipos entre frontend y backend sin duplicar.

### 6.2. Convenciones de Nombres

| Elemento              | Convención           | Ejemplo                    |
| --------------------- | -------------------- | -------------------------- |
| Tablas BD             | snake_case plural    | `ambassadors`, `referrals` |
| Columnas BD           | snake_case           | `created_at`, `is_active`  |
| Modelos TypeScript    | PascalCase singular  | `Ambassador`, `Referral`   |
| Variables y funciones | camelCase            | `getAmbassadorById`        |
| Constantes            | SCREAMING_SNAKE_CASE | `MAX_REFERRALS_PER_HOUR`   |
| Componentes React     | PascalCase           | `AmbassadorDashboard`      |
| Archivos componentes  | PascalCase           | `AmbassadorDashboard.tsx`  |
| Archivos utilidades   | kebab-case           | `format-currency.ts`       |

### 6.3. Estructura de Módulo Backend

Cada módulo del backend sigue estructura consistente:

```
modules/ambassador/
├── ambassador.controller.ts    # Endpoints HTTP
├── ambassador.service.ts       # Lógica de negocio
├── ambassador.repository.ts    # Acceso a datos (vía Prisma)
├── ambassador.validator.ts     # Validación de inputs (Zod)
├── ambassador.types.ts         # Tipos del dominio
└── ambassador.test.ts          # Tests
```

Esta separación facilita la mantenibilidad y hace que cada parte sea testeable independientemente.

### 6.4. Idioma del Código

**Decisión:** código en **inglés** (variables, funciones, comentarios técnicos), **comunicación con usuario en español** (mensajes UI, correos, WhatsApp). Esto es estándar internacional y permite que cualquier desarrollador (humano o IA) trabaje sin barrera idiomática.

Excepción: las cadenas de texto destinadas al usuario final viven en archivos de localización (`/locales/es/...`) en español de RD.

---

## 7 · Decisiones Macro Tomadas

### 7.1. NO Microservicios en MVP

El sistema es un **monolito modular** desde el inicio. Cada módulo está bien delimitado, pero todos viven en el mismo proceso. Razones:

- Un solo desarrollador.
- Volumen esperado bajo (100-500 embajadores, 50-200 referidos/mes).
- Microservicios introducen complejidad de despliegue, observabilidad, comunicación entre servicios.
- Si en el futuro un módulo necesita escalar independientemente, la modularidad permite extraerlo.

### 7.2. NO GraphQL en MVP

API REST tradicional. Razones:

- Simpler para un solo desarrollador.
- Claude Code tiene más material entrenado en REST.
- GraphQL agrega complejidad sin beneficio claro para este volumen.
- Migrar a GraphQL en el futuro es viable si surge necesidad.

### 7.3. NO Server-Sent Events ni WebSockets en MVP

Las actualizaciones en el portal del embajador se hacen con **polling cada 60 segundos** o cuando el usuario hace una acción. WebSockets agregan complejidad y costos sin beneficio claro para este caso de uso (las notificaciones críticas llegan vía WhatsApp y correo, no requieren tiempo real en el portal).

### 7.4. NO Aplicación Nativa en MVP

El portal es web responsive mobile-first. La conversión a PWA queda como mejora de fase 2 (Marco AT07 lo discute). NO se considera app nativa en iOS/Android salvo decisión explícita futura.

### 7.5. SÍ Sistema de Cola de Jobs

Para operaciones que pueden tomar tiempo o que dependen de servicios externos:

- Envío de correos.
- Envío de WhatsApp.
- Sincronización con HubSpot.
- Generación de reportes.
- Backups programados.

Implementación: **BullMQ** (sobre Redis). Es estándar en Node.js, robusto y bien documentado.

### 7.6. SÍ Internacionalización Mínima

Aunque el programa es solo en español de RD, los textos visibles al usuario viven en archivos de localización desde el día uno. Esto facilita:

- Cambios de redacción sin tocar código.
- Correcciones del departamento legal sobre textos sensibles.
- Eventual expansión a otros idiomas si surge.

---

## 8 · Relación Entre Documentos Técnicos

```
                    AT01 (Visión General) ← ESTE DOCUMENTO
                          │
        ┌─────────────────┼─────────────────┐
        ▼                 ▼                 ▼
  AT02 (Datos)      AT03 (API)        AT04 (Frontend)
        │                 │                 │
        └─────────────────┼─────────────────┘
                          │
                          ▼
                   AT05 (Integraciones)
                          │
                          ▼
                   AT06 (Seguridad)
                          │
                          ▼
                   AT07 (Observabilidad/DevOps)
                          │
                          ▼
                   AT08 (Plan de Implementación)
```

**Cómo leer la documentación técnica:**

1. **Empezar por AT01** (este documento) para entender el panorama.
2. **Pasar a AT02** para entender el modelo de datos. Sin este, los siguientes no tienen sentido.
3. **AT03 y AT04 en paralelo** para entender API y frontend. Se pueden leer en cualquier orden, pero AT03 antes facilita.
4. **AT05** cuando vayas a tocar integraciones específicas.
5. **AT06** antes de implementar autenticación o cualquier funcionalidad sensible (debe leerse antes de tocar código de auth).
6. **AT07** cuando vayas a desplegar el sistema.
7. **AT08** como guía de orden de implementación: qué construir primero, qué después.

---

## 9 · Decisiones Pendientes a Validar

Estas son banderas técnicas que NO están cerradas en este punto. Requieren decisión antes de avanzar mucho con código:

### 9.1. Verificación de Límites Reales de HubSpot Free

**Bandera C-06 del marco maestro.** Antes de implementar la integración con HubSpot (AT05), validar:

- Cantidad máxima de propiedades personalizadas.
- Límite de workflows.
- Rate limit de la API.
- Campos disponibles en plan gratuito.

**Acción:** revisar documentación oficial de HubSpot Free, idealmente confirmar con un caso de prueba antes de profundizar.

### 9.2. Estructura Específica del Catálogo de Proveedores

**Bandera B-04 del marco maestro.** Si las recompensas en bienes físicos están en MVP, necesitamos catálogo de proveedores con datos específicos. Si quedan para fase 2, el modelo de datos puede simplificarse.

**Acción:** confirmar con alta gerencia si bienes físicos van en MVP.

### 9.3. Decisiones Específicas de Finanzas

**Banderas B-02 a B-06 del marco maestro.** Tope anual, tratamiento contable, retención fiscal. Estas decisiones impactan campos de la BD y cálculos del sistema.

**Acción:** reunión con departamento de finanzas antes de cerrar esquema de tabla `rewards` y `tax_documents`.

### 9.4. Procedimiento Final de Notificación al Investigado

**Bandera B-07 del marco maestro.** Si se decide notificar previamente, se requiere flujo adicional. Si no, el flujo actual del J08 se mantiene.

**Acción:** validar con asesor legal antes de implementar J08 técnicamente.

---

## 10 · Recomendaciones Operativas para Empezar

Antes de escribir la primera línea de código, recomiendo:

1. **Crear el repositorio en GitHub** con la estructura propuesta vacía.
2. **Configurar ambiente local** con docker-compose (PostgreSQL + Redis).
3. **Configurar Cloudways** con PostgreSQL y crear ambiente de staging.
4. **Configurar cuenta de HubSpot Free** y validar límites (bandera C-06).
5. **Configurar cuenta de Brevo** y obtener API key.
6. **Confirmar acceso a Monetiza App** y obtener credenciales.
7. **Cargar parámetros base** del programa en tabla `program_config` (recompensas, plazos, etc.).
8. **Implementar primero el módulo de autenticación** (es el más sensible y bloquea otros módulos).

Este pre-trabajo evita descubrir bloqueos cuando ya tienes mucho código escrito.

---

## 11 · Cómo Usar Este Documento con Claude Code

Este documento, junto con el marco maestro y los journeys, debe formar parte del **contexto inicial** que pasas a Claude Code en cada sesión de desarrollo. Sugerencia:

```
# Estructura de prompt inicial recomendada

System: Eres un asistente de desarrollo trabajando en el sistema
del Programa Embajadores BDCG/BDREX.

Contexto cargado:
- Programa_Embajadores_Marco_Teorico_Maestro.md (decisiones de negocio)
- AT01_Vision_General_Arquitectura.md (este doc, decisiones macro)
- AT02_Modelo_Datos.md (estructura de BD)
- [otros AT según el área que estés tocando]
- [journey específico si estás implementando un flujo concreto]

Stack: Next.js 14 (App Router) + Node.js 20 + Express + PostgreSQL 15 + Prisma
Idioma de código: TypeScript en inglés
Idioma de UI: Español de RD
```

Esto reduce drásticamente el riesgo de que Claude Code genere código que contradice decisiones tomadas.

---

**Fin de AT01 · Visión General de la Arquitectura**

_Próximo documento recomendado: AT02 · Modelo de Datos y Base de Datos._
