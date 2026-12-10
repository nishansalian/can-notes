create table if not exists public.classroom_members (
  id uuid primary key default gen_random_uuid(),
  classroom_id uuid not null references public.classrooms(id) on delete cascade,
  student_name text not null,
  notifications_enabled boolean not null default false,
  joined_at timestamptz not null default now(),
  unique (classroom_id, student_name)
);

alter table public.classroom_members enable row level security;

create policy "Anyone can read classroom members"
  on public.classroom_members for select using (true);

create policy "Anyone can join classroom as member"
  on public.classroom_members for insert with check (true);

create policy "Anyone can update own member status"
  on public.classroom_members for update using (true);

create table if not exists public.classroom_activity (
  id uuid primary key default gen_random_uuid(),
  classroom_id uuid not null references public.classrooms(id) on delete cascade,
  material_id uuid not null references public.materials(id) on delete cascade,
  student_name text not null,
  opened_at timestamptz not null default now()
);

alter table public.classroom_activity enable row level security;

create policy "Anyone can read classroom activity"
  on public.classroom_activity for select using (true);

create policy "Anyone can log classroom activity"
  on public.classroom_activity for insert with check (true);
