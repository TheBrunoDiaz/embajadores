# Fase 0 · Sprints SP02, SP03 y SP04

**Proyecto:** Programa Embajadores BDCG·BDREX
**Documento técnico de sprints** (formato SP01)
**Versión:** 1.0
**Fecha:** 2026-05-08
**Pre-requisito global:** SP01 Self-Service cerrado con DECISIÓN FORMAL DE CONTINUIDAD documentada en `/docs/sprints/sp01/cierre-sp01-self-service.md` y entorno Docker Compose operacional (PostgreSQL 15.6 + Redis 7.2).

---

## 0 · Cómo Usar Este Documento

Este documento contiene tres sprints consecutivos. Cada uno se ejecuta en orden estricto y NO se inicia hasta que el anterior esté cerrado con su Definition of Done.

Para cada sprint encontrarás:

- **Descripción y objetivo** del sprint.
- **Pre-requisito de entrada** (qué debe estar cerrado antes de arrancar).
- **Tasks numeradas** con prompt completo para Claude Code.
- **Verificación post-ejecución humana** (lo que tú validas tras correr el prompt).
- **Definition of Done** del sprint.
- **Riesgos comunes** y mitigaciones.

**Stack ratificado en SP01** (ya validado, no se discute aquí):

- Node.js 20 LTS + Express + TypeScript estricto.
- Next.js 14 (App Router) + Tailwind + shadcn/ui + Zustand + TanStack Query + RHF + Zod + Sonner + next-intl.
- PostgreSQL 15 + Prisma 5 + Redis 7.
- Pino (logging) + prom-client (metrics).
- Vitest + Playwright + nock/MSW.
- pnpm workspaces (monorepo).
- GitHub Actions (CI/CD).
- Cloudways (hosting de producción — configurado en SP30/SP32; durante Fase 0+1 se desarrolla local con Docker Compose).

**Estructura de monorepo objetivo:**

```
embajadores/
├── apps/
│   ├── web/        # Next.js 14 (3 portales: público, embajador, admin)
│   └── api/        # Express + TS (REST /api/v1/*)
├── packages/
│   ├── shared/     # Tipos compartidos, Zod schemas, constantes
│   └── db/         # Prisma schema, migraciones, cliente generado
├── docs/
└── infrastructure/
```

---

# SPRINT SP02 · Configuración del Repositorio y Pipeline Base

**Tipo:** Infraestructura técnica (primer sprint con código)
**Estimación:** S (16-32 horas, 4-7 días calendario)
**Pre-requisito de entrada:**

- SP01 Self-Service con decisión formal de continuidad.
- Cuenta GitHub disponible.
- Docker Compose operacional con PostgreSQL 15.6 + Redis 7.2 (validado en SP01 self-service task 01.02).
- Stack ratificado en ADR-001 (`/docs/decisions/sp01-decisiones-asumidas.md`).

## 1 · Objetivo del Sprint

Crear el repositorio en GitHub con la estructura de monorepo definida, configurar TypeScript estricto, linting, formateo, hooks de git, conventional commits, pipeline de CI con lint+typecheck+test+build, y dejar el `main` protegido con reglas de branch.

Al final del sprint, cualquier commit a `develop` o `feature/*` debe disparar CI verde antes de poder mergearse a `main`.

## 2 · Estructura de Tasks

| Task  | Tipo                                                     | Estimación |
| ----- | -------------------------------------------------------- | ---------- |
| 02.01 | Inicialización del monorepo y workspace                  | S          |
| 02.02 | Configuración de TypeScript estricto, ESLint, Prettier   | S          |
| 02.03 | Hooks de git (Husky + lint-staged + commitlint)          | XS         |
| 02.04 | Pipeline CI en GitHub Actions                            | S          |
| 02.05 | Branch protection, README, documentación de contribución | XS         |
| 02.06 | Cierre del sprint y validación end-to-end                | XS         |

---

### Task 02.01 · Inicialización del Monorepo y Workspace

**Tipo:** Generación de estructura
**Estimación:** S (4-8 horas)
**Pre-requisito:** SP01 cerrado.

#### Descripción

Claude Code crea el repositorio local con estructura de monorepo basada en pnpm workspaces, con apps/web, apps/api, packages/shared y packages/db inicializados como packages individuales. Tú creas el repositorio remoto en GitHub y haces el primer push.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP02, Task 02.01 (Inicialización del Monorepo)
del proyecto Programa Embajadores BDCG·BDREX.

VERIFICACIÓN INICIAL OBLIGATORIA:
Antes de empezar, confirma que:
1. Existe el archivo /docs/sprints/sp01/cierre-sp01-self-service.md
   con la decisión formal de proceder a SP02.
2. Existe /docs/decisions/sp01-decisiones-asumidas.md (ADR-001).
3. Existe /docker-compose.yml.
4. NO existe ya un package.json en la raíz del proyecto.

Si no se cumple (1), (2) o (3), REPORTA EL BLOQUEO y NO PROCEDAS.
Si existe (4), pregunta si debes sobrescribir o abortar.

OBJETIVO DEL TASK:
Inicializar el monorepo con pnpm workspaces y crear la estructura
de carpetas y package.json de cada workspace, sin instalar todavía
todas las dependencias finales.

ARCHIVOS A CREAR:
1. /package.json (raíz, privado, con workspaces)
2. /pnpm-workspace.yaml
3. /.npmrc (con configuración de pnpm)
4. /.nvmrc (Node 20.x exacto)
5. /apps/api/package.json
6. /apps/api/src/index.ts (placeholder mínimo)
7. /apps/web/package.json
8. /apps/web/src/app/layout.tsx (placeholder mínimo)
9. /apps/web/src/app/page.tsx (placeholder mínimo)
10. /packages/shared/package.json
11. /packages/shared/src/index.ts (placeholder)
12. /packages/db/package.json
13. /packages/db/src/index.ts (placeholder)
14. /.gitignore (Node + Next + Prisma + IDE + OS)
15. /.gitattributes (LF en archivos de texto, eol normalizado)
16. /.editorconfig

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: /package.json (raíz)
- "name": "embajadores"
- "private": true
- "version": "0.0.0"
- "engines": { "node": ">=20.0.0 <21.0.0", "pnpm": ">=9.0.0" }
- Scripts orquestadores:
  - "dev": "pnpm --parallel --filter './apps/*' dev"
  - "build": "pnpm --filter './packages/*' --filter './apps/*' build"
  - "lint": "pnpm -r lint"
  - "typecheck": "pnpm -r typecheck"
  - "test": "pnpm -r test"
  - "format": "prettier --write ."
  - "format:check": "prettier --check ."
- packageManager: "pnpm@9.x.x" (versión exacta resuelta)
- NO instales dependencias todavía (eso es task 02.02).

ARCHIVO 2: /pnpm-workspace.yaml
packages:
  - 'apps/*'
  - 'packages/*'

ARCHIVO 3: /.npmrc
- shamefully-hoist=false
- strict-peer-dependencies=true
- save-exact=true
- auto-install-peers=true
- engine-strict=true

ARCHIVO 4: /.nvmrc
- Versión exacta de Node 20 LTS más reciente al momento.

ARCHIVO 5: /apps/api/package.json
- "name": "@embajadores/api"
- "private": true
- "version": "0.0.0"
- type: "module"
- main: "dist/index.js"
- Scripts:
  - "dev": "tsx watch src/index.ts"
  - "build": "tsup src/index.ts --format esm --dts --clean"
  - "start": "node dist/index.js"
  - "lint": "eslint src --max-warnings=0"
  - "typecheck": "tsc --noEmit"
  - "test": "vitest run"
  - "test:watch": "vitest"
- dependencies inline: solo placeholder (vacío {})
- devDependencies inline: solo placeholder

ARCHIVO 6: /apps/api/src/index.ts
console.log('API placeholder - implemented in SP04');

ARCHIVO 7: /apps/web/package.json
- "name": "@embajadores/web"
- Scripts:
  - "dev": "next dev -p 3000"
  - "build": "next build"
  - "start": "next start -p 3000"
  - "lint": "next lint --max-warnings=0"
  - "typecheck": "tsc --noEmit"
  - "test": "vitest run"
  - "test:e2e": "playwright test"

ARCHIVO 8 y 9: placeholders Next.js (layout y page mínimos con
mensaje "SP02 placeholder - implemented in SP04").

ARCHIVO 10: /packages/shared/package.json
- "name": "@embajadores/shared"
- "main": "./src/index.ts" (workspace internal, sin build aún)
- "types": "./src/index.ts"
- exports: { ".": { "types": "./src/index.ts", "import": "./src/index.ts" } }
- type: "module"
- Scripts:
  - "lint": "eslint src --max-warnings=0"
  - "typecheck": "tsc --noEmit"
  - "test": "vitest run"

ARCHIVO 11: /packages/shared/src/index.ts
export const PACKAGE_NAME = '@embajadores/shared';

ARCHIVO 12: /packages/db/package.json
Igual estructura que shared, scripts:
- "generate": "prisma generate" (placeholder)
- "migrate": "prisma migrate dev" (placeholder)
- "lint": "eslint src --max-warnings=0"
- "typecheck": "tsc --noEmit"

ARCHIVO 13: /packages/db/src/index.ts
export const DB_PACKAGE = '@embajadores/db';

ARCHIVO 14: /.gitignore
Cubrir:
- node_modules, .pnpm-store
- .next, out, build, dist
- .env, .env.local, .env.*.local (NUNCA .env.example)
- .DS_Store, Thumbs.db
- *.log
- coverage, .nyc_output
- .vscode (excepto extensions.json y settings.json compartidos)
- .idea
- /apps/web/.next
- /packages/db/prisma/migrations/dev.db (si llega a usarse SQLite local)
- /playwright-report, /test-results

ARCHIVO 15: /.gitattributes
* text=auto eol=lf
*.{cmd,[cC][mM][dD]} text eol=crlf
*.{bat,[bB][aA][tT]} text eol=crlf
*.png binary
*.jpg binary
*.svg text

ARCHIVO 16: /.editorconfig
root = true
[*]
indent_style = space
indent_size = 2
end_of_line = lf
charset = utf-8
trim_trailing_whitespace = true
insert_final_newline = true
[*.md]
trim_trailing_whitespace = false

PROCEDIMIENTO ESPERADO:
1. Verifica los pre-requisitos.
2. Crea la estructura de carpetas con los archivos placeholder.
3. NO ejecutes pnpm install todavía (eso lo hago yo manualmente al final).
4. Genera un breve reporte con la estructura creada.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Existen los 16 archivos listados.
✓ /package.json declara workspaces apps/* y packages/*.
✓ /.gitignore excluye .env pero NO .env.example.
✓ /.nvmrc contiene una versión específica de Node 20.x.
✓ Cada package.json de workspace tiene scripts lint, typecheck, test.
✓ Los placeholders compilan sintácticamente (sin imports rotos).
✓ NO existen credenciales hardcodeadas en ningún archivo.

RESTRICCIONES:
- NO instales dependencias en este task.
- NO crees archivos de configuración de TS/ESLint/Prettier todavía
  (eso es task 02.02).
- NO crees workflow de CI todavía.
- NO commitees nada (yo controlo el commit inicial).

Reporta cuando termines: estructura de carpetas, archivos creados, y
confirmación de los 7 criterios de aceptación.
```

#### Verificación post-ejecución

1. Revisa que la estructura coincida con el plan.
2. Ejecuta `pnpm install` desde la raíz: debe instalar sin error.
3. Verifica con `pnpm -r exec node -v` que todos los workspaces son visibles.
4. NO commitees aún (esperar task 02.05).

#### Criterios de aceptación finales

- [ ] Estructura de monorepo creada.
- [ ] `pnpm install` corre sin error.
- [ ] Todos los workspaces son detectables por pnpm.

---

### Task 02.02 · TypeScript Estricto, ESLint, Prettier

**Tipo:** Configuración de tooling
**Estimación:** S (4-8 horas)
**Pre-requisito:** Task 02.01 completado.

#### Descripción

Claude Code crea las configuraciones compartidas de TypeScript, ESLint y Prettier, las extiende en cada workspace, e instala las dependencias necesarias. Al final, `pnpm lint` y `pnpm typecheck` deben pasar limpios desde la raíz.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP02, Task 02.02 (TypeScript estricto + ESLint + Prettier).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Existe /package.json en la raíz con workspaces declarados.
2. Existe /pnpm-workspace.yaml.
3. node_modules existe en la raíz (pnpm install fue ejecutado por el humano).
4. NO existen ya tsconfig.base.json ni .eslintrc.cjs en la raíz.

Si (1)-(3) no se cumplen, REPORTA Y BLOQUEA.

OBJETIVO DEL TASK:
Configurar TypeScript en modo estricto, ESLint y Prettier de forma
compartida (configs base en raíz) y extendida (configs locales por workspace).
Lint y typecheck deben pasar limpios al cierre.

ARCHIVOS A CREAR:
1. /tsconfig.base.json (config TS compartida)
2. /tsconfig.json (config raíz que extiende base, references a workspaces)
3. /apps/api/tsconfig.json
4. /apps/web/tsconfig.json
5. /packages/shared/tsconfig.json
6. /packages/db/tsconfig.json
7. /.eslintrc.cjs (config raíz)
8. /.eslintignore
9. /apps/api/.eslintrc.cjs
10. /apps/web/.eslintrc.cjs
11. /packages/shared/.eslintrc.cjs
12. /packages/db/.eslintrc.cjs
13. /.prettierrc.json
14. /.prettierignore

ARCHIVOS A MODIFICAR:
- /package.json (añadir devDependencies de tooling).
- Cada apps/*/package.json y packages/*/package.json (añadir
  devDependencies locales si aplica).

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: /tsconfig.base.json
- target: "ES2022"
- module: "ESNext"
- moduleResolution: "Bundler"
- lib: ["ES2022"]
- strict: true
- noImplicitAny: true
- strictNullChecks: true
- strictFunctionTypes: true
- strictBindCallApply: true
- strictPropertyInitialization: true
- noImplicitThis: true
- alwaysStrict: true
- noUnusedLocals: true
- noUnusedParameters: true
- noImplicitReturns: true
- noFallthroughCasesInSwitch: true
- noUncheckedIndexedAccess: true
- exactOptionalPropertyTypes: true
- esModuleInterop: true
- forceConsistentCasingInFileNames: true
- skipLibCheck: true
- resolveJsonModule: true
- isolatedModules: true

ARCHIVO 2: /tsconfig.json
- extends: "./tsconfig.base.json"
- files: []
- references: [{path:"apps/api"}, {path:"apps/web"}, {path:"packages/shared"}, {path:"packages/db"}]

ARCHIVO 3: /apps/api/tsconfig.json
- extends: "../../tsconfig.base.json"
- compilerOptions:
  - outDir: "./dist"
  - rootDir: "./src"
  - composite: true
  - declaration: true
  - declarationMap: true
  - lib: ["ES2022"]
  - types: ["node", "vitest/globals"]
- include: ["src/**/*"]
- exclude: ["dist", "node_modules", "**/*.test.ts"]

ARCHIVO 4: /apps/web/tsconfig.json
- extends: "../../tsconfig.base.json"
- compilerOptions:
  - lib: ["dom","dom.iterable","ES2022"]
  - jsx: "preserve"
  - allowJs: false
  - noEmit: true
  - incremental: true
  - module: "ESNext"
  - plugins: [{ name: "next" }]
  - paths: { "@/*": ["./src/*"] }
  - types: ["node","vitest/globals"]
- include: ["next-env.d.ts","src/**/*","**/*.tsx","**/*.ts","**/*.d.ts",".next/types/**/*.ts"]
- exclude: ["node_modules"]

ARCHIVO 5: /packages/shared/tsconfig.json
Similar a apps/api con composite: true, rootDir src, outDir dist.

ARCHIVO 6: /packages/db/tsconfig.json
Similar.

ARCHIVO 7: /.eslintrc.cjs
- root: true
- parser: '@typescript-eslint/parser'
- parserOptions: { project: ['./tsconfig.json','./apps/*/tsconfig.json','./packages/*/tsconfig.json'], tsconfigRootDir: __dirname }
- extends:
  - 'eslint:recommended'
  - 'plugin:@typescript-eslint/recommended-type-checked'
  - 'plugin:@typescript-eslint/strict-type-checked'
  - 'prettier'
- plugins: ['@typescript-eslint','import','unused-imports']
- rules:
  - '@typescript-eslint/consistent-type-imports': 'error'
  - '@typescript-eslint/no-floating-promises': 'error'
  - '@typescript-eslint/no-misused-promises': 'error'
  - '@typescript-eslint/no-unused-vars': 'off'  # delegado a unused-imports
  - 'unused-imports/no-unused-imports': 'error'
  - 'unused-imports/no-unused-vars': ['warn', { vars:'all', varsIgnorePattern:'^_', args:'after-used', argsIgnorePattern:'^_' }]
  - 'no-console': ['warn', { allow:['warn','error'] }]
  - 'eqeqeq': ['error','always']
  - 'no-var': 'error'
  - 'prefer-const': 'error'
- ignorePatterns: ['dist','build','.next','coverage','node_modules','*.cjs','*.config.js','*.config.ts']
- overrides:
  - files: ['**/*.test.ts','**/*.spec.ts']
    rules: { 'no-console':'off' }

ARCHIVO 8: /.eslintignore
- node_modules
- dist
- build
- .next
- coverage
- *.config.js
- prisma/migrations
- public

ARCHIVOS 9-12: configs locales que extienden de la raíz.
Para apps/web añadir 'next/core-web-vitals'.
Para apps/api añadir reglas específicas de Node si aplica.

ARCHIVO 13: /.prettierrc.json
{
  "semi": true,
  "singleQuote": true,
  "trailingComma": "all",
  "printWidth": 100,
  "tabWidth": 2,
  "useTabs": false,
  "arrowParens": "always",
  "endOfLine": "lf",
  "plugins": ["prettier-plugin-tailwindcss"]
}

ARCHIVO 14: /.prettierignore
- node_modules, dist, build, .next, coverage
- pnpm-lock.yaml
- prisma/migrations

DEPENDENCIAS A AÑADIR (devDependencies en raíz):
- typescript@5.x (latest LTS)
- eslint@8.x
- @typescript-eslint/parser@7.x
- @typescript-eslint/eslint-plugin@7.x
- eslint-config-prettier@9.x
- eslint-plugin-import@2.x
- eslint-plugin-unused-imports@3.x
- prettier@3.x
- prettier-plugin-tailwindcss@0.x
- @types/node@20.x

DEPENDENCIAS POR WORKSPACE (devDependencies):
- apps/api: tsx, tsup, vitest, @vitest/coverage-v8
- apps/web: next@14.x, react@18.x, react-dom@18.x, @types/react, @types/react-dom, eslint-config-next@14.x, vitest, @vitejs/plugin-react, jsdom, @testing-library/react, @testing-library/jest-dom
- apps/web: tailwindcss, postcss, autoprefixer (init Tailwind también)
- packages/shared: vitest
- packages/db: vitest

PROCEDIMIENTO ESPERADO:
1. Verifica pre-requisitos.
2. Crea los 14 archivos de configuración.
3. Modifica los package.json para añadir devDependencies.
4. NO ejecutes pnpm install (yo lo hago).
5. Reporta el set de archivos creados/modificados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 14 archivos listados existen.
✓ /tsconfig.base.json incluye TODAS las opciones strict listadas.
✓ /.eslintrc.cjs activa @typescript-eslint/recommended-type-checked.
✓ Cada workspace tiene tsconfig.json y .eslintrc.cjs propios.
✓ /.prettierrc.json define las 9 opciones especificadas.
✓ Las devDependencies están añadidas con versiones específicas (no ^ rangos abiertos no controlados — usar ~ o versión exacta).

RESTRICCIONES:
- NO uses rangos ^ amplios; preferir ~ o exactos.
- NO actives @typescript-eslint/no-explicit-any como off (debe ser warn al menos).
- NO desactives noUncheckedIndexedAccess para "facilitar"; es decisión arquitectónica.
- NO instales paquetes con vulnerabilidades conocidas.

Reporta: lista de archivos creados/modificados, dependencias añadidas
con versión, y confirmación de los 6 criterios de aceptación.
```

#### Verificación post-ejecución

1. Ejecuta `pnpm install` desde la raíz.
2. Ejecuta `pnpm typecheck` — debe pasar limpio.
3. Ejecuta `pnpm lint` — debe pasar limpio (con placeholders).
4. Ejecuta `pnpm format:check` — debe pasar limpio.

#### Criterios de aceptación finales

- [ ] `pnpm install` sin errores ni warnings de peer-deps no resueltas.
- [ ] `pnpm typecheck` exit 0.
- [ ] `pnpm lint` exit 0.
- [ ] `pnpm format:check` exit 0.

---

### Task 02.03 · Hooks de Git (Husky, lint-staged, commitlint)

**Tipo:** Configuración de tooling
**Estimación:** XS (1-3 horas)
**Pre-requisito:** Task 02.02 completado.

#### Descripción

Claude Code configura Husky, lint-staged y commitlint para forzar conventional commits y lint+format automático en pre-commit. El objetivo es que ningún commit pueda llegar a `develop` sin pasar lint y formato, y que los mensajes sigan convención.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP02, Task 02.03 (Hooks de Git).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Existe /package.json con tooling de TS/ESLint/Prettier configurado.
2. Existe /node_modules en la raíz.
3. El directorio raíz ES un repositorio git (existe /.git).

Si /.git no existe, REPORTA: "Pre-requisito: el humano debe ejecutar
git init en la raíz del proyecto antes de proceder." NO PROCEDAS.

OBJETIVO DEL TASK:
Configurar Husky para hooks pre-commit y commit-msg, lint-staged para
correr lint+format solo en archivos staged, commitlint para forzar
conventional commits.

ARCHIVOS A CREAR:
1. /.husky/pre-commit
2. /.husky/commit-msg
3. /.husky/_/.gitignore (auto-generado por Husky pero asegurar)
4. /commitlint.config.cjs
5. /.lintstagedrc.json

ARCHIVOS A MODIFICAR:
- /package.json (devDeps + script "prepare").

ESPECIFICACIÓN DETALLADA:

devDependencies a añadir:
- husky@9.x
- lint-staged@15.x
- @commitlint/cli@19.x
- @commitlint/config-conventional@19.x

Script "prepare" en /package.json:
"prepare": "husky"

ARCHIVO 1: /.husky/pre-commit
#!/usr/bin/env sh
pnpm exec lint-staged

ARCHIVO 2: /.husky/commit-msg
#!/usr/bin/env sh
pnpm exec commitlint --edit "$1"

Ambos con permisos +x (chmod 755).

ARCHIVO 4: /commitlint.config.cjs
module.exports = {
  extends: ['@commitlint/config-conventional'],
  rules: {
    'type-enum': [2, 'always', [
      'feat','fix','docs','style','refactor','perf','test','build','ci','chore','revert'
    ]],
    'scope-enum': [2, 'always', [
      'web','api','shared','db','ci','deps','docs','infra','config'
    ]],
    'subject-case': [2,'never',['upper-case','start-case']],
    'subject-max-length': [2,'always',72],
    'body-max-line-length': [2,'always',100]
  }
};

ARCHIVO 5: /.lintstagedrc.json
{
  "*.{ts,tsx,js,jsx,cjs,mjs}": [
    "eslint --max-warnings=0 --fix",
    "prettier --write"
  ],
  "*.{json,md,yml,yaml}": ["prettier --write"],
  "*.{css,scss}": ["prettier --write"]
}

PROCEDIMIENTO ESPERADO:
1. Verifica pre-requisitos.
2. Añade dependencias a /package.json.
3. Añade script "prepare".
4. Crea los archivos husky con shebang y línea ejecutable.
5. Crea commitlint.config.cjs y .lintstagedrc.json.
6. NO ejecutes git add ni hagas commit.
7. Reporta archivos creados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /.husky/pre-commit existe y es ejecutable.
✓ /.husky/commit-msg existe y es ejecutable.
✓ /commitlint.config.cjs lista los 11 tipos.
✓ /.lintstagedrc.json corre eslint+prettier en archivos JS/TS.
✓ /package.json tiene script "prepare": "husky".
✓ devDependencies tienen husky, lint-staged, commitlint.

RESTRICCIONES:
- NO uses --no-verify en ningún hook.
- NO desactives commitlint con condiciones laxas.
- NO crees hooks adicionales (pre-push, etc.) en este task.

Reporta archivos creados, permisos de los hooks, y confirmación de
los 6 criterios de aceptación.
```

#### Verificación post-ejecución

1. Ejecuta `pnpm install` para activar el script `prepare`.
2. Verifica `chmod +x .husky/pre-commit .husky/commit-msg` (en Unix; en Windows con git Bash es automático).
3. Haz un commit de prueba intencionalmente mal formateado: `git commit -m "bad message"` — debe fallar.
4. Haz un commit conforme: `git commit -m "chore(config): scaffold tooling"` — debe pasar.

#### Criterios de aceptación finales

- [ ] Hook pre-commit dispara lint-staged.
- [ ] Hook commit-msg rechaza mensajes no conventional.
- [ ] Mensaje conventional pasa.

---

### Task 02.04 · Pipeline CI en GitHub Actions

**Tipo:** Configuración de CI
**Estimación:** S (3-6 horas)
**Pre-requisito:** Task 02.03 completado.

#### Descripción

Claude Code crea el workflow de GitHub Actions que corre en cada push y pull request a `develop` y `main`: install, lint, typecheck, test, build. Se añade Dependabot para mantener dependencias.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP02, Task 02.04 (CI con GitHub Actions).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Existe /package.json con scripts lint, typecheck, test, build.
2. Existe /.husky con hooks configurados.
3. NO existe ya /.github/workflows/ci.yml.

Si (1) o (2) no se cumplen, REPORTA Y BLOQUEA.
Si (3) existe, pregunta si sobrescribir.

OBJETIVO DEL TASK:
Crear pipeline CI completo que corre en cada push y PR. Validar
calidad antes de merge.

ARCHIVOS A CREAR:
1. /.github/workflows/ci.yml
2. /.github/dependabot.yml
3. /.github/CODEOWNERS
4. /.github/pull_request_template.md
5. /.github/ISSUE_TEMPLATE/bug_report.md
6. /.github/ISSUE_TEMPLATE/feature_request.md

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: /.github/workflows/ci.yml

name: CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true

jobs:
  lint-and-typecheck:
    name: Lint + Typecheck
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v3
        with:
          version: 9
      - uses: actions/setup-node@v4
        with:
          node-version-file: '.nvmrc'
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      - run: pnpm lint
      - run: pnpm typecheck
      - run: pnpm format:check

  test:
    name: Unit tests
    runs-on: ubuntu-latest
    needs: lint-and-typecheck
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v3
        with:
          version: 9
      - uses: actions/setup-node@v4
        with:
          node-version-file: '.nvmrc'
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      - run: pnpm test

  build:
    name: Build
    runs-on: ubuntu-latest
    needs: lint-and-typecheck
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v3
        with:
          version: 9
      - uses: actions/setup-node@v4
        with:
          node-version-file: '.nvmrc'
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      - run: pnpm build

  security-audit:
    name: Audit dependencies
    runs-on: ubuntu-latest
    needs: lint-and-typecheck
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v3
        with:
          version: 9
      - uses: actions/setup-node@v4
        with:
          node-version-file: '.nvmrc'
          cache: 'pnpm'
      - run: pnpm install --frozen-lockfile
      - run: pnpm audit --audit-level=high

ARCHIVO 2: /.github/dependabot.yml
version: 2
updates:
  - package-ecosystem: "npm"
    directory: "/"
    schedule:
      interval: "weekly"
      day: "monday"
    open-pull-requests-limit: 5
    versioning-strategy: increase
    groups:
      dev-dependencies:
        dependency-type: "development"
      prod-dependencies:
        dependency-type: "production"
  - package-ecosystem: "github-actions"
    directory: "/"
    schedule:
      interval: "monthly"

ARCHIVO 3: /.github/CODEOWNERS
* @[github-username-de-Victor]

ARCHIVO 4: /.github/pull_request_template.md
## Descripción

## Tipo de cambio
- [ ] Bug fix
- [ ] Feature nueva
- [ ] Refactor
- [ ] Docs / configuración
- [ ] Otro: ___

## Sprint asociado
SP##

## Cómo probar

## Checklist
- [ ] Lint pasa
- [ ] Typecheck pasa
- [ ] Tests pasan
- [ ] No introduzco credenciales
- [ ] Documenté cambios relevantes

ARCHIVOS 5-6: templates estándar de bug y feature.

PROCEDIMIENTO ESPERADO:
1. Verifica pre-requisitos.
2. Crea los 6 archivos.
3. NO commitees.
4. NO crees el repositorio remoto (eso lo hace el humano en task 02.05).
5. Reporta archivos creados.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /.github/workflows/ci.yml define 4 jobs: lint-and-typecheck, test, build, security-audit.
✓ El workflow corre en push y PR a main y develop.
✓ El workflow usa concurrency con cancel-in-progress.
✓ El workflow usa actions/setup-node con cache pnpm.
✓ /.github/dependabot.yml configura npm + github-actions semanal y mensual.
✓ /.github/CODEOWNERS existe (placeholder con username a llenar).
✓ /.github/pull_request_template.md tiene secciones descripción, tipo, sprint, checklist.

RESTRICCIONES:
- NO uses npm o yarn en el workflow; solo pnpm.
- NO uses self-hosted runners.
- NO definas secrets en el workflow (no hay aún).
- NO desactives jobs por flags.

Reporta los 6 archivos creados y los 7 criterios de aceptación.
```

#### Verificación post-ejecución

1. Reemplaza `[github-username-de-Victor]` en CODEOWNERS por tu usuario real.
2. NO pushes aún — primero crea el repo en GitHub (task 02.05).

#### Criterios de aceptación finales

- [ ] Workflow CI definido.
- [ ] Dependabot configurado.
- [ ] CODEOWNERS con tu usuario real.

---

### Task 02.05 · Branch Protection, README y Documentación de Contribución

**Tipo:** Configuración de repositorio + documentación
**Estimación:** XS (1-3 horas)
**Pre-requisito:** Task 02.04 completado.

#### Descripción

Claude Code genera README, CONTRIBUTING, LICENSE (decisión: privado interno por ahora) y archivo de variables de entorno. Tú creas el repo en GitHub, configuras branch protection y haces el primer push.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP02, Task 02.05 (README + branch protection guía).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Existen los archivos de tasks 02.01 a 02.04.
2. NO existe /README.md o si existe es solo placeholder.
3. NO existe /CONTRIBUTING.md.

OBJETIVO DEL TASK:
Crear documentación inicial del repositorio y guía de configuración
de branch protection en GitHub (que el humano ejecuta manualmente).

ARCHIVOS A CREAR:
1. /README.md
2. /CONTRIBUTING.md
3. /.env.example
4. /docs/sprints/sp02/05-branch-protection-guia.md
5. /docs/conventions/git-flow.md

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: /README.md
Estructura:
- Título: Programa Embajadores BDCG·BDREX
- Descripción 1 párrafo (referenciar Marco Teórico).
- Estado: en desarrollo, Fase 1 MVP.
- Stack (lista).
- Estructura del monorepo (árbol de carpetas).
- Pre-requisitos: Node 20.x, pnpm 9.x, PostgreSQL 15, Redis 7.
- Setup local (4-6 pasos: clone, install, env, migrate, seed, dev).
- Scripts disponibles (tabla).
- Sprints (link a /docs/sprints/).
- Documentación arquitectónica (link a /data/AT*).
- Contribución (link a CONTRIBUTING.md).
- Licencia: "Privado - Uso interno BDCG·BDREX".

ARCHIVO 2: /CONTRIBUTING.md
- Flujo de branches (link a /docs/conventions/git-flow.md).
- Convención de commits (conventional commits, ejemplos).
- Proceso de PR (template, revisión, merge a develop).
- Requisitos para abrir PR (CI verde, descripción, sprint asociado).
- Sistema de sprints (referencia a SP00 + lista de sprints).

ARCHIVO 3: /.env.example
Variables esperadas con valores PLACEHOLDER (nunca reales):

# === Base ===
NODE_ENV=development

# === API ===
API_PORT=4000
API_BASE_URL=http://localhost:4000

# === Web ===
NEXT_PUBLIC_API_URL=http://localhost:4000

# === PostgreSQL ===
DATABASE_URL=postgresql://embajadores_user:CHANGEME@localhost:5432/embajadores_db?schema=public

# === Redis ===
REDIS_URL=redis://localhost:6379

# === JWT (placeholder, sustituir en SP05) ===
JWT_ACCESS_SECRET=CHANGEME_GENERATE_WITH_OPENSSL_RAND
JWT_REFRESH_SECRET=CHANGEME_GENERATE_WITH_OPENSSL_RAND
JWT_ACCESS_EXPIRES_IN=1h
JWT_REFRESH_EXPIRES_IN=30d

# === Encryption (placeholder, sustituir en SP06) ===
ENCRYPTION_KEY=CHANGEME_32_BYTES_HEX

# === HubSpot (placeholder, configurar en SP08 según SP01 task 01.04) ===
HUBSPOT_ACCESS_TOKEN=
HUBSPOT_APP_ID=

# === Brevo (placeholder, configurar en SP08) ===
BREVO_API_KEY=
BREVO_SENDER_EMAIL=

# === Monetiza (placeholder, configurar en SP08) ===
MONETIZA_API_URL=
MONETIZA_API_KEY=

# === Logging ===
LOG_LEVEL=info
LOG_PRETTY=true

# === Feature flags ===
FEATURE_2FA_REQUIRED_FOR_ADMIN=true

ARCHIVO 4: /docs/sprints/sp02/05-branch-protection-guia.md
Documento paso a paso para que Victor configure manualmente en GitHub:

# Configuración de Branch Protection - main y develop

## En GitHub Settings > Branches

### Para `main`:
- Require pull request before merging: ON
- Require approvals: 1 (auto-aprobación deshabilitada por CODEOWNERS)
- Dismiss stale pull request approvals when new commits are pushed: ON
- Require review from Code Owners: ON
- Require status checks to pass before merging: ON
  - Required: lint-and-typecheck, test, build, security-audit
- Require branches to be up to date before merging: ON
- Require conversation resolution before merging: ON
- Require signed commits: ON (opcional pero recomendado)
- Require linear history: ON
- Do not allow bypassing: ON
- Restrict who can push to matching branches: solo Victor

### Para `develop`:
- Similar pero con approvals: 0 (es desarrollo activo).
- Require status checks: igual.
- Allow force pushes: NUNCA.

## Configurar default branch
- Settings > General > Default branch: develop

## Checklist de validación
- [ ] main requiere PR.
- [ ] main requiere CI verde.
- [ ] develop requiere CI verde.
- [ ] Default branch es develop.
- [ ] No se puede pushear directo a main desde local.

ARCHIVO 5: /docs/conventions/git-flow.md
- Flujo: main (producción) ← develop (integración) ← feature/* (trabajo).
- Naming: feature/spXX-descripcion-corta, fix/descripcion, chore/descripcion.
- Tags: vX.Y.Z (semver) en releases desde main.
- Hotfix: hotfix/descripcion desde main, merge back a develop.
- Diagrama ASCII del flujo.

PROCEDIMIENTO ESPERADO:
1. Verifica pre-requisitos.
2. Crea los 5 archivos.
3. Reporta listado.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ /README.md tiene secciones: descripción, stack, estructura, setup, scripts, sprints, contribución, licencia.
✓ /CONTRIBUTING.md cubre branches, commits, PR, sprints.
✓ /.env.example tiene placeholders, NO secretos reales.
✓ /docs/sprints/sp02/05-branch-protection-guia.md cubre main, develop, default branch, checklist.
✓ /docs/conventions/git-flow.md describe flujo + naming + tags + diagrama.
✓ NO existen credenciales reales en ningún archivo.

RESTRICCIONES:
- NO inventes URLs reales del repo.
- NO pongas valores reales en .env.example.
- NO promociones licencias open-source si la decisión es uso interno.

Reporta archivos creados y los 6 criterios.
```

#### Verificación post-ejecución

1. Crea repo en GitHub: `embajadores-bdcg-bdrex` (privado).
2. Sigue `/docs/sprints/sp02/05-branch-protection-guia.md` paso a paso.
3. Push inicial:
   ```
   git remote add origin git@github.com:[tu-usuario]/embajadores-bdcg-bdrex.git
   git checkout -b develop
   git add -A
   git commit -m "chore(config): scaffold monorepo and tooling"
   git push -u origin develop
   ```
4. Crea PR de develop → main para validar protección (no mergear aún).
5. Verifica que CI corre en GitHub Actions y pasa.

#### Criterios de aceptación finales

- [ ] Repo en GitHub privado creado.
- [ ] Branch protection configurada según guía.
- [ ] Push inicial a `develop` ejecutado.
- [ ] CI verde en primer commit.

---

### Task 02.06 · Cierre del Sprint y Validación End-to-End

**Tipo:** Validación + decisión
**Estimación:** XS (1-2 horas)
**Pre-requisito:** Tasks 02.01-02.05 completadas.

#### Descripción

Claude Code consolida el cierre, valida que todo esté en orden y genera el documento de continuidad hacia SP03.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP02, Task 02.06 (Cierre del Sprint).

VERIFICACIÓN INICIAL OBLIGATORIA:
Confirma que existen los siguientes archivos. Si falta alguno,
REPORTA Y BLOQUEA:
- /package.json con workspaces.
- /tsconfig.base.json con strict.
- /.eslintrc.cjs.
- /.prettierrc.json.
- /.husky/pre-commit y /.husky/commit-msg.
- /commitlint.config.cjs.
- /.github/workflows/ci.yml.
- /README.md.
- /CONTRIBUTING.md.
- /.env.example.
- /docs/sprints/sp02/05-branch-protection-guia.md.

OBJETIVO DEL TASK:
Generar documento de cierre del SP02 con validación de criterios y
decisión de continuidad hacia SP03.

ARCHIVOS A CREAR:
1. /docs/sprints/sp02/06-cierre-sprint-sp02.md
2. /docs/sprints/sp02/06-checklist-continuidad-sp03.md
ARCHIVOS A MODIFICAR:
- /docs/sprint-tracking.md (marcar SP02 como Completado).

ESPECIFICACIÓN DETALLADA:

ARCHIVO 1: documento de cierre con secciones:
- Resumen ejecutivo (1 párrafo + tabla de tasks 02.01-02.05).
- Validación técnica (lint, typecheck, format, build, CI verde).
- Decisiones tomadas (versiones de tooling fijadas, scripts definidos).
- Aprendizajes.
- Pre-requisitos para SP03 (PostgreSQL accesible desde local con
  credenciales del .env, Redis accesible).
- Decisión de continuidad: PROCEDER A SP03 / BLOQUEAR.

ARCHIVO 2: checklist de 1 página:
- Tasks ejecutadas (5 checkboxes).
- Validación local (pnpm install, lint, typecheck, test, build, format:check).
- Validación remota (CI verde en GitHub).
- Branch protection activa.
- Documentos generados.
- Decisión final.

PROCEDIMIENTO:
1. Verifica los archivos.
2. Genera los 2 documentos.
3. Actualiza /docs/sprint-tracking.md.
4. Reporta.

CRITERIOS DE ACEPTACIÓN VERIFICABLES:
✓ Los 2 archivos del SP02 existen.
✓ El documento de cierre tiene 6 secciones.
✓ /docs/sprint-tracking.md marca SP02 como Completado con fecha.
✓ La decisión de continuidad está explícita.

RESTRICCIONES:
- NO inventes resultados de CI; si la fecha de validación es futura,
  marca [pendiente verificar].
- NO marques como Completado sin que el humano haya validado CI verde.

Reporta los 2 archivos generados y la decisión.
```

#### Verificación post-ejecución

1. Lee el cierre completo.
2. Llena el checklist con marcas reales.
3. Confirma decisión de proceder a SP03.

#### Criterios de aceptación finales del task

- [ ] Documento de cierre completo.
- [ ] Checklist llenado.
- [ ] Sprint tracking actualizado.
- [ ] Decisión documentada.

## 3 · Definition of Done del Sprint SP02

- [ ] Las 6 tasks ejecutadas.
- [ ] Repo en GitHub privado creado y operacional.
- [ ] Branch protection en main y develop activa.
- [ ] CI verde en primer push a develop.
- [ ] Hooks de Husky funcionales (pre-commit + commit-msg).
- [ ] Conventional commits forzados.
- [ ] `pnpm install`, `lint`, `typecheck`, `test`, `build`, `format:check` exit 0.
- [ ] /README.md, /CONTRIBUTING.md, /.env.example existen.
- [ ] /docs/sprint-tracking.md marca SP02 como Completado.
- [ ] Decisión formal de proceder a SP03 documentada.

## 4 · Riesgos Comunes del SP02

### 4.1. "Las versiones de tooling cambian, lo dejo amplio"

**Por qué pasa:** ansiedad de que un parche menor rompa.
**Por qué es un error:** rangos `^` amplios introducen drift entre máquinas.
**Mitigación:** versiones exactas o `~` máximo. Dependabot mantiene actualizadas.

### 4.2. "El CI tarda mucho, voy a quitar tests"

**Por qué pasa:** primera iteración con CI parece lenta.
**Por qué es un error:** retirar tests del pipeline degrada la inversión hecha.
**Mitigación:** optimizar con cache de pnpm, paralelizar jobs, no acortar verificación.

### 4.3. "Pusheo a main directo para desbloquearme"

**Por qué pasa:** branch protection frustra al inicio.
**Por qué es un error:** rompe la disciplina que se está construyendo.
**Mitigación:** siempre vía PR, incluso cambios pequeños.

---

# SPRINT SP03 · Esquema de Datos Inicial y Multi-Marca

**Tipo:** Modelado de datos
**Estimación:** M (32-50 horas, 1-2 semanas calendario)
**Pre-requisito de entrada:**

- SP02 cerrado con CI verde.
- PostgreSQL 15 accesible vía Docker Compose local (SP01 self-service).
- Nombres provisionales de proyectos BDCG y BDREX según ADR-001; ajustables vía seed.

## 1 · Objetivo del Sprint

Inicializar Prisma en `packages/db`, definir el modelo de datos foundational (multi-marca con tabla `projects`, esquemas de soporte transversal preparados), generar migración inicial contra PostgreSQL local (Docker Compose), crear seed con BDCG y BDREX como proyectos, y dejar el cliente Prisma exportado para uso futuro. El despliegue a Cloudways está diferido a SP30/SP32 (VD-019).

**Importante:** SP03 NO crea aún las tablas de `users`, `audit_logs`, `referrals` etc. Esas se introducen en sus sprints respectivos (SP05, SP07, SP16). SP03 sienta la fundación: Prisma operativo + multi-marca + tablas transversales mínimas.

## 2 · Estructura de Tasks

| Task  | Tipo                                                     | Estimación |
| ----- | -------------------------------------------------------- | ---------- |
| 03.01 | Inicialización de Prisma en packages/db                  | S          |
| 03.02 | Definición del schema multi-marca y tablas transversales | M          |
| 03.03 | Migración inicial local                                  | S          |
| 03.04 | Seed de proyectos BDCG y BDREX                           | XS         |
| 03.05 | Cliente Prisma exportable y tipado                       | S          |
| 03.06 | Cierre del sprint y validación                           | XS         |

---

### Task 03.01 · Inicialización de Prisma

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP03, Task 03.01 (Inicialización Prisma).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. /docs/sprints/sp02/06-cierre-sprint-sp02.md existe con decisión PROCEDER.
2. /packages/db/package.json existe.
3. /.env.example contiene DATABASE_URL.
4. Docker Compose levantado: PostgreSQL accesible en localhost:5432.
5. NO existe ya /packages/db/prisma/schema.prisma.

OBJETIVO:
Inicializar Prisma 5 en /packages/db con la estructura adecuada
para un monorepo, sin definir aún el schema (eso es 03.02).

ARCHIVOS A CREAR:
1. /packages/db/prisma/schema.prisma (esqueleto)
2. /packages/db/.env (NO commitear, link a .env raíz)
3. /packages/db/src/client.ts (export del PrismaClient placeholder)

ARCHIVOS A MODIFICAR:
- /packages/db/package.json (añadir prisma, @prisma/client).

ESPECIFICACIÓN:

ARCHIVO 1: /packages/db/prisma/schema.prisma
generator client {
  provider = "prisma-client-js"
  output   = "../node_modules/.prisma/client"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// Modelos a definir en task 03.02

ARCHIVO 2: /packages/db/.env
- Solo redirige a la raíz: linkear o copiar variable DATABASE_URL.
- Contenido: comentario explicando que el .env real está en raíz.

ARCHIVO 3: /packages/db/src/client.ts
import { PrismaClient } from '@prisma/client';

const globalForPrisma = globalThis as unknown as {
  prisma: PrismaClient | undefined;
};

export const prisma = globalForPrisma.prisma ?? new PrismaClient({
  log: process.env.NODE_ENV === 'development' ? ['query','warn','error'] : ['warn','error'],
});

if (process.env.NODE_ENV !== 'production') globalForPrisma.prisma = prisma;

export type { PrismaClient } from '@prisma/client';

DEPENDENCIAS:
- prisma@5.x (devDependency)
- @prisma/client@5.x (dependency)

Scripts en /packages/db/package.json:
- "generate": "prisma generate"
- "migrate:dev": "prisma migrate dev"
- "migrate:deploy": "prisma migrate deploy"
- "migrate:status": "prisma migrate status"
- "db:push": "prisma db push" (solo dev)
- "db:studio": "prisma studio"
- "seed": "tsx src/seed/index.ts" (placeholder por ahora)

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Crea los 3 archivos.
3. Modifica package.json.
4. NO ejecutes prisma generate (yo lo hago tras pnpm install).

CRITERIOS DE ACEPTACIÓN:
✓ /packages/db/prisma/schema.prisma existe con generator y datasource.
✓ /packages/db/src/client.ts exporta singleton de PrismaClient.
✓ Scripts de Prisma en package.json.
✓ DATABASE_URL referenciada via env().

RESTRICCIONES:
- NO hardcodees URLs de DB.
- NO commitees .env.
- NO ejecutes migraciones aún.

Reporta archivos creados y criterios.
```

#### Verificación post-ejecución

1. Llena `.env` raíz con DATABASE_URL real apuntando a PostgreSQL local.
2. Ejecuta `pnpm install` y `pnpm --filter @embajadores/db generate` — debe generar cliente sin errores (aunque schema esté casi vacío).

---

### Task 03.02 · Schema Multi-Marca y Tablas Transversales

#### Descripción

Definir el schema Prisma con la tabla `projects` (BDCG, BDREX) y tablas de soporte mínimas que serán usadas transversalmente: `app_settings` (key-value para feature flags persistidos), `email_templates` (placeholder para SP09), e infra para referencias internas (`enum`s de estados que se usarán en sprints futuros se definen aquí solo si son foundational).

Decisión arquitectónica: el schema es **un solo archivo** en `schema.prisma`. Se irá ampliando sprint por sprint, no fragmentando.

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP03, Task 03.02 (Schema multi-marca y transversales).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. /packages/db/prisma/schema.prisma existe con generator + datasource.
2. /packages/db/src/client.ts existe.
3. PostgreSQL accesible (DATABASE_URL en .env raíz funcional).

OBJETIVO:
Definir los modelos foundational del sistema:
- Project (multi-marca: BDCG, BDREX).
- AppSetting (feature flags persistidos).
- TermsVersion (versionado de T&C — recomendación del Plan Maestro §3.1).
- EmailTemplate (placeholder de templates locales para SP09 Opción B).

NO definir todavía: User, AmbassadorProfile, Referral, AuditLog, Outbox,
Reward, etc. Esos llegan en sus sprints.

ARCHIVOS A MODIFICAR:
- /packages/db/prisma/schema.prisma (añadir modelos).

ESPECIFICACIÓN DEL SCHEMA:

// === Tabla Project ===
// Representa cada marca/proyecto inmobiliario operado.
// Multi-marca first-class (BDCG y BDREX).

enum ProjectStatus {
  ACTIVE
  PAUSED
  ARCHIVED
}

model Project {
  id          String        @id @default(cuid())
  code        String        @unique  // "BDCG", "BDREX"
  name        String                  // "BDCG Punta Cana"
  legalEntity String                  // razón social
  status      ProjectStatus @default(ACTIVE)
  brandColor  String?                 // hex
  contactEmail String?
  metadata    Json?                   // datos adicionales (CONFOTUR, Bono Vivienda flags)
  createdAt   DateTime      @default(now())
  updatedAt   DateTime      @updatedAt

  @@index([status])
  @@map("projects")
}

// === Tabla AppSetting ===
// Configuración persistida key-value (feature flags activables sin deploy).

model AppSetting {
  key         String   @id
  value       Json
  description String?
  updatedBy   String?  // userId, FK definida en SP05 con onUpdate referencial laxa por ahora
  updatedAt   DateTime @updatedAt
  createdAt   DateTime @default(now())

  @@map("app_settings")
}

// === Tabla TermsVersion ===
// Versionado de Términos y Condiciones aceptables por embajador.
// Cada versión queda inmutable; cuando se publica una nueva, los embajadores
// deben re-aceptar.

enum TermsKind {
  EMBAJADOR_TC
  EMBAJADOR_PRIVACY
  REFERIDO_PRIVACY_NOTICE
}

model TermsVersion {
  id          String    @id @default(cuid())
  kind        TermsKind
  version     String    // ej "1.0", "1.1"
  contentMd   String    @db.Text  // markdown completo
  effectiveAt DateTime  // desde cuando aplica
  createdAt   DateTime  @default(now())
  publishedBy String?   // userId, FK pospuesta a SP05

  @@unique([kind, version])
  @@index([kind, effectiveAt])
  @@map("terms_versions")
}

// === Tabla EmailTemplate (placeholder Opción B local) ===
// Templates locales versionados; el envío usa Brevo como transporte.

enum EmailTemplateKind {
  EMBAJADOR_BIENVENIDA
  EMBAJADOR_RECOMPENSA_APROBADA
  EMBAJADOR_RECOMPENSA_ENTREGADA
  EMBAJADOR_DISPUTA_NOTIFICACION
  EMBAJADOR_DISPUTA_RESOLUCION
  EMBAJADOR_INVESTIGACION_RESOLUCION
  REFERIDO_CONFIRMACION_REGISTRO
  REFERIDO_CONTACTO_ASESOR
  ARCO_ACUSE_RECIBIDO
  ARCO_RESPUESTA
  ADMIN_ALERTA_APROBACION
  ADMIN_ALERTA_DISPUTA
}

model EmailTemplate {
  id          String            @id @default(cuid())
  kind        EmailTemplateKind
  locale      String            @default("es-DO")
  subject     String
  htmlBody    String            @db.Text
  textBody    String            @db.Text
  version     Int               @default(1)
  isActive    Boolean           @default(true)
  createdAt   DateTime          @default(now())
  updatedAt   DateTime          @updatedAt

  @@unique([kind, locale, version])
  @@index([kind, isActive])
  @@map("email_templates")
}

NOTAS DEL SCHEMA:
- Usa cuid() para IDs (no UUID por compatibilidad con Prisma defaults).
- Todas las tablas con createdAt/updatedAt cuando aplica.
- Indexes solo donde la query pattern es clara.
- @db.Text para campos largos.
- @@map para nombres en snake_case en BD.
- enums en SCREAMING_SNAKE_CASE.

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Modifica /packages/db/prisma/schema.prisma añadiendo los modelos
   y enums especificados.
3. NO ejecutes migrate dev (eso es 03.03).
4. Ejecuta `pnpm --filter @embajadores/db prisma format` mentalmente
   (verifica indentación y sintaxis).
5. Reporta los modelos añadidos.

CRITERIOS DE ACEPTACIÓN:
✓ Modelos: Project, AppSetting, TermsVersion, EmailTemplate.
✓ Enums: ProjectStatus, TermsKind, EmailTemplateKind.
✓ Cada modelo tiene @@map a snake_case.
✓ TermsVersion tiene @@unique([kind, version]).
✓ EmailTemplate tiene @@unique([kind, locale, version]).
✓ Project.code es @unique.
✓ Indexes razonables (no excesivos).
✓ NO se introducen User, AmbassadorProfile, ni otros modelos no listados.

RESTRICCIONES:
- NO añadas campos no especificados (mantener disciplina YAGNI).
- NO uses tipos `Bytes` ni `Decimal` aquí (no son necesarios todavía).
- NO añadas relaciones a User/Ambassador todavía (postponer a sprints).
- Los campos updatedBy y publishedBy son String simples por ahora;
  se convertirán en FK en SP05.

Reporta el schema final (resumen de modelos + enums) y los 8 criterios.
```

#### Verificación post-ejecución

1. Ejecuta `pnpm --filter @embajadores/db exec prisma validate` — debe pasar.
2. Ejecuta `pnpm --filter @embajadores/db exec prisma format` — formatea schema.

---

### Task 03.03 · Migración Inicial Local

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP03, Task 03.03 (Migración inicial local).

VERIFICACIÓN INICIAL OBLIGATORIA:
1. Schema Prisma con modelos definidos (task 03.02).
2. PostgreSQL local accesible vía Docker Compose (DATABASE_URL funcional).
3. Carpeta /packages/db/prisma/migrations no existe aún (primera migración).

OBJETIVO:
Generar la migración inicial y aplicarla en local. El despliegue a
producción Cloudways está diferido a SP30/SP32 según ADR-001.

ARCHIVOS A CREAR:
1. /packages/db/prisma/migrations/[timestamp]_initial/migration.sql
   (generado por Prisma, NO escribir a mano)
2. /packages/db/prisma/migrations/migration_lock.toml (auto)
3. /docs/sprints/sp03/03-migracion-inicial.md (procedimiento + rollback)

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Genera la migración: prisma migrate dev --name initial.
   Si Claude Code no puede ejecutar prisma migrate (porque requiere
   DB activa), DOCUMENTA EN UN README cómo el humano la ejecuta.
3. NO toques producción.

ARCHIVO 3: /docs/sprints/sp03/03-migracion-inicial.md
Contenido:

# Migración inicial - Procedimiento

## Pre-requisitos
- Docker Compose levantado (docker compose up -d).
- pnpm install ejecutado.
- .env raíz con DATABASE_URL apuntando a localhost:5432.

## Pasos en local
1. Verificar que PostgreSQL responde:
   bash scripts/db-shell.sh
2. Generar migración:
   pnpm --filter @embajadores/db exec prisma migrate dev --name initial
3. Validar:
   pnpm --filter @embajadores/db exec prisma migrate status
4. Inspeccionar tablas con Prisma Studio:
   pnpm --filter @embajadores/db exec prisma studio

## Validación
- [ ] Tabla projects creada.
- [ ] Tabla app_settings creada.
- [ ] Tabla terms_versions creada.
- [ ] Tabla email_templates creada.
- [ ] _prisma_migrations tiene registro "initial".

## Rollback (si necesario en dev)
- Prisma 5 NO soporta down migrations automáticas.
- Para limpiar y rehacer:
  bash scripts/db-reset.sh
  pnpm --filter @embajadores/db exec prisma migrate dev --name initial

## Despliegue a producción Cloudways
DIFERIDO a SP30/SP32 según ADR-001 (VD-019).
Cuando llegue ese sprint, se documentará el procedimiento
prisma migrate deploy contra Cloudways managed PostgreSQL con
sslmode=require en DATABASE_URL.

CRITERIOS DE ACEPTACIÓN:
✓ Migración SQL generada con CREATE TABLE de las 4 tablas.
✓ Aplicada en local sin errores.
✓ /docs/sprints/sp03/03-migracion-inicial.md cubre pre-reqs, pasos,
  validación, rollback dev, nota sobre producción diferida.

RESTRICCIONES:
- NO modifiques manualmente el SQL de la migración generada.
- NO commitees .env real.
- NO intentes desplegar a Cloudways en este sprint.

Reporta archivos generados y criterios.
```

#### Verificación post-ejecución

1. Conecta a PostgreSQL local con `bash scripts/db-shell.sh` o cliente externo (DBeaver, pgAdmin).
2. Verifica que las 4 tablas existen con sus columnas.
3. Verifica registro en `_prisma_migrations`.

---

### Task 03.04 · Seed de Proyectos BDCG y BDREX

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP03, Task 03.04 (Seed multi-marca).

VERIFICACIÓN INICIAL:
1. Migración initial aplicada en local (task 03.03).
2. /packages/db/src/client.ts existe.
3. /packages/db/src/seed/ no existe aún.

OBJETIVO:
Crear script de seed que inserte BDCG y BDREX como proyectos, y
versión inicial de T&C/política/aviso como TermsVersion v1.0.

ARCHIVOS A CREAR:
1. /packages/db/src/seed/index.ts
2. /packages/db/src/seed/projects.seed.ts
3. /packages/db/src/seed/terms.seed.ts

ARCHIVO 1: /packages/db/src/seed/index.ts
import { prisma } from '../client';
import { seedProjects } from './projects.seed';
import { seedTerms } from './terms.seed';

async function main() {
  console.warn('Seeding database...');
  await seedProjects();
  await seedTerms();
  console.warn('Seeding complete.');
}

main()
  .catch((e) => { console.error(e); process.exit(1); })
  .finally(async () => { await prisma.$disconnect(); });

ARCHIVO 2: /packages/db/src/seed/projects.seed.ts
- Insert (upsert por code) de BDCG y BDREX.
- Datos placeholders pero realistas:
  - BDCG: code 'BDCG', name a definir con alta gerencia, status ACTIVE.
  - BDREX: code 'BDREX', name a definir, status ACTIVE.
- Si Victor no tiene aún los nombres exactos, usar [PENDIENTE] como
  marca clara y reportar en el output.

ARCHIVO 3: /packages/db/src/seed/terms.seed.ts
- Lee /data/Terminos_y_Condiciones_Embajadores.md.
- Lee /data/Politica_de_Privacidad_Embajadores.md.
- Lee /data/Aviso_Privacidad_Referido.md.
- Inserta TermsVersion v1.0 para cada uno (upsert por kind+version).
- effectiveAt: hoy.
- Si los archivos contienen marcas [PENDIENTE] o "SUJETO A
  VALIDACIÓN", el seed los inserta de todas formas pero registra
  en console.warn que el contenido no está finalizado.

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Crea los 3 archivos.
3. Ejecuta el seed: pnpm --filter @embajadores/db seed.
4. Valida con prisma studio.

CRITERIOS DE ACEPTACIÓN:
✓ Tabla projects tiene 2 filas: BDCG y BDREX.
✓ Tabla terms_versions tiene 3 filas (3 kinds × v1.0).
✓ El seed es idempotente (correr dos veces no duplica).
✓ El seed reporta warnings si encuentra placeholders en los .md.
✓ El seed lee archivos de /data/, no contenido hardcoded.

RESTRICCIONES:
- NO inventes nombres legales ni razones sociales.
- NO insertes datos personales reales.
- NO insertes T&C que no provienen de los archivos del paquete.

Reporta inserts ejecutados y warnings emitidos.
```

#### Verificación post-ejecución

1. Conecta a BD y verifica.
2. Ejecuta seed de nuevo: NO debe duplicar.

---

### Task 03.05 · Cliente Prisma Exportable y Tipado

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP03, Task 03.05 (Cliente Prisma exportable).

VERIFICACIÓN INICIAL:
1. Migración aplicada y seed ejecutado.
2. /packages/db/src/client.ts existe.

OBJETIVO:
Asegurar que el paquete @embajadores/db exporta de forma limpia
el cliente Prisma y los tipos generados, listos para consumo desde
apps/api en SP04.

ARCHIVOS A MODIFICAR:
- /packages/db/src/index.ts (export reales).

ARCHIVOS A CREAR:
- /packages/db/src/types.ts (re-export de tipos Prisma).
- /packages/db/src/__tests__/client.test.ts (test smoke conexión).

ESPECIFICACIÓN:

ARCHIVO: /packages/db/src/index.ts
export { prisma } from './client';
export type { PrismaClient } from './client';
export * from './types';

ARCHIVO: /packages/db/src/types.ts
export type {
  Project,
  ProjectStatus,
  AppSetting,
  TermsVersion,
  TermsKind,
  EmailTemplate,
  EmailTemplateKind,
} from '@prisma/client';

ARCHIVO: /packages/db/src/__tests__/client.test.ts
import { describe, it, expect, afterAll } from 'vitest';
import { prisma } from '../client';

describe('prisma client', () => {
  afterAll(async () => { await prisma.$disconnect(); });

  it('connects to the database', async () => {
    const result = await prisma.$queryRaw<Array<{ ok: number }>>`SELECT 1 as ok`;
    expect(result[0]?.ok).toBe(1);
  });

  it('finds at least one project from seed', async () => {
    const projects = await prisma.project.findMany();
    expect(projects.length).toBeGreaterThanOrEqual(2);
    expect(projects.map(p => p.code).sort()).toEqual(['BDCG','BDREX']);
  });
});

PROCEDIMIENTO:
1. Verifica pre-requisitos.
2. Crea los 3 archivos.
3. Ejecuta pnpm --filter @embajadores/db test.
4. Reporta.

CRITERIOS DE ACEPTACIÓN:
✓ index.ts exporta prisma + tipos.
✓ types.ts re-exporta los 7 tipos listados.
✓ Test smoke pasa (conexión + 2 proyectos).
✓ Sin imports rotos.

RESTRICCIONES:
- NO exportes el PrismaClient class para que otros lo instancien;
  solo el singleton.
- NO añadas tests que requieran mutaciones (ese tipo de tests vienen
  con cada feature en su sprint).

Reporta archivos y resultado de tests.
```

#### Verificación post-ejecución

1. Ejecuta `pnpm test` desde la raíz: el test de @embajadores/db debe pasar.
2. Confirma que apps/api podrá importar `@embajadores/db` sin error de tipos.

---

### Task 03.06 · Cierre del Sprint

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP03, Task 03.06 (Cierre).

VERIFICACIÓN INICIAL:
1. Tasks 03.01-03.05 completadas.
2. Migración aplicada en local (Docker Compose).
3. Seed ejecutado en local con BDCG, BDREX y T&C v1.0.
4. Tests de @embajadores/db pasando.

OBJETIVO:
Generar cierre formal del SP03 y decisión de continuidad a SP04.

ARCHIVOS A CREAR:
1. /docs/sprints/sp03/06-cierre-sprint-sp03.md
2. /docs/sprints/sp03/06-checklist-continuidad-sp04.md

ARCHIVOS A MODIFICAR:
- /docs/sprint-tracking.md (SP03 → Completado).

ESPECIFICACIÓN: (similar a SP02 task 02.06 con sus secciones).

CRITERIOS DE ACEPTACIÓN:
✓ 2 archivos generados.
✓ sprint-tracking actualizado.
✓ Decisión explícita.
✓ Validación local documentada con timestamp.

RESTRICCIONES:
- NO marcar Completado sin validación local exitosa.
- NO referenciar staging/producción (diferido a SP30 según VD-019).
```

## 3 · Definition of Done del Sprint SP03

- [ ] Las 6 tasks ejecutadas.
- [ ] Schema Prisma con 4 modelos (Project, AppSetting, TermsVersion, EmailTemplate).
- [ ] Migración aplicada en local (Docker Compose).
- [ ] Seed con BDCG, BDREX y T&C v1.0 ejecutado.
- [ ] Tests del paquete db pasando.
- [ ] Cliente Prisma exportable desde @embajadores/db.
- [ ] Documentación de migración inicial generada.
- [ ] sprint-tracking marca SP03 Completado.

## 4 · Riesgos Comunes del SP03

### 4.1. "Aprovecho y modelo todas las tablas ya"

**Por qué pasa:** ansiedad de tener el schema completo.
**Por qué es un error:** introduces deuda en sprints donde el modelo cambia (User cambia con 2FA, Audit cambia con trigger). Mejor sprint-by-sprint.
**Mitigación:** disciplina YAGNI. Solo lo necesario para SP04.

### 4.2. "Migro a Cloudways ya para validar producción"

**Por qué pasa:** ansiedad por validar prod cuanto antes.
**Por qué es un error:** Cloudways está diferido a SP30/SP32 (VD-019). Hacerlo ahora desvía foco y consume tiempo de stakeholders no involucrados.
**Mitigación:** Docker Compose local + matriz de compatibilidad documentada (cloudways-compatibility.md) son suficientes hasta SP30.

### 4.3. "Seed es para datos de prueba, los hardcodeo"

**Por qué pasa:** rápido y evita complejidad.
**Por qué es un error:** los nombres legales y T&C reales viven en /data/. Hardcodear divergencia.
**Mitigación:** seed lee de /data/, no contenido inline.

---

# SPRINT SP04 · Scaffolding Base de apps/api y apps/web

**Tipo:** Estructura de aplicación
**Estimación:** S+ (28-44 horas, 1-2 semanas)
**Pre-requisito de entrada:**

- SP03 cerrado.
- @embajadores/db consumible desde otros workspaces.
- Redis 7.2 accesible vía Docker Compose local.

## 1 · Objetivo del Sprint

Construir el esqueleto funcional de apps/api (Express + middleware base + logging + health) y apps/web (Next.js 14 + Tailwind + shadcn/ui init + i18n + layout). Sin auth, sin features de negocio, pero con la "espina dorsal" lista para que SP05 (auth) tenga dónde apoyarse.

## 2 · Estructura de Tasks

| Task  | Tipo                                                     | Estimación |
| ----- | -------------------------------------------------------- | ---------- |
| 04.01 | Esqueleto apps/api (Express + middleware base)           | M          |
| 04.02 | Logger Pino con redacción PII + error handler            | S          |
| 04.03 | Endpoints /health, /ready y versionado /api/v1           | XS         |
| 04.04 | Esqueleto apps/web (Next.js + Tailwind + shadcn/ui init) | M          |
| 04.05 | next-intl con locales es-DO + en                         | S          |
| 04.06 | Layout y shells de los 3 portales                        | M          |
| 04.07 | Testing setup: Vitest + Playwright skeleton              | S          |
| 04.08 | Cierre del sprint y validación end-to-end                | XS         |

---

### Task 04.01 · Esqueleto apps/api

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.01 (apps/api Express base).

VERIFICACIÓN INICIAL:
1. SP03 cerrado.
2. @embajadores/db consumible (test smoke pasa).
3. /apps/api/src/index.ts es placeholder.

OBJETIVO:
Construir el esqueleto Express con middleware base (helmet, cors,
compression, body-parser, request-id, error handler placeholder),
configuración por entorno con Zod, y arranque del servidor.

ARCHIVOS A CREAR:
1. /apps/api/src/server.ts (creación de la app Express)
2. /apps/api/src/index.ts (entrypoint que arranca server)
3. /apps/api/src/config/env.ts (parser Zod de env vars)
4. /apps/api/src/config/index.ts (export de config)
5. /apps/api/src/middleware/requestId.ts
6. /apps/api/src/middleware/errorHandler.ts (placeholder)
7. /apps/api/src/middleware/notFound.ts
8. /apps/api/src/types/express.d.ts (extender Request con id, user etc)

DEPENDENCIAS A AÑADIR (apps/api):
- express@4.x
- @types/express (dev)
- helmet@7.x
- cors@2.x
- @types/cors (dev)
- compression@1.x
- @types/compression (dev)
- zod@3.x
- nanoid@5.x
- pino@9.x (instalación; configuración en task 04.02)

ESPECIFICACIÓN:

ARCHIVO 3: /apps/api/src/config/env.ts
import { z } from 'zod';

const envSchema = z.object({
  NODE_ENV: z.enum(['development','test','production']).default('development'),
  API_PORT: z.coerce.number().int().positive().default(4000),
  API_BASE_URL: z.string().url(),
  DATABASE_URL: z.string().url(),
  REDIS_URL: z.string().url(),
  LOG_LEVEL: z.enum(['fatal','error','warn','info','debug','trace']).default('info'),
  LOG_PRETTY: z.coerce.boolean().default(false),
  CORS_ORIGINS: z.string().default('http://localhost:3000'),
  // Las claves de auth y de integraciones se añadirán en SP05/SP08.
});

export type Env = z.infer<typeof envSchema>;

export function loadEnv(): Env {
  const parsed = envSchema.safeParse(process.env);
  if (!parsed.success) {
    console.error('Invalid env vars:', parsed.error.flatten().fieldErrors);
    process.exit(1);
  }
  return parsed.data;
}

ARCHIVO 4: /apps/api/src/config/index.ts
import { loadEnv } from './env';
export const config = loadEnv();
export type { Env } from './env';

ARCHIVO 5: /apps/api/src/middleware/requestId.ts
import { nanoid } from 'nanoid';
import type { Request, Response, NextFunction } from 'express';

export function requestId(req: Request, res: Response, next: NextFunction): void {
  const incoming = req.header('x-request-id');
  const id = incoming ?? nanoid(16);
  req.id = id;
  res.setHeader('x-request-id', id);
  next();
}

ARCHIVO 8: /apps/api/src/types/express.d.ts
import 'express';
declare global {
  namespace Express {
    interface Request {
      id: string;
    }
  }
}
export {};

ARCHIVO 6: /apps/api/src/middleware/errorHandler.ts
- Placeholder que captura todos los errores no capturados.
- En SP05 se ampliará con clases de error tipadas.
- Por ahora: estructura básica que loggea (con req.id) y devuelve
  500 con JSON estructurado, sin filtrar stack en producción.

ARCHIVO 7: /apps/api/src/middleware/notFound.ts
- Devuelve 404 JSON estructurado.

ARCHIVO 1: /apps/api/src/server.ts
import express from 'express';
import helmet from 'helmet';
import cors from 'cors';
import compression from 'compression';
import { config } from './config';
import { requestId } from './middleware/requestId';
import { errorHandler } from './middleware/errorHandler';
import { notFound } from './middleware/notFound';

export function createServer() {
  const app = express();

  app.disable('x-powered-by');
  app.set('trust proxy', 1);

  app.use(helmet({
    contentSecurityPolicy: false, // ajustar en SP30
    crossOriginEmbedderPolicy: false,
  }));
  app.use(cors({
    origin: config.CORS_ORIGINS.split(',').map(s => s.trim()),
    credentials: true,
  }));
  app.use(compression());
  app.use(express.json({ limit: '256kb' }));
  app.use(express.urlencoded({ extended: false, limit: '256kb' }));
  app.use(requestId);

  // Routers se montarán en task 04.03 y siguientes.

  app.use(notFound);
  app.use(errorHandler);

  return app;
}

ARCHIVO 2: /apps/api/src/index.ts
import { createServer } from './server';
import { config } from './config';

const app = createServer();

const server = app.listen(config.API_PORT, () => {
  console.warn(`API listening on port ${config.API_PORT} (env=${config.NODE_ENV})`);
});

const shutdown = (signal: string) => {
  console.warn(`Received ${signal}, shutting down...`);
  server.close(() => process.exit(0));
};

process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));

CRITERIOS DE ACEPTACIÓN:
✓ Los 8 archivos creados.
✓ pnpm --filter @embajadores/api dev arranca sin error.
✓ Server escucha en API_PORT.
✓ Header x-request-id presente en todas las respuestas.
✓ helmet, cors, compression activos.
✓ Body-parser con límite 256kb.
✓ trust proxy = 1.
✓ Graceful shutdown SIGTERM/SIGINT.
✓ Validación de env con Zod, falla rápido si faltan vars.

RESTRICCIONES:
- NO uses console.log; solo console.warn/error (Pino llega en 04.02).
- NO añadas autenticación todavía.
- NO conectes Prisma todavía (eso en task 04.03).
- NO uses any.

Reporta archivos creados y los 9 criterios.
```

---

### Task 04.02 · Logger Pino con Redacción PII

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.02 (Pino logger).

VERIFICACIÓN INICIAL:
1. Server Express base de task 04.01 funcional.
2. Pino instalado.

OBJETIVO:
Reemplazar console.warn/error por Pino, con redacción explícita de
campos PII y formato JSON estructurado en producción y pretty en dev.

DEPENDENCIAS:
- pino@9.x (ya instalado en 04.01)
- pino-pretty@11.x (devDep)
- pino-http@10.x

ARCHIVOS A CREAR:
1. /apps/api/src/lib/logger.ts
2. /apps/api/src/middleware/httpLogger.ts

ARCHIVOS A MODIFICAR:
- /apps/api/src/server.ts (montar httpLogger antes de routers).
- /apps/api/src/index.ts (usar logger en lugar de console).
- /apps/api/src/middleware/errorHandler.ts (logger con req.id).

ESPECIFICACIÓN:

ARCHIVO 1: /apps/api/src/lib/logger.ts
import pino from 'pino';
import { config } from '../config';

const PII_REDACT = [
  'password','passwordHash','token','accessToken','refreshToken',
  'authorization','cookie','set-cookie',
  'ssn','rnc','cedula','passport',
  'email','phoneNumber','address','dateOfBirth',
  'creditCard','cvv',
  'req.headers.authorization','req.headers.cookie',
  'res.headers["set-cookie"]',
  '*.password','*.token','*.email','*.phoneNumber',
];

export const logger = pino({
  level: config.LOG_LEVEL,
  redact: { paths: PII_REDACT, censor: '[REDACTED]' },
  base: { service: 'embajadores-api', env: config.NODE_ENV },
  timestamp: pino.stdTimeFunctions.isoTime,
  ...(config.LOG_PRETTY && config.NODE_ENV !== 'production'
    ? { transport: { target: 'pino-pretty', options: { colorize: true, translateTime: 'SYS:standard' } } }
    : {}),
});

export type Logger = typeof logger;

ARCHIVO 2: /apps/api/src/middleware/httpLogger.ts
import pinoHttp from 'pino-http';
import { logger } from '../lib/logger';

export const httpLogger = pinoHttp({
  logger,
  customLogLevel: (req, res, err) => {
    if (err || res.statusCode >= 500) return 'error';
    if (res.statusCode >= 400) return 'warn';
    return 'info';
  },
  customProps: (req) => ({ requestId: req.id }),
  serializers: {
    req: (req) => ({ method: req.method, url: req.url, id: req.id }),
    res: (res) => ({ statusCode: res.statusCode }),
  },
});

CRITERIOS DE ACEPTACIÓN:
✓ Logger Pino configurado con redacción PII (mín 12 paths).
✓ httpLogger middleware montado.
✓ index.ts usa logger.info en lugar de console.warn.
✓ errorHandler usa logger.error con req.id.
✓ En desarrollo: pretty.
✓ En producción: JSON.
✓ NO se loggean campos PII (test manual: header Authorization redactado).

RESTRICCIONES:
- NO logguees req.body ni res.body por default.
- NO uses console.* en producción.
- NO desactives redact por conveniencia.
```

---

### Task 04.03 · Endpoints /health, /ready y Versionado /api/v1

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.03 (health + versioning).

VERIFICACIÓN INICIAL:
1. Server con Pino y middleware base.
2. @embajadores/db consumible.
3. Redis accesible (REDIS_URL).

OBJETIVO:
Crear endpoints de salud (/health, /ready) que validan dependencias,
y montar el router base /api/v1.

DEPENDENCIAS:
- ioredis@5.x

ARCHIVOS A CREAR:
1. /apps/api/src/lib/redis.ts (cliente ioredis singleton)
2. /apps/api/src/routes/health.routes.ts
3. /apps/api/src/routes/v1/index.ts (router /api/v1 placeholder)

ARCHIVOS A MODIFICAR:
- /apps/api/src/server.ts (montar health y /api/v1).
- /apps/api/src/config/env.ts (ya tiene REDIS_URL).

ESPECIFICACIÓN:

ARCHIVO 1: /apps/api/src/lib/redis.ts
import Redis from 'ioredis';
import { config } from '../config';
import { logger } from './logger';

export const redis = new Redis(config.REDIS_URL, {
  maxRetriesPerRequest: 3,
  enableReadyCheck: true,
  lazyConnect: false,
});

redis.on('error', (err) => logger.error({ err }, 'redis error'));
redis.on('connect', () => logger.info('redis connected'));

ARCHIVO 2: /apps/api/src/routes/health.routes.ts
import { Router } from 'express';
import { prisma } from '@embajadores/db';
import { redis } from '../lib/redis';

export const healthRouter = Router();

// /health: liveness — siempre 200 si el proceso está vivo.
healthRouter.get('/health', (_req, res) => {
  res.json({ status: 'ok', uptime: process.uptime() });
});

// /ready: readiness — valida DB y Redis.
healthRouter.get('/ready', async (_req, res) => {
  const checks: Record<string, 'ok' | 'down'> = {};
  try {
    await prisma.$queryRaw`SELECT 1`;
    checks.db = 'ok';
  } catch { checks.db = 'down'; }

  try {
    const pong = await redis.ping();
    checks.redis = pong === 'PONG' ? 'ok' : 'down';
  } catch { checks.redis = 'down'; }

  const ready = Object.values(checks).every(v => v === 'ok');
  res.status(ready ? 200 : 503).json({ status: ready ? 'ready' : 'degraded', checks });
});

ARCHIVO 3: /apps/api/src/routes/v1/index.ts
import { Router } from 'express';
export const v1Router = Router();
// Subrouters se montarán desde SP05 (auth), SP06 (users), etc.

MODIFICACIÓN /apps/api/src/server.ts:
- import { healthRouter } from './routes/health.routes';
- import { v1Router } from './routes/v1';
- app.use(healthRouter);  // sin prefijo
- app.use('/api/v1', v1Router);

CRITERIOS DE ACEPTACIÓN:
✓ GET /health responde 200 con status:ok.
✓ GET /ready responde 200 cuando DB y Redis ok, 503 si alguno down.
✓ Cliente Redis instanciado como singleton.
✓ Router /api/v1 montado (vacío de momento).
✓ Logs de Redis (connect, error) usan Pino.

RESTRICCIONES:
- NO expongas info sensible en /ready (versions, hosts).
- NO crees endpoints de negocio aquí.
- NO uses redis sin manejo de error en startup.
```

#### Verificación post-ejecución

1. Arranca API: `pnpm --filter @embajadores/api dev`.
2. `curl http://localhost:4000/health` → 200.
3. `curl http://localhost:4000/ready` → 200 si DB y Redis up.
4. Apaga Redis temporalmente: `/ready` debe devolver 503.

---

### Task 04.04 · Esqueleto apps/web (Next.js + Tailwind + shadcn/ui)

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.04 (Next.js base).

VERIFICACIÓN INICIAL:
1. /apps/web con package.json y placeholders.
2. /apps/web/tsconfig.json existe.

OBJETIVO:
Inicializar Next.js 14 con App Router, Tailwind + shadcn/ui, y
estructura de carpetas para los 3 portales (público, embajador, admin).

DEPENDENCIAS:
- next@14.x (ya añadido en SP02)
- react, react-dom (ya añadidos)
- tailwindcss, postcss, autoprefixer (ya añadidos)
- class-variance-authority, clsx, tailwind-merge (shadcn/ui peer)
- lucide-react (iconos)
- next-themes (dark mode opcional, instalación pero no activación obligatoria)

ARCHIVOS A CREAR:
1. /apps/web/next.config.mjs
2. /apps/web/postcss.config.mjs
3. /apps/web/tailwind.config.ts
4. /apps/web/src/app/globals.css
5. /apps/web/src/app/layout.tsx (root layout)
6. /apps/web/src/app/page.tsx (landing pública placeholder)
7. /apps/web/src/lib/utils.ts (cn helper de shadcn)
8. /apps/web/components.json (config shadcn/ui)
9. /apps/web/src/components/ui/button.tsx (primer componente shadcn)
10. /apps/web/.env.local.example
11. /apps/web/next-env.d.ts (auto-gen, puede omitirse si Next lo crea)

ARCHIVOS A MODIFICAR:
- /apps/web/package.json (añadir deps).

ESPECIFICACIÓN clave:

ARCHIVO 1: /apps/web/next.config.mjs
const config = {
  reactStrictMode: true,
  poweredByHeader: false,
  experimental: { typedRoutes: true },
  // i18n se gestiona vía next-intl en task 04.05.
  async headers() {
    return [{
      source: '/:path*',
      headers: [
        { key: 'X-Frame-Options', value: 'DENY' },
        { key: 'X-Content-Type-Options', value: 'nosniff' },
        { key: 'Referrer-Policy', value: 'strict-origin-when-cross-origin' },
      ],
    }];
  },
};
export default config;

ARCHIVO 3: /apps/web/tailwind.config.ts
- Content paths: src/**/*.{ts,tsx}.
- Theme con design tokens base (BDCG/BDREX colores se añadirán al
  cargar branding en SP10).
- Plugins: tailwindcss-animate (peer de shadcn).

ARCHIVO 4: /apps/web/src/app/globals.css
- Imports tailwind base, components, utilities.
- Variables CSS para tokens (foreground, background, primary, ...).

ARCHIVO 5: /apps/web/src/app/layout.tsx
- Root layout con <html lang="es">, <body>, Providers placeholder.

ARCHIVO 6: /apps/web/src/app/page.tsx
- Placeholder: "Programa Embajadores BDCG·BDREX — landing pública en SP16".

ARCHIVO 7: /apps/web/src/lib/utils.ts
import { clsx, type ClassValue } from 'clsx';
import { twMerge } from 'tailwind-merge';
export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

ARCHIVO 8: /apps/web/components.json
{
  "$schema": "https://ui.shadcn.com/schema.json",
  "style": "default",
  "rsc": true,
  "tsx": true,
  "tailwind": {
    "config": "tailwind.config.ts",
    "css": "src/app/globals.css",
    "baseColor": "neutral",
    "cssVariables": true
  },
  "aliases": {
    "components": "@/components",
    "utils": "@/lib/utils",
    "ui": "@/components/ui"
  },
  "iconLibrary": "lucide"
}

ARCHIVO 9: /apps/web/src/components/ui/button.tsx
- Primer componente shadcn/ui Button (estándar de la lib).

ARCHIVO 10: /apps/web/.env.local.example
NEXT_PUBLIC_API_URL=http://localhost:4000

CRITERIOS DE ACEPTACIÓN:
✓ pnpm --filter @embajadores/web dev arranca en :3000.
✓ Página / muestra el placeholder y aplica Tailwind.
✓ Botón shadcn renderiza correctamente.
✓ next.config aplica headers de seguridad.
✓ poweredByHeader: false.
✓ reactStrictMode: true.
✓ components.json configurado para shadcn add posterior.

RESTRICCIONES:
- NO añadas auth ni protección de rutas.
- NO crees páginas /portal/* ni /admin/* todavía (eso en 04.06).
- NO uses next/image sin remote patterns configurados.
```

---

### Task 04.05 · next-intl con Locales es-DO + en

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.05 (i18n con next-intl).

VERIFICACIÓN INICIAL:
1. apps/web base de task 04.04 corriendo.

OBJETIVO:
Configurar next-intl con locales es-DO (default) y en, dejando estructura
para que cada feature añada sus mensajes.

DEPENDENCIAS:
- next-intl@3.x

ARCHIVOS A CREAR:
1. /apps/web/src/i18n/config.ts
2. /apps/web/src/i18n/request.ts (server-side)
3. /apps/web/messages/es-DO.json (con keys base)
4. /apps/web/messages/en.json (mismas keys)
5. /apps/web/src/middleware.ts (locale detection)

ARCHIVOS A MODIFICAR:
- /apps/web/next.config.mjs (plugin createNextIntlPlugin).
- /apps/web/src/app/layout.tsx (NextIntlClientProvider).
- Reorganización de rutas a /apps/web/src/app/[locale]/* o config sin
  prefijo de locale (decisión: SIN prefijo para mantener URLs simples;
  setLocale por header o cookie).

ESPECIFICACIÓN:

ARCHIVO 1: /apps/web/src/i18n/config.ts
export const locales = ['es-DO','en'] as const;
export type Locale = (typeof locales)[number];
export const defaultLocale: Locale = 'es-DO';

ARCHIVO 2: /apps/web/src/i18n/request.ts
import { getRequestConfig } from 'next-intl/server';
import { defaultLocale, locales } from './config';

export default getRequestConfig(async ({ locale }) => {
  const lc = locales.includes(locale as any) ? locale : defaultLocale;
  return {
    locale: lc,
    messages: (await import(`../../messages/${lc}.json`)).default,
  };
});

Mensajes base en /apps/web/messages/es-DO.json:
{
  "common": {
    "appName": "Programa Embajadores",
    "loading": "Cargando...",
    "error": "Ha ocurrido un error",
    "retry": "Reintentar"
  },
  "nav": {
    "home": "Inicio",
    "portal": "Mi Portal",
    "admin": "Administración",
    "logout": "Cerrar sesión"
  }
}

CRITERIOS DE ACEPTACIÓN:
✓ next-intl integrado.
✓ Locale por defecto es-DO funcional.
✓ Componente useTranslations consumible.
✓ Cambio de locale por cookie o header funcional.
✓ Mensajes base en ambos locales.

RESTRICCIONES:
- NO traduzcas hardcoded en componentes; siempre useTranslations.
- NO uses URLs con prefijo de locale por ahora (decisión arquitectónica
  para simplificar).
```

---

### Task 04.06 · Layout y Shells de los 3 Portales

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.06 (3 portales shells).

VERIFICACIÓN INICIAL:
1. apps/web con i18n.

OBJETIVO:
Crear las layouts y rutas placeholder de los 3 portales:
- Público: / (ya existe), /privacidad, /terminos.
- Embajador: /portal/* (todas redirect a /portal/dashboard placeholder).
- Admin: /admin/* (placeholder).

ARCHIVOS A CREAR (todos placeholders, sin auth):
1. /apps/web/src/app/(public)/layout.tsx
2. /apps/web/src/app/(public)/page.tsx (mover el placeholder existente aquí)
3. /apps/web/src/app/(public)/privacidad/page.tsx
4. /apps/web/src/app/(public)/terminos/page.tsx
5. /apps/web/src/app/portal/layout.tsx
6. /apps/web/src/app/portal/dashboard/page.tsx
7. /apps/web/src/app/admin/layout.tsx
8. /apps/web/src/app/admin/page.tsx
9. /apps/web/src/components/layouts/PublicShell.tsx
10. /apps/web/src/components/layouts/PortalShell.tsx
11. /apps/web/src/components/layouts/AdminShell.tsx
12. /apps/web/src/components/nav/PublicNav.tsx
13. /apps/web/src/components/nav/PortalNav.tsx
14. /apps/web/src/components/nav/AdminNav.tsx

ESPECIFICACIÓN:
- Cada shell tiene Nav + main + Footer.
- Sin auth: comentarios TODO con referencia a SP05 ("// TODO SP05: validar sesión y rol").
- Diseño minimal: shadcn componentes (Button, Card básico).
- Todos los textos via useTranslations (con keys nuevas añadidas a messages/*.json).

CRITERIOS DE ACEPTACIÓN:
✓ Las 3 áreas accesibles y renderizan layouts distintos.
✓ Cada shell tiene Nav y Footer.
✓ Comentarios TODO marcando dónde va auth en SP05.
✓ Mensajes i18n usados.
✓ pnpm --filter @embajadores/web build pasa.

RESTRICCIONES:
- NO añadas guardia de auth todavía.
- NO uses datos reales (mock o placeholders explícitos).
- NO conectes con apps/api todavía (eso en SP05+).
```

---

### Task 04.07 · Testing Setup (Vitest + Playwright Skeleton)

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.07 (Testing setup).

VERIFICACIÓN INICIAL:
1. apps/api y apps/web compilan.
2. Vitest ya añadido en devDeps.

OBJETIVO:
Configurar Vitest en apps/api, apps/web, packages/shared, packages/db,
y Playwright en apps/web. Tests smoke iniciales.

DEPENDENCIAS adicionales:
- @playwright/test@1.x (apps/web devDep)
- supertest@7.x (apps/api devDep)
- @types/supertest (dev)

ARCHIVOS A CREAR:
1. /apps/api/vitest.config.ts
2. /apps/api/src/__tests__/server.test.ts (smoke con supertest)
3. /apps/web/vitest.config.ts
4. /apps/web/src/__tests__/page.test.tsx (smoke render)
5. /apps/web/playwright.config.ts
6. /apps/web/e2e/smoke.spec.ts (smoke E2E /, /portal/dashboard, /admin)
7. /packages/shared/vitest.config.ts (si no existe)

ESPECIFICACIÓN (resumen):

ARCHIVO 1: /apps/api/vitest.config.ts
import { defineConfig } from 'vitest/config';
export default defineConfig({
  test: {
    globals: true,
    environment: 'node',
    coverage: { provider: 'v8', reporter: ['text','lcov'] },
    include: ['src/**/*.test.ts'],
  },
});

ARCHIVO 2: /apps/api/src/__tests__/server.test.ts
import request from 'supertest';
import { describe, it, expect } from 'vitest';
import { createServer } from '../server';

describe('server', () => {
  const app = createServer();

  it('GET /health returns 200', async () => {
    const res = await request(app).get('/health');
    expect(res.status).toBe(200);
    expect(res.body.status).toBe('ok');
  });

  it('GET /unknown returns 404', async () => {
    const res = await request(app).get('/unknown');
    expect(res.status).toBe(404);
  });

  it('responds with x-request-id header', async () => {
    const res = await request(app).get('/health');
    expect(res.headers['x-request-id']).toBeDefined();
  });
});

ARCHIVO 3: /apps/web/vitest.config.ts
- environment jsdom.
- setupFiles: jest-dom matchers.

ARCHIVO 5: /apps/web/playwright.config.ts
- baseURL: http://localhost:3000.
- webServer config para arrancar web en CI.
- 1 browser (chromium) para smoke; expandir en SP30.

ARCHIVO 6: /apps/web/e2e/smoke.spec.ts
- 3 tests: visit /, /portal/dashboard, /admin → cada uno espera renderizar
  el shell correspondiente sin errores.

CRITERIOS DE ACEPTACIÓN:
✓ pnpm test (raíz) corre Vitest en todos los workspaces.
✓ Tests smoke de apps/api pasan (3 tests).
✓ Tests smoke de apps/web pasan.
✓ pnpm --filter @embajadores/web exec playwright test --reporter=line pasa.
✓ Coverage v8 configurado (no obligatorio threshold aún).

RESTRICCIONES:
- NO incluyas Playwright en el job test del CI todavía (será un job
  separado en SP30 con browsers preinstalados).
- NO mocks excesivos en smoke tests.
```

---

### Task 04.08 · Cierre del Sprint y Validación End-to-End

#### Prompt para Claude Code

```
Estoy ejecutando el Sprint SP04, Task 04.08 (Cierre).

VERIFICACIÓN INICIAL:
- Tasks 04.01-04.07 completadas.
- pnpm test y pnpm build pasan en raíz.

OBJETIVO:
Generar cierre formal SP04 + checklist + actualización tracking +
actualización del documento de Fase 0 cierre global (decisión de
proceder a Fase 1.1).

ARCHIVOS A CREAR:
1. /docs/sprints/sp04/08-cierre-sprint-sp04.md
2. /docs/sprints/sp04/08-checklist-continuidad-fase-1.1.md
3. /docs/fases/fase-0-cierre.md (NUEVO: cierre de toda la Fase 0)

ARCHIVOS A MODIFICAR:
- /docs/sprint-tracking.md.

ESPECIFICACIÓN:

ARCHIVO 3: /docs/fases/fase-0-cierre.md
Documento ejecutivo de cierre de Fase 0 con secciones:
- Resumen Fase 0 completa (SP01-SP04).
- Estado de banderas críticas (B-15, B-17, C-06, etc.).
- Validación contra criterios del Plan Maestro §8.1.
- Riesgos llevándose a Fase 1.1.
- Decisión: PROCEDER A FASE 1.1 / BLOQUEAR.
- Si procede: SP05 inicia el [fecha].

CRITERIOS DE ACEPTACIÓN:
✓ 3 archivos generados.
✓ sprint-tracking marca SP04 Completado.
✓ fase-0-cierre tiene decisión explícita validada contra Plan Maestro §8.1.
✓ Listado de criterios Plan Maestro §8.1 con check estado.

RESTRICCIONES:
- NO marques Fase 0 cerrada si algún criterio §8.1 falla.
- NO inventes resultados de validaciones.
```

## 3 · Definition of Done del Sprint SP04

- [ ] Las 8 tasks ejecutadas.
- [ ] apps/api arranca sin error con health/ready operacionales.
- [ ] apps/web arranca con 3 portales placeholder navegables.
- [ ] Logger Pino con redacción PII activo.
- [ ] Tests smoke pasan (api + web + e2e Playwright local).
- [ ] CI verde con tests añadidos.
- [ ] i18n funcional con es-DO y en.
- [ ] Documento de cierre Fase 0 con decisión de proceder a Fase 1.1.
- [ ] Plan Maestro §8.1 verificado punto por punto.

## 4 · Riesgos Comunes del SP04

### 4.1. "Aprovecho y añado auth ya"

**Por qué pasa:** falta sentirlo "completo".
**Por qué es un error:** auth merece su sprint (SP05) con su propia complejidad (JWT rotation, 2FA, sessions).
**Mitigación:** disciplina de scope. SP04 es esqueleto, no auth.

### 4.2. "Configuro CSP estricta ya"

**Por qué pasa:** la seguridad es buena.
**Por qué es un error:** CSP sin contenido real va a romper en cada feature siguiente.
**Mitigación:** CSP relajada ahora; estricta en SP30 con inventario de orígenes reales.

### 4.3. "Copio shadcn entera"

**Por qué pasa:** parece eficiente.
**Por qué es un error:** componentes que no se usan introducen superficie de mantenimiento.
**Mitigación:** instalar componentes shadcn por demanda en cada sprint que los usa.

### 4.4. "Tests smoke son suficientes"

**Por qué pasa:** smoke pasa, parece todo bien.
**Por qué es un error:** smoke valida que arranca, no que funciona; tests reales llegan en cada sprint.
**Mitigación:** smoke aquí está bien, pero cada sprint próximo debe traer sus tests funcionales.

---

## 5 · Próximo Sprint

Una vez Fase 0 cerrada con `/docs/fases/fase-0-cierre.md` decisión PROCEDER:

- **SP05 · Auth Completa (login, logout, JWT rotation, 2FA TOTP, sessions, middleware de protección, password policy).**
- Primer sprint de Fase 1.1 (Core Técnico).
- Pre-requisito de entrada: Fase 0 cerrada + decisión sobre 2FA enrollment flow (recomendación Plan Maestro §3.5).
- Estimación: M (32-50h, 1-2 semanas calendario).

---

**Fin del documento Fase 0 · SP02 + SP03 + SP04 (versión 1.0)**
