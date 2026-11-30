-- Staff join with a one-time invite code (no Supabase dashboard step), lost-phone recovery.
-- Run after 005. Also in Supabase: Authentication > Sign In / Providers > Email > turn OFF "Confirm email".

alter table public.staff add column if not exists user_id uuid unique;
alter table public.staff add column if not exists invite_code text;
alter table public.staff add column if not exists invite_expires timestamptz;

-- Bind the owner to the existing login.
update public.staff s set user_id = u.id
from auth.users u where lower(u.email) = lower(s.email) and s.role = 'owner' and s.user_id is null;

-- Access now needs the login that claimed the staff place (not just a matching email).
create or replace function public.has_perm(p text)
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
     and exists (select 1 from public.staff s
       where s.active and s.user_id = auth.uid()
         and (s.role = 'owner' or p = any(s.permissions)));
$$;
create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
     and exists (select 1 from public.staff s where s.active and s.role = 'owner' and s.user_id = auth.uid());
$$;
create or replace function public.my_access()
returns table (email text, name text, role text, permissions text[])
language sql stable security definer set search_path = public as $$
  select s.email, s.name, s.role,
         case when s.role = 'owner'
              then array['library','analytics','coupons','licences','completions','feedback','staff']
              else s.permissions end
  from public.staff s
  where s.active and s.user_id = auth.uid() and coalesce(auth.jwt() ->> 'aal', '') = 'aal2';
$$;

create or replace function public.new_code() returns text language sql volatile as $$
  select upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 10));
$$;

-- Owner (or anyone with 'staff') adds or updates a staff member. Returns an invite code when a sign-up is needed.
create or replace function public.save_staff(p_email text, p_name text, p_perms text[])
returns text language plpgsql security definer set search_path = public as $$
declare v_code text; v_row public.staff;
begin
  if not public.has_perm('staff') then raise exception 'not allowed'; end if;
  p_email := lower(trim(p_email));
  select * into v_row from public.staff where email = p_email;
  if found and v_row.role = 'owner' then raise exception 'owner cannot be changed here'; end if;
  p_perms := array(select x from unnest(p_perms) x where x in ('library','analytics','coupons','licences','completions','feedback'));
  if found then
    update public.staff set name = nullif(trim(p_name),''), permissions = p_perms, active = true where email = p_email;
    if v_row.user_id is not null then return null; end if;
  else
    insert into public.staff(email, name, role, permissions) values (p_email, nullif(trim(p_name),''), 'staff', p_perms);
  end if;
  v_code := public.new_code();
  update public.staff set invite_code = v_code, invite_expires = now() + interval '7 days' where email = p_email;
  return v_code;
end $$;

-- A new staff member claims their place after creating a password. Works before the authenticator is set up.
create or replace function public.claim_staff_invite(p_code text)
returns boolean language plpgsql security definer set search_path = public as $$
declare n int;
begin
  if auth.uid() is null then return false; end if;
  update public.staff set user_id = auth.uid(), invite_code = null, invite_expires = null
   where invite_code = upper(trim(p_code)) and user_id is null and invite_expires > now()
     and lower(email) = lower(coalesce(auth.jwt() ->> 'email', ''));
  get diagnostics n = row_count;
  return n = 1;
end $$;

-- Reset a staff member (forgot password or lost phone): deletes their login and issues a new invite code.
create or replace function public.reset_staff(p_email text)
returns text language plpgsql security definer set search_path = public, auth as $$
declare v_row public.staff; v_code text;
begin
  if not public.has_perm('staff') then raise exception 'not allowed'; end if;
  select * into v_row from public.staff where email = lower(trim(p_email));
  if not found or v_row.role = 'owner' then raise exception 'not found'; end if;
  if v_row.user_id is not null then delete from auth.users where id = v_row.user_id; end if;
  v_code := public.new_code();
  update public.staff set user_id = null, invite_code = v_code, invite_expires = now() + interval '7 days' where email = v_row.email;
  return v_code;
end $$;

create or replace function public.remove_staff(p_email text)
returns void language plpgsql security definer set search_path = public, auth as $$
declare v_row public.staff;
begin
  if not public.has_perm('staff') then raise exception 'not allowed'; end if;
  select * into v_row from public.staff where email = lower(trim(p_email));
  if not found or v_row.role = 'owner' then raise exception 'not found'; end if;
  if v_row.user_id is not null then delete from auth.users where id = v_row.user_id; end if;
  delete from public.staff where email = v_row.email;
end $$;

-- OWNER LOST PHONE: run this in the Supabase SQL Editor (never callable from the website).
-- It removes the owner's authenticators; on next sign-in a new QR code is shown.
create or replace function public.recover_owner_authenticator()
returns int language plpgsql security definer set search_path = public, auth as $$
declare n int;
begin
  delete from auth.mfa_factors where user_id in (select user_id from public.staff where role = 'owner');
  get diagnostics n = row_count;
  return n;
end $$;

revoke all on function public.new_code() from public, anon, authenticated;
revoke all on function public.save_staff(text,text,text[]) from public, anon;
revoke all on function public.claim_staff_invite(text) from public, anon;
revoke all on function public.reset_staff(text) from public, anon;
revoke all on function public.remove_staff(text) from public, anon;
revoke all on function public.recover_owner_authenticator() from public, anon, authenticated;
grant execute on function public.save_staff(text,text,text[]) to authenticated;
grant execute on function public.claim_staff_invite(text) to authenticated;
grant execute on function public.reset_staff(text) to authenticated;
grant execute on function public.remove_staff(text) to authenticated;

-- Staff rows are changed only through the functions above.
drop policy if exists "owner manages staff" on public.staff;
drop policy if exists "staff read self or all" on public.staff;
create policy "staff read" on public.staff for select using (public.has_perm('staff') or user_id = auth.uid());
revoke insert, update, delete on public.staff from authenticated;

create or replace function public.set_staff_active(p_email text, p_active boolean)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.has_perm('staff') then raise exception 'not allowed'; end if;
  update public.staff set active = p_active where email = lower(trim(p_email)) and role <> 'owner';
end $$;
revoke all on function public.set_staff_active(text, boolean) from public, anon;
grant execute on function public.set_staff_active(text, boolean) to authenticated;
