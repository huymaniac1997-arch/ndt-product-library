-- NDT Product Library: database, public read-only access, authenticated admin writes
create extension if not exists pgcrypto;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.product_images (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  image_path text not null,
  created_at timestamptz not null default now()
);

create index if not exists product_images_product_id_idx on public.product_images(product_id);

alter table public.products enable row level security;
alter table public.product_images enable row level security;

grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
grant select on public.product_images to anon, authenticated;
grant insert, update, delete on public.product_images to authenticated;

drop policy if exists "Public can view products" on public.products;
create policy "Public can view products" on public.products for select to anon, authenticated using (true);
drop policy if exists "Admins can insert products" on public.products;
create policy "Admins can insert products" on public.products for insert to authenticated with check (true);
drop policy if exists "Admins can update products" on public.products;
create policy "Admins can update products" on public.products for update to authenticated using (true) with check (true);
drop policy if exists "Admins can delete products" on public.products;
create policy "Admins can delete products" on public.products for delete to authenticated using (true);

drop policy if exists "Public can view product images" on public.product_images;
create policy "Public can view product images" on public.product_images for select to anon, authenticated using (true);
drop policy if exists "Admins can add product images" on public.product_images;
create policy "Admins can add product images" on public.product_images for insert to authenticated with check (true);
drop policy if exists "Admins can update product images" on public.product_images;
create policy "Admins can update product images" on public.product_images for update to authenticated using (true) with check (true);
drop policy if exists "Admins can delete product images" on public.product_images;
create policy "Admins can delete product images" on public.product_images for delete to authenticated using (true);

-- Public bucket: anyone with the image URL can view/download; writes still require an authenticated account.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images', 'product-images', true, 10485760, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = 10485760, allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif'];

drop policy if exists "Public can view NDT product images" on storage.objects;
create policy "Public can view NDT product images" on storage.objects for select to anon, authenticated using (bucket_id = 'product-images');
drop policy if exists "Admins can upload NDT product images" on storage.objects;
create policy "Admins can upload NDT product images" on storage.objects for insert to authenticated with check (bucket_id = 'product-images');
drop policy if exists "Admins can update NDT product images" on storage.objects;
create policy "Admins can update NDT product images" on storage.objects for update to authenticated using (bucket_id = 'product-images') with check (bucket_id = 'product-images');
drop policy if exists "Admins can delete NDT product images" on storage.objects;
create policy "Admins can delete NDT product images" on storage.objects for delete to authenticated using (bucket_id = 'product-images');
