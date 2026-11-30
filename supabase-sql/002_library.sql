-- Run in the Supabase SQL editor of the NanoLearn project, after 001.
-- Genres, courses, the 3-day schedule, and admin-only access.

create table if not exists public.admins (
  email text primary key
);
insert into public.admins (email) values ('connect.nanolearn@gmail.com')
  on conflict do nothing;
alter table public.admins enable row level security;
-- No policies: the admins list cannot be read from the browser.

create or replace function public.is_admin()
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1 from public.admins
    where lower(email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;

create table if not exists public.genres (
  id uuid primary key default gen_random_uuid(),
  name text not null unique check (length(trim(name)) between 2 and 60),
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.courses (
  slug text primary key check (slug ~ '^[a-z0-9-]+$'),
  title text not null,
  genre_id uuid references public.genres(id) on delete set null,
  level text not null default 'Beginner' check (level in ('Beginner','Intermediate','Pro')),
  outcome text,
  status text not null default 'idea'
    check (status in ('idea','drafting','review','approved','live')),
  draft_start date,                                   -- day agents start drafting
  review_due date generated always as (draft_start + 3) stored,
  go_live_on date generated always as (draft_start + 6) stored,
  created_at timestamptz not null default now()
);

alter table public.genres  enable row level security;
alter table public.courses enable row level security;

-- Public can read genres and live courses only.
create policy "public reads genres" on public.genres for select using (true);
create policy "public reads live courses" on public.courses for select using (status = 'live');

-- Admin can do everything.
create policy "admin all genres"  on public.genres  for all using (public.is_admin()) with check (public.is_admin());
create policy "admin all courses" on public.courses for all using (public.is_admin()) with check (public.is_admin());

-- Starting genres.
insert into public.genres (name, sort_order) values
  ('AI', 1), ('Money', 2), ('Work skills', 3), ('Communication', 4),
  ('Digital tools', 5), ('Health basics', 6), ('Home', 7), ('Travel', 8),
  ('Learning skills', 9), ('Life skills', 10)
on conflict (name) do nothing;

-- The five current courses, in review (not live until your team approves).
insert into public.courses (slug, title, genre_id, level, outcome, status) values
 ('gemini-your-day','Your Gemini, Your Day: Get Real Work Done Before Lunch',(select id from public.genres where name='AI'),'Beginner','Write emails, reports and daily plans faster, and check the AI''s work before you use it.','review'),
 ('hello-chatgpt','Hello, ChatGPT: Confident From the First Chat',(select id from public.genres where name='AI'),'Beginner',null,'review'),
 ('connect-claude-work','Connect Claude to Your Work: Gmail, Drive and Sheets in One Sitting',(select id from public.genres where name='Digital tools'),'Beginner',null,'review'),
 ('the-call-that-closes','The Call That Closes: AI Scripts for Sales Conversations',(select id from public.genres where name='Communication'),'Beginner',null,'review'),
 ('cut-subscriptions','Cut the Subscriptions: Five Paid Tools You Can Replace',(select id from public.genres where name='Money'),'Beginner',null,'review')
on conflict (slug) do nothing;

-- New Supabase projects do not grant table access to the API roles by default.
-- Row level security above still decides which rows each role can see or change.
grant select on public.genres, public.courses to anon;
grant select, insert, update, delete on public.genres, public.courses to authenticated;
