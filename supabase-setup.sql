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
  using ((auth.jwt() ->> 'email') in ('susailumn@gmail.com'))
  with check ((auth.jwt() ->> 'email') in ('susailumn@gmail.com'));

alter publication supabase_realtime add table public.items;
-- Sumirus 3.3 · artes das demandas + briefings enviados pelos clientes
-- 1) Espaço de arquivos privado: só o e-mail da dupla vê, envia e apaga.
insert into storage.buckets (id, name, public, file_size_limit)
values ('artes', 'artes', false, 52428800)
on conflict (id) do update set public = false, file_size_limit = excluded.file_size_limit;

drop policy if exists "artes dupla le" on storage.objects;
drop policy if exists "artes dupla envia" on storage.objects;
drop policy if exists "artes dupla edita" on storage.objects;
drop policy if exists "artes dupla apaga" on storage.objects;
create policy "artes dupla le" on storage.objects for select to authenticated
  using (bucket_id = 'artes' and (auth.jwt() ->> 'email') in ('susailumn@gmail.com'));
create policy "artes dupla envia" on storage.objects for insert to authenticated
  with check (bucket_id = 'artes' and (auth.jwt() ->> 'email') in ('susailumn@gmail.com'));
create policy "artes dupla edita" on storage.objects for update to authenticated
  using (bucket_id = 'artes' and (auth.jwt() ->> 'email') in ('susailumn@gmail.com'));
create policy "artes dupla apaga" on storage.objects for delete to authenticated
  using (bucket_id = 'artes' and (auth.jwt() ->> 'email') in ('susailumn@gmail.com'));

-- 2) Briefings: o cliente só consegue ENVIAR (não lê nada); a dupla lê, marca e apaga.
create table if not exists public.briefings (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  status text not null default 'novo',
  data jsonb not null,
  constraint briefing_tamanho check (pg_column_size(data) < 40000)
);
alter table public.briefings enable row level security;
drop policy if exists "cliente envia briefing" on public.briefings;
drop policy if exists "dupla le briefings" on public.briefings;
drop policy if exists "dupla atualiza briefings" on public.briefings;
drop policy if exists "dupla apaga briefings" on public.briefings;
create policy "cliente envia briefing" on public.briefings for insert to anon, authenticated
  with check (status = 'novo');
create policy "dupla le briefings" on public.briefings for select to authenticated
  using ((auth.jwt() ->> 'email') in ('susailumn@gmail.com'));
create policy "dupla atualiza briefings" on public.briefings for update to authenticated
  using ((auth.jwt() ->> 'email') in ('susailumn@gmail.com'));
create policy "dupla apaga briefings" on public.briefings for delete to authenticated
  using ((auth.jwt() ->> 'email') in ('susailumn@gmail.com'));
grant insert on public.briefings to anon;
grant select, insert, update, delete on public.briefings to authenticated;
