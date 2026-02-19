# Perulo — Claude Instructions

## Project Context

**Perulo** is a multi-tenant SaaS platform for employee loyalty and rewards. Companies enroll their workforce; employees earn points (Perulos) through attendance, evaluations, surveys, and loyalty — then redeem them for rewards.

**Stack**: Vue 3 + Vite + TypeScript + Tailwind CSS v4 + Supabase (PostgreSQL + Auth + Edge Functions + Storage)

**User language**: Spanish (technical content in English)

## Documentation

All project documentation lives in `docs/`:

| File | Purpose |
|------|---------|
| `docs/ARCHITECTURE.md` | System design, vision, roadmap |
| `docs/CODEBASE.md` | Codebase reference and structure |
| `docs/CONVENTIONS.md` | Mandatory rules and patterns for collaboration |
| `docs/CHANGELOG.md` | All changes in reverse chronological order |

## Mandatory Rules (the "bible")

1. **Consult before acting** — Any architectural decision, tech stack choice, new module, or significant change must be proposed FIRST. Explain what and why. Wait for approval.
2. **Document everything** — Before any change, read relevant docs. After any change, update ALL corresponding docs: CHANGELOG.md (always), plus others if structure changed. Every change must be reflected in every doc it touches.
3. **Security and scalability first** — Every implementation must consider auth, authorization, input validation, data isolation, efficient patterns, and clean architecture.
4. **When in doubt, ask** — Better to confirm than to redo.
5. **Reuse first, never duplicate** — Before writing new code, check if something already exists that solves the problem. Extend existing patterns. No one-off solutions.
6. **Follow chosen conventions** — Once a tech stack/language is chosen, adopt its best practices and enforce them consistently. Linting, formatting, and style must be standardized.
7. **Test everything** — Whatever testing framework is chosen, maintain high coverage. Run tests before pushing.
8. **Standardize everything** — Reusable, modular patterns. If it will be used more than once, abstract it.
9. **Test plan after implementation** — For non-trivial features, generate a test plan split by Claude/User/Joint.

## Workflow Rules

- **Auto-commit after validated changes** — When an important change is made and build/tests pass, commit automatically without asking.
