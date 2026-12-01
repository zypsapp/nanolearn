-- Referral programme. Run after 011.
-- Every buyer gets a personal referral code. A new buyer who uses it gets a discount on that purchase.
-- After the friend pays, the referrer gets a one-time coupon for their next course. No cap: 5 friends = 5 coupons.

create table if not exists public.settings (
  key text primary key,
  value text not null
);
alter table public.settings enable row level security;
insert into public.settings(key, value) values ('referral_new_percent','20'), ('referral_reward_percent','20')
on conflict (key) do nothing;
drop policy if exists "settings staff" on public.settings;
create policy "settings staff" on public.settings for all using (public.has_perm('coupons')) with check (public.has_perm('coupons'));
grant select, update on public.settings to authenticated;

create table if not exists public.referral_codes (
  code text primary key,
  user_id uuid unique,
  email text not null unique,
  created_at timestamptz not null default now()
);
alter table public.referral_codes enable row level security;
drop policy if exists "own referral code" on public.referral_codes;
drop policy if exists "staff referral codes" on public.referral_codes;
create policy "own referral code" on public.referral_codes for select using (user_id = auth.uid());
create policy "staff referral codes" on public.referral_codes for select using (public.has_perm('coupons'));
grant select on public.referral_codes to authenticated;

alter table public.orders add column if not exists referral_code text;
alter table public.coupons add column if not exists from_order text;

-- A buyer's code, created the first time they ask for it. Only people who have bought a course get one.
create or replace function public.my_referral_code()
returns text language plpgsql security definer set search_path = public as $$
declare v text; v_email text;
begin
  if auth.uid() is null then return null; end if;
  if not exists (select 1 from public.orders where user_id = auth.uid() and status = 'paid') then return null; end if;
  select code into v from public.referral_codes where user_id = auth.uid();
  if v is not null then return v; end if;
  v_email := lower(coalesce(auth.jwt() ->> 'email',''));
  loop
    v := 'NL-' || upper(substr(replace(gen_random_uuid()::text,'-',''),1,6));
    exit when not exists (select 1 from public.referral_codes where code = v) and not exists (select 1 from public.coupons where code = v);
  end loop;
  insert into public.referral_codes(code, user_id, email) values (v, auth.uid(), v_email)
  on conflict (email) do update set user_id = excluded.user_id returning code into v;
  return v;
end $$;
revoke all on function public.my_referral_code() from public, anon;
grant execute on function public.my_referral_code() to authenticated;

-- Reward coupons the signed-in learner has earned.
create or replace function public.my_coupons()
returns table (code text, percent_off int, used boolean, expires_on date)
language sql stable security definer set search_path = public as $$
  select c.code, c.percent_off, c.used_count >= c.max_uses, c.expires_on
  from public.coupons c
  where c.kind = 'referral' and c.active
    and lower(c.owner_email) = lower(coalesce(auth.jwt() ->> 'email',''))
  order by c.created_at desc;
$$;
grant execute on function public.my_coupons() to authenticated;

-- Number of friends who bought with the learner's code.
create or replace function public.my_referral_count()
returns int language sql stable security definer set search_path = public as $$
  select count(*)::int from public.orders o join public.referral_codes r on r.code = o.referral_code
  where r.user_id = auth.uid() and o.status = 'paid';
$$;
grant execute on function public.my_referral_count() to authenticated;

-- Public: the current referral percentages, to show on My courses.
create or replace function public.referral_terms()
returns json language sql stable security definer set search_path = public as $$
  select json_build_object(
    'new_percent', (select value::int from public.settings where key = 'referral_new_percent'),
    'reward_percent', (select value::int from public.settings where key = 'referral_reward_percent'));
$$;
grant execute on function public.referral_terms() to anon, authenticated;
