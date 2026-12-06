# Progres Anggota 5

## Tahap 2, langkah 1. Sinkronisasi branch

- Checkout Ubuntu WSL: `~/Proyek-SO-5A`.
- Branch kerja: `fitur-e2e-evidence`, berangkat dari `main` dan `origin/main` di `df2740c`.
- Perubahan tim setelah acuan `f1e4cb9`: PR #11 menambah dokumentasi dan bukti Docker read-only.

## Tahap 2, langkah 2. Audit main.sh

| Indikator | Bukti kode | Temuan |
| --- | --- | --- |
| Variabel | 6, 15, 26, 29, 54 | Path log dan lock, nama modul, status, dan pilihan disimpan dalam variabel. |
| Percabangan | 18 s.d. 38, 56 s.d. 78 | Kondisi membedakan modul, status lock, dan pilihan menu. |
| Perulangan | 45 s.d. 79 | Menu berulang sampai pilihan keluar atau masukan berakhir. |
| Validasi input | 54 s.d. 77 | Menu menangani pilihan di luar 1 s.d. 5. Validasi direktori dan arsip dikerjakan modul terkait. |
| Error handling | 3, 18 s.d. 34, 75 s.d. 77 | Kegagalan pindah direktori, modul kosong, konflik lock, dan pilihan salah ditangani. |
| Exit status | 28 s.d. 41 | Status modul ditangkap dan dikembalikan oleh fungsi. Menu tetap dapat dipakai setelah kegagalan modul. |
| Log | 6 s.d. 10, 32, 40, 72, 76 | Aktivitas dicatat ke `logs/activity.log`. Konflik lock dicatat dengan pesan dan fungsi mengembalikan 75. |

`bash -n` lulus untuk `main.sh`. Uji dasar memvalidasi sumber dan membuat arsip dengan status 0, lalu verifikasi gagal dengan status 4 karena checksum belum dibuat. Restore gagal dengan status 127 saat diuji dengan checksum yang dibuat manual. Penanda Markdown di awal dan akhir `restore.sh` terbaca sebagai bagian dari script Bash, meski lolos `bash -n`.

## Tahap 2, langkah 3. Uji end-to-end

- `backup.sh` sekarang menghasilkan checksum SHA-256 di samping arsip. Uji kegagalan checksum mengembalikan status 3 dan membersihkan arsip serta checksum parsial.
- Penanda blok Markdown di awal dan akhir `restore.sh` dihapus agar isi file dijalankan sebagai script Bash.
- Uji memakai data dummy `data/dokumen` dalam salinan sementara di Ubuntu WSL. Keempat operasi dijalankan lewat menu `main.sh` pada satu sesi.
- Validasi, backup, verifikasi, dan restore masing-masing tercatat dengan exit status 0. `sha256sum -c` menampilkan `OK`. `diff -r data/dokumen restore_test/dokumen` kosong dan berstatus 0.
- Pemeriksaan sintaks Bash seluruh modul dan `git diff --check` lulus.

## Tahap 2, langkah 4. Bukti dan publikasi

- Transkrip terminal disimpan di [evidence/e2e-integration-test.txt](evidence/e2e-integration-test.txt).
- Aturan lama `evidence/*.txt` mengabaikan transkrip baru. Saat staging manual, gunakan `git add -f evidence/e2e-integration-test.txt`.
- Staging, commit, push, dan PR dikerjakan manual oleh Reda.

## Tahap 4. Kontribusi laporan utama

Draf [Integrasi Sistem dan Analisis Sistem Operasi](docs/integrasi-dan-teori-so-anggota-5.md) mencakup implementasi, log, E2E, manajemen proses, penjadwalan, sinkronisasi, deadlock, serta benchmark CPU dan memori. Angka benchmark dicek kembali terhadap bukti asli. Draf siap dikompilasi oleh Andhika ke laporan kelompok.

## Tahap 5. Fork dan portofolio pribadi

Menunggu PR tahap 1 sampai 4 masuk ke `main` dan Andhika membagikan hash final sesuai handover. Setelah itu, Reda dapat menyinkronkan fork, melengkapi `PORTOFOLIO.md` dengan hash E2E, dan mengirim tautan fork untuk CP-4.
