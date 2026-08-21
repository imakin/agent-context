# Prompt Siap-Tempel

> File ini untuk **manusia**, bukan untuk agent. Isinya kalimat yang tinggal disalin
> agar agent membaca dan memelihara folder `AGENT/` dengan benar.

## Kenapa masih perlu prompt?

README adalah titik masuk framework. Prompt tetap diperlukan karena agent tidak selalu
membaca dokumen proyek secara otomatis, konteks dapat terlupakan dalam sesi panjang,
dan pencatatan mudah terlewat tanpa permintaan eksplisit.

Prompt di bawah menutup ketiga celah itu. Hanya no. 1 dan no. 2 yang dipakai
sehari-hari; sisanya situasional.

---

## 1. Mulai sesi

Satu-satunya prompt pembuka, dipakai untuk semua kondisi - sesi baru maupun
melanjutkan agent lain. Agent menentukan sendiri yang mana dari `STATE.md`.

```
Baca AGENT/README.md, AGENT/STATE.md, dan 1-2 entri terbaru di AGENT/journal/
sebelum melakukan apa pun, lalu ikuti aturan di dalamnya.

Kamu kemungkinan melanjutkan pekerjaan agent lain. Jangan mulai dari nol, dan
jangan ulangi pendekatan yang sudah tercatat gagal di journal. Kalau dokumen dan
kode bertentangan, laporkan ke saya dulu sebelum mengubah apa pun.

Sebelum mulai, ringkas dalam 3 kalimat: kita di mana, apa yang menggantung, dan
apa langkah berikutnya.

Sesi ini bisa terputus sewaktu-waktu karena kuota. Update STATE.md di tiap
checkpoint, jangan tunggu akhir sesi.
```

Bagian "ringkas 3 kalimat" bukan basa-basi - itu bukti dokumennya benar-benar dibaca,
bukan sekadar diklaim terbaca. **Kalau ringkasannya meleset, hentikan dan suruh baca
ulang sebelum ada kode yang tersentuh.**

## 2. Checkpoint (di tengah sesi)

Saat satu langkah selesai, atau saat Anda merasa kuota mulai menipis:

```
Checkpoint: update AGENT/STATE.md sekarang sesuai kondisi terkini.
```

Ini yang paling sering Anda pakai. Murah, dan menyelamatkan sesi yang mati mendadak.

## 3. Tutup sesi

```
Tutup sesi sesuai protokol di AGENT/README.md: update STATE.md, tulis entri
journal baru, tambah ADR kalau ada keputusan penting, lalu commit perubahan konteks
bila kebijakan proyek dan otorisasi mengizinkan.
```

## 4. Audit berkala (sesekali, mis. tiap beberapa sesi)

```
Audit folder AGENT: bandingkan isi dokumen dengan kode, status/riwayat Git,
konfigurasi, dan hasil verifikasi yang tersedia. Laporkan apa yang sudah basi, apa
yang hilang, dan apa yang berlebihan. Jangan perbaiki dulu - tunggu persetujuan saya.
```

Ini penahan pembusukan dokumen. Tanpa audit, `AGENT/` perlahan berisi hal yang
tidak lagi benar, dan itu lebih berbahaya daripada tidak ada dokumen sama sekali.
