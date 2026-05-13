# Convenciones de Nombres — Programa Embajadores

---

## Archivos y Directorios

| Tipo                 | Convención                             | Ejemplo                                      |
| -------------------- | -------------------------------------- | -------------------------------------------- |
| Módulo TypeScript    | `kebab-case.ts`                        | `ambassador-service.ts`, `reward-catalog.ts` |
| Componente React     | `PascalCase.tsx`                       | `AmbassadorDashboard.tsx`, `RewardCard.tsx`  |
| Test                 | `nombre.test.ts`                       | `ambassador-service.test.ts`                 |
| Test E2E             | `nombre.spec.ts`                       | `onboarding.spec.ts`                         |
| Tipo / Schema        | `nombre.types.ts` / `nombre.schema.ts` | `ambassador.types.ts`                        |
| Directorio de módulo | `kebab-case/`                          | `ambassador/`, `referral/`, `reward/`        |

---

## Variables y Constantes

| Tipo                 | Convención                 | Ejemplo                                      |
| -------------------- | -------------------------- | -------------------------------------------- |
| Variable local       | `camelCase`                | `ambassadorId`, `referralCount`              |
| Parámetro de función | `camelCase`                | `createAmbassador(dto: CreateAmbassadorDto)` |
| Constante global     | `SCREAMING_SNAKE_CASE`     | `MAX_RETRY_ATTEMPTS`, `JWT_EXPIRY_SECONDS`   |
| Enum key             | `SCREAMING_SNAKE_CASE`     | `RewardStatus.PENDING_CONSOLIDATION`         |
| Booleano             | prefijo `is`, `has`, `can` | `isEligible`, `hasActiveReferrals`           |

---

## Funciones y Métodos

| Tipo                   | Convención                          | Ejemplo                                          |
| ---------------------- | ----------------------------------- | ------------------------------------------------ |
| Función normal         | `camelCase` verbo+sustantivo        | `createAmbassador()`, `validateReferral()`       |
| Getter de servicio     | `getXxx()` o `findXxx()`            | `getAmbassadorById()`, `findReferralsByStatus()` |
| Predicado              | `isXxx()` / `hasXxx()` / `canXxx()` | `isAmbassadorEligible()`                         |
| Handler de evento/ruta | `handleXxx()`                       | `handleReferralSubmit()`                         |
| Hook React             | `useXxx()`                          | `useAmbassadorProfile()`                         |

---

## Clases e Interfaces

| Tipo           | Convención                     | Ejemplo                              |
| -------------- | ------------------------------ | ------------------------------------ |
| Clase          | `PascalCase`                   | `AmbassadorService`, `RewardCatalog` |
| Interface      | `PascalCase` sin prefijo `I`   | `CrmService`, `EmailService`         |
| DTO (entrada)  | `CreateXxxDto`, `UpdateXxxDto` | `CreateReferralDto`                  |
| Response shape | `XxxResponse`                  | `AmbassadorProfileResponse`          |
| Error class    | `XxxError`                     | `NotFoundError`, `ValidationError`   |

---

## Branches de Git

| Tipo    | Patrón                           | Ejemplo                         |
| ------- | -------------------------------- | ------------------------------- |
| Feature | `feature/spXX-descripcion-corta` | `feature/sp05-auth-jwt`         |
| Fix     | `fix/descripcion-corta`          | `fix/referral-attribution-race` |
| Chore   | `chore/descripcion-corta`        | `chore/update-prisma-5.8`       |
| Docs    | `docs/descripcion-corta`         | `docs/sp01-adr-001`             |

---

## Base de Datos (Prisma / PostgreSQL)

| Tipo          | Convención                 | Ejemplo                                |
| ------------- | -------------------------- | -------------------------------------- |
| Tabla         | `snake_case` plural        | `ambassadors`, `referral_attributions` |
| Columna       | `snake_case`               | `created_at`, `brand_id`               |
| Modelo Prisma | `PascalCase` singular      | `Ambassador`, `ReferralAttribution`    |
| Campo Prisma  | `camelCase`                | `createdAt`, `brandId`                 |
| Index         | `idx_{tabla}_{columna(s)}` | `idx_referrals_ambassador_id`          |
| FK            | `{tabla_ref}_id`           | `ambassador_id`, `referral_id`         |
