-- Learner accounts, course modules, media (slides, voiceover, video), progress and certificates.
-- Run after 008.

-- 1. A paid order is linked to the learner's login.
alter table public.orders add column if not exists user_id uuid;
create index if not exists orders_user on public.orders(user_id);

create or replace function public.has_paid(p_course text)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.orders o
    where o.user_id = auth.uid() and o.course_slug = p_course and o.status = 'paid');
$$;
grant execute on function public.has_paid(text) to authenticated;

-- After paying, the learner creates a password (or signs in) and claims the order.
create or replace function public.claim_order(p_order text)
returns text language plpgsql security definer set search_path = public as $$
declare v public.orders;
begin
  if auth.uid() is null then return 'signin'; end if;
  select * into v from public.orders where id = p_order;
  if not found or v.status <> 'paid' then return 'not_paid'; end if;
  if lower(v.learner_email) <> lower(coalesce(auth.jwt() ->> 'email','')) then return 'email'; end if;
  if v.user_id is not null and v.user_id <> auth.uid() then return 'taken'; end if;
  update public.orders set user_id = auth.uid() where id = p_order;
  -- Also link any other paid orders made with the same email.
  update public.orders set user_id = auth.uid()
   where user_id is null and status = 'paid' and lower(learner_email) = lower(v.learner_email);
  return 'ok';
end $$;
revoke all on function public.claim_order(text) from public, anon;
grant execute on function public.claim_order(text) to authenticated;

-- 2. Modules: the written lesson for each module.
create table if not exists public.course_modules (
  course_slug text not null references public.courses(slug) on update cascade on delete cascade,
  module_no int not null check (module_no between 1 and 20),
  title text not null,
  minutes int,
  body_html text not null default '',
  primary key (course_slug, module_no)
);
alter table public.course_modules enable row level security;
drop policy if exists "module titles public" on public.course_modules;
drop policy if exists "modules for buyers" on public.course_modules;
drop policy if exists "modules staff" on public.course_modules;
-- Everyone may list modules (titles), but the lesson text is only returned through module_body().
create policy "modules staff" on public.course_modules for all using (public.has_perm('library')) with check (public.has_perm('library'));
grant select, insert, update, delete on public.course_modules to authenticated;

create or replace function public.course_outline(p_course text)
returns table (module_no int, title text, minutes int)
language sql stable security definer set search_path = public as $$
  select module_no, title, minutes from public.course_modules where course_slug = p_course order by module_no;
$$;
grant execute on function public.course_outline(text) to anon, authenticated;

create or replace function public.module_body(p_course text, p_module int)
returns text language sql stable security definer set search_path = public as $$
  select body_html from public.course_modules
  where course_slug = p_course and module_no = p_module
    and (public.has_paid(p_course) or public.has_perm('library'));
$$;
grant execute on function public.module_body(text, int) to authenticated;

-- 3. Media files for each module. Files live in the private storage bucket "course-media"
--    under <course-slug>/<module-no>/<file>. Video can also be an outside streaming link.
create table if not exists public.course_media (
  id bigserial primary key,
  course_slug text not null,
  module_no int not null,
  kind text not null check (kind in ('slides','audio','video','video_link')),
  path text,          -- storage path for files
  url text,           -- for video_link (e.g. Bunny Stream embed)
  label text,
  created_at timestamptz not null default now(),
  foreign key (course_slug, module_no) references public.course_modules(course_slug, module_no) on delete cascade
);
alter table public.course_media enable row level security;
drop policy if exists "media staff" on public.course_media;
drop policy if exists "media buyers" on public.course_media;
create policy "media staff" on public.course_media for all using (public.has_perm('library')) with check (public.has_perm('library'));
create policy "media buyers" on public.course_media for select using (public.has_paid(course_slug));
grant select, insert, update, delete on public.course_media to authenticated;

insert into storage.buckets (id, name, public, file_size_limit)
values ('course-media', 'course-media', false, 52428800)
on conflict (id) do nothing;

drop policy if exists "course media read" on storage.objects;
drop policy if exists "course media write" on storage.objects;
drop policy if exists "course media delete" on storage.objects;
create policy "course media read" on storage.objects for select to authenticated
  using (bucket_id = 'course-media' and (public.has_perm('library') or public.has_paid((storage.foldername(name))[1])));
create policy "course media write" on storage.objects for insert to authenticated
  with check (bucket_id = 'course-media' and public.has_perm('library'));
create policy "course media delete" on storage.objects for delete to authenticated
  using (bucket_id = 'course-media' and public.has_perm('library'));

-- 4. Progress per module, course completion and the certificate.
create table if not exists public.module_progress (
  user_id uuid not null,
  course_slug text not null,
  module_no int not null,
  done_at timestamptz not null default now(),
  primary key (user_id, course_slug, module_no)
);
alter table public.module_progress enable row level security;
drop policy if exists "own progress" on public.module_progress;
create policy "own progress" on public.module_progress for select using (user_id = auth.uid());
grant select on public.module_progress to authenticated;

alter table public.progress add column if not exists user_id uuid;

create or replace function public.complete_module(p_course text, p_module int)
returns table (done int, total int, certificate_id text)
language plpgsql security definer set search_path = public as $$
declare v_total int; v_done int; v_email text; v_cert text;
begin
  if not public.has_paid(p_course) then raise exception 'not bought'; end if;
  if not exists (select 1 from public.course_modules where course_slug = p_course and module_no = p_module) then raise exception 'no module'; end if;
  insert into public.module_progress(user_id, course_slug, module_no) values (auth.uid(), p_course, p_module) on conflict do nothing;
  select count(*) into v_total from public.course_modules where course_slug = p_course;
  select count(*) into v_done from public.module_progress where user_id = auth.uid() and course_slug = p_course;
  v_email := lower(coalesce(auth.jwt() ->> 'email',''));
  insert into public.progress(learner_email, course_slug, modules_done, modules_total, user_id)
  values (v_email, p_course, v_done, v_total, auth.uid())
  on conflict (learner_email, course_slug) do update set modules_done = excluded.modules_done, modules_total = excluded.modules_total, user_id = excluded.user_id;
  select p.certificate_id into v_cert from public.progress p where p.learner_email = v_email and p.course_slug = p_course;
  if v_done >= v_total and v_cert is null then
    update public.progress set completed_at = now() where learner_email = v_email and course_slug = p_course;
  end if;
  return query select v_done, v_total, v_cert;
end $$;
revoke all on function public.complete_module(text, int) from public, anon;
grant execute on function public.complete_module(text, int) to authenticated;

-- The learner types the name to print, once, after finishing every module.
create or replace function public.issue_certificate(p_course text, p_name text)
returns text language plpgsql security definer set search_path = public as $$
declare v_email text; v_p public.progress; v_id text; v_title text;
begin
  v_email := lower(coalesce(auth.jwt() ->> 'email',''));
  select * into v_p from public.progress where learner_email = v_email and course_slug = p_course and user_id = auth.uid();
  if not found or v_p.completed_at is null then raise exception 'not finished'; end if;
  if v_p.certificate_id is not null then return v_p.certificate_id; end if;
  if length(trim(p_name)) < 2 or length(p_name) > 80 then raise exception 'name'; end if;
  select title into v_title from public.courses where slug = p_course;
  loop
    v_id := 'NL-' || to_char(now(),'YYYY') || '-' || lpad((floor(random()*1000000))::int::text, 6, '0');
    exit when not exists (select 1 from public.certificates where id = v_id);
  end loop;
  insert into public.certificates(id, holder_name, course_title, completed_on) values (v_id, trim(p_name), v_title, v_p.completed_at::date);
  update public.progress set certificate_id = v_id where learner_email = v_email and course_slug = p_course;
  return v_id;
end $$;
revoke all on function public.issue_certificate(text, text) from public, anon;
grant execute on function public.issue_certificate(text, text) to authenticated;

-- Full certificate (with full name) only for its holder.
create or replace function public.my_certificate(p_id text)
returns table (id text, holder_name text, course_title text, completed_on date)
language sql stable security definer set search_path = public as $$
  select c.id, c.holder_name, c.course_title, c.completed_on from public.certificates c
  join public.progress p on p.certificate_id = c.id
  where c.id = p_id and p.user_id = auth.uid();
$$;
grant execute on function public.my_certificate(text) to authenticated;

-- What the signed-in learner owns, with progress.
create or replace function public.my_courses()
returns table (course_slug text, title text, modules_done int, modules_total int, certificate_id text, completed_at timestamptz)
language sql stable security definer set search_path = public as $$
  select o.course_slug, c.title,
    coalesce((select count(*)::int from public.module_progress m where m.user_id = auth.uid() and m.course_slug = o.course_slug), 0),
    coalesce((select count(*)::int from public.course_modules cm where cm.course_slug = o.course_slug), 0),
    (select p.certificate_id from public.progress p where p.user_id = auth.uid() and p.course_slug = o.course_slug),
    (select p.completed_at from public.progress p where p.user_id = auth.uid() and p.course_slug = o.course_slug)
  from (select distinct course_slug from public.orders where user_id = auth.uid() and status = 'paid') o
  join public.courses c on c.slug = o.course_slug;
$$;
grant execute on function public.my_courses() to authenticated;
