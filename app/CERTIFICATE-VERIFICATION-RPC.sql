
-- Euro Sphere public certificate verification endpoint
-- Returns only certificate verification details.
-- No email, phone, or private student account data.

drop function if exists public.verify_academy_certificate(text);

create function public.verify_academy_certificate(
  p_certificate_number text
)
returns table (
  certificate_number text,
  student_name text,
  student_id uuid,
  course_level text,
  certificate_type text,
  course_start_date date,
  completion_date date,
  issue_date date,
  certificate_language text,
  reading integer,
  listening integer,
  writing integer,
  speaking integer,
  grammar integer
)
language sql
stable
security definer
set search_path = public
as $$
  select
    c.certificate_number,
    c.student_name,
    c.student_id,
    c.course_level,
    c.certificate_type,
    c.course_start_date,
    c.completion_date,
    c.issue_date,
    c.certificate_language,
    c.reading,
    c.listening,
    c.writing,
    c.speaking,
    c.grammar
  from public.academy_certificates as c
  where c.certificate_number = upper(trim(p_certificate_number))
  limit 1;
$$;

revoke all on function public.verify_academy_certificate(text)
from public;

grant execute on function public.verify_academy_certificate(text)
to anon, authenticated;
