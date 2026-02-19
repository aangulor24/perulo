# Architecture

## Overview

**Perulo** is a multi-tenant SaaS platform for employee loyalty and rewards. Companies enroll their workforce; employees earn points (Perulos) through attendance, evaluations, surveys, and loyalty — then redeem them for rewards. The platform serves three user types via a single PWA with role-based layouts.

### Target Market
- Large companies with seasonal/full-time workers (initially agriculture in Peru)
- Expandable to textile, retail, security, and other industries across Latin America

### Core Value Proposition
- Standardized cross-company rewards engine
- Dynamic incentive system with budget control (Headroom Engine)
- Gamification (levels, streaks, badges, leaderboards)
- Financial services layer (Phase 2: micro-loans, insurance)

## Tech Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| Language | TypeScript | 5.9 |
| Frontend | Vue 3 + Vite | 3.5 / 7.3 |
| Styles | Tailwind CSS | 4.2 |
| State | Pinia | 3.0 |
| Routing | Vue Router | 5.0 |
| UI Components | shadcn-vue (Reka UI) | — |
| Forms | VeeValidate + Zod | 4.15 / 3.25 |
| Charts | Apache ECharts (vue-echarts) | 5.6 / 7.0 |
| PWA | vite-plugin-pwa (Workbox) | 1.2 |
| Backend | Supabase (PostgreSQL + Auth + Edge Functions + Storage + Realtime) | 2.97 |
| Testing | Vitest + Vue Test Utils + Playwright | 4.0 / 2.4 / 1.58 |
| Linting | ESLint + OxLint + Prettier | 9.39 / 1.47 / 3.8 |
| CI/CD | GitHub Actions | — |
| Hosting | VPS (Docker + Nginx) | — |

## Architecture Patterns

### Single PWA with Role-Based Layouts
Three separate layouts serve different user types, all within one Vue SPA:
- **EmployeeLayout** — Mobile-first, gamified UI for field workers
- **AdminLayout** — Desktop-first dashboard for company HR/supervisors
- **BackofficeLayout** — Perulo Central management console

Vue Router guards + lazy loading ensure each role only loads its own modules.

### Multi-Tenancy via Supabase RLS
- Every data table includes `company_id`
- Row Level Security (RLS) policies enforce data isolation at the database level
- Employees can have wallets in multiple companies (cross-company model)

### Module-Based Organization
Each feature is a self-contained module under `src/modules/`:
- Own views, components, composables, and tests
- Shared logic in `src/composables/` and `src/lib/`
- Shared UI in `src/components/ui/` (shadcn-vue)

### Business Logic Separation
- **Client-side**: UI state, form validation, display logic
- **Supabase Edge Functions**: Points engine, headroom calculations, budget control
- **Database Functions/Triggers**: Atomic point transactions, audit trails

## User Roles

| Role | Access | Layout |
|------|--------|--------|
| `employee` | Mobile app (check-in, points, store, surveys) | EmployeeLayout |
| `supervisor` | Mobile app + evaluation tools | EmployeeLayout |
| `company_admin` | Admin dashboard (metrics, employees, config) | AdminLayout |
| `perulo_admin` | Central backoffice (catalog, economics, clients) | BackofficeLayout |

## Core Concepts

### Points Economy (Perulos)
- Points earned via: attendance, evaluations, surveys, loyalty, campaigns
- Dynamic adjustment based on budget headroom (green/amber/red)
- Company-specific wallets (not transferable between companies)
- Expiration after 12 months of inactivity

### Headroom Engine
Real-time budget control calculating: `headroom_% = (planned_budget - (redemptions + expected_liability)) / planned_budget`
- **Green (≥15%)**: Allow bonuses, multipliers, raffles
- **Amber (5-15%)**: Moderate incentives only
- **Red (<5%)**: Freeze survey points, disable multipliers

### Levels
- Bronze → Silver → Gold → Diamond
- Recalculated each campaign/year based on points earned
- Last level retained as starting point for next cycle

## Database Schema

### Phase 1 — Foundation (current)

```
┌──────────────┐     ┌───────────────────┐     ┌──────────────┐
│  companies   │────<│  company_members   │>────│   profiles   │
│              │     │  (role, level,     │     │  (extends    │
│  slug        │     │   status)          │     │  auth.users) │
│  settings    │     │                    │     │  dni, name   │
│  active      │     │  unique(profile,   │     │  is_perulo_  │
│              │     │         company)   │     │    admin     │
└──────┬───────┘     └────────┬──────────┘     └──────────────┘
       │                      │
       │              ┌───────┴──────────┐
       └─────────────>│company_locations  │
                      │  (fundos, sedes)  │
                      │  code, active     │
                      └──────────────────┘
```

| Table | Purpose | RLS |
|-------|---------|-----|
| `companies` | Tenant — client companies | Members read, admins update, perulo_admin full |
| `company_locations` | Physical locations per company | Members read, admins CRUD |
| `profiles` | Extended user profile (linked to `auth.users`) | Own profile + company admins/supervisors |
| `company_members` | User↔Company pivot with role, level, status | Members read co-members, admins CRUD |

### Key Database Functions
| Function | Type | Purpose |
|----------|------|---------|
| `handle_new_user()` | Trigger (on auth.users INSERT) | Auto-creates profile on signup |
| `handle_updated_at()` | Trigger (on UPDATE) | Sets `updated_at = now()` |
| `is_perulo_admin()` | RLS helper | Checks if current user is Perulo superadmin |
| `is_company_member(company_id)` | RLS helper | Checks active membership in company |
| `is_company_admin(company_id)` | RLS helper | Checks admin role in company |

### Schema Phases (planned)
| Phase | Tables | Status |
|-------|--------|--------|
| 1 — Foundation | companies, company_locations, profiles, company_members | Done |
| 2 — Points | wallets, point_transactions | Planned |
| 3 — Rewards | reward_catalog, reward_redemptions | Planned |
| 4 — Engagement | surveys, evaluations, survey_responses | Planned |
| 5 — Communication | messages, campaigns | Planned |

## Development Roadmap

| Phase | Focus | Status |
|-------|-------|--------|
| Phase 0 - Discovery | Define scope, vision, choose tech stack | Completed |
| Phase 1 - MVP | Auth, check-in, points, rewards, surveys, admin dashboard | In Progress |
| Phase 2 - Intelligence | AI personalization, loans, advanced analytics, campaigns | Planned |

## Repo Structure

```
Perulo/
├── src/
│   ├── assets/                # Global CSS (Tailwind)
│   ├── components/ui/         # shadcn-vue UI components
│   ├── composables/           # Shared composables
│   ├── layouts/               # EmployeeLayout, AdminLayout, BackofficeLayout
│   ├── lib/                   # Supabase client, utils, constants, types
│   ├── modules/               # Feature modules
│   │   ├── auth/              # Login, registration, guards
│   │   ├── checkin/           # Daily check-in, streaks
│   │   ├── communication/     # Messages, campaigns
│   │   ├── config/            # Company configuration
│   │   ├── dashboard/         # Home views per role
│   │   ├── employees/         # Employee management (admin)
│   │   ├── evaluations/       # Supervisor evaluations
│   │   ├── points/            # Wallet, history, levels
│   │   ├── reports/           # Reports and metrics
│   │   ├── rewards/           # Store, catalog, redemptions
│   │   └── surveys/           # Surveys (employee + admin)
│   ├── router/                # Vue Router configuration
│   └── stores/                # Pinia stores
├── supabase/
│   ├── migrations/            # SQL migrations
│   └── functions/             # Edge Functions
├── e2e/                       # Playwright E2E tests
├── public/                    # Static assets, PWA icons
├── docs/                      # Project documentation
│   └── Reference/             # Original reference documents
├── CLAUDE.md                  # Claude AI assistant rules
├── Dockerfile                 # Multi-stage Docker build
├── docker-compose.yml         # Docker Compose for deployment
├── nginx.conf                 # Nginx config for SPA
├── components.json            # shadcn-vue configuration
├── vite.config.ts             # Vite + Tailwind + PWA config
└── package.json               # Dependencies and scripts
```
