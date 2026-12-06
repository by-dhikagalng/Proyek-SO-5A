# Konfigurasi Proteksi User, Group, dan Permission

## 1. Struktur User & Group
- **Group Khusus (`backupgrp`):** Mengelompokkan akun non-root yang berhak mengelola proses backup dan membaca catatan aktivitas sistem.
- **User Berwenang (`dikawsl_ubuntu`):** Akun non-root operator utama yang tergabung dalam `backupgrp`.
- **User Non-Berwenang (`user_uji`):** Akun non-root di luar `backupgrp` yang merepresentasikan pengguna lain pada sistem.

## 2. Matriks Hak Akses (Permission)
| Target Direktori / Berkas | Ownership (`owner:group`) | Mode | Hak Akses |
|---|---|---|---|
| Direktori kerja utama | `dikawsl_ubuntu:backupgrp` | `755` (`drwxr-xr-x`) | Owner penuh; group & user lain hanya baca/lintas direktori. |
| Direktori `output/` & `logs/` | `dikawsl_ubuntu:backupgrp` | `750` (`drwxr-x---`) | Owner penuh; anggota `backupgrp` baca/lintas; `others` diblokir total. |
| Berkas `logs/activity.log` | `dikawsl_ubuntu:backupgrp` | `640` (`-rw-r-----`) | Owner baca/tulis; anggota `backupgrp` hanya baca; `others` diblokir total. |
| Berkas script (`scripts/*.sh`) | `dikawsl_ubuntu:backupgrp` | `755` (`-rwxr-xr-x`) | Dapat dieksekusi oleh operator yang memiliki akses direktori kerja. |

## 3. Prinsip Least Privilege
Pengujian dijalankan menggunakan akun non-root pada sistem berkas Linux native untuk memastikan pembatasan akses berjalan sesuai mekanisme kernel Linux tanpa bergantung pada hak akses `root`. Bukti eksekusi tersedia pada `evidence/permission-nonroot.txt`.
