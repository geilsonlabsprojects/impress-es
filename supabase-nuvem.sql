-- Rode este script uma vez no SQL Editor do Supabase.
create table if not exists public.app_state (
  id text primary key,
  owner uuid not null default auth.uid(),
  data jsonb not null,
  updated_at bigint not null default 0
);
alter table public.app_state enable row level security;
revoke all on public.app_state from anon;
drop policy if exists "somente o dono" on public.app_state;
create policy "somente o dono" on public.app_state
  for all to authenticated
  using (owner = auth.uid())
  with check (owner = auth.uid());
