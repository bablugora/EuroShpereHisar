-- Euro Sphere Certificate System migration
-- Run this SQL in Supabase SQL Editor while signed in as project owner.
-- Creates an isolated table; does not modify or delete existing learning data.
create table if not exists public.academy_certificates (
  id uuid primary key default gen_random_uuid(),
  certificate_number text not null unique default ('ES-' || upper(substr(replace(gen_random_uuid()::text,'-',''),1,10))),
  student_id uuid not null references public.profiles(id) on delete cascade,
  student_name text not null,
  course_level text not null check (course_level in ('A1','A2','B1','B2','C1')),
  certificate_type text not null default 'Completion' check (certificate_type in ('Completion','Achievement')),
  course_start_date date,
  completion_date date not null,
  issue_date date not null default current_date,
  reading integer not null default 0 check (reading between 0 and 100),
  listening integer not null default 0 check (listening between 0 and 100),
  writing integer not null default 0 check (writing between 0 and 100),
  speaking integer not null default 0 check (speaking between 0 and 100),
  grammar integer not null default 0 check (grammar between 0 and 100),
  signatory text not null default 'Academy Director',
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now()
);
alter table public.academy_certificates enable row level security;
drop policy if exists "academy_certificates_admin_all" on public.academy_certificates;
create policy "academy_certificates_admin_all" on public.academy_certificates
  for all to authenticated using (public.is_admin()) with check (public.is_admin());
drop policy if exists "academy_certificates_student_read_own" on public.academy_certificates;
create policy "academy_certificates_student_read_own" on public.academy_certificates
  for select to authenticated using (student_id = auth.uid());
grant select, insert, update, delete on public.academy_certificates to authenticated;
