# Convenciones de Código — Programa Embajadores

Estas convenciones aplican a todos los sprints SP01-SP32. Son obligatorias, no sugerencias. Cualquier excepción debe justificarse en el PR con un comentario `// EXCEPTION: razón`.

---

## TypeScript Estricto

- `strict: true` en `tsconfig.json` — sin negociación.
- **Prohibido `any`**. Si el tipo realmente es desconocido, usar `unknown` y narrowing explícito.
- **Prohibido `@ts-ignore`** salvo para workarounds documentados de bugs de librerías externas. Siempre acompañado de un comentario que explique el bug y el issue de seguimiento.
- **Prohibido `as T`** salvo en boundaries de parsing (p.ej. al leer de `JSON.parse`). En ese caso, validar con Zod antes del cast.
- Preferir `interface` sobre `type` para shapes de objetos; usar `type` para unions, intersections y aliases.

```typescript
// ✗ Prohibido
const data: any = fetchSomething();
// @ts-ignore
const result = riskyOperation();

// ✓ Correcto
const data: unknown = fetchSomething();
const parsed = MySchema.parse(data); // Zod valida antes de usar
```

---

## Imports

- **Type imports separados:** usar `import type { T }` para tipos puros.
- **Sin imports de barrel circular.** Preferir imports directos al archivo fuente.
- **Paths absolutos** configurados vía `tsconfig.paths` (p.ej. `@/lib/...`, `@/modules/...`). Sin imports relativos de más de 2 niveles (`../../..` es señal de mal diseño de módulo).

```typescript
// ✓ Correcto
import type { Ambassador } from '@/modules/ambassador/ambassador.types';
import { createAmbassador } from '@/modules/ambassador/ambassador.service';
```

---

## Async / Await

- **Siempre `async/await`**. Prohibido `.then().catch()` encadenado en código nuevo.
- **Prohibido `Promise.all` sin manejo de errores parciales** cuando los resultados son independientes y uno puede fallar sin afectar los otros — usar `Promise.allSettled` en ese caso.
- Toda función que puede fallar debe dejar que el error suba; el manejo va en el boundary correcto (middleware de API, ErrorBoundary de React), no en cada función.

```typescript
// ✗ Prohibido
service
  .create(data)
  .then((r) => res.json(r))
  .catch((e) => next(e));

// ✓ Correcto
const result = await service.create(data);
res.json(result);
```

---

## Manejo de Errores

- **Lanzar clases tipadas**, nunca strings. Ver `/docs/conventions/error-handling.md` para la jerarquía completa.
- **Nunca atrapar y silenciar.** Mínimo: loggear con contexto antes de relanzar o responder al cliente.
- **Nunca usar `console.error`** en código de producción. Usar el logger de Pino (`logger.error({ err, context }, 'mensaje')`).

```typescript
// ✗ Prohibido
throw 'Ambassador not found';
try { ... } catch (e) { /* silencio */ }

// ✓ Correcto
throw new NotFoundError('Ambassador', ambassadorId);
```

---

## Logging

- **Pino structured logging** en toda la app (configurado en SP04).
- **Prohibido `console.log`, `console.error`, `console.warn`** en código que llega a producción.
- Los logs deben incluir contexto suficiente para diagnosticar sin acceder a la BD: `{ userId, ambassadorId, action, err }`.
- **Redacción de PII:** campos como `email`, `cedula`, `phone` nunca van en logs en texto claro. Usar `logger.redact` de Pino o un helper `redactPII()`.

```typescript
// ✗ Prohibido
console.log('Creating ambassador', data);

// ✓ Correcto
logger.info({ ambassadorId: data.id, brand: data.brandId }, 'ambassador created');
```

---

## Comentarios

- **Solo donde el WHY no es obvio.** Si el código bien nombrado explica qué hace, no añadir comentario.
- **Nunca comentarios que explican el QUÉ** — eso ya lo hacen los nombres de variables y funciones.
- **Nunca bloques de comentario multi-línea** para explicar lógica — refactorizar en funciones con nombres claros.
- Un comentario de una línea corta es el máximo en código normal.

```typescript
// ✗ Prohibido
// Esta función crea un embajador en la base de datos
async function createAmbassador(data: CreateAmbassadorDto) { ... }

// ✓ Permitido (el WHY no es obvio)
// Cloudways no soporta advisory locks en managed PostgreSQL — usamos Redis como mutex.
await redisLock.acquire(`attribution:${referralId}`);
```

---

## Marca ASSUMED (obligatoria)

Cada lugar del código que dependa de una decisión asumida en ADR-001 debe llevar:

```typescript
// ASSUMED [VD-###] — descripción corta de la decisión
```

Ejemplos reales del proyecto:

```typescript
// ASSUMED [VD-004] — recompensas placeholder; validar con alta gerencia antes de SP32
const DEFAULT_REWARD_USD = appSettings.get('reward_standard_usd') ?? 1000;

// ASSUMED [VD-001] — bienes físicos no disponibles en MVP; solo nota crédito y descuento cuotas
const AVAILABLE_REWARD_TYPES = ['credit_note', 'installment_discount'] as const;
```

Para auditar toda la deuda en el repo:

```bash
grep -rn "ASSUMED" --include="*.ts" --include="*.tsx" .
```

---

## Tests

- **Cada feature trae su test en el mismo PR.** No existe "añadiré los tests después".
- **Cobertura objetivo:** >80% global, >90% en módulos críticos (auth, rewards, audit).
- **Framework:** Vitest para unit e integración; Playwright para E2E.
- **Integración sobre mocks:** los tests de servicios deben hit a la BD real (Docker Compose test). No mockear PostgreSQL — el schema ES parte del contrato.
- **Mocks permitidos:** servicios externos (HubSpot, Brevo, Monetiza) y el reloj (`vi.useFakeTimers()`).
- Los archivos de test van junto al archivo fuente (`ambassador.service.test.ts`) o en `__tests__/` dentro del módulo.

---

## Validación de Input

- **Zod en todos los boundaries:** endpoints de API, formularios de frontend, parseo de variables de entorno.
- **Nunca confiar en datos de la BD** si son inputs externos que pasaron por red — vuelven a validarse con Zod al leer si se usan en lógica crítica.
- **Tipos generados desde Zod schemas**, no definidos por separado:

```typescript
const CreateReferralSchema = z.object({ ... });
type CreateReferralDto = z.infer<typeof CreateReferralSchema>;
```
