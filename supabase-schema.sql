create table public.internship_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.internship_data enable row level security;

create policy "Users can read their own internship data"
on public.internship_data for select
using (auth.uid() = user_id);

create policy "Users can insert their own internship data"
on public.internship_data for insert
with check (auth.uid() = user_id);

create policy "Users can update their own internship data"
on public.internship_data for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
