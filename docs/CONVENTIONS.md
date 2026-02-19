# Conventions & Patterns

## Mandatory Rules

### 1. Consult Before Acting
- Any **architectural decision**, **tech stack choice**, **new module**, or **significant change** must be proposed to the user FIRST
- Explain concisely **what** and **why** — no code details needed. Wait for approval before implementing
- Always check if an existing solution or pattern already solves the problem before proposing new ones

### 2. Document Everything
- **Before** any change: read relevant `docs/` files for context
- **After** any change: update the corresponding docs — `CHANGELOG.md` always, plus others if structure changed
- Nothing relevant to logic or structure goes undocumented
- **Every change must be reflected in every doc it touches** — not just one

### 3. Security and Scalability First
- Every implementation must consider security (authentication, authorization, input validation, OWASP)
- Every implementation must consider scalability (efficient queries, proper indexes, clean architecture)

### 4. When in Doubt, Ask
- If anything is unclear or uncertain before implementing a change, ask the user rather than risk rework
- Better to confirm than to redo

### 5. Reuse First, Never Duplicate
- Before implementing any functionality, verify what already exists
- Always reuse existing implementations. If a module/function already exists for a task, use it
- If nothing suitable exists, create it as a reusable, modular pattern — never as a one-off solution
- **This applies at every scale**: from cross-module utilities down to local helper functions

### 6. Follow Chosen Conventions
- Once a tech stack and language are chosen, adopt and enforce their best practices consistently
- Linting, formatting, and code style must be standardized from day one
- File size limits, naming conventions, and project structure must be defined and respected

### 7. Test Everything
- All new code must have tests with whatever framework is chosen
- Maintain high coverage thresholds
- Run tests before pushing when touching logic

### 8. Standardize Everything
- Any logic or functionality must be implemented as a **reusable, modular pattern first**
- No one-off solutions — if it will be used more than once, extract it
- Every new feature should follow and extend existing patterns
- Before writing new code, check if an existing pattern already solves the problem

### 9. Test Plan After Implementation
- After completing any feature or fix that warrants it, generate a **concise, practical test plan**
- Split clearly by who executes each test:
  - **Claude** — what can be verified autonomously (build checks, unit tests, code validation)
  - **User** — what requires manual interaction (UI flows, end-to-end behavior)
  - **Joint** — collaborative scenarios where Claude prepares state and user verifies the result
- Keep it actionable: numbered steps, expected results
- Not every small change needs a test plan — use judgment

---

## Naming Conventions

### Files and Directories
- **Vue components**: `PascalCase.vue` (e.g., `LoginView.vue`, `EmployeeLayout.vue`)
- **TypeScript files**: `camelCase.ts` (e.g., `useSupabase.ts`, `constants.ts`)
- **Test files**: `ComponentName.spec.ts` inside `__tests__/` directory
- **Modules**: `kebab-case` directories (e.g., `src/modules/auth/`)
- **Views**: Suffix with `View` (e.g., `LoginView.vue`, `AdminHomeView.vue`)
- **Layouts**: Suffix with `Layout` (e.g., `EmployeeLayout.vue`)
- **Stores**: Named by domain (e.g., `auth.ts`, `points.ts`)
- **Composables**: Prefix with `use` (e.g., `useSupabase.ts`, `usePoints.ts`)

### Code Style
- **Variables/functions**: `camelCase`
- **Types/interfaces**: `PascalCase`
- **Constants**: `UPPER_SNAKE_CASE` for objects, `PascalCase` for types
- **CSS classes**: Tailwind utilities, no custom CSS unless absolutely necessary
- **Enums**: Use `as const` objects instead of TypeScript enums

### Commit Messages
- Concise, action-oriented: `Area: description of change`
- Prefix with affected area (e.g., `auth:`, `rewards:`, `docs:`, `config:`)
- Group related changes; avoid bundling unrelated refactors
- Examples:
  - `auth: implement phone OTP login flow`
  - `rewards: add catalog filtering by category`
  - `docs: update ARCHITECTURE.md with new module`

---

## Architecture Patterns

### Module Structure
Each module follows this pattern:
```
src/modules/<module-name>/
├── views/              # Route-level components (pages)
├── components/         # Module-specific components
├── composables/        # Module-specific composables
├── __tests__/          # Unit tests
└── types.ts            # Module-specific types (if needed)
```

### Component Patterns
- Use `<script setup lang="ts">` for all components
- Props via `defineProps<T>()` with TypeScript interfaces
- Emits via `defineEmits<T>()`
- Composables for shared logic between components
- shadcn-vue components for UI primitives

### Store Pattern (Pinia)
- Composition API style (`defineStore` with setup function)
- One store per domain (auth, points, rewards, etc.)
- Computed properties for derived state
- Actions for async operations (Supabase calls)

### Supabase Patterns
- Client singleton in `src/lib/supabase.ts`, typed with `createClient<Database>`
- Access via `useSupabase()` composable
- RLS policies enforce multi-tenancy at DB level
- Edge Functions for complex server-side logic
- Database triggers for atomic operations (point transactions)
- Types auto-generated from schema in `src/lib/database.types.ts`

### Database Conventions
- **Table names**: `snake_case`, plural (e.g., `companies`, `company_members`)
- **Column names**: `snake_case` (e.g., `company_id`, `created_at`)
- **Primary keys**: `id uuid default gen_random_uuid()`
- **Timestamps**: Every table has `created_at timestamptz default now()`; mutable tables also have `updated_at` with auto-trigger
- **Foreign keys**: Named explicitly, with `on delete cascade` or `on delete set null` as appropriate
- **Indexes**: On all foreign keys and frequently queried columns
- **CHECK constraints**: For enum-like columns (role, level, status) instead of PostgreSQL enums
- **RLS**: Enabled on every public table, no exceptions
- **Functions**: Always set `search_path = ''` to avoid security warnings
- **Security definer**: Only on functions that need to bypass RLS (triggers, RLS helpers)
- **Migration files**: Named `YYYYMMDD_NNN_description.sql` in `supabase/migrations/`
- **Multi-tenancy**: Every data table includes `company_id` referencing `companies(id)`

---

## Error Handling

- **Forms**: VeeValidate + Zod schemas for validation at input boundaries
- **Supabase calls**: Always handle `.error` from Supabase responses
- **Router guards**: Redirect to login on auth failures
- **Edge Functions**: Return structured error responses with HTTP status codes
- **Never swallow errors silently** in business-critical paths (point transactions, redemptions)

---

## Build & Development

### Local Development
```bash
pnpm dev          # Start dev server (localhost:5173)
pnpm test:unit    # Run unit tests in watch mode
pnpm lint         # Run all linters
pnpm format       # Format with Prettier
```

### Production Build
```bash
pnpm build        # Type check + Vite build + PWA generation
pnpm preview      # Preview production build locally
```

### Docker
```bash
docker compose up --build    # Build and run in container
```

### Adding shadcn-vue Components
```bash
npx shadcn-vue@latest add <component-name>
```
