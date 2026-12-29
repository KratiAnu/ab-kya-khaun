-- Ab Kya Khaun? database setup.
-- Paste all of this into Supabase → SQL Editor → New query, then press Run. Safe to run again.

-- One row per person: profile, pantry and what the app has learned.
create table if not exists public.user_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  profile    jsonb,
  pantry     jsonb,
  learn      jsonb,
  updated_at timestamptz not null default now()
);

-- One row per thing eaten.
create table if not exists public.meals (
  id         text primary key,
  user_id    uuid not null default auth.uid() references auth.users (id) on delete cascade,
  n          text not null,           -- food name
  e          text,                    -- picture (emoji)
  dish       text,                    -- app dish id, if it was a suggestion
  at         bigint not null,         -- when it was eaten (milliseconds since 1970)
  por        numeric not null default 1,  -- portions
  kcal       integer not null default 0,
  p          integer not null default 0,  -- protein g
  c          integer not null default 0,  -- carbs g
  f          integer not null default 0,  -- fat g
  created_at timestamptz not null default now()
);
create index if not exists meals_user_at on public.meals (user_id, at);

-- Signed-in people may use these tables; visitors who are not signed in may not.
revoke all on table public.user_state, public.meals from anon;
grant select, insert, update, delete on table public.user_state, public.meals to authenticated;

-- Each person can only see and change their own rows.
alter table public.user_state enable row level security;
alter table public.meals      enable row level security;

drop policy if exists "own state" on public.user_state;
create policy "own state" on public.user_state
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "own meals" on public.meals;
create policy "own meals" on public.meals
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
