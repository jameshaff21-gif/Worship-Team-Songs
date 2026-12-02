create table if not exists public.workspaces (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb);
alter table public.workspaces enable row level security;
create policy "Own workspace" on public.workspaces for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
