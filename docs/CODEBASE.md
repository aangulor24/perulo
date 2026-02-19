# Codebase Reference

## Directory Structure

```
src/
├── assets/index.css           # Tailwind v4 + shadcn-vue CSS variables (theme)
├── components/ui/             # shadcn-vue components (added via CLI)
├── composables/
│   └── useSupabase.ts         # Supabase client composable
├── layouts/
│   ├── EmployeeLayout.vue     # Mobile-first layout for employees
│   ├── AdminLayout.vue        # Desktop dashboard for company admins
│   └── BackofficeLayout.vue   # Perulo Central backoffice
├── lib/
│   ├── constants.ts           # Roles, levels, headroom thresholds, defaults
│   ├── database.types.ts      # Auto-generated TypeScript types from Supabase schema
│   ├── supabase.ts            # Typed Supabase client (createClient<Database>)
│   └── utils.ts               # cn() helper for Tailwind class merging
├── modules/
│   ├── auth/views/            # LoginView
│   ├── checkin/views/         # (placeholder)
│   ├── communication/views/   # (placeholder)
│   ├── config/views/          # (placeholder)
│   ├── dashboard/views/       # EmployeeHomeView, AdminHomeView, BackofficeHomeView
│   ├── employees/views/       # (placeholder)
│   ├── evaluations/views/     # (placeholder)
│   ├── points/views/          # (placeholder)
│   ├── reports/views/         # (placeholder)
│   ├── rewards/views/         # (placeholder)
│   └── surveys/views/         # (placeholder)
├── router/index.ts            # Route definitions + guards
├── stores/auth.ts             # Auth store (user, session, role)
├── App.vue                    # Root component
└── main.ts                    # App entry point
```

## Key Entrypoints

| File | Purpose |
|------|---------|
| `src/main.ts` | App bootstrap: creates Vue app, registers Pinia + Router |
| `src/router/index.ts` | All routes with lazy-loaded modules, role-based meta |
| `src/stores/auth.ts` | Central auth state (Supabase session, user role) |
| `src/lib/supabase.ts` | Typed Supabase client singleton (`createClient<Database>`) |
| `src/lib/database.types.ts` | Auto-generated types from Supabase schema |
| `src/lib/constants.ts` | System constants: roles, levels, headroom thresholds |

## Core Modules

| Module | Status | Description |
|--------|--------|-------------|
| `auth` | Scaffold | Phone OTP login, registration |
| `dashboard` | Scaffold | Home views per role |
| `checkin` | Placeholder | Daily attendance check-in |
| `points` | Placeholder | Wallet, history, levels |
| `rewards` | Placeholder | Store, catalog, redemptions |
| `surveys` | Placeholder | Create/respond surveys |
| `evaluations` | Placeholder | Supervisor reviews |
| `communication` | Placeholder | Messages, campaigns |
| `employees` | Placeholder | Employee management (admin) |
| `reports` | Placeholder | Reports, metrics, exports |
| `config` | Placeholder | Company configuration |

## Dependencies

### Runtime
| Package | Purpose |
|---------|---------|
| `vue` | UI framework |
| `vue-router` | Client-side routing |
| `pinia` | State management |
| `@supabase/supabase-js` | Backend client (DB, Auth, Storage, Realtime) |
| `vee-validate` + `@vee-validate/zod` + `zod` | Form validation |
| `echarts` + `vue-echarts` | Charts and data visualization |
| `reka-ui` | Headless UI primitives (base for shadcn-vue) |
| `class-variance-authority` + `clsx` + `tailwind-merge` | CSS utility helpers |
| `lucide-vue-next` | Icon library |

### Dev
| Package | Purpose |
|---------|---------|
| `vite` + `@vitejs/plugin-vue` | Build tool |
| `typescript` + `vue-tsc` | Type checking |
| `tailwindcss` + `@tailwindcss/vite` | CSS framework (v4) |
| `vite-plugin-pwa` | PWA generation (service worker, manifest) |
| `vitest` + `@vue/test-utils` | Unit testing |
| `@playwright/test` | E2E testing |
| `eslint` + `oxlint` + `prettier` | Linting and formatting |

## Scripts Reference

| Script | Command | Purpose |
|--------|---------|---------|
| `dev` | `vite` | Start dev server (localhost:5173) |
| `build` | `run-p type-check build-only` | Type check + production build |
| `preview` | `vite preview` | Preview production build |
| `test:unit` | `vitest` | Run unit tests (watch mode) |
| `test:e2e` | `playwright test` | Run E2E tests |
| `type-check` | `vue-tsc --build` | TypeScript type validation |
| `lint` | `run-s lint:oxlint lint:eslint` | Run all linters |
| `format` | `prettier --write src/` | Format source files |

## Database

### Supabase Project
- **Project ID**: `ajvrrrwmdunswolasuex`
- **Region**: us-west-2
- **PostgreSQL**: 17.6

### Tables (Phase 1)
| Table | Rows | RLS |
|-------|------|-----|
| `companies` | — | Enabled |
| `company_locations` | — | Enabled |
| `profiles` | — | Enabled |
| `company_members` | — | Enabled |

### Migrations
| File | Description |
|------|-------------|
| `supabase/migrations/20260219_001_create_foundation_tables.sql` | Foundation: companies, locations, profiles, members + RLS |

### Regenerating Types
When the schema changes, regenerate `src/lib/database.types.ts` from Supabase MCP or CLI.

## Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `VITE_SUPABASE_URL` | Yes | Supabase project URL |
| `VITE_SUPABASE_ANON_KEY` | Yes | Supabase anonymous/public key |
