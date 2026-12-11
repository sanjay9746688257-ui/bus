create table if not exists public.buses (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 name text not null,
 registration_number text not null default '',
 active boolean not null default true,
 created_at timestamptz not null default now()
);
create table if not exists public.daily_accounts (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 bus_id uuid not null references public.buses(id) on delete restrict,
 account_date date not null,
 diesel numeric(12,2) not null default 0 check(diesel>=0),
 conductor_salary numeric(12,2) not null default 0 check(conductor_salary>=0),
 driver_salary numeric(12,2) not null default 0 check(driver_salary>=0),
 bata numeric(12,2) not null default 0 check(bata>=0),
 petty_cash numeric(12,2) not null default 0 check(petty_cash>=0),
 other_expenses numeric(12,2) not null default 0 check(other_expenses>=0),
 other_description text not null default '',
 total_collection numeric(12,2) not null default 0 check(total_collection>=0),
 remarks text not null default '',
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(owner_id,bus_id,account_date)
);
create index if not exists daily_accounts_owner_date_idx on public.daily_accounts(owner_id,account_date);
alter table public.buses enable row level security;
alter table public.daily_accounts enable row level security;
create policy "owner buses only" on public.buses for all
 using(auth.uid()=owner_id) with check(auth.uid()=owner_id);
create policy "owner daily accounts only" on public.daily_accounts for all
 using(auth.uid()=owner_id) with check(auth.uid()=owner_id and exists(
  select 1 from public.buses b where b.id=bus_id and b.owner_id=auth.uid()
 ));
