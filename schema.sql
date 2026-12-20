-- Run this once in Supabase: SQL Editor > New query > paste > Run.
create table if not exists public.days (
  user_id uuid not null references auth.users(id) on delete cascade,
  day text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);
create table if not exists public.settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  lo int not null,
  hi int not null
);
alter table public.days enable row level security;
alter table public.settings enable row level security;
create policy "own days" on public.days for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own settings" on public.settings for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
-- live updates between devices
alter publication supabase_realtime add table public.days;
alter publication supabase_realtime add table public.settings;
