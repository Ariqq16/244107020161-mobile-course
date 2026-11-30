# Laporan Optimasi Performa

## Ringkasan

Contoh katalog menerapkan lazy loading, pagination, cache halaman di memori,
widget item terpisah, dan pengelolaan lifecycle `ScrollController`.

## Baseline dan hasil pengukuran

| Metrik | Sebelum | Sesudah |
| --- | --- | --- |
| Frame time rata-rata | Belum direkam pada perangkat | Belum direkam pada perangkat |
| Frame jank | Belum direkam pada perangkat | Belum direkam pada perangkat |
| Penggunaan memori | Belum direkam pada perangkat | Belum direkam pada perangkat |

Folder kerja tidak menyediakan implementasi awal maupun rekaman DevTools.
Metrik perangkat tidak diada-adakan; ambil data menggunakan langkah di bawah
sebelum mengisi nilai numerik.

## Optimasi dan alasan

1. **`ListView.builder`** — membangun baris sesuai viewport, bukan seluruh daftar.
2. **Pagination** — membatasi pemuatan menjadi 24 item per halaman dan mencegah
   permintaan paralel duplikat.
3. **Cache repository** — menghindari pemrosesan halaman lokal yang sama berulang.
4. **Widget item terpisah dan `const`** — membatasi subtree yang perlu dibangun
   ulang dan mempertahankan konfigurasi statis.
5. **Dispose controller** — melepaskan listener saat layar tidak lagi digunakan.

Data bersumber dari repository lokal sebagai fixture demonstrasi. Cache hanya
berada di memori; aplikasi ini tidak mengklaim sebagai implementasi cache
offline jaringan atau stale-while-revalidate.

## Prosedur verifikasi DevTools

1. Jalankan `flutter run --profile` pada emulator/perangkat.
2. Di DevTools Performance, rekam skenario yang sama: buka katalog, gulir cepat
   melewati beberapa halaman, tarik untuk memuat ulang.
3. Catat frame time dan jumlah frame yang melewati budget 16,67 ms; simpan
   screenshot sebagai `screenshots/before-profile.png` dan
   `screenshots/after-profile.png` untuk implementasi sebelum/sesudah yang
   benar-benar diukur.
4. Di tab Memory, catat heap saat daftar dibuka, lalu setelah beberapa kali
   navigasi/refresh. Bandingkan snapshot untuk memastikan controller/listener
   tidak menumpuk.
5. Isi tabel hasil di atas dari hasil perangkat yang sama dan mode profile.

Angka hasil pengujian fungsional tersedia melalui `flutter test`; pengujian
tersebut tidak menggantikan profiling frame/memori pada perangkat.

## Trade-off dan refleksi

- Pagination mengurangi item yang dibangun sekaligus, tetapi memerlukan state
  halaman dan indikator pemuatan.
- Cache mempercepat pembacaan halaman yang sudah dimuat, tetapi menggunakan
  memori dan belum memiliki kebijakan kedaluwarsa karena data contoh tidak
  berubah.
- Optimasi dipilih berdasarkan pola kerja daftar, bukan mengklaim bottleneck
  tertentu sebelum profiling. Pada aplikasi produksi, ukur dahulu dan tambahkan
  cache jaringan/gambar hanya jika kebutuhan dan data profil mendukungnya.
