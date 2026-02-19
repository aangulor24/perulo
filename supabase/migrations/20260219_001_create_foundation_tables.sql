-- ============================================================
-- PHASE 1: Foundation tables (multi-tenancy + auth + employees)
-- ============================================================

-- 1. COMPANIES (tenants)
create table public.companies (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  logo_url text,
  settings jsonb default '{}',
  active boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table public.companies is 'Tenant table — each client company';
comment on column public.companies.slug is 'URL-friendly identifier';
comment on column public.companies.settings is 'Company-specific config (point value, campaign dates, etc.)';

-- 2. COMPANY LOCATIONS (fundos, sedes, plantas)
create table public.company_locations (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  name text not null,
  code text,
  active boolean default true,
  created_at timestamptz default now()
);

comment on table public.company_locations is 'Physical locations per company (fundos, sedes, plantas)';
comment on column public.company_locations.code is 'Internal code like AGA-Norte';

-- 3. PROFILES (extends auth.users)
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  dni text unique,
  first_name text not null default '',
  last_name text not null default '',
  phone text,
  avatar_url text,
  birth_date date,
  is_perulo_admin boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table public.profiles is 'Extended user profile linked to auth.users';
comment on column public.profiles.dni is 'National ID (Peru DNI)';
comment on column public.profiles.is_perulo_admin is 'Superadmin flag for Perulo Central team';

-- 4. COMPANY MEMBERS (user <-> company pivot)
create table public.company_members (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles(id) on delete cascade,
  company_id uuid not null references public.companies(id) on delete cascade,
  location_id uuid references public.company_locations(id) on delete set null,
  role text not null default 'employee' check (role in ('employee', 'supervisor', 'company_admin')),
  level text not null default 'bronze' check (level in ('bronze', 'silver', 'gold', 'diamond')),
  status text not null default 'active' check (status in ('active', 'inactive', 'archived')),
  joined_at timestamptz default now(),
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  unique(profile_id, company_id)
);

comment on table public.company_members is 'Links users to companies with role, level, and status';

-- ============================================================
-- INDEXES
-- ============================================================

create index idx_company_locations_company_id on public.company_locations(company_id);
create index idx_company_members_profile_id on public.company_members(profile_id);
create index idx_company_members_company_id on public.company_members(company_id);
create index idx_company_members_location_id on public.company_members(location_id);
create index idx_profiles_dni on public.profiles(dni);

-- ============================================================
-- UTILITY FUNCTIONS
-- ============================================================

create or replace function public.handle_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql set search_path = '';

create trigger on_companies_updated
  before update on public.companies
  for each row execute function public.handle_updated_at();

create trigger on_profiles_updated
  before update on public.profiles
  for each row execute function public.handle_updated_at();

create trigger on_company_members_updated
  before update on public.company_members
  for each row execute function public.handle_updated_at();

-- Auto-create profile when a new user signs up via Supabase Auth
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, first_name, last_name, dni, phone)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'first_name', ''),
    coalesce(new.raw_user_meta_data ->> 'last_name', ''),
    new.raw_user_meta_data ->> 'dni',
    new.phone
  );
  return new;
end;
$$ language plpgsql security definer set search_path = '';

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ============================================================
-- HELPER FUNCTIONS FOR RLS
-- ============================================================

create or replace function public.is_perulo_admin()
returns boolean as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and is_perulo_admin = true
  )
$$ language sql stable security definer set search_path = '';

create or replace function public.is_company_member(p_company_id uuid)
returns boolean as $$
  select exists (
    select 1 from public.company_members
    where profile_id = auth.uid() and company_id = p_company_id and status = 'active'
  )
$$ language sql stable security definer set search_path = '';

create or replace function public.is_company_admin(p_company_id uuid)
returns boolean as $$
  select exists (
    select 1 from public.company_members
    where profile_id = auth.uid() and company_id = p_company_id and role = 'company_admin' and status = 'active'
  )
$$ language sql stable security definer set search_path = '';

-- ============================================================
-- ROW LEVEL SECURITY
-- ============================================================

alter table public.companies enable row level security;
alter table public.company_locations enable row level security;
alter table public.profiles enable row level security;
alter table public.company_members enable row level security;

-- PROFILES
create policy "Users can read own profile"
  on public.profiles for select
  using (id = auth.uid());

create policy "Users can update own profile"
  on public.profiles for update
  using (id = auth.uid());

create policy "Company admins can read member profiles"
  on public.profiles for select
  using (
    exists (
      select 1 from public.company_members cm_admin
      join public.company_members cm_target on cm_admin.company_id = cm_target.company_id
      where cm_admin.profile_id = auth.uid()
      and cm_admin.role in ('company_admin', 'supervisor')
      and cm_admin.status = 'active'
      and cm_target.profile_id = profiles.id
    )
  );

create policy "Perulo admins can read all profiles"
  on public.profiles for select
  using (public.is_perulo_admin());

create policy "Perulo admins can update all profiles"
  on public.profiles for update
  using (public.is_perulo_admin());

-- COMPANIES
create policy "Members can read their company"
  on public.companies for select
  using (public.is_company_member(id));

create policy "Company admins can update their company"
  on public.companies for update
  using (public.is_company_admin(id));

create policy "Perulo admins have full access to companies"
  on public.companies for all
  using (public.is_perulo_admin());

-- COMPANY LOCATIONS
create policy "Members can read locations of their company"
  on public.company_locations for select
  using (public.is_company_member(company_id));

create policy "Company admins can manage locations"
  on public.company_locations for all
  using (public.is_company_admin(company_id));

create policy "Perulo admins have full access to locations"
  on public.company_locations for all
  using (public.is_perulo_admin());

-- COMPANY MEMBERS
create policy "Members can read co-members"
  on public.company_members for select
  using (public.is_company_member(company_id));

create policy "Company admins can manage members"
  on public.company_members for all
  using (public.is_company_admin(company_id));

create policy "Perulo admins have full access to members"
  on public.company_members for all
  using (public.is_perulo_admin());
