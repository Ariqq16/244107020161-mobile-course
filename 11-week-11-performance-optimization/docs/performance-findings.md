# Temuan Performa

## Baseline

Project minggu ke-11 sebelumnya hanya berisi direktori kosong, sehingga baseline
DevTools dari aplikasi lama tidak tersedia untuk dibandingkan. Pemeriksaan kode
awal juga tidak memungkinkan karena belum ada layar atau alur aplikasi.

## Temuan pada implementasi awal

Temuan berikut diturunkan dari kebutuhan aplikasi katalog yang menampilkan banyak
item; bukan klaim hasil rekaman DevTools:

1. Membuat seluruh widget item sekaligus berpotensi menambah biaya build dan
   layout ketika jumlah data bertambah.
2. Mengirim semua item dalam satu permintaan tidak membatasi pekerjaan per
   interaksi dan dapat menambah penggunaan memori.
3. Mengambil halaman yang sama berulang kali membuang waktu dan alokasi apabila
   hasilnya tidak disimpan.

## Perubahan yang diterapkan

- `ListView.builder` membangun item sesuai viewport.
- Pagination memuat 24 item per halaman saat pengguna mendekati akhir daftar.
- `CatalogRepository` menyimpan halaman yang telah dimuat dalam cache memori dan
  mengembalikan objek halaman yang sama untuk permintaan berulang.
- Widget item dipisahkan ke `CatalogItemTile`; elemen statis menggunakan
  constructor `const`.
- Controller scroll dilepas dan di-dispose saat layar ditutup.

## Batasan

Data katalog dibuat lokal untuk membuat contoh deterministik dan dapat dijalankan
tanpa API. Ini bukan pengukuran request jaringan atau cache disk. Tidak ada
gambar jarak jauh pada katalog, jadi optimasi decode/cache gambar tidak relevan
untuk implementasi ini.
