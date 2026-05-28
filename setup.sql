-- ============================================================
--  Siddheshwar Automobile — Tractor Parts
--  Paste this in Supabase → SQL Editor → New Query → Run
-- ============================================================

-- Drop and recreate tp_orders for fresh start
drop table if exists tp_orders;
drop table if exists tp_models;

create table tp_models (
  id bigint generated always as identity primary key,
  name text not null,
  model_no text not null unique,
  hp text default '',
  variant text default '',
  part_count integer default 0,
  created_at timestamptz default now()
);

create table tp_orders (
  id bigint generated always as identity primary key,
  name text not null,
  model_id text default null,
  model_name text default '',
  parts jsonb default '[]',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- RLS
alter table tp_models enable row level security;
alter table tp_orders  enable row level security;
create policy "allow all" on tp_models for all using (true) with check (true);
create policy "allow all" on tp_orders  for all using (true) with check (true);

select 'Setup complete! Tables tp_models and tp_orders created.' as result;
