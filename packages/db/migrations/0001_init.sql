create extension if not exists pgcrypto;

create table orgs (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz not null default now()
);

create table users (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  created_at timestamptz not null default now()
);

create table memberships (
  org_id uuid not null references orgs(id) on delete cascade,
  user_id uuid not null references users(id) on delete cascade,
  role text not null check (role in ('student','mentor','reviewer','admin')),
  primary key (org_id, user_id)
);

create table courses (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references orgs(id) on delete cascade,
  title text not null,
  level text not null,
  created_at timestamptz not null default now()
);

create table lessons (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references orgs(id) on delete cascade,
  course_id uuid not null references courses(id) on delete cascade,
  title text not null,
  position int not null,
  body_md text not null default ''
);

create table progress (
  org_id uuid not null references orgs(id) on delete cascade,
  user_id uuid not null references users(id) on delete cascade,
  lesson_id uuid not null references lessons(id) on delete cascade,
  completed_at timestamptz,
  primary key (user_id, lesson_id)
);

create table projects (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references orgs(id) on delete cascade,
  owner_id uuid not null references users(id),
  title text not null,
  summary text not null default '',
  created_at timestamptz not null default now()
);

create table grant_opportunities (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  funder text not null,
  source_url text not null,
  deadline date,
  eligibility text not null default '',
  last_verified date not null
);

create table grant_applications (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references orgs(id) on delete cascade,
  project_id uuid not null references projects(id) on delete cascade,
  opportunity_id uuid not null references grant_opportunities(id),
  status text not null default 'draft' check (status in ('draft','in_review','submitted','awarded','declined')),
  draft_md text not null default '',
  updated_at timestamptz not null default now()
);

create table audit_log (
  id bigserial primary key,
  org_id uuid not null,
  actor_id uuid,
  action text not null,
  detail jsonb not null default '{}',
  created_at timestamptz not null default now()
);

-- Row-level security: app sets `select set_config('app.org_id', '<uuid>', true)` inside each transaction.
create or replace function app_org() returns uuid language sql stable as
$$ select nullif(current_setting('app.org_id', true), '')::uuid $$;

do $$
declare t text;
begin
  foreach t in array array['courses','lessons','progress','projects','grant_applications','audit_log']
  loop
    execute format('alter table %I enable row level security', t);
    execute format('alter table %I force row level security', t);
    execute format('create policy tenant_isolation on %I using (org_id = app_org()) with check (org_id = app_org())', t);
  end loop;
end $$;
