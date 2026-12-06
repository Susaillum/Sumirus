-- Sumirus · sincronização entre os PCs da Susailum
-- Rode uma vez em Supabase → SQL Editor. Troque os dois e-mails pelos de vocês.

create table if not exists public.items (
  id text primary key,
  kind text not null,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.items enable row level security;

drop policy if exists "so a dupla" on public.items;
create policy "so a dupla" on public.items
  for all
  using ((auth.jwt() ->> 'email') in ('EMAIL_DO_LUCCA', 'EMAIL_DO_MARCOS'))
  with check ((auth.jwt() ->> 'email') in ('EMAIL_DO_LUCCA', 'EMAIL_DO_MARCOS'));

alter publication supabase_realtime add table public.items;
