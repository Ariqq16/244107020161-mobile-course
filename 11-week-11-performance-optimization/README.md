# Week 11 - Performance Optimization

Contoh Flutter untuk mempelajari optimasi performa pada daftar katalog besar.

## Optimasi yang dicontohkan

- Lazy loading dengan `ListView.builder`.
- Pagination 24 item saat mendekati akhir daftar.
- Cache halaman di repository untuk menghindari pemrosesan berulang.
- Ekstraksi `CatalogItemTile` dan penggunaan widget `const` untuk bagian statis.
- Cleanup listener dan `ScrollController.dispose()`.

Dataset dibuat lokal agar contoh berjalan offline dan konsisten. Cache merupakan
cache memori untuk data contoh, bukan cache API/disk. Lihat
[docs/performance-findings.md](docs/performance-findings.md) dan
[docs/performance-report.md](docs/performance-report.md) untuk temuan, batasan,
serta prosedur profiling DevTools. Screenshot profil perangkat perlu diambil
ketika menjalankan project sendiri; tidak ada hasil atau gambar pengukuran
buatan di repository ini.

## Menjalankan

```powershell
cd 11-week-11-performance-optimization
flutter pub get
flutter run
```

## Validasi

```powershell
flutter analyze
flutter test
```

Jalankan `flutter run --profile` untuk mengumpulkan metrik Performance dan
Memory yang aktual pada perangkat.
