-- GramConnect Market starter database schema for Supabase
-- Run this in Supabase Dashboard > SQL Editor.
-- This schema creates shared products, shops and orders with Row Level Security.
-- It is a starting point, not a complete production commerce/security review.

create table if not exists public.gcm_shops (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  phone text not null,
  village text not null,
  address text,
  upi_id text,
  created_at timestamptz not null default now(),
  unique(owner_id)
);

create table if not exists public.gcm_products (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references auth.users(id) on delete cascade,
  shop_id uuid references public.gcm_shops(id) on delete set null,
  name text not null,
  category text not null,
  price numeric(10,2) not null check (price > 0),
  unit text not null default 'piece',
  description text,
  stock integer not null default 0 check (stock >= 0),
  village text not null,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.gcm_orders (
  id uuid primary key default gen_random_uuid(),
  buyer_id uuid not null references auth.users(id) on delete cascade,
  seller_id uuid not null references auth.users(id) on delete cascade,
  customer_name text not null,
  customer_phone text not null,
  delivery_address text not null,
  fulfilment text not null check (fulfilment in ('delivery','pickup')),
  payment_method text not null check (payment_method in ('COD','UPI')),
  payment_status text not null default 'pending' check (payment_status in ('pending','seller_confirmed','cancelled')),
  order_items jsonb not null,
  total numeric(10,2) not null check (total >= 0),
  created_at timestamptz not null default now()
);

alter table public.gcm_shops enable row level security;
alter table public.gcm_products enable row level security;
alter table public.gcm_orders enable row level security;

-- Shops and active products are visible to everyone.
create policy "shops are public" on public.gcm_shops for select using (true);
create policy "owners create their shop" on public.gcm_shops for insert to authenticated with check (auth.uid() = owner_id);
create policy "owners update their shop" on public.gcm_shops for update to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "owners delete their shop" on public.gcm_shops for delete to authenticated using (auth.uid() = owner_id);

create policy "active products are public" on public.gcm_products for select using (active = true or auth.uid() = seller_id);
create policy "seller creates own products" on public.gcm_products for insert to authenticated with check (auth.uid() = seller_id);
create policy "seller updates own products" on public.gcm_products for update to authenticated using (auth.uid() = seller_id) with check (auth.uid() = seller_id);
create policy "seller deletes own products" on public.gcm_products for delete to authenticated using (auth.uid() = seller_id);

-- Buyers create their own orders. Buyer and seller can read their order.
create policy "buyer creates own order" on public.gcm_orders for insert to authenticated with check (auth.uid() = buyer_id);
create policy "buyer or seller reads order" on public.gcm_orders for select to authenticated using (auth.uid() = buyer_id or auth.uid() = seller_id);
create policy "seller updates order status" on public.gcm_orders for update to authenticated using (auth.uid() = seller_id) with check (auth.uid() = seller_id);

grant select on public.gcm_shops, public.gcm_products to anon, authenticated;
grant insert, update, delete on public.gcm_shops, public.gcm_products to authenticated;
grant select, insert, update on public.gcm_orders to authenticated;
