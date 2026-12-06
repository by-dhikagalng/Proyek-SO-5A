# Integrasi Sistem dan Analisis Sistem Operasi

Ignatius Gavrilla Reda (2510512020), Anggota 5, Kelompok 04. Topik 5A, Otomatisasi Backup dan Pemulihan Data.

## Implementasi dan pengujian integrasi

Menu pada `scripts/main.sh` menerima pilihan melalui `read` setiap kali perulangan berjalan. Pilihan 1 menjalankan validasi direktori `data/dokumen`. Pilihan 2 membuat arsip `.tar.gz` dan checksum SHA-256 di `output/`. Pilihan 3 meminta path arsip untuk diperiksa. Pilihan 4 menggunakan path tersebut untuk memulihkan arsip ke `restore_test/`. Setelah setiap operasi, menu ditampilkan kembali hingga pengguna memilih Keluar.

Fungsi `run_script` memanggil modul melalui Bash dan menyimpan exit status dari perintah terakhir. Operasi backup dan restore berjalan dengan penguncian `flock`. Untuk modul yang dijalankan, fungsi menulis waktu, nama script, dan exit status ke `logs/activity.log` melalui `tee -a`. Status per modul membantu melacak sumber masalah ketika satu tahap gagal tetapi menu masih dapat digunakan. Jika lock sedang dipakai, fungsi mencatat pesan penolakan dan mengembalikan status 75.

Pada uji awal, backup menghasilkan arsip, tetapi verifikasi mengembalikan status 4 karena file checksum belum dibuat. Pada percobaan restore dengan checksum manual, Bash membaca penanda blok Markdown di `restore.sh` dan mengembalikan status 127. Perbaikan menambahkan pembuatan checksum ke `backup.sh` dan menghapus kedua penanda tersebut dari `restore.sh`.

Uji end-to-end setelah perbaikan dilakukan di Ubuntu WSL menggunakan data dummy `data/dokumen`. Validasi, backup, verifikasi, dan restore dijalankan lewat satu sesi `main.sh`. Keempat modul tercatat dengan status 0 dan pemeriksaan `sha256sum -c` menghasilkan `OK`. Perintah `diff -r data/dokumen restore_test/dokumen` tidak menampilkan perbedaan dan mengembalikan status 0. Hasil tersebut menunjukkan bahwa isi direktori yang dipulihkan cocok dengan sumber pada skenario uji ini. [Transkrip uji integrasi](../evidence/e2e-integration-test.txt)

### Uji ulang manual

Pada 6 Desember 2026, alur end-to-end dijalankan ulang secara manual melalui menu `main.sh` di Ubuntu WSL. Ketiga tangkapan layar berasal dari satu sesi uji ulang pada pukul 20.40 sampai 20.43 WIB. Transkrip pada bagian sebelumnya berasal dari sesi pengujian yang terpisah.

![Menu validasi dan backup menampilkan status 0 serta path arsip dan checksum](../evidence/e2e-manual/01-validasi-dan-backup.png)

*Gambar 1. Validasi direktori sumber dan pembuatan arsip beserta checksum SHA-256 pada uji ulang manual.*

![Verifikasi checksum arsip berhasil dan hasil restore tersimpan di restore_test](../evidence/e2e-manual/02-verifikasi-dan-restore.png)

*Gambar 2. Verifikasi checksum dan pemulihan arsip yang sama ke direktori restore_test pada uji ulang manual.*

![Diff tidak menampilkan perbedaan dan log mencatat status 0 untuk keempat modul](../evidence/e2e-manual/03-diff-dan-log.png)

*Gambar 3. Hasil perbandingan direktori sumber dan hasil restore serta log empat modul pada uji ulang manual. Perintah diff mengembalikan status 0.*


## Manajemen proses dan penjadwalan CPU

`main.sh` berjalan sebagai proses Bash yang memanggil modul sebagai proses anak. Menu menunggu proses anak selesai sebelum menerima pilihan berikutnya. Pada tahap backup, `tar -czf` membaca data dari sistem berkas dan menjalankan kompresi. Setelah arsip selesai, `sha256sum` membacanya untuk menghasilkan checksum. Kernel Linux menentukan kapan proses yang siap mendapat waktu CPU. Waktu aktual backup mencakup waktu komputasi serta waktu yang berlalu saat proses menunggu CPU atau operasi I/O. Uji ini tidak mencatat jejak penjadwalan per proses. [Dokumentasi penjadwal Linux](https://www.kernel.org/doc/html/latest/scheduler/sched-eevdf.html)

## Sinkronisasi dan risiko deadlock

Backup dan restore menggunakan satu lock eksklusif pada `/tmp/proyek-so-5a.lock`. Opsi `-n` membuat permintaan lock segera gagal saat lock sedang dipakai. Opsi `-E 75` menetapkan status khusus untuk konflik tersebut. Pada uji kontribusi sebelumnya, backup kedua ditolak ketika lock aktif dan berhasil dengan status 0 setelah lock dilepas. Penguncian melindungi operasi yang melewati menu karena kedua operasi tersebut mengikuti mekanisme lock yang sama. [Kode integrasi](https://github.com/by-dhikagalng/Proyek-SO-5A/commit/fe9f70c) dan [manual flock](https://man7.org/linux/man-pages/man1/flock.1.html)

Jalur backup dan restore memakai satu lock sehingga tidak membentuk siklus tunggu antarkunci. Operasi kedua ditolak tanpa menunggu, dan lock dilepas ketika deskriptor yang menahannya ditutup setelah perintah selesai. Kesimpulan ini terbatas pada mekanisme penguncian backup dan restore di menu.

## Analisis penggunaan CPU dan memori

| Ukuran data | Waktu aktual | Penggunaan CPU | Max RSS (kbytes pada output) | Exit status |
| --- | ---: | ---: | ---: | ---: |
| 10 MiB | 1,20 detik | 117% | 8852 | 0 |
| 50 MiB | 2,57 detik | 122% | 8724 | 0 |

Sumber pengukuran adalah [uji 10 MiB](../evidence/load-test-10mb.txt) dan [uji 50 MiB](../evidence/load-test-50mb.txt) dari commit `01fbe09`. Kedua pengukuran menjalankan `backup.sh` sebelum perbaikan di atas. Dengan data 50 MiB, waktu aktual bertambah 1,37 detik dan persentase CPU naik 5 poin. Persentase CPU pada GNU `time` adalah jumlah waktu CPU mode pengguna dan kernel dibagi waktu aktual. Nilai di atas 100% menunjukkan bahwa waktu CPU yang tercatat melebihi waktu aktual. Max RSS menyatakan puncak memori yang menetap di RAM selama proses diukur. [Manual GNU time](https://man7.org/linux/man-pages/man1/time.1.html)

Max RSS pada percobaan 50 MiB lebih rendah 128 kbytes. Karena setiap ukuran hanya diuji sekali, selisih tersebut belum cukup untuk menyimpulkan tren penggunaan memori. Pengukuran ini juga belum mencakup biaya pembuatan checksum otomatis yang ditambahkan pada perbaikan integrasi.
