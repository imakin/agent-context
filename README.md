# AGENT - Titik Masuk Konteks

Folder ini adalah mini-framework untuk menyimpan konteks kerja agentic AI di dalam
proyek agar dapat dikendalikan, dilacak dengan Git, dan dilanjutkan oleh manusia atau
agent lain tanpa bergantung pada merek AI maupun tool tertentu. Ditulis 21 Agustus 2026 di https://github.com/imakin/agent-context

Folder ini bernama `AGENT`. Di dalam dokumen ini, nama file seperti `STATE.md`
berarti file di folder yang sama. Path `AGENT/...` hanya digunakan bila direktori
kerja adalah root workspace yang berisi folder `AGENT/`.


## Instruksi untuk agent

> Kamu adalah AI agent yang bekerja di project ini. **Baca file ini sampai habis sebelum
> menyentuh kode apa pun.** Dokumen di folder ini adalah catatan konteks bersama
> antar-agent. Jangan mengandalkan memori internal tool sebagai konteks bersama;
> verifikasi catatan dengan kode, Git, konfigurasi, dan hasil test yang tersedia.


## Instruksi untuk manusia

Salin seluruh folder `AGENT/` ke root workspace. Contoh rekomendasi:

```
workspace/
├── AGENT/
└── project-repo/
```

Kemudian baca `PROMPTS.md` dan arahkan agent untuk membaca file ini.


## Bootstrap dan bentuk workspace

Framework ini dapat dipakai pada satu repo, monorepo, atau beberapa repo. Bila
`AGENT/` berada di dalam repo kode, folder ini dilacak oleh repo tersebut. Bila
`AGENT/` menjadi repo konteks privat terpisah, tempatkan sebagai sibling dari repo
kode di dalam workspace. Pilih modelnya saat mulai, lalu tulis lokasi repository yang
relevan di `STATE.md`.

Jika `AGENT/` dimaksudkan sebagai repo terpisah, **manusia** harus
menginisialisasi repository dan mengatur remote-nya saat bootstrap. Agent tidak boleh
menjalankan `git init` atau mengubah konfigurasi remote; bila repository belum ada,
agent harus meminta pengguna melakukannya. Jangan menganggap folder ini sudah menjadi
repo hanya karena ia ada; agent dapat memverifikasi statusnya dengan
`git -C AGENT rev-parse --is-inside-work-tree`.

## Urutan baca

1. **`STATE.md`** - kita sedang di mana, apa pekerjaan yang akan dilakukan, dsb. **Wajib, selalu.**
2. **baca sesuai kebutuhan saja**, jangan diborong:
  - `adr/` - ADR: keputusan teknis + alasannya. Baca sebelum mengubah
     sesuatu yang fundamental (cek dulu apakah sudah pernah diputuskan).
   - `journal/` - log sesi sebelumnya. Baca 1-2 entri terakhir kalau `STATE.md`
     terasa kurang konteks.
   - `PROMPTS.md` - **untuk user, bukan untukmu.** Tidak perlu dibaca agent.

## Perubahan lintas-repo

Kalau satu pekerjaan menyentuh lebih dari satu repo:

1. Sebutkan di `STATE.md` **sebelum** mulai, repo mana saja yang akan berubah.
2. Ikuti kebijakan commit masing-masing repository; buat commit terpisah bila itu
   memang praktik proyek.
3. Catat hash commit yang relevan, perubahan yang belum dicommit, dan ketergantungan
   antar-repo di journal atau `STATE.md`.
4. Kalau pekerjaan lintas-repo berhenti sebelum semuanya selesai, tulis dengan jelas
   bagian yang setengah jadi, dampaknya, dan langkah pemulihannya di `STATE.md`.

## Protokol checkpoint - WAJIB

**Jangan tunda pencatatan sampai akhir sesi.** Sesi dapat berakhir mendadak karena
batas tool, kuota, koneksi, atau interupsi pengguna, bukan karena pekerjaan selesai.
Kalau kamu menunggu akhir, catatan itu tidak akan pernah tertulis.

**Update `STATE.md` setiap kali sampai di checkpoint**, yaitu setiap kali salah satu
dari ini terjadi:

- satu langkah bermakna selesai (bukan tiap edit file),
- kamu menemukan sesuatu yang mengubah rencana,
- kamu menemui jalan buntu,
- kamu akan mulai langkah panjang berikutnya.

Anggap sesimu bisa mati di detik berikutnya. Pertanyaannya selalu: *kalau berhenti
sekarang, apakah agent berikutnya bisa melanjutkan?* Kalau belum, tulis dulu.

## Protokol akhir sesi - WAJIB

1. **Update `STATE.md`** - status tiap repo, apa yang selesai, apa yang setengah jadi,
   langkah berikutnya.
2. **Tambah entri di `journal/`** - file baru dengan nama unik, misalnya
   `YYYY-MM-DD-HHMM-topik.md`. Append-only.
3. **Tulis ADR di `adr/`** kalau ada keputusan yang mahal untuk dibalik.
4. Commit perubahan konteks pada repository yang melacak `AGENT/`, apabila kebijakan
   proyek dan otorisasi agent mengizinkannya.

Prompt siap-tempel untuk memicu protokol ini ada di `PROMPTS.md` (untuk manusia).

## Kejujuran status dan data sensitif

Tulis apa adanya. Kalau test gagal, tulis gagal. Kalau sesuatu dilewati, tulis dilewati
beserta alasannya. Jangan menaruh token, kata sandi, private key, data pribadi, atau
rahasia lain di folder ini. Agent berikutnya akan mempercayai `STATE.md` secara
harfiah - jangan berikan laporan yang terlalu optimistis.
