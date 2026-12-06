# Proyek-SO-5A
Proyek Akhir Matakuliah Sistem Operasi Kelompok 4 Tema 5A - Otomasi Backup &amp; Pemulihan Data Linux
## Pengujian Docker Bind Mount Read-Only

Pengujian isolasi read-only dilakukan menggunakan image `alpine:3.20` dengan mekanisme bind mount menggunakan opsi `readonly`.

- **Uji Baca:** Container berhasil membaca file `laporan.txt` dengan exit status 0.
- **Uji Tulis:** Container tidak dapat mengubah file karena bind mount menggunakan mode read-only. Pengujian menghasilkan exit status non-zero.
- **Integritas Host:** Checksum SHA-256 sebelum dan sesudah pengujian tetap identik, sehingga isi file pada host tidak mengalami perubahan.
- **Bukti Pengujian:** Dokumentasi lengkap hasil pengujian dapat dilihat pada `evidence/docker-readonly.txt`.
