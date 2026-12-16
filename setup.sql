-- Run once in Supabase SQL Editor.
create table if not exists public.customers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text,
  address text,
  opening_balance numeric(12,2) not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null references public.customers(id) on delete restrict,
  type text not null check (type in ('purchase','payment')),
  amount numeric(12,2) not null check (amount > 0),
  note text,
  created_at timestamptz not null default now()
);
create index if not exists customers_name_idx on public.customers(name);
create index if not exists transactions_customer_idx on public.transactions(customer_id,created_at desc);
alter table public.customers enable row level security;
alter table public.transactions enable row level security;
drop policy if exists "Authenticated users can access customers" on public.customers;
drop policy if exists "Authenticated users can access transactions" on public.transactions;
create policy "Authenticated users can access customers" on public.customers
for all to authenticated using (true) with check (true);
create policy "Authenticated users can access transactions" on public.transactions
for all to authenticated using (true) with check (true);
