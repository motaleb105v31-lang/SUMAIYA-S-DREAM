-- SUMAYA'S DREAM: Supabase SQL setup
-- Supabase Dashboard > SQL Editor > New query > paste all > Run

create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text default '',
  price integer not null check (price > 0),
  image_url text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text not null,
  address text not null,
  note text default '',
  items jsonb not null,
  subtotal integer not null check (subtotal >= 0),
  delivery_charge integer not null default 130 check (delivery_charge = 130),
  total integer not null,
  status text not null default 'pending'
    check (status in ('pending','confirmed','shipped','delivered','cancelled')),
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;

create or replace function public.is_store_admin()
returns boolean language sql stable security definer
set search_path = public
as $$
  select exists(select 1 from public.admin_users where user_id = auth.uid());
$$;

drop policy if exists "Public can read active products" on public.products;
create policy "Public can read active products" on public.products
for select to anon, authenticated using (is_active = true or public.is_store_admin());

drop policy if exists "Admins manage products" on public.products;
create policy "Admins manage products" on public.products
for all to authenticated using (public.is_store_admin())
with check (public.is_store_admin());

drop policy if exists "Customers can submit orders" on public.orders;
create policy "Customers can submit orders" on public.orders
for insert to anon, authenticated
with check (
  char_length(customer_name) between 2 and 80
  and phone ~ '^01[3-9][0-9]{8}$'
  and char_length(address) between 5 and 400
  and delivery_charge = 130
  and total = subtotal + delivery_charge
  and status = 'pending'
);

drop policy if exists "Admins can read orders" on public.orders;
create policy "Admins can read orders" on public.orders
for select to authenticated using (public.is_store_admin());

drop policy if exists "Admins can update orders" on public.orders;
create policy "Admins can update orders" on public.orders
for update to authenticated using (public.is_store_admin())
with check (public.is_store_admin());

drop policy if exists "Admins can read own admin record" on public.admin_users;
create policy "Admins can read own admin record" on public.admin_users
for select to authenticated using (user_id = auth.uid());

-- Product image storage bucket
insert into storage.buckets (id, name, public)
values ('product-images', 'product-images', true)
on conflict (id) do nothing;

drop policy if exists "Anyone can view product images" on storage.objects;
create policy "Anyone can view product images" on storage.objects
for select to anon, authenticated
using (bucket_id = 'product-images');

drop policy if exists "Admins upload product images" on storage.objects;
create policy "Admins upload product images" on storage.objects
for insert to authenticated
with check (bucket_id = 'product-images' and public.is_store_admin());

drop policy if exists "Admins update product images" on storage.objects;
create policy "Admins update product images" on storage.objects
for update to authenticated
using (bucket_id = 'product-images' and public.is_store_admin())
with check (bucket_id = 'product-images' and public.is_store_admin());

drop policy if exists "Admins delete product images" on storage.objects;
create policy "Admins delete product images" on storage.objects
for delete to authenticated
using (bucket_id = 'product-images' and public.is_store_admin());

-- নিরাপত্তা: Supabase Auth-এ আগে আপনার নিজের email/password account তৈরি করুন।
-- তারপর নিচের query-তে নিজের email বসিয়ে একবার Run করুন।
-- INSERT INTO public.admin_users(user_id)
-- SELECT id FROM auth.users WHERE email = 'YOUR-ADMIN-EMAIL';
