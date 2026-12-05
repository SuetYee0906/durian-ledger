aDDIN//

create table if not exists exports (id text primary key, val jsonb);
alter table exports enable row level security;
do $$ begin
  if not exists (select 1 from pg_policies where tablename='exports' and policyname='anon all exports') then
    create policy "anon all exports" on exports for all to anon using (true) with check (true);
  end if;
end $$;

-- Unified table structure: each row = {id: primary key, val: JSONB data payload}
create table if not exists settings   (id text primary key, val jsonb);
create table if not exists purchases  (id text primary key, val jsonb);
create table if not exists sales      (id text primary key, val jsonb);
create table if not exists expenses   (id text primary key, val jsonb);
create table if not exists attendance (id text primary key, val jsonb);
create table if not exists advances   (id text primary key, val jsonb);
create table if not exists payroll    (id text primary key, val jsonb);
create table if not exists staff      (id text primary key, val jsonb);

-- Enable anonymous read/write access (for internal tools; paired with PIN-based permissions within the app. For production, switching to Supabase Auth is recommended.)
alter table settings   enable row level security;
alter table purchases  enable row level security;
alter table sales      enable row level security;
alter table expenses   enable row level security;
alter table attendance enable row level security;
alter table advances   enable row level security;
alter table payroll    enable row level security;
alter table staff      enable row level security;

create policy "anon all settings"   on settings   for all to anon using (true) with check (true);
create policy "anon all purchases"  on purchases  for all to anon using (true) with check (true);
create policy "anon all sales"      on sales      for all to anon using (true) with check (true);
create policy "anon all expenses"   on expenses   for all to anon using (true) with check (true);
create policy "anon all attendance" on attendance for all to anon using (true) with check (true);
create policy "anon all advances"   on advances   for all to anon using (true) with check (true);
create policy "anon all payroll"    on payroll    for all to anon using (true) with check (true);
create policy "anon all staff"      on staff      for all to anon using (true) with check (true);