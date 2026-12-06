# Modul 14 - Firebase Firestore

Aplikasi Flutter ini menambahkan dokumen ke koleksi `users` dan menampilkan perubahan secara real-time.

## Konfigurasi Firebase

1. Buka terminal pada folder project ini.
2. Pastikan FlutterFire CLI sudah terpasang dan login ke Firebase.
3. Jalankan `flutterfire configure`, lalu pilih Firebase project dan platform yang dipakai. Perintah ini akan mengganti `lib/firebase_options.dart` dengan konfigurasi project Anda.
4. Aktifkan Cloud Firestore pada Firebase Console.
5. Jalankan `flutter pub get`, lalu `flutter run`.

Data yang disimpan pada koleksi `users` berisi `name`, `description`, dan `createdAt`. Atur Firestore Security Rules sesuai kebutuhan project sebelum digunakan oleh pengguna lain.
