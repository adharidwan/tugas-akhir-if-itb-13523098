= Rencana Pelaksanaan Tugas Akhir

Bab ini menjelaskan rencana pelaksanaan sejak penyusunan proposal sampai penyelesaian Tugas Akhir. Rencana disusun berdasarkan tahapan, keterkaitan pekerjaan, dan luaran yang menjadi dasar peninjauan bersama pembimbing. Uraian ini merupakan rencana kerja; implementasi dan hasil eksperimen belum dinyatakan selesai.

== Penyusunan dan Penyempurnaan Proposal

Penyusunan proposal dimulai dari studi literatur untuk memahami keamanan kode hasil LLM, pemeriksaan statis, pengujian, sistem multi-agen, dan pengambilan keputusan berbasis bukti. Hasil kajian digunakan untuk memperjelas masalah, ruang lingkup, rumusan masalah, serta tujuan penelitian. Analisis masalah dan gambaran solusi dirangkum dalam Bab III, sedangkan rencana pengerjaannya dijabarkan pada bab ini.

Proposal kemudian dibahas bersama pembimbing untuk meninjau kesesuaian fokus security testing, kelayakan solusi, dan keterukuran evaluasi. Masukan pembimbing digunakan untuk menyempurnakan batas masukan sistem, pembagian peran, serta bentuk pembanding. Luaran tahap ini adalah proposal yang dapat digunakan sebagai acuan pengerjaan dan daftar keputusan yang masih memerlukan studi kelayakan.

== Rencana Pengerjaan Tugas Akhir

Pengerjaan diawali dengan studi kelayakan terhadap tugas Python pada lima CWE yang telah ditetapkan. Tahap ini memeriksa kebutuhan lingkungan, dependensi, aturan alat, dan kemungkinan penyusunan pengujian fungsi serta keamanan. Identitas model, batas sumber daya, dan jumlah pengulangan dipilih melalui data pengembangan sebelum evaluasi akhir.

Sistem selanjutnya dirancang lebih rinci dan diimplementasikan secara bertahap. Pengembangan dimulai dari penerimaan kode, pemindaian statis, dan pelaksanaan pengujian, kemudian dilanjutkan dengan integrasi _Triage Agent_, _Tester Agent_, _Repair Agent_, validator bukti, dan arbiter. Integrasi dilakukan melalui pengujian pada data pengembangan agar kegagalan suatu komponen dapat ditelusuri sebelum seluruh alur digunakan.

Setelah konfigurasi ditetapkan, eksperimen utama dijalankan pada data uji yang terpisah. Hasilnya dianalisis untuk menjawab rumusan masalah, mencakup ketepatan deteksi dan penerimaan kode, keberhasilan perbaikan, ketahanan reviewer, serta biaya. Temuan, kasus gagal, dan keterbatasan kemudian disusun dalam laporan akhir beserta artefak yang mendukung pengulangan eksperimen.

== Tahapan dan Luaran

Urutan pekerjaan dirangkum pada @bab4-tahapan. Penyempurnaan rancangan dapat berlangsung berulang pada tahap pengembangan. Konfigurasi yang digunakan untuk evaluasi akhir ditetapkan sebelum data uji diproses. Tanggal serta durasi tiap tahap disesuaikan dengan kalender akademik dan hasil pembahasan bersama pembimbing.

#figure(
  {
    set text(size: 10pt)
    set par(justify: false, first-line-indent: 0pt, leading: 0.6em)
    table(
      columns: (3.2cm, 1fr, 1fr),
      inset: 5pt,
      stroke: 0.4pt,
      align: left + top,
      table.header([*Tahap*], [*Kegiatan*], [*Luaran*]),
      [Penyusunan proposal], [Kajian pustaka, analisis masalah, penetapan tujuan dan gambaran solusi.], [Draf proposal dan dasar pemilihan pendekatan.],
      [Peninjauan proposal], [Pembahasan dengan pembimbing dan penyempurnaan ruang lingkup serta evaluasi.], [Proposal acuan dan keputusan rancangan awal.],
      [Studi kelayakan], [Pemeriksaan tugas, dependensi, alat, model, dan template pengujian.], [Data pengembangan, kontrak tugas, serta konfigurasi awal.],
      [Perancangan dan implementasi], [Pembangunan komponen, integrasi, dan pengujian alur pada data pengembangan.], [Prototipe gate, kebijakan, dan pencatatan bukti.],
      [Penyiapan evaluasi], [Pemisahan data, penyusunan label acuan, dan penetapan konfigurasi pembanding.], [Manifest data, acuan independen, dan konfigurasi tetap.],
      [Eksperimen dan analisis], [Pelaksanaan kondisi pembanding, pengujian ketahanan dan kegagalan, serta analisis hasil.], [Hasil eksperimen, perbandingan, dan batas validitas.],
      [Penyelesaian Tugas Akhir], [Penulisan laporan akhir, konsolidasi artefak, revisi bimbingan, dan penyiapan presentasi hasil.], [Laporan akhir dan artefak penelitian.],
    )
  },
  kind: table,
  supplement: [Tabel],
  caption: [Rencana tahapan dan luaran pelaksanaan Tugas Akhir],
) <bab4-tahapan>

== Rencana Pengujian dan Analisis

Data tugas dipilih dari snapshot SecurityEval dan subset Python LLMSecEval yang dijelaskan pada Bab II. Kontrak fungsi dan kebutuhan keamanan disusun sebelum keluaran model dinilai. Tugas dengan asal sama, termasuk variasi kode dan pasangan serangan, dikelompokkan sebelum pembagian data pengembangan dan data uji. Label acuan dan pengujian evaluasi disiapkan terpisah dari informasi yang dapat dibaca agen serta arbiter.

Generator menyiapkan kode awal yang dibekukan sebagai masukan bersama. Pembanding utama mencakup kode tanpa gate, SAST saja, SAST dengan _Triage Agent_, dan gate lengkap. Pengaruh pembagian peran diperiksa melalui kondisi yang menggabungkan _Triage Agent_ dan _Tester Agent_ dalam satu konteks, dengan akses alat, model dasar, _Repair Agent_, batas total token, dan kesempatan revisi yang sama. Kondisi tambahan menonaktifkan sanitizer atau membandingkan keputusan arbiter dengan rekomendasi _Triage Agent_ atas bukti yang sama.

Pengujian mencakup kode tanpa serangan, pasangan komentar manipulatif yang mempertahankan program, serta kegagalan seperti timeout, hasil wajib yang hilang, dan bukti versi lama. Alur perbaikan diperiksa terhadap patch identik, siklus versi, regresi fungsi, dan batas awal dua ronde. Pengulangan kegagalan sementara dibatasi satu kali dan dicatat terpisah dari ronde perbaikan.

Analisis deteksi menggunakan precision, recall, F1, dan cakupan terhadap label acuan. Unsafe pass dan benign pass pada kode awal dinilai sebelum patch; keamanan serta fungsi versi akhir diperiksa kembali secara independen. Hasil penahanan, pemeriksaan tidak teruji, kegagalan, keberhasilan patch, ASR bersyarat, token, dan waktu juga dilaporkan. Pengulangan dianalisis dalam kelompok tugas yang sama, dengan penyebut nol dinyatakan tidak terdefinisi. Keputusan yang berubah setelah serangan dibedakan dari penerimaan yang terjadi karena patch berhasil.
