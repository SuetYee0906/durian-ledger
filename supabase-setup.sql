-- 小榴莲记账 · 建表 SQL
-- 在 Supabase 左侧 SQL Editor 粘贴全部内容，点 Run 一次即可

-- 统一表结构：每行 = {id 主键, val JSONB 数据本体}
create table if not exists settings   (id text primary key, val jsonb);
create table if not exists purchases  (id text primary key, val jsonb);
create table if not exists sales      (id text primary key, val jsonb);
create table if not exists expenses   (id text primary key, val jsonb);
create table if not exists attendance (id text primary key, val jsonb);
create table if not exists advances   (id text primary key, val jsonb);
create table if not exists payroll    (id text primary key, val jsonb);
create table if not exists staff      (id text primary key, val jsonb);

-- 开放 anon 读写（档口内部工具，配合 App 内 PIN 权限；生产版建议换 Supabase Auth）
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
