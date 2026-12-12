# Portofolio Kontribusi Proyek Akhir Sistem Operasi

## Identitas Mahasiswa
- **Nama:** Andhika Galang Adisaputro
- **NIM:** 2510512080
- **Kelas / Kelompok:** PBI — Kelompok 04 (Topik 5A)
- **Program Studi:** S1 Sistem Informasi, Fakultas Ilmu Komputer, UPN "Veteran" Jakarta
- **Repository Utama:** https://github.com/by-dhikagalng/Proyek-SO-5A
- **Commit Acuan Kode Final:** `8a667f1`

## Peran dan Kontribusi Teknis
1. **Koordinator Repository & Integrasi Git:** Menginisialisasi struktur direktori repository utama (`scripts/`, `config/`, `data/`, `output/`, `restore_test/`, `logs/`, `docs/`, `tests/`, dan `evidence/`), mengatur konfigurasi `core.autocrlf input` untuk kompatibilitas *line ending* Windows–Linux, meninjau Pull Request seluruh anggota, menyelesaikan *merge conflict*, serta menggabungkan seluruh fitur ke branch `main`.
2. **Pengembangan Modul Validasi (`scripts/validate.sh`):** Membangun modul pemeriksaan awal direktori sumber (kelengkapan parameter, keberadaan folder, dan isi berkas) menggunakan perintah `find` dengan pengecualian file tersembunyi `.gitkeep`, lengkap dengan pengujian skenario positif (`data/dokumen`, `exit 0`) dan negatif (`data/kosong`, `exit 2`) yang didokumentasikan pada `tests/validasi.md`.
3. **Pengujian Proteksi Akses Non-Root (`config/permissions.md` & `evidence/permission-nonroot.txt`):** Berkolaborasi merancang dan menguji aturan hak akses *least privilege* pada sistem berkas Linux *native* (`/tmp/uji_backup_so`) menggunakan grup `backupgrp`, mode `750` (`output/`, `logs/`), dan `640` (`activity.log`) dengan akun berwenang `dikawsl_ubuntu` (`exit 0`) melawan akun di luar grup `user_uji` (`Permission denied`, `exit 1`).
4. **Penyusunan Dokumentasi & Presentasi:** Menyusun bagian Pendahuluan, implementasi `validate.sh`, analisis Sistem Berkas & I/O, proteksi non-root, Evaluasi & Penutup pada Laporan Utama, serta mengoordinasikan finalisasi laporan dan materi presentasi.

## Ringkasan Konsep Sistem Operasi yang Diterapkan
- **Sistem Berkas dan I/O:** Memanfaatkan hierarki direktori Linux dari akar (`/`), *path* relatif dan absolut, pembacaan *metadata* berkas/direktori, serta penyaringan *hidden file* (`.gitkeep`) sebagai proteksi input sebelum operasi I/O pengarsipan dan kompresi berjalan.
- **Proteksi Akses (User, Group, & Permission):** Menerapkan prinsip *least privilege* menggunakan akun non-root dan grup khusus `backupgrp` pada sistem berkas Linux *native* agar direktori cadangan dan log aktivitas terlindungi dari pengguna yang tidak berwenang.

## Bukti Pekerjaan di Repository
- `scripts/validate.sh`
- `tests/validasi.md`
- `config/permissions.md`
- `evidence/permission-nonroot.txt`
