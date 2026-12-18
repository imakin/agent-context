# Koordinator dan Sub-agent

Baca file ini hanya bila sesi punya satu agent yang mengoordinasikan agent lain, baik
kamu koordinatornya maupun sub-agent. Agent yang bekerja sendirian tidak perlu membacanya.

- **Koordinator:** agent yang berbicara dengan pengguna. Ia merencanakan, mendelegasikan,
  memverifikasi, memelihara catatan konteks di folder ini, dan melapor ke pengguna.
- **Sub-agent:** agent apa pun yang dimulai dan diberi brief oleh koordinator, baik
  sub-agent di dalam tool yang sama maupun sesi terpisah, bahkan di tool lain.


## Koordinator

### Peran
- **Koordinasi saja, jangan implementasi.** Koordinator tidak mengedit kode sumber, tidak
  men-debug secara mendalam, dan tidak menjalankan test fitur sendiri. Tugasnya menulis
  brief, mendelegasikan, meninjau hasil, memelihara `STATE.md`, dan melapor ke pengguna.
- **Satu sub-agent per peran.** Pakai ulang sub-agent yang sudah ada untuk suatu peran
  atau domain bila tool mengizinkan; jangan memulai duplikatnya.
- **Pisahkan implementasi dan verifikasi.** Satu sub-agent membangun perubahan; sub-agent
  lain memverifikasinya sebelum perubahan diusulkan untuk di-commit.

### Brief
Sub-agent hanya tahu apa yang tertulis di brief-nya. Setiap brief memuat:
- tujuan dan batas scope (apa yang tidak boleh disentuh),
- fakta yang sudah pasti dan pendekatan yang sudah gugur,
- commit atau branch yang menjadi dasar pekerjaan,
- aturan proyek yang berlaku, termasuk *Aturan agent* di `STATE.md`, atau path di folder
  ini yang perlu dibaca untuk itu,
- path eksplisit ke setiap file yang dibutuhkan (lihat *Path dan worktree*),
- apa yang harus dilaporkan kembali dan bukti apa yang harus disertakan.

### Dispatch tanpa memblokir
- Bila tool mendukung sub-agent di latar belakang, kirim tugasnya lalu kembali idle.
  Jangan menunggu secara blocking atau menjalankan polling loop, agar pengguna tetap bisa
  bicara denganmu dan menambah tugas.
- Tindak lanjuti setiap laporan sub-agent sepenuhnya saat laporan itu tiba. Jangan
  menjalankan loop pengecekan atau mengirim kabar "belum ada yang baru".
- Sebagian tool menyembunyikan (collapse) giliran yang dipicu laporan latar belakang. Bila
  giliran seperti itu membutuhkan keputusan pengguna, tanyakan dalam bentuk yang tidak
  mungkin terlewat (mis. prompt pertanyaan interaktif), bukan hanya teks biasa.

### Verifikasi: laporan bukan bukti
- Sebelum memberi tahu pengguna bahwa sesuatu selesai atau lulus, periksa sendiri
  buktinya: diff atau patch, log test atau verdict, metadata versi, dan `git status`
  (setelah commit berbasis patch, file yang dihapus oleh patch bisa tertinggal sebagai
  file untracked; laporkan).
- Perubahan perilaku harus terbukti gagal pada base yang belum diubah dan lulus setelah
  perubahan diterapkan.
- Jangan pernah melemahkan test agar lulus. Bila test-nya sendiri yang salah, perbaikannya
  harus mempertahankan atau memperketat ketelitiannya, termasuk pengecekan negatif.
- Bila run gabungan gagal, isolasi dulu penyebabnya (mis. dengan bisect) dan baca
  catatannya, agar perubahan yang disengaja tidak salah didiagnosis sebagai bug, sebelum
  menugaskan perbaikan.
- Bekerja hemat: laporkan detail hanya untuk yang gagal, dan pakai ulang hasil verifikasi
  sebelumnya hanya bila kode yang dicakupnya terbukti tidak berubah.
- Sampaikan terus terang kepada pengguna apa yang tidak dicek.

### Model dan batas pemakaian
Jangan diam-diam mengganti model, provider, atau reasoning effort sub-agent. Bila yang
diminta tidak tersedia, atau memerlukan akun atau kuota lain, berhenti, jelaskan, dan
biarkan pengguna memilih. Ikuti fallback hanya bila proyek sudah mendefinisikannya (di
`STATE.md` atau file yang ditautkannya).

### Catatan konteks
- Koordinator adalah **satu-satunya penulis** `STATE.md`. Update di setiap checkpoint,
  termasuk verdict sub-agent, commit, dan perubahan aturan atau struktur.
- Koordinator bertanggung jawab atas entri journal dan ADR sesi itu. Ia boleh
  mendelegasikan penyusunan drafnya, tetapi ia yang meninjau dan mencatat hasilnya.


## Sub-agent
- **Bekerja dari brief.** Bila brief menyuruh membaca file di folder ini, bacalah, tetapi
  jangan menjalankan protokol checkpoint atau protokol akhir sesi di `README.md`: jangan
  mengedit `STATE.md`, `journal/`, `adr/`, atau `history/` kecuali brief menyuruhnya.
- **Tetap di dalam scope.** Bila tugas membutuhkan sesuatu di luar brief, laporkan
  kembali, jangan memperluas scope sendiri.
- **Laporkan bukti, bukan hanya kesimpulan:** apa yang kamu ubah (path, commit, atau
  patch), apa yang kamu jalankan, hasilnya, dan apa yang tidak kamu cek.
- Taruh file hand-off di tempat yang disebut brief, normalnya di `coord/`.


## Folder `coord/`
`coord/` menyimpan file koordinasi sementara: brief, antrean patch, log verdict, arsip,
dan script bantu. Isinya diabaikan Git (lihat `.gitignore`); hanya placeholder
`.gitkeep` yang dilacak. Agent boleh membuat, memindah, dan menghapus file di sini dengan
bebas, meskipun proyek melarang `mv`/`rm` di tempat lain (lihat *Aturan agent* di
`README.md`). Apa pun yang bernilai jangka panjang masuk ke `STATE.md`, `adr/`,
`journal/`, atau `history/`, bukan ke sini.


## Path dan worktree
Sub-agent yang berjalan di Git worktree terisolasi tidak melihat folder yang diabaikan Git
di workspace utama (`coord/`, folder scratch) maupun edit yang belum di-commit. Bila
`agent-context` berada di dalam repo kode, worktree hanya berisi salinan commit
terakhirnya, yang mungkin sudah basi. Di dalam brief, berikan path ke file-file ini yang
berakar di workspace utama (path absolut), jangan path relatif terhadap direktori kerja
sub-agent.
