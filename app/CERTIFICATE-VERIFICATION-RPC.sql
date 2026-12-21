-- Euro Sphere public certificate verification endpoint
-- Run this AFTER academy_certificates has been created by CERTIFICATES-MIGRATION.sql.
-- Returns only the fields needed to confirm a certificate; no email, phone, or student account data.
create or replace function public.verify_academy_certificate(p_certificate_number text)
returns table (
  certificate_number text,
  student_name text,
  course_level text,
  certificate_type text,
  completion_date date,
  issue_date date
)
language sql
stable
security definer
set search_path = public
as $$
  select
    c.certificate_number,
    c.student_name,
    c.course_level,
    c.certificate_type,
    c.completion_date,
    c.issue_date
  from public.academy_certificates as c
  where c.certificate_number = upper(trim(p_certificate_number))
  limit 1;
$$;

revoke all on function public.verify_academy_certificate(text) from public;
grant execute on function public.verify_academy_certificate(text) to anon, authenticated;
