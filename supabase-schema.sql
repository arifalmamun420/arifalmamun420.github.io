-- Run this entire script in Supabase SQL Editor for your own project.
create extension if not exists pgcrypto;
create table if not exists public.visitor_events(id uuid primary key default gen_random_uuid(),visitor_id text not null,page_path text,created_at timestamptz not null default now());
create table if not exists public.service_requests(id uuid primary key default gen_random_uuid(),customer_name text not null,customer_contact text not null,service_name text not null,details text not null,created_at timestamptz not null default now());
create table if not exists public.gallery_videos(id uuid primary key default gen_random_uuid(),title text not null,url text not null,created_at timestamptz not null default now());
create table if not exists public.portfolio_projects(id uuid primary key default gen_random_uuid(),title text not null,description text,technologies text,created_at timestamptz not null default now());
alter table public.visitor_events enable row level security; alter table public.service_requests enable row level security; alter table public.gallery_videos enable row level security; alter table public.portfolio_projects enable row level security;
drop policy if exists "public can log visits" on public.visitor_events; create policy "public can log visits" on public.visitor_events for insert to anon,authenticated with check (true);
drop policy if exists "owner reads visits" on public.visitor_events; create policy "owner reads visits" on public.visitor_events for select to authenticated using (true);
drop policy if exists "public submits service requests" on public.service_requests; create policy "public submits service requests" on public.service_requests for insert to anon,authenticated with check (true);
drop policy if exists "owner manages service requests" on public.service_requests; create policy "owner manages service requests" on public.service_requests for all to authenticated using (true) with check (true);
drop policy if exists "public reads videos" on public.gallery_videos; create policy "public reads videos" on public.gallery_videos for select to anon,authenticated using (true);
drop policy if exists "owner manages videos" on public.gallery_videos; create policy "owner manages videos" on public.gallery_videos for all to authenticated using (true) with check (true);
drop policy if exists "public reads projects" on public.portfolio_projects; create policy "public reads projects" on public.portfolio_projects for select to anon,authenticated using (true);
drop policy if exists "owner manages projects" on public.portfolio_projects; create policy "owner manages projects" on public.portfolio_projects for all to authenticated using (true) with check (true);
insert into storage.buckets(id,name,public) values('portfolio-media','portfolio-media',true) on conflict(id) do update set public=true;
drop policy if exists "public reads portfolio media" on storage.objects; create policy "public reads portfolio media" on storage.objects for select to anon,authenticated using(bucket_id='portfolio-media');
drop policy if exists "authenticated uploads portfolio media" on storage.objects; create policy "authenticated uploads portfolio media" on storage.objects for insert to authenticated with check(bucket_id='portfolio-media');
drop policy if exists "authenticated updates portfolio media" on storage.objects; create policy "authenticated updates portfolio media" on storage.objects for update to authenticated using(bucket_id='portfolio-media') with check(bucket_id='portfolio-media');
drop policy if exists "authenticated deletes portfolio media" on storage.objects; create policy "authenticated deletes portfolio media" on storage.objects for delete to authenticated using(bucket_id='portfolio-media');
-- IMPORTANT: After running SQL, Supabase Dashboard > Authentication > Users > Add user.
-- Create only the owner's account. Keep public sign-ups disabled.
