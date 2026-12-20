-- Создай таблицу в Supabase SQL Editor.
-- ВНИМАНИЕ: это таблица для ручной резервной синхронизации одной личной базы.
create table if not exists public.app_backups (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.app_backups enable row level security;
-- Для личного тестового проекта можно включить доступ через anon key.
-- Для реального использования замени политики на авторизацию владельца.
create policy "personal backup read" on public.app_backups for select to anon using (id = 'main');
create policy "personal backup insert" on public.app_backups for insert to anon with check (id = 'main');
create policy "personal backup update" on public.app_backups for update to anon using (id = 'main') with check (id = 'main');
