-- Rodou: tabela de dados por usuário, com Row Level Security.
-- Cole tudo no Supabase em SQL Editor > New query e clique em Run.

create table if not exists public.docs (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  key        text        not null check (char_length(key) between 1 and 40),
  body       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.docs enable row level security;

drop policy if exists "docs: ler os próprios"      on public.docs;
drop policy if exists "docs: criar os próprios"    on public.docs;
drop policy if exists "docs: alterar os próprios"  on public.docs;
drop policy if exists "docs: apagar os próprios"   on public.docs;

create policy "docs: ler os próprios" on public.docs
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "docs: criar os próprios" on public.docs
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "docs: alterar os próprios" on public.docs
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

create policy "docs: apagar os próprios" on public.docs
  for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.docs from anon;
grant select, insert, update, delete on public.docs to authenticated;
