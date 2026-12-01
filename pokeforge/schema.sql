-- PokeForge 계정 저장용 테이블 (Supabase SQL Editor에서 한 번 실행하세요)
create table if not exists public.saves (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb  not null,
  saved_at   bigint not null,
  updated_at timestamptz not null default now()
);

alter table public.saves enable row level security;

-- 각 계정은 자기 기록만 읽고, 만들고, 고칠 수 있습니다.
drop policy if exists "saves_select_own" on public.saves;
drop policy if exists "saves_insert_own" on public.saves;
drop policy if exists "saves_update_own" on public.saves;
create policy "saves_select_own" on public.saves for select using (auth.uid() = user_id);
create policy "saves_insert_own" on public.saves for insert with check (auth.uid() = user_id);
create policy "saves_update_own" on public.saves for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
