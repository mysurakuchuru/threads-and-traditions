-- Threads and Traditions — Supabase schema
-- Run once in the Supabase SQL editor, then fill config.js.

create table if not exists public.products (
  id text primary key,
  name text not null,
  category text not null,
  price numeric not null,
  image text,
  status text not null default 'available'  -- available | out | cleaning
);

create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  product_name text not null,
  customer_name text,
  customer_email text,
  event_date date,
  rental_days int,
  size text,
  shipping_method text,        -- standard | express | overnight
  shipping_fee numeric,
  rental_total numeric,
  total numeric,
  status text not null default 'new',  -- new|confirmed|packed|shipped|delivered|returned|cleaning|ready|cancelled
  tracking_out text,
  tracking_return text,
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.bookings enable row level security;

-- Storefront: anyone can read the catalogue and place a booking.
create policy "public read products" on public.products for select using (true);
create policy "public insert bookings" on public.bookings for insert with check (true);

-- TODO before launch: tighten these. Right now anon can read/update
-- bookings and update products so the ops dashboard works without auth.
-- Replace with authenticated-only policies (Supabase Auth) and add a
-- login to ops.html before taking real customer data.
create policy "anon read bookings (tighten before launch)" on public.bookings for select using (true);
create policy "anon update bookings (tighten before launch)" on public.bookings for update using (true) with check (true);
create policy "anon update products (tighten before launch)" on public.products for update using (true) with check (true);

insert into public.products (id,name,category,price,image,status) values
  ('violet-half-saree-set','Violet Half-Saree Set','Half-Sarees',89,'img-06.jpg','available'),
  ('cream-silk-sherwani','Cream Silk Sherwani','Men',99,'img-07.jpg','available'),
  ('couple-s-celebration-set','Couple''s Celebration Set','Family Matching Sets',149,'img-08.jpg','available'),
  ('navy-bandhgala-jacket-set','Navy Bandhgala Jacket Set','Men',89,'img-09.jpg','available'),
  ('teal-floral-half-saree','Teal Floral Half-Saree','Half-Sarees',79,'img-10.jpg','available'),
  ('olive-gold-border-saree','Olive Gold-Border Saree','Sarees',79,'img-11.jpg','available'),
  ('kids-celebration-set','Kids'' Celebration Set','Kids',35,'img-12.jpg','available'),
  ('scarlet-brocade-kurta','Scarlet Brocade Kurta','Men',49,'img-13.jpg','available'),
  ('mint-blossom-lehenga','Mint Blossom Lehenga','Lehengas',75,'img-14.jpg','available'),
  ('noir-elephant-print-lehenga','Noir Elephant-Print Lehenga','Lehengas',85,'img-15.jpg','available'),
  ('emerald-scarlet-half-saree','Emerald & Scarlet Half-Saree','Half-Sarees',85,'img-17.jpg','available'),
  ('mehndi-gold-half-saree','Mehndi Gold Half-Saree','Half-Sarees',89,'img-18.jpg','available'),
  ('ivory-festive-kurta-set','Ivory Festive Kurta Set','Men',45,'img-19.jpg','available'),
  ('rani-pink-sharara-set','Rani Pink Sharara Set','Sharara Sets',85,'img-20.jpg','available'),
  ('marigold-lace-lehenga','Marigold Lace Lehenga','Lehengas',89,'img-21.jpg','available'),
  ('heritage-silk-saree','Heritage Silk Saree','Sarees',69,'img-22.jpg','available'),
  ('scarlet-sequin-lehenga','Scarlet Sequin Lehenga','Lehengas',95,'img-23.jpg','available'),
  ('paisley-festive-kurta','Paisley Festive Kurta','Men',45,'img-24.jpg','available'),
  ('powder-blue-kurta-set','Powder-Blue Kurta Set','Men',49,'img-25.jpg','available'),
  ('father-son-kurta-set','Father & Son Kurta Set','Family Matching Sets',75,'img-26.jpg','available'),
  ('matching-kurta-duo','Matching Kurta Duo','Family Matching Sets',85,'img-27.jpg','available'),
  ('lavender-blossom-lehenga','Lavender Blossom Lehenga','Lehengas',89,'img-35.jpg','available'),
  ('peacock-garden-half-saree','Peacock Garden Half-Saree','Half-Sarees',89,'img-36.jpg','available'),
  ('olive-festive-kurta-set','Olive Festive Kurta Set','Men',49,'img-37.jpg','available'),
  ('ivory-groom-sherwani-set','Ivory Groom Sherwani Set','Men',109,'img-38.jpg','available'),
  ('peacock-blue-half-saree','Peacock Blue Half-Saree','Half-Sarees',85,'img-39.jpg','available'),
  ('mint-festive-kurta-set','Mint Festive Kurta Set','Men',49,'img-40.jpg','available'),
  ('scarlet-brocade-lehenga','Scarlet Brocade Lehenga','Lehengas',95,'img-41.jpg','available'),
  ('ivory-mustard-half-saree','Ivory Mustard Half-Saree','Half-Sarees',89,'img-42.jpg','available'),
  ('rani-pink-silk-saree','Rani Pink Silk Saree','Sarees',85,'img-43.jpg','available')
on conflict (id) do update set name=excluded.name, category=excluded.category,
  price=excluded.price, image=excluded.image;
