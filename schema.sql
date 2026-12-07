-- Run this in Supabase SQL Editor.
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
create table if not exists public.site_content (
  key text primary key,
  value text not null default ''
);
create table if not exists public.portfolio_items (
  id bigint generated always as identity primary key,
  title text not null default 'Portfolio work',
  image_url text not null,
  published boolean not null default true,
  sort_order bigint not null default 0,
  created_at timestamptz not null default now()
);
alter table public.admin_users enable row level security;
alter table public.site_content enable row level security;
alter table public.portfolio_items enable row level security;

-- Public visitors can read website content and published portfolio items.
create policy "public can read content" on public.site_content for select using (true);
create policy "public can read published portfolio" on public.portfolio_items for select using (published = true);

-- Only the user explicitly inserted into admin_users can manage content.
create policy "owner can read own admin row" on public.admin_users for select to authenticated using (auth.uid() = user_id);
create policy "owner can manage content" on public.site_content for all to authenticated
using (exists(select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists(select 1 from public.admin_users a where a.user_id = auth.uid()));
create policy "owner can manage portfolio" on public.portfolio_items for all to authenticated
using (exists(select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists(select 1 from public.admin_users a where a.user_id = auth.uid()));

insert into public.site_content(key,value) values
('about_title','Ideas shaped with purpose.'),
('about_text','Welcome to Giripura artz. Add your story and creative journey here.'),
('contact_email','')
on conflict (key) do nothing;

-- Storage bucket for portfolio images.
insert into storage.buckets (id,name,public) values ('portfolio','portfolio',true)
on conflict (id) do nothing;
create policy "public can view portfolio images" on storage.objects for select using (bucket_id = 'portfolio');
create policy "owner can upload portfolio images" on storage.objects for insert to authenticated
with check (bucket_id = 'portfolio' and exists(select 1 from public.admin_users a where a.user_id = auth.uid()));
create policy "owner can update portfolio images" on storage.objects for update to authenticated
using (bucket_id = 'portfolio' and exists(select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (bucket_id = 'portfolio' and exists(select 1 from public.admin_users a where a.user_id = auth.uid()));
create policy "owner can delete portfolio images" on storage.objects for delete to authenticated
using (bucket_id = 'portfolio' and exists(select 1 from public.admin_users a where a.user_id = auth.uid()));
