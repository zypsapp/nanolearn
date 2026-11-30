-- Staff with different permissions. Run after 001-004.
-- Permissions: library, analytics, coupons, licences, completions, feedback, staff
-- Role 'owner' has every permission. Everyone must pass the authenticator code (aal2).

create table if not exists public.staff (
  email text primary key,
  name text,
  role text not null default 'staff' check (role in ('owner','staff')),
  permissions text[] not null default '{}',
  active boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.staff enable row level security;

insert into public.staff (email, name, role)
select email, 'Owner', 'owner' from public.admins
on conflict (email) do update set role = 'owner';

create or replace function public.has_perm(p text)
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
     and exists (
       select 1 from public.staff s
       where s.active
         and lower(s.email) = lower(coalesce(auth.jwt() ->> 'email', ''))
         and (s.role = 'owner' or p = any(s.permissions))
     );
$$;
revoke all on function public.has_perm(text) from public;
grant execute on function public.has_perm(text) to authenticated;

-- is_admin() now means "owner".
create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2' and exists (
    select 1 from public.staff s where s.active and s.role = 'owner'
      and lower(s.email) = lower(coalesce(auth.jwt() ->> 'email', '')));
$$;

create or replace function public.my_access()
returns table (email text, name text, role text, permissions text[])
language sql stable security definer set search_path = public as $$
  select s.email, s.name, s.role,
         case when s.role = 'owner'
              then array['library','analytics','coupons','licences','completions','feedback','staff']
              else s.permissions end
  from public.staff s
  where s.active and coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
    and lower(s.email) = lower(coalesce(auth.jwt() ->> 'email', ''));
$$;
revoke all on function public.my_access() from public;
grant execute on function public.my_access() to authenticated;

-- Replace admin-only policies with permission-based ones.
drop policy if exists "admin all genres"  on public.genres;
drop policy if exists "admin all courses" on public.courses;
drop policy if exists "admin events"   on public.events;
drop policy if exists "admin feedback" on public.feedback;
drop policy if exists "admin coupons"  on public.coupons;
drop policy if exists "admin orders"   on public.orders;
drop policy if exists "admin progress" on public.progress;

create policy "staff library genres"  on public.genres  for all using (public.has_perm('library')) with check (public.has_perm('library'));
drop policy if exists "staff library courses" on public.courses;
create policy "staff library courses" on public.courses for all using (public.has_perm('library')) with check (public.has_perm('library'));
drop policy if exists "staff analytics events" on public.events;
create policy "staff analytics events" on public.events for select using (public.has_perm('analytics'));
drop policy if exists "staff feedback" on public.feedback;
create policy "staff feedback" on public.feedback for select using (public.has_perm('feedback'));
create policy "staff coupons"  on public.coupons  for all using (public.has_perm('coupons')) with check (public.has_perm('coupons'));
drop policy if exists "staff licences" on public.orders;
create policy "staff licences" on public.orders   for select using (public.has_perm('licences'));
drop policy if exists "staff completions" on public.progress;
create policy "staff completions" on public.progress for select using (public.has_perm('completions'));

drop policy if exists "staff read self or all" on public.staff;
create policy "staff read self or all" on public.staff for select
  using (public.has_perm('staff') or lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));
drop policy if exists "owner manages staff" on public.staff;
create policy "owner manages staff" on public.staff for all
  using (public.has_perm('staff')) with check (public.has_perm('staff') and role = 'staff');
grant select, insert, update, delete on public.staff to authenticated;

-- Analytics functions follow the analytics permission.
create or replace function public.course_stats(p_days int default 30)
returns table (course_slug text, title text, genre text, views bigint, visitors bigint,
               previews bigint, buy_clicks bigint, sales bigint, revenue_inr numeric,
               completions bigint, avg_rating numeric, feedback_count bigint)
language sql stable security definer set search_path = public as $$
  select c.slug, c.title, g.name,
    (select count(*) from events e where e.course_slug=c.slug and e.type='course_view' and e.at > now()-make_interval(days=>p_days)),
    (select count(distinct session_id) from events e where e.course_slug=c.slug and e.at > now()-make_interval(days=>p_days)),
    (select count(*) from events e where e.course_slug=c.slug and e.type='preview_start' and e.at > now()-make_interval(days=>p_days)),
    (select count(*) from events e where e.course_slug=c.slug and e.type='buy_click' and e.at > now()-make_interval(days=>p_days)),
    (select count(*) from orders o where o.course_slug=c.slug and o.status='paid' and o.paid_at > now()-make_interval(days=>p_days)),
    (select coalesce(sum(amount),0) from orders o where o.course_slug=c.slug and o.status='paid' and o.currency='INR' and o.paid_at > now()-make_interval(days=>p_days)),
    (select count(*) from progress p where p.course_slug=c.slug and p.completed_at is not null),
    (select round(avg(rating)::numeric,1) from feedback f where f.course_slug=c.slug),
    (select count(*) from feedback f where f.course_slug=c.slug)
  from courses c left join genres g on g.id=c.genre_id
  where public.has_perm('analytics')
  order by 4 desc;
$$;
create or replace function public.daily_visits(p_days int default 30)
returns table (day date, visitors bigint, page_views bigint)
language sql stable security definer set search_path = public as $$
  select date(at at time zone 'Asia/Kolkata'), count(distinct session_id), count(*)
  from events where type='page_view' and at > now()-make_interval(days=>p_days) and public.has_perm('analytics')
  group by 1 order by 1;
$$;
