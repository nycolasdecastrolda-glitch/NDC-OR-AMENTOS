-- NDC Orçamentos: tabela única para orçamentos, medições e configurações.
-- Cola isto no Supabase → SQL Editor → Run.
create table if not exists public.ndc_docs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  col text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.ndc_docs enable row level security;
drop policy if exists "dono le e escreve" on public.ndc_docs;
create policy "dono le e escreve" on public.ndc_docs
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
