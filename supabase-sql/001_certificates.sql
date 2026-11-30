-- Run in the Supabase SQL editor of the NanoLearn project.
create table if not exists public.certificates (
  id text primary key check (id ~ '^NL-[0-9]{4}-[0-9]{6}$'),
  holder_name text not null,
  course_title text not null,
  completed_on date not null,
  created_at timestamptz not null default now()
);

alter table public.certificates enable row level security;
-- No public policies: the table cannot be read directly from the browser.

-- Public check returns only first name + last initial, the course and the date.
create or replace function public.verify_certificate(p_id text)
returns table (holder text, course text, completed_on date)
language sql
security definer
set search_path = public
as $$
  select
    split_part(holder_name, ' ', 1) ||
      case when position(' ' in holder_name) > 0
           then ' ' || left(split_part(holder_name, ' ', 2), 1) || '.' else '' end,
    course_title,
    c.completed_on
  from public.certificates c
  where c.id = upper(p_id);
$$;

revoke all on function public.verify_certificate(text) from public;
grant execute on function public.verify_certificate(text) to anon, authenticated;
