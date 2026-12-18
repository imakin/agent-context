# agent-context - Titik Masuk Konteks

Folder ini adalah mini-framework untuk menyimpan konteks kerja agentic AI di dalam
proyek agar dapat dikendalikan, dilacak dengan Git, dan dilanjutkan oleh manusia atau
agent lain tanpa bergantung pada merek AI maupun tool tertentu. Ditulis 21 Agustus 2026 di https://github.com/imakin/agent-context

Folder ini bernama `agent-context`. Di dalam dokumen ini, nama file seperti `STATE.md`
berarti file di folder yang sama. Path `agent-context/...` hanya digunakan bila direktori
kerja adalah root workspace yang berisi folder `agent-context`.


## Instruksi untuk agent

> Kamu adalah AI agent yang bekerja di project ini. **Baca file ini sampai habis sebelum
> menyentuh kode apa pun.** Dokumen di folder ini adalah catatan konteks bersama
> antar-agent. Jangan mengandalkan memori internal tool sebagai konteks bersama;
> verifikasi catatan dengan kode, Git, konfigurasi, dan hasil test yang tersedia.


## Instruksi untuk manusia

Salin seluruh folder `agent-context` ke root workspace. Contoh rekomendasi:

```
workspace/
├── agent-context
└── project-repo/
```

Kemudian baca `PROMPTS.md` dan arahkan agent untuk membaca file ini. Pada sesi pertama,
agent akan meminta Anda mengonfirmasi aturan agent (lihat *Aturan agent*).


## Bootstrap dan bentuk workspace

Framework ini dapat dipakai pada satu repo, monorepo, atau beberapa repo. Bila
`agent-context` berada di dalam repo kode, folder ini dilacak oleh repo tersebut. Bila
`agent-context` menjadi repo konteks privat terpisah, tempatkan sebagai sibling dari repo
kode di dalam workspace. Pilih modelnya saat mulai, lalu tulis lokasi repository yang
relevan di `STATE.md`.

Jika `agent-context` dimaksudkan sebagai repo terpisah, **manusia** harus
menginisialisasi repository dan mengatur remote-nya saat bootstrap. Agent tidak boleh
menjalankan `git init` atau mengubah konfigurasi remote; bila repository belum ada,
agent harus meminta pengguna melakukannya. Jangan menganggap folder ini sudah menjadi
repo hanya karena ia ada; agent dapat memverifikasi statusnya dengan
`git -C agent-context rev-parse --is-inside-work-tree`.

## Aturan agent

Bagian *Aturan agent* di `STATE.md` mencatat aturan yang sudah dikonfirmasi pengguna
untuk proyek ini. Semua agent mengikutinya. Framework mengusulkan dua aturan, keduanya
direkomendasikan "ya":

1. **Larang `git push`?** Agent tidak pernah push di repository mana pun; pengguna yang
   melakukan push.
2. **Larang `mv`/`rm` di luar `coord/`?** Agent tidak memindah atau menghapus file (`mv`,
   `rm`, atau padanannya seperti `git mv`, `git rm`, `git clean`) di mana pun di dalam
   workspace kecuali di `coord/`. Sebagai gantinya, agent memberikan perintah yang sudah
   diverifikasi dan siap-tempel untuk dijalankan pengguna.

Bila suatu aturan belum punya jawaban tercatat (mis. saat bootstrap), minta pengguna
mengonfirmasinya di awal sesi dengan rekomendasi "ya", lalu catat jawabannya di
`STATE.md`. Selama pengguna belum menjawab, ikuti pilihan yang direkomendasikan. Agent
berikutnya mengikuti jawaban yang tercatat tanpa bertanya lagi. Aturan lain yang khusus
untuk proyek dapat ditambahkan di bagian yang sama.

## Urutan baca

1. **`STATE.md`** - kita sedang di mana, apa pekerjaan yang akan dilakukan, dsb. **Wajib, selalu.**
2. **Baca sesuai kebutuhan saja**, jangan diborong:
   - File yang ditautkan dari `STATE.md` - baca yang relevan dengan tugas saat ini.
   - `adr/` - ADR: keputusan teknis + alasannya. Baca sebelum mengubah
     sesuatu yang fundamental (cek dulu apakah sudah pernah diputuskan).
   - `journal/` - log sesi sebelumnya. Baca 1-2 entri terakhir kalau `STATE.md`
     terasa kurang konteks.
   - `history/` - rencana, desain, dan penjelasan usang yang dipindahkan dari `STATE.md`
     atau file lain. **Normalnya tidak dibaca**; buka hanya bila tugas benar-benar perlu
     tahu bagaimana sesuatu dulunya.
   - `COORDINATION.md` - aturan untuk koordinator dan sub-agent-nya. Baca hanya bila
     sesi ini punya satu agent yang mengoordinasikan agent lain.
   - `coord/` - file koordinasi sementara (isinya tidak dilacak Git). Baca hanya file
     yang ditunjuk oleh brief atau tugasmu.
   - `PROMPTS.md` - **untuk user, bukan untukmu.** Tidak perlu dibaca agent.

## Menjaga STATE.md tetap ringkas - WAJIB

Setiap agent membaca `STATE.md` sampai habis di awal setiap sesi, jadi setiap barisnya
dibayar ulang di setiap sesi berikutnya. Jaga isinya tetap berupa potret singkat kondisi
*saat ini*, bukan riwayat dan bukan manual.

- **Simpan hanya yang dibutuhkan agent berikutnya untuk melanjutkan:** posisi terkini,
  apa yang sedang dikerjakan, hambatan, jalan buntu yang jangan diulang, dan langkah
  berikutnya. Satu baris per item bila memungkinkan.
- **Tautkan detail, jangan dituliskan di sini.** Keputusan beserta alasannya masuk ke
  `adr/`, apa yang terjadi selama sesi masuk ke `journal/`, dan hal lain yang layak
  disimpan (catatan setup, runbook, temuan, dsb.) masuk ke file tersendiri di folder ini.
  `STATE.md` cukup berisi ringkasan satu baris beserta path-nya, mis.
  `Migrasi auth berhenti di langkah 3 - lihat journal/2026-08-21-1430-auth.md`.
- **Tulis ulang, jangan menambah di bawah.** Setiap update mengganti yang sudah tidak
  benar. Hapus item yang sudah selesai; journal sudah mencatat apa yang dikerjakan.
- **Ganti konten yang direvisi; jangan simpan versi usangnya.** Bila rencana, desain, atau
  penjelasan di `STATE.md` direvisi, ganti teks lamanya dengan deskripsi singkat versi
  terkini. Jangan simpan teks usang "sebagai sejarah". Bila sejarahnya memang layak
  disimpan, pindahkan ke `history/` dan tinggalkan paling banyak satu baris penunjuk. Hal
  yang sama berlaku untuk dokumen hidup lain di folder ini.
- **`STATE.md` adalah indeks, bukan gudang.** Di proyek besar, folder ini bisa berisi
  banyak ADR, entri journal, dan file lain; tidak ada agent yang membaca semuanya. Agent
  membaca `STATE.md`, lalu hanya membuka file yang relevan dengan tugasnya, jadi
  `STATE.md` harus menunjuk ke file-file itu. Bila suatu bagian terus membesar, pindahkan
  detailnya ke file lain dan tinggalkan satu baris penunjuk.

## Perubahan lintas-repo

Kalau satu pekerjaan menyentuh lebih dari satu repo:

1. Sebutkan di `STATE.md` **sebelum** mulai, repo mana saja yang akan berubah.
2. Ikuti kebijakan commit masing-masing repository; buat commit terpisah bila itu
   memang praktik proyek.
3. Catat hash commit yang relevan, perubahan yang belum dicommit, dan ketergantungan
   antar-repo di journal atau `STATE.md`.
4. Kalau pekerjaan lintas-repo berhenti sebelum semuanya selesai, tulis dengan jelas
   bagian yang setengah jadi, dampaknya, dan langkah pemulihannya di `STATE.md`.

## Koordinator dan sub-agent

Bila satu agent mengoordinasikan agent lain, kedua pihak mengikuti `COORDINATION.md`.
Singkatnya: hanya koordinator yang menulis `STATE.md` dan catatan konteks lainnya.
Sub-agent yang bekerja dari brief koordinator **tidak** menjalankan protokol checkpoint
dan protokol akhir sesi di bawah; ia melapor kembali ke koordinator.

## Protokol checkpoint - WAJIB

**Jangan tunda pencatatan sampai akhir sesi.** Sesi dapat berakhir mendadak karena
batas tool, kuota, koneksi, atau interupsi pengguna, bukan karena pekerjaan selesai.
Kalau kamu menunggu akhir, catatan itu tidak akan pernah tertulis.

**Update `STATE.md` setiap kali sampai di checkpoint**, dengan menulis ulang isinya
sebagai potret ringkas (lihat di atas), yaitu setiap kali salah satu dari ini terjadi:

- satu langkah bermakna selesai (bukan tiap edit file),
- kamu menemukan sesuatu yang mengubah rencana,
- kamu menemui jalan buntu,
- kamu akan mulai langkah panjang berikutnya.

Anggap sesimu bisa mati di detik berikutnya. Pertanyaannya selalu: *kalau berhenti
sekarang, apakah agent berikutnya bisa melanjutkan?* Kalau belum, tulis dulu.

## Protokol akhir sesi - WAJIB

1. **Update `STATE.md`** - status tiap repo, apa yang setengah jadi, dan langkah
   berikutnya. Hapus item yang sudah selesai; catat di entri journal saja.
2. **Tambah entri di `journal/`** - file baru dengan nama unik, misalnya
   `YYYY-MM-DD-HHMM-topik.md`. Append-only.
3. **Tulis ADR di `adr/`** kalau ada keputusan yang mahal untuk dibalik.
4. Commit perubahan konteks pada repository yang melacak `agent-context`, apabila
   kebijakan proyek dan otorisasi agent mengizinkannya.

Prompt siap-tempel untuk memicu protokol ini ada di `PROMPTS.md` (untuk manusia).

## Kejujuran status dan data sensitif

Tulis apa adanya. Kalau test gagal, tulis gagal. Kalau sesuatu dilewati, tulis dilewati
beserta alasannya. Jangan menaruh token, kata sandi, private key, data pribadi, atau
rahasia lain di folder ini. Agent berikutnya akan mempercayai `STATE.md` secara
harfiah - jangan berikan laporan yang terlalu optimistis.
