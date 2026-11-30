-- Run AFTER you have signed in once with your authenticator app code.
-- From then on, admin changes need a session that passed the two-factor code (aal2).
create or replace function public.is_admin()
returns boolean
language sql stable security definer
set search_path = public
as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
     and exists (
       select 1 from public.admins
       where lower(email) = lower(coalesce(auth.jwt() ->> 'email', ''))
     );
$$;
