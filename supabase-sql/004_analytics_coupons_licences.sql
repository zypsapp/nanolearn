-- Run after 001-003. Analytics, feedback, coupons, orders (licences) and completions.

-- 1. Anonymous usage events. No names, emails or IP addresses are stored.
create table if not exists public.events (
  id bigserial primary key,
  at timestamptz not null default now(),
  session_id text not null check (length(session_id) between 8 and 40),
  type text not null check (type in ('page_view','course_view','preview_start','buy_click','lesson_open','course_complete','search')),
  page text check (length(page) <= 80),
  course_slug text check (length(course_slug) <= 80),
  country text check (length(country) <= 2)
);
create index if not exists events_at on public.events(at);
create index if not exists events_course on public.events(course_slug);
alter table public.events enable row level security;

create or replace function public.log_event(p_session text, p_type text, p_page text, p_course text)
returns void language sql security definer set search_path = public as $$
  insert into public.events(session_id, type, page, course_slug)
  values (left(p_session,40), p_type, left(p_page,80), nullif(left(p_course,80),''));
$$;
revoke all on function public.log_event(text,text,text,text) from public;
grant execute on function public.log_event(text,text,text,text) to anon, authenticated;

-- 2. End-of-course feedback.
create table if not exists public.feedback (
  id bigserial primary key,
  at timestamptz not null default now(),
  course_slug text not null,
  rating int check (rating between 1 and 5),
  recommend text check (recommend in ('yes','maybe','no')),
  helped text check (length(helped) <= 2000),
  unclear text check (length(unclear) <= 2000),
  change text check (length(change) <= 2000),
  reply_email text check (length(reply_email) <= 200)
);
alter table public.feedback enable row level security;
create or replace function public.submit_feedback(p_course text, p_rating int, p_recommend text,
  p_helped text, p_unclear text, p_change text, p_email text)
returns void language sql security definer set search_path = public as $$
  insert into public.feedback(course_slug, rating, recommend, helped, unclear, change, reply_email)
  values (left(p_course,80), p_rating, nullif(p_recommend,''), nullif(left(p_helped,2000),''),
          nullif(left(p_unclear,2000),''), nullif(left(p_change,2000),''), nullif(left(p_email,200),''));
$$;
revoke all on function public.submit_feedback(text,int,text,text,text,text,text) from public;
grant execute on function public.submit_feedback(text,int,text,text,text,text,text) to anon, authenticated;

-- 3. Coupons (referral and manual). One coupon = one course, used once unless max_uses says more.
create table if not exists public.coupons (
  code text primary key check (code ~ '^[A-Z0-9-]{4,30}$'),
  kind text not null default 'manual' check (kind in ('manual','referral')),
  percent_off int not null check (percent_off between 1 and 100),
  max_uses int not null default 1 check (max_uses >= 1),
  used_count int not null default 0,
  owner_email text,                 -- referrer, for referral coupons
  expires_on date,
  active boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.coupons enable row level security;

-- 4. Orders = licences. Filled by the payment server (never by the browser).
create table if not exists public.orders (
  id text primary key,
  learner_email text not null,
  course_slug text not null,
  amount numeric(10,2) not null,
  currency text not null check (currency in ('INR','USD')),
  coupon_code text references public.coupons(code),
  status text not null default 'paid' check (status in ('paid','refunded','failed')),
  devices_used int not null default 0,
  paid_at timestamptz not null default now()
);
alter table public.orders enable row level security;

-- 5. Course progress and completions.
create table if not exists public.progress (
  learner_email text not null,
  course_slug text not null,
  modules_done int not null default 0,
  modules_total int not null,
  completed_at timestamptz,
  certificate_id text references public.certificates(id),
  primary key (learner_email, course_slug)
);
alter table public.progress enable row level security;

-- Admin access (two-factor admin only, via is_admin()).
create policy "admin events"   on public.events   for select using (public.is_admin());
create policy "admin feedback" on public.feedback for select using (public.is_admin());
create policy "admin coupons"  on public.coupons  for all using (public.is_admin()) with check (public.is_admin());
create policy "admin orders"   on public.orders   for select using (public.is_admin());
create policy "admin progress" on public.progress for select using (public.is_admin());
grant select on public.events, public.feedback, public.orders, public.progress to authenticated;
grant select, insert, update, delete on public.coupons to authenticated;

-- 6. Analytics summary for the admin page.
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
  where public.is_admin()
  order by 4 desc;
$$;
revoke all on function public.course_stats(int) from public;
grant execute on function public.course_stats(int) to authenticated;

create or replace function public.daily_visits(p_days int default 30)
returns table (day date, visitors bigint, page_views bigint)
language sql stable security definer set search_path = public as $$
  select date(at at time zone 'Asia/Kolkata'), count(distinct session_id), count(*)
  from events where type='page_view' and at > now()-make_interval(days=>p_days) and public.is_admin()
  group by 1 order by 1;
$$;
revoke all on function public.daily_visits(int) from public;
grant execute on function public.daily_visits(int) to authenticated;
