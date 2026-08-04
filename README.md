[README_rental-mobil-uts.md](https://github.com/user-attachments/files/30693233/README_rental-mobil-uts.md)
# 🚗 Rental Mobil — Aplikasi Katalog Sewa Mobil (Flutter)

Aplikasi Flutter untuk menampilkan katalog mobil yang bisa disewa, lengkap dengan spesifikasi, harga sewa per hari, dan status ketersediaan. Dibuat sebagai proyek Ujian Tengah Semester (UTS).

## ✨ Fitur

- Daftar mobil yang tersedia untuk disewa (gambar, nama, rating)
- Info status ketersediaan (**Available** / **Rented**) dengan indikator warna
- Spesifikasi tiap mobil: kapasitas penumpang, transmisi, jenis bahan bakar
- Harga sewa per hari
- Tombol **Rent Now** dengan konfirmasi via snackbar (hanya aktif untuk mobil yang tersedia)
- Efek hover/animasi scale pada kartu mobil saat kursor diarahkan (untuk platform desktop/web)

## 🛠️ Tech Stack

- **Flutter** (Dart), Material 3
- State management sederhana dengan `StatefulWidget` + `setState`
- `AnimationController` untuk efek hover pada kartu mobil
- Mendukung build ke **Android, iOS, Web, Windows, Linux, macOS**

## 📁 Struktur Proyek

```
lib/
└── main.dart      # seluruh logic aplikasi: model Car, HomePage, dan CarCard
```

> Catatan: saat ini seluruh kode masih berada dalam satu file `main.dart` (model `Car`, halaman utama, dan widget kartu mobil). Struktur ini bisa dipecah lebih lanjut menjadi folder `models/`, `pages/`, dan `widgets/` untuk skalabilitas.

## 🚀 Cara Menjalankan

### 1. Clone repo

```bash
git clone https://github.com/Muthiahrmh/flutter_application_uts.git
cd flutter_application_uts
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Jalankan aplikasi

```bash
flutter run
```

Pilih device/emulator yang tersedia (Android, iOS, Chrome, dll.) saat diminta.

## 👩‍💻 Dibuat oleh

**Muthiah Rahma Pasaribu**
D-IV Teknik Informatika, Politeknik Negeri Lhokseumawe
