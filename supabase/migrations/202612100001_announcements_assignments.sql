create table if not exists public.classroom_notices (
  id uuid primary key default gen_random_uuid(),
  classroom_id uuid not null references public.classrooms(id) on delete cascade,
  type text not null check (type in ('announcement', 'assignment')),
  title text not null,
  message text,
  due_date timestamptz,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now()
);

alter table public.classroom_notices enable row level security;

create policy "Anyone can read classroom notices"
  on public.classroom_notices for select
  using (true);

create policy "Authenticated teachers can insert notices"
  on public.classroom_notices for insert
  to authenticated
  with check (true);
