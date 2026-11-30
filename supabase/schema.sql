-- weLabPDS shared tables. Run in Supabase SQL Editor after creating the project.
create table if not exists public.lab_tables (
  lab_no int primary key check (lab_no between 1 and 7),
  table_id text not null,
  definitions jsonb not null default '[]'::jsonb,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);
create table if not exists public.lab_cells (
  lab_no int not null check (lab_no between 1 and 7),
  table_id text not null,
  row_no int not null,
  col_no int not null,
  cell_value text not null default '',
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now(),
  primary key (lab_no, table_id, row_no, col_no)
);
create table if not exists public.lab_metadata (
  lab_no int primary key check (lab_no between 1 and 7),
  title text not null,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);
alter table public.lab_tables enable row level security;
alter table public.lab_cells enable row level security;
alter table public.lab_metadata enable row level security;
drop policy if exists "Group members can view lab tables" on public.lab_tables;
create policy "Group members can view lab tables" on public.lab_tables for select to authenticated using (true);
drop policy if exists "Group members can edit lab tables" on public.lab_tables;
create policy "Group members can edit lab tables" on public.lab_tables for all to authenticated using (true) with check (true);
drop policy if exists "Group members can view lab cells" on public.lab_cells;
create policy "Group members can view lab cells" on public.lab_cells for select to authenticated using (true);
drop policy if exists "Group members can edit lab cells" on public.lab_cells;
create policy "Group members can edit lab cells" on public.lab_cells for all to authenticated using (true) with check (true);
drop policy if exists "Group members can view lab metadata" on public.lab_metadata;
create policy "Group members can view lab metadata" on public.lab_metadata for select to authenticated using (true);
drop policy if exists "Group members can edit lab metadata" on public.lab_metadata;
create policy "Group members can edit lab metadata" on public.lab_metadata for all to authenticated using (true) with check (true);

-- Private images; only signed-in users can see shared uploads.
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('lab-uploads','lab-uploads',false,10485760,array['image/png','image/jpeg','image/webp','image/gif'])
on conflict (id) do update set public=false;
drop policy if exists "Group members can view lab images" on storage.objects;
create policy "Group members can view lab images" on storage.objects for select to authenticated using (bucket_id='lab-uploads');
drop policy if exists "Group members can upload lab images" on storage.objects;
create policy "Group members can upload lab images" on storage.objects for insert to authenticated with check (bucket_id='lab-uploads');
drop policy if exists "Group members can update lab images" on storage.objects;
create policy "Group members can update lab images" on storage.objects for update to authenticated using (bucket_id='lab-uploads') with check (bucket_id='lab-uploads');

-- Enable realtime updates for collaborative table cells and table layouts.
do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename='lab_cells') then
    alter publication supabase_realtime add table public.lab_cells;
  end if;
  if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename='lab_tables') then
    alter publication supabase_realtime add table public.lab_tables;
  end if;
end $$;
