-- ═══════════════════════════════════════════════
-- supabase_schema.sql
-- Ejecutar en Supabase → SQL Editor → New query
-- ═══════════════════════════════════════════════

-- Tabla de productos (catálogo + stock)
create table if not exists products (
  id         uuid    default gen_random_uuid() primary key,
  name       text    not null,
  price      numeric(10,2) not null,
  stock      integer not null default 0,
  emoji      text    default '🍰',
  image_url  text,                          -- ruta a public/images/products/
  created_at timestamptz default now()
);

-- Tabla de ventas (historial)
create table if not exists sales (
  id           uuid    default gen_random_uuid() primary key,
  product_id   uuid    references products(id),
  product_name text    not null,
  quantity     integer not null default 1,
  unit_price   numeric(10,2) not null,
  total        numeric(10,2) not null,
  received     numeric(10,2),               -- dinero recibido del cliente
  change       numeric(10,2),               -- vuelto entregado
  sold_at      timestamptz default now()
);

-- Habilitar actualizaciones en tiempo real
alter table products replica identity full;
alter table sales    replica identity full;

-- Productos de ejemplo (editarlos con precios reales)
insert into products (name, price, stock, emoji) values
  ('Cupcakes Artesanales',  5000,  20, '🧁'),
  ('Torta Personalizada',  50000,   5, '🎂'),
  ('Trufas & Bombones',    15000,  30, '🍫'),
  ('Cheesecake',            8000,  10, '🍰'),
  ('Alfajores Gourmet',     3000,  50, '🍬'),
  ('Gift Box Dulce',       25000,   8, '🎁');
