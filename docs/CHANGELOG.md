# Changelog

All notable changes to Perulo are documented here in reverse chronological order.

---

## 2026-02-19

### Project Initialization — Full Stack Setup
- Defined tech stack: Vue 3 + Vite + TypeScript + Tailwind CSS v4 + Supabase
- Created Vue 3 + Vite project with TypeScript strict mode
- Configured Tailwind CSS v4 with `@tailwindcss/vite` plugin
- Set up shadcn-vue (components.json, CSS variables, cn() utility) with teal primary color
- Configured Pinia state management with auth store
- Configured Vue Router with role-based routing (employee, admin, backoffice)
- Set up Supabase client with typed environment variables
- Configured PWA with vite-plugin-pwa (manifest, service worker, offline caching)
- Set up ESLint + OxLint + Prettier for linting and formatting
- Configured Vitest for unit testing with jsdom environment
- Configured Playwright for E2E testing (Chromium + Mobile Chrome)
- Created 3 role-based layouts: EmployeeLayout, AdminLayout, BackofficeLayout
- Created 11 module directories: auth, checkin, points, rewards, surveys, evaluations, communication, employees, reports, config, dashboard
- Created base views: LoginView, EmployeeHomeView, AdminHomeView, BackofficeHomeView
- Defined system constants: roles, levels, headroom thresholds, default parameters
- Created Dockerfile (multi-stage: Node build → Nginx serve) + docker-compose.yml
- Created nginx.conf with SPA fallback, caching, security headers, gzip
- Added VSCode settings (extensions, format-on-save, ESLint integration)
- Added .env.example with Supabase environment variables
- Updated all documentation: ARCHITECTURE.md, CODEBASE.md, CONVENTIONS.md

## 2026-02-18

### Project Initialization
- Initialized Perulo project structure
- Created documentation framework: `ARCHITECTURE.md`, `CONVENTIONS.md`, `CODEBASE.md`, `CHANGELOG.md`
- Established development rules and conventions
- Set up Claude AI assistant configuration (CLAUDE.md + memory)
