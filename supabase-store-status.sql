-- ============================================================
-- RAMI - STATUS BUKA / TUTUP TOKO (STOREFRONT)
-- ============================================================
-- Jalankan file ini SATU KALI di Supabase Dashboard > SQL Editor
-- agar admin bisa membuka/menutup pemesanan di web awal (index.html).

begin;

alter table public.settings
    add column if not exists is_open boolean not null default true,
    add column if not exists closed_message text not null default 'Maaf, saat ini Rami Coffee & Eatery sedang tutup sementara dan belum menerima pesanan online.';

commit;

-- Verifikasi kolom status toko.
select id, store_name, is_open, closed_message
from public.settings
where id = 1;
