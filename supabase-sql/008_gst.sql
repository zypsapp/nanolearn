-- GST split on orders. Run after 007.
alter table public.orders add column if not exists base_amount numeric(10,2);
alter table public.orders add column if not exists gst_amount numeric(10,2);
