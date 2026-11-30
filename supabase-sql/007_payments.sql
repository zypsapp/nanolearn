-- Payments with Cashfree. Run after 006.
alter table public.orders add column if not exists learner_phone text;
alter table public.orders drop constraint if exists orders_status_check;
alter table public.orders add constraint orders_status_check check (status in ('pending','paid','refunded','failed'));
alter table public.orders alter column paid_at drop not null;
alter table public.orders alter column paid_at drop default;
alter table public.orders add column if not exists created_at timestamptz not null default now();

-- Used only by the payments function (service key) after Cashfree confirms a payment.
create or replace function public.use_coupon(p_code text)
returns void language sql security definer set search_path = public as $$
  update public.coupons set used_count = used_count + 1 where code = p_code;
$$;
revoke all on function public.use_coupon(text) from public, anon, authenticated;
