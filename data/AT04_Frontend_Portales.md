# AT04 · Frontend, Portales y UX Técnica

**Versión:** 1.0  
**Programa:** Embajadores BDCG · BDREX  
**Tipo de documento:** Especificación técnica de frontend  
**Documento maestro de referencia:** Marco Teórico v1.0  
**Documentos previos:** AT01 (Visión General), AT02 (Datos), AT03 (API)

---

## Propósito de Este Documento

Especificar la arquitectura del frontend en Next.js: estructura de rutas, componentes, manejo de estado, integración con la API, diseño mobile-first, internacionalización, y todas las decisiones técnicas que el desarrollador del frontend (tú con Claude Code) debe seguir.

Este documento NO incluye diseño visual detallado (eso es trabajo de UI/UX en wireframes y mockups). Define la **arquitectura técnica** del frontend, no la estética.

---

## 1 · Estructura General del Frontend

### 1.1. Tres Aplicaciones en Una Sola Base

El proyecto Next.js sirve tres experiencias diferenciadas bajo el mismo dominio:

| Experiencia          | Path            | Audiencia                 | Auth          |
| -------------------- | --------------- | ------------------------- | ------------- |
| Portal del Embajador | `/portal/*`     | Embajadores autenticados  | Sí, JWT       |
| Landing del Referido | `/invitacion/*` | Público sin autenticación | No            |
| Panel Admin          | `/admin/*`      | Admin/comité/gerencia     | Sí, JWT + 2FA |

Cada experiencia tiene su propio layout, navegación, paleta y comportamiento. Comparten componentes base (botones, inputs, modales) pero NO comparten layouts.

### 1.2. Estructura de Directorios (Next.js 14 App Router)

```
apps/web/
├── src/
│   ├── app/
│   │   ├── (public)/                   # Rutas públicas
│   │   │   ├── invitacion/
│   │   │   │   └── u/
│   │   │   │       └── page.tsx        # Landing dinámica del referido
│   │   │   ├── privacidad/
│   │   │   │   └── arco/
│   │   │   │       └── page.tsx        # Formulario público ARCO
│   │   │   ├── registro/
│   │   │   │   └── page.tsx            # Registro de embajador
│   │   │   └── layout.tsx              # Layout público
│   │   │
│   │   ├── (auth)/
│   │   │   ├── login/
│   │   │   │   └── page.tsx            # Login compartido
│   │   │   ├── recuperar/
│   │   │   │   └── page.tsx            # Recuperación de contraseña
│   │   │   └── layout.tsx              # Layout de auth
│   │   │
│   │   ├── portal/                     # Portal del Embajador
│   │   │   ├── page.tsx                # Dashboard
│   │   │   ├── referidos/
│   │   │   │   └── page.tsx            # Lista de referidos
│   │   │   ├── recompensas/
│   │   │   │   └── page.tsx            # Recompensas
│   │   │   ├── compartir/
│   │   │   │   └── page.tsx            # Módulo de distribución
│   │   │   ├── materiales/
│   │   │   │   └── page.tsx            # Banco de materiales
│   │   │   ├── influencia/
│   │   │   │   └── page.tsx            # Muro de influencia
│   │   │   ├── configuracion/
│   │   │   │   └── page.tsx            # Configuración + ARCO
│   │   │   └── layout.tsx              # Layout del portal
│   │   │
│   │   ├── admin/                      # Panel administrativo
│   │   │   ├── page.tsx                # Dashboard admin
│   │   │   ├── aprobaciones/
│   │   │   │   ├── page.tsx
│   │   │   │   └── [id]/
│   │   │   │       └── page.tsx
│   │   │   ├── embajadores/
│   │   │   │   ├── page.tsx
│   │   │   │   └── [id]/
│   │   │   │       └── page.tsx
│   │   │   ├── disputas/
│   │   │   │   └── page.tsx
│   │   │   ├── investigaciones/
│   │   │   │   └── page.tsx
│   │   │   ├── arco/
│   │   │   │   └── page.tsx
│   │   │   ├── alertas/
│   │   │   │   └── page.tsx
│   │   │   ├── configuracion/
│   │   │   │   └── page.tsx
│   │   │   ├── reportes/
│   │   │   │   └── page.tsx
│   │   │   └── layout.tsx              # Layout admin
│   │   │
│   │   ├── api/                        # API Routes (mínimas, solo proxy)
│   │   │
│   │   ├── layout.tsx                  # Layout raíz (HTML)
│   │   ├── globals.css                 # Estilos globales
│   │   └── not-found.tsx               # Página 404
│   │
│   ├── components/
│   │   ├── ui/                         # Componentes base reutilizables
│   │   │   ├── Button.tsx
│   │   │   ├── Input.tsx
│   │   │   ├── Modal.tsx
│   │   │   ├── Toast.tsx
│   │   │   ├── Card.tsx
│   │   │   ├── Badge.tsx
│   │   │   ├── Spinner.tsx
│   │   │   └── ...
│   │   │
│   │   ├── ambassador/                 # Componentes específicos del embajador
│   │   │   ├── DashboardSummary.tsx
│   │   │   ├── ReferralsList.tsx
│   │   │   ├── RewardCard.tsx
│   │   │   ├── ShareModule.tsx
│   │   │   ├── InfluenceWall.tsx
│   │   │   └── MaterialsGallery.tsx
│   │   │
│   │   ├── referral/                   # Componentes de la landing del referido
│   │   │   ├── BrandHeader.tsx
│   │   │   ├── ProjectInfo.tsx
│   │   │   ├── BonoVivendaDisclaimer.tsx
│   │   │   ├── ReferralForm.tsx
│   │   │   ├── ConsentCheckboxes.tsx
│   │   │   ├── VisibilityModal.tsx
│   │   │   └── MultiTouchSelector.tsx
│   │   │
│   │   ├── admin/                      # Componentes del panel admin
│   │   │   ├── AdminDashboard.tsx
│   │   │   ├── ApprovalQueue.tsx
│   │   │   ├── ApprovalDetail.tsx
│   │   │   ├── DisputesTable.tsx
│   │   │   ├── InvestigationDetail.tsx
│   │   │   ├── AlertsPanel.tsx
│   │   │   ├── ConfigEditor.tsx
│   │   │   └── ReportsView.tsx
│   │   │
│   │   ├── shared/                     # Componentes compartidos entre portales
│   │   │   ├── BrandLogo.tsx
│   │   │   ├── UserMenu.tsx
│   │   │   ├── NotificationBell.tsx
│   │   │   └── LanguageSwitcher.tsx
│   │   │
│   │   └── layouts/
│   │       ├── PortalLayout.tsx
│   │       ├── AdminLayout.tsx
│   │       └── PublicLayout.tsx
│   │
│   ├── hooks/                          # React hooks personalizados
│   │   ├── useAuth.ts
│   │   ├── useApi.ts
│   │   ├── useDashboard.ts
│   │   ├── useReferrals.ts
│   │   └── ...
│   │
│   ├── lib/                            # Utilidades y configuración
│   │   ├── api-client.ts               # Cliente HTTP centralizado
│   │   ├── auth.ts                     # Helpers de autenticación
│   │   ├── format.ts                   # Formato de fechas, moneda
│   │   ├── validation.ts               # Schemas Zod compartidos
│   │   └── constants.ts
│   │
│   ├── stores/                         # Estado global (Zustand)
│   │   ├── auth-store.ts
│   │   └── notification-store.ts
│   │
│   ├── styles/
│   │   ├── globals.css
│   │   └── tailwind.config.ts
│   │
│   └── types/
│       ├── api.ts                      # Tipos de respuestas API
│       └── domain.ts                   # Tipos del dominio (compartidos)
│
├── public/                             # Assets estáticos
│   ├── images/
│   ├── icons/
│   └── locales/
│       └── es-DO/                      # Traducciones
│           ├── common.json
│           ├── portal.json
│           ├── referral.json
│           └── admin.json
│
├── next.config.js
├── tailwind.config.ts
├── tsconfig.json
└── package.json
```

---

## 2 · Stack del Frontend

### 2.1. Tecnologías Confirmadas

| Capa                | Tecnología          | Versión           | Justificación                                   |
| ------------------- | ------------------- | ----------------- | ----------------------------------------------- |
| Framework           | Next.js             | 14.x (App Router) | SSR, SSG, ISR según necesidad                   |
| UI                  | Tailwind CSS        | 3.x               | Utility-first, mobile-first natural             |
| Componentes base    | shadcn/ui           | last              | Componentes copiables, no librería              |
| Estado global       | Zustand             | 4.x               | Simple, sin boilerplate                         |
| Estado del servidor | TanStack Query      | 5.x               | Cache, refetch, optimistic updates              |
| HTTP client         | Fetch API + wrapper | nativo            | Sin dependencia adicional                       |
| Validación          | Zod                 | 3.x               | Mismas validaciones que backend                 |
| Formularios         | React Hook Form     | 7.x               | Performance, Zod integration                    |
| Iconos              | Lucide React        | last              | Consistente y ligero                            |
| Fechas              | date-fns            | 3.x               | Modular, ligero                                 |
| Toasts              | Sonner              | last              | UX moderna                                      |
| QR                  | qrcode.react        | last              | Para generar QR cuando sea necesario en cliente |

### 2.2. NO se Usan en MVP

- **Redux:** Zustand cubre las necesidades sin complejidad.
- **Material UI / Chakra:** shadcn/ui + Tailwind son más flexibles y livianos.
- **Storybook:** queda para fase 2 si crece la cantidad de componentes.
- **Animation libraries (Framer Motion, etc.):** transiciones CSS de Tailwind son suficientes.

### 2.3. TypeScript Estricto

`tsconfig.json` con configuración estricta:

```json
{
  "compilerOptions": {
    "strict": true,
    "noUncheckedIndexedAccess": true,
    "noImplicitAny": true,
    "strictNullChecks": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true
  }
}
```

---

## 3 · Diseño Mobile-First

### 3.1. Breakpoints

Tailwind CSS por defecto. Diseño primario para `sm` (móvil) y se expande hacia arriba.

| Breakpoint | Ancho mínimo | Uso                            |
| ---------- | ------------ | ------------------------------ |
| Default    | < 640px      | Móvil pequeño (priority)       |
| `sm`       | 640px        | Móvil grande / tablet portrait |
| `md`       | 768px        | Tablet landscape               |
| `lg`       | 1024px       | Laptop pequeña                 |
| `xl`       | 1280px       | Desktop                        |
| `2xl`      | 1536px       | Desktop grande                 |

**Principio:** clases sin prefijo aplican a móvil. Las clases con prefijo (`md:`, `lg:`) son progresivas.

```jsx
// Ejemplo correcto: mobile-first
<div className="flex flex-col gap-4 p-4 md:flex-row md:gap-8 md:p-8">
  ...
</div>

// Ejemplo incorrecto: desktop-first con override
<div className="flex flex-row gap-8 p-8 md:flex-col md:gap-4 md:p-4">
  ...
</div>
```

### 3.2. Tamaños Mínimos para Mobile

- **Tap targets:** mínimo 44x44 px.
- **Texto base:** 16 px (1rem) en móvil para evitar zoom automático en inputs en iOS.
- **Espaciado vertical:** mínimo 16 px entre secciones.
- **Inputs:** altura mínima 44 px.

### 3.3. Imágenes

Uso obligatorio del componente `<Image>` de Next.js:

```jsx
import Image from 'next/image';

<Image
  src="/images/render.jpg"
  alt="Render del proyecto"
  width={400}
  height={300}
  className="h-auto w-full"
  priority={false} // true solo para imágenes above the fold
/>;
```

Esto da:

- Optimización automática de formatos (WebP, AVIF).
- Lazy loading nativo.
- Responsive sizes automáticos.

### 3.4. PWA-Ready (sin ser PWA en MVP)

El diseño y estructura permiten convertirse en PWA en fase 2 sin rediseñar:

- Mobile-first desde el inicio.
- Tap targets adecuados.
- Navegación bottom-friendly en móvil (futuras tabs en bottom).
- Offline messages aún no implementados, pero estructura permite agregarlos.

---

## 4 · Manejo del Estado

### 4.1. Tres Capas de Estado

| Capa                       | Tecnología          | Para qué                                   |
| -------------------------- | ------------------- | ------------------------------------------ |
| Estado del servidor        | TanStack Query      | Datos que vienen de la API                 |
| Estado global de UI        | Zustand             | Auth, notificaciones, configuración global |
| Estado local de componente | useState/useReducer | UI interna del componente                  |

### 4.2. Cliente HTTP Centralizado

```typescript
// lib/api-client.ts
class ApiClient {
  private baseUrl = process.env.NEXT_PUBLIC_API_URL || '/api/v1';

  async request<T>(endpoint: string, options: RequestInit = {}): Promise<T> {
    const token = useAuthStore.getState().accessToken;

    const response = await fetch(`${this.baseUrl}${endpoint}`, {
      ...options,
      headers: {
        'Content-Type': 'application/json',
        ...(token && { Authorization: `Bearer ${token}` }),
        ...options.headers,
      },
    });

    if (response.status === 401) {
      // Intentar refresh, si falla, logout
      const refreshed = await this.tryRefresh();
      if (!refreshed) {
        useAuthStore.getState().logout();
        throw new UnauthorizedError();
      }
      return this.request(endpoint, options);
    }

    if (!response.ok) {
      const error = await response.json();
      throw new ApiError(error.error?.code, error.error?.message);
    }

    const data = await response.json();
    return data.data;
  }

  get<T>(endpoint: string) {
    return this.request<T>(endpoint, { method: 'GET' });
  }

  post<T>(endpoint: string, body: any) {
    return this.request<T>(endpoint, {
      method: 'POST',
      body: JSON.stringify(body),
    });
  }

  // ... patch, put, delete
}

export const apiClient = new ApiClient();
```

### 4.3. Hook de Autenticación

```typescript
// stores/auth-store.ts
import { create } from 'zustand';
import { persist } from 'zustand/middleware';

interface AuthState {
  user: User | null;
  accessToken: string | null;
  refreshToken: string | null;
  login: (user: User, tokens: Tokens) => void;
  logout: () => void;
  isAuthenticated: () => boolean;
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set, get) => ({
      user: null,
      accessToken: null,
      refreshToken: null,
      login: (user, tokens) =>
        set({
          user,
          accessToken: tokens.access,
          refreshToken: tokens.refresh,
        }),
      logout: () =>
        set({
          user: null,
          accessToken: null,
          refreshToken: null,
        }),
      isAuthenticated: () => !!get().accessToken,
    }),
    {
      name: 'auth-storage',
      // CRITICAL: tokens en httpOnly cookies en producción
      // En MVP local: localStorage es aceptable
    },
  ),
);
```

**Decisión de seguridad:** en producción, los tokens deben vivir en **httpOnly cookies**, no en localStorage. Esto protege contra XSS. La implementación con localStorage es solo para MVP de desarrollo. Validar con AT06 antes de producción.

### 4.4. Hook de Datos del Embajador (TanStack Query)

```typescript
// hooks/useDashboard.ts
import { useQuery } from '@tanstack/react-query';
import { apiClient } from '@/lib/api-client';

export function useDashboard() {
  return useQuery({
    queryKey: ['dashboard'],
    queryFn: () => apiClient.get('/ambassadors/me/dashboard'),
    staleTime: 60 * 1000, // 1 minuto
    refetchInterval: 60 * 1000, // Polling cada minuto
  });
}

export function useReferrals(filters?: ReferralFilters) {
  return useQuery({
    queryKey: ['referrals', filters],
    queryFn: () => apiClient.get(`/ambassadors/me/referrals?${buildQuery(filters)}`),
    staleTime: 30 * 1000,
  });
}
```

### 4.5. Polling vs Realtime

**Decisión:** polling cada 60 segundos en pantallas activas. NO se usan WebSockets ni SSE en MVP. Razón: complejidad operativa adicional sin beneficio claro para el caso de uso.

Implementación con `refetchInterval` de TanStack Query.

---

## 5 · Componentes Clave del Portal del Embajador

### 5.1. DashboardSummary

Resumen del impacto del embajador. Componente principal del dashboard.

**Props:**

```typescript
interface DashboardSummaryProps {
  data: DashboardData;
}
```

**Comportamiento:**

- Muestra contadores grandes (clics, registros, cierres).
- Barra de progreso para recompensas en consolidación.
- Llamadas a la acción primarias.

**Mobile:** stacked vertical. **Desktop:** grid de 3 columnas.

### 5.2. ShareModule

El módulo de distribución. Fundamental para la operación del embajador.

**Funcionalidades:**

- Botón de WhatsApp que abre el deeplink `whatsapp://send?text=...` con texto pre-rellenado.
- Botón de copiar enlace al portapapeles.
- Botón de descargar QR como imagen.
- Botón de generar "Pase VIP" (flyer personalizado).

**Implementación de WhatsApp deeplink:**

```typescript
function shareToWhatsApp(text: string, link: string) {
  const message = encodeURIComponent(`${text}\n\n${link}`);
  window.location.href = `whatsapp://send?text=${message}`;
}
```

### 5.3. ReferralsList

Tabla de referidos con visibilidad limitada (Marco A.6).

**Props:**

```typescript
interface ReferralsListProps {
  referrals: Referral[];
  onLoadMore: () => void;
  hasMore: boolean;
}
```

**Importante:**

- Solo muestra `first_name` y `last_name_initial`.
- NO muestra email, teléfono, cédula.
- Estado con badge de color.
- Para referidos en consolidación, muestra barra de progreso de 60 días.

### 5.4. RewardCard

Tarjeta individual de recompensa.

**Estados visuales:**

- Pendiente de aprobación: gris con texto explicativo.
- En consolidación: azul con barra de progreso.
- Lista para entrega: amarillo con próximos pasos.
- Entregada: verde con detalle.
- Anulada: rojo con razón.

### 5.5. InfluenceWall

Visualización del Muro de Influencia (Marco A.2).

**Componente:**

- Contador grande de influencias.
- Texto motivacional.
- Si hay ranking del mes, mostrar percentil.

### 5.6. MaterialsGallery

Galería del banco de materiales aprobados.

**Funcionalidades:**

- Filtro por categoría.
- Filtro por proyecto.
- Cada material con preview, descripción, botón de descarga, botón de "compartir directo" (que genera URL con enlace embebido).

---

## 6 · Componentes Clave de la Landing del Referido

### 6.1. BrandHeader

Header dinámico según marca.

**Props:**

```typescript
interface BrandHeaderProps {
  brand: 'BDCG' | 'BDREX';
  logoUrl: string;
  primaryColor: string;
}
```

### 6.2. ProjectInfo

Información del proyecto donde compró el embajador.

**Contenido:**

- Renders carrusel.
- Nombre del proyecto.
- Ubicación.
- Características clave.
- Precios desde (sin promesas exageradas).

### 6.3. BonoVivendaDisclaimer

Disclaimer obligatorio sobre Bono Vivienda y CONFOTUR (Bandera B-11 del marco).

**Implementación:**

```jsx
function BonoVivendaDisclaimer() {
  return (
    <div className="my-6 border-l-4 border-blue-400 bg-blue-50 p-4">
      <div className="flex items-start">
        <span className="mr-3 mt-1 text-blue-400">ℹ️</span>
        <div>
          <h3 className="font-semibold text-blue-900">
            Información importante sobre beneficios del Estado
          </h3>
          <p className="mt-2 text-sm text-blue-800">
            Algunos proyectos pueden ser elegibles para beneficios estatales como el Bono Vivienda o
            los incentivos del régimen CONFOTUR. Estos beneficios son otorgados por el Estado
            dominicano y están sujetos a aprobación de las autoridades competentes. La constructora
            no garantiza la obtención de estos beneficios.
          </p>
        </div>
      </div>
    </div>
  );
}
```

**Posicionamiento:** ANTES del formulario de registro. Visible sin scroll en mobile.

### 6.4. ReferralForm

Formulario de captura del referido con consentimientos obligatorios.

**Implementación con React Hook Form + Zod:**

```typescript
const referralFormSchema = z.object({
  full_name: z.string().min(3),
  document_id: z.string().regex(/^\d{3}-\d{7}-\d$/),
  email: z.string().email(),
  phone: z.string().min(8),
  project_id: z.string().uuid(),
  preferred_contact_time: z.string().optional(),
  consent_data_processing: z.literal(true, {
    errorMap: () => ({ message: 'Debes aceptar el tratamiento de datos' })
  }),
  consent_visibility_to_ambassador: z.literal(true, {
    errorMap: () => ({ message: 'Debes confirmar que entiendes la visibilidad al embajador' })
  }),
});

function ReferralForm({ ambassadorCode }: Props) {
  const form = useForm<z.infer<typeof referralFormSchema>>({
    resolver: zodResolver(referralFormSchema),
  });

  const onSubmit = async (data) => {
    try {
      const result = await apiClient.post('/referrals/register', {
        ambassador_code: ambassadorCode,
        ...data,
      });
      // Mostrar confirmación
    } catch (error) {
      // Manejar errores específicos
    }
  };

  return (
    <form onSubmit={form.handleSubmit(onSubmit)}>
      {/* Campos del formulario */}

      <ConsentCheckboxes form={form} ambassadorFirstName={ambassadorFirstName} />

      <Button
        type="submit"
        disabled={!form.formState.isValid}
      >
        Solicitar información
      </Button>
    </form>
  );
}
```

### 6.5. ConsentCheckboxes

Los dos checkboxes obligatorios.

**Implementación:**

```jsx
function ConsentCheckboxes({ form, ambassadorFirstName }) {
  const [showVisibilityModal, setShowVisibilityModal] = useState(false);

  return (
    <div className="my-6 space-y-4">
      <label className="flex cursor-pointer items-start gap-3">
        <input type="checkbox" {...form.register('consent_data_processing')} className="mt-1" />
        <span className="text-sm">
          Acepto que mis datos personales sean tratados por Blue Diamond Construction Group y BDREX
          para los fines del Programa Embajadores y para contactarme con información comercial sobre
          el proyecto seleccionado.{' '}
          <Link href="/privacidad" className="text-blue-600 underline">
            Ver Política de Privacidad
          </Link>
        </span>
      </label>

      <label className="flex cursor-pointer items-start gap-3">
        <input
          type="checkbox"
          {...form.register('consent_visibility_to_ambassador')}
          className="mt-1"
        />
        <span className="text-sm">
          Entiendo que <strong>{ambassadorFirstName}</strong> podrá ver en su panel privado mi
          nombre y el estado actual de mi proceso comercial. NO tendrá acceso a mi cédula, correo,
          ni teléfono.{' '}
          <button
            type="button"
            onClick={() => setShowVisibilityModal(true)}
            className="text-blue-600 underline"
          >
            Conocer detalles
          </button>
        </span>
      </label>

      <VisibilityModal
        isOpen={showVisibilityModal}
        onClose={() => setShowVisibilityModal(false)}
        ambassadorFirstName={ambassadorFirstName}
      />
    </div>
  );
}
```

### 6.6. VisibilityModal

Modal con explicación detallada de visibilidad al embajador.

**Contenido:** todo el texto del Aviso Ampliado del documento "Aviso de Privacidad del Referido" (Elemento 2).

**Comportamiento:**

- Modal centrado, no se cierra al hacer clic fuera.
- Botón explícito de "Cerrar".
- No pierde el progreso del formulario.

### 6.7. MultiTouchSelector

Componente para cuando el referido ya tuvo contacto con múltiples embajadores.

**Implementación:**

- Lista de embajadores con sus nombres y proyectos.
- Radio button para selección.
- Confirmación.
- Esto se muestra ANTES del formulario de captura, en una pantalla intermedia.

---

## 7 · Componentes Clave del Panel Admin

### 7.1. AdminDashboard

Vista resumen con KPIs y bandejas de pendientes.

**Layout:** grid de tarjetas con métricas críticas + lista de pendientes.

### 7.2. ApprovalQueue

Lista de cierres pendientes de aprobación.

**Funcionalidad:**

- Tabla con filtros por marca, monto, antigüedad.
- Click en fila abre detalle.
- Botones rápidos: Aprobar (si <umbral), Escalar, Rechazar.

### 7.3. ApprovalDetail

Detalle completo de un cierre con toda la trazabilidad.

**Secciones:**

- Datos del embajador y referido.
- Trazabilidad completa (clic, registro, contacto, firma).
- Validaciones del marco (con checks visuales).
- Alertas asociadas si las hay.
- Botones de acción según permisos.

### 7.4. DisputesTable

Lista de disputas activas con timer hasta deadline.

### 7.5. AlertsPanel

Panel de alertas antifraude pendientes.

**Funcionalidad:**

- Filtro por tipo de alerta.
- Acción rápida para escalar a investigación o descartar.

---

## 8 · Internacionalización (i18n)

### 8.1. Estructura de Traducciones

```
public/locales/
└── es-DO/
    ├── common.json         # Botones, labels comunes
    ├── portal.json         # Portal del embajador
    ├── referral.json       # Landing del referido
    ├── admin.json          # Panel admin
    ├── auth.json           # Login, registro
    └── errors.json         # Mensajes de error
```

### 8.2. Implementación con next-intl

```typescript
// app/[locale]/layout.tsx
import { NextIntlClientProvider } from 'next-intl';
import { getMessages } from 'next-intl/server';

export default async function LocaleLayout({ children, params: { locale } }) {
  const messages = await getMessages();

  return (
    <NextIntlClientProvider messages={messages}>
      {children}
    </NextIntlClientProvider>
  );
}
```

### 8.3. Uso en Componentes

```typescript
import { useTranslations } from 'next-intl';

function DashboardHeader() {
  const t = useTranslations('portal.dashboard');

  return (
    <h1>{t('welcome', { name: user.firstName })}</h1>
  );
}
```

**Decisión:** aunque solo es español de RD inicialmente, todas las cadenas viven en archivos JSON. Esto facilita:

- Cambios de redacción sin tocar código.
- Revisiones del equipo legal sobre textos sensibles.
- Eventual expansión a otros idiomas.

---

## 9 · Manejo de Formularios

### 9.1. Patrón Estándar

Todos los formularios usan **React Hook Form + Zod**:

```typescript
// 1. Define schema
const schema = z.object({...});

// 2. Use form
const form = useForm({
  resolver: zodResolver(schema),
});

// 3. Submit
const onSubmit = async (data) => {
  try {
    await apiClient.post('/endpoint', data);
    toast.success('Operación exitosa');
  } catch (error) {
    if (error.code === 'VALIDATION_ERROR') {
      // Marcar campos específicos
    } else {
      toast.error(error.message);
    }
  }
};

// 4. Render
<form onSubmit={form.handleSubmit(onSubmit)}>
  <Input {...form.register('field')} />
  {form.formState.errors.field && (
    <span>{form.formState.errors.field.message}</span>
  )}
</form>
```

### 9.2. Estados de Formulario

Cada formulario maneja explícitamente:

- **Idle:** estado inicial.
- **Submitting:** mientras se envía. Botón deshabilitado, spinner visible.
- **Success:** éxito con toast/redirección.
- **Error:** error con mensaje claro al usuario.

---

## 10 · Notificaciones al Usuario

### 10.1. Sonner para Toasts

```typescript
import { toast } from 'sonner';

toast.success('Recompensa aprobada exitosamente');
toast.error('No se pudo procesar la solicitud');
toast.info('Verifica tu correo para confirmar');
toast.warning('Tu sesión expirará en 5 minutos');
```

### 10.2. Confirmaciones Críticas

Para acciones irreversibles (suspender embajador, eliminar datos), usar modal de confirmación con texto explícito y botón de confirmar separado del de cancelar.

---

## 11 · SEO y Performance

### 11.1. Server Components vs Client Components

Por defecto, los componentes de Next.js 14 son **Server Components**. Solo se marcan como `'use client'` cuando:

- Usan hooks de React.
- Manejan eventos de UI.
- Usan APIs del browser.

**Ventaja:** menos JavaScript enviado al cliente, mejor performance.

**Reglas:**

- La landing del referido es mayormente Server Components (solo el formulario es Client).
- El portal del embajador es mayormente Client (interactivo).
- El admin es Client (formularios, tablas interactivas).

### 11.2. Optimizaciones

- **Code splitting automático** por ruta (Next.js).
- **Lazy loading de componentes pesados** con `dynamic()`.
- **Imágenes optimizadas** con `<Image>`.
- **Fonts optimizadas** con `next/font`.

### 11.3. Métricas Objetivo

| Métrica                  | Objetivo |
| ------------------------ | -------- |
| First Contentful Paint   | < 1.5s   |
| Largest Contentful Paint | < 2.5s   |
| Time to Interactive      | < 3.5s   |
| Cumulative Layout Shift  | < 0.1    |

---

## 12 · Accesibilidad

### 12.1. Estándares Mínimos

- WCAG 2.1 nivel AA para landing y portal.
- Contraste mínimo 4.5:1 para texto.
- Focus visible en todos los elementos interactivos.
- Labels asociados a inputs.
- Navegación por teclado funcional.
- ARIA labels donde el texto no sea suficiente.

### 12.2. Testing de Accesibilidad

- ESLint plugin `eslint-plugin-jsx-a11y` configurado.
- Auditorías Lighthouse periódicas.
- Test manual con teclado en flujos críticos.

---

## 13 · Manejo de Errores en UI

### 13.1. Niveles de Error

| Nivel                    | Tratamiento                           |
| ------------------------ | ------------------------------------- |
| Validación de formulario | Inline en el campo                    |
| Error de operación       | Toast                                 |
| Error de carga de página | Pantalla de error con acción de retry |
| Error 404                | Página dedicada con navegación        |
| Error 500                | Página dedicada con reporte de error  |

### 13.2. Error Boundaries

```typescript
// app/error.tsx
'use client';

export default function Error({ error, reset }) {
  return (
    <div className="...">
      <h2>Algo salió mal</h2>
      <p>{error.message}</p>
      <button onClick={reset}>Reintentar</button>
    </div>
  );
}
```

---

## 14 · Tema y Personalización por Marca

### 14.1. CSS Variables Dinámicas

```css
/* globals.css */
:root {
  --brand-primary: #0066cc;
  --brand-secondary: #ffffff;
  --brand-accent: #ffb800;
}

[data-brand='BDREX'] {
  --brand-primary: #003366;
  --brand-secondary: #f0f0f0;
}
```

### 14.2. Aplicación Dinámica

```jsx
function BrandedLayout({ brand, children }) {
  return (
    <div data-brand={brand} className="bg-brand-primary">
      {children}
    </div>
  );
}
```

Tailwind tiene plugin para usar CSS variables como colores: `bg-brand-primary`, `text-brand-secondary`, etc.

---

## 15 · Ambiente de Desarrollo

### 15.1. Variables de Entorno

```bash
# .env.local
NEXT_PUBLIC_API_URL=http://localhost:3001/api/v1
NEXT_PUBLIC_APP_URL=http://localhost:3000
NEXT_PUBLIC_BRAND_DEFAULT=BDCG
NEXT_PUBLIC_SENTRY_DSN= # Opcional, para reportes de error
```

### 15.2. Scripts npm

```json
{
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "type-check": "tsc --noEmit",
    "test": "vitest",
    "test:e2e": "playwright test"
  }
}
```

---

## 16 · Testing del Frontend

### 16.1. Tipos de Tests

| Tipo              | Tecnología               | Cobertura objetivo             |
| ----------------- | ------------------------ | ------------------------------ |
| Unit tests        | Vitest + Testing Library | Componentes UI, hooks, utils   |
| Integration tests | Vitest + MSW             | Flujos con API mockeada        |
| E2E tests         | Playwright               | Flujos críticos contra staging |

### 16.2. Flujos Críticos para E2E

1. Registro de embajador completo.
2. Login con 2FA.
3. Captura de referido en landing (con disputa múltiple).
4. Aprobación de cierre por admin.
5. Solicitud ARCO desde formulario público.

---

## 17 · Cómo Trabajar Este Documento con Claude Code

```
Contexto cargado:
- AT01_Vision_General_Arquitectura.md
- AT02_Modelo_Datos.md
- AT03_API_Backend_Endpoints.md
- AT04_Frontend_Portales.md (este doc)
- [Journey relevante]

Tarea: implementar el dashboard del embajador (página /portal en Next.js).
Incluir: layout, componentes (DashboardSummary, etc.), hook useDashboard,
conexión a API, manejo de loading/error, mobile-first responsive,
internacionalización.
Stack: Next.js 14 App Router + TypeScript + Tailwind + shadcn/ui +
TanStack Query + Zustand.
```

---

**Fin de AT04 · Frontend, Portales y UX Técnica**

_Próximos documentos en la siguiente entrega: AT05 (Integraciones Externas), AT06 (Seguridad), AT07 (Observabilidad y DevOps), AT08 (Plan de Implementación)._
