= ANALISIS MASALAH DAN RANCANGAN SOLUSI

== Analisis Masalah

Analisis statis dan pengujian aplikasi dapat membahas operasi API yang sama dalam kondisi berbeda. Misalnya, dugaan akses tanpa izin belum terjawab jika pengujian hanya mencakup pemilik dokumen. Bukti bertentangan jika penilaian dan hasil uji mengarah pada kesimpulan berbeda untuk kondisi dan versi aplikasi yang sama.

Sistem perlu menentukan siapa yang melengkapi bukti dan kapan temuan cukup kuat untuk mendasari perubahan kode. Perbaikan yang menolak semua permintaan dapat mencegah akses tanpa izin sekaligus menghalangi pemilik. Karena itu, setiap versi hasil perbaikan perlu menjalani uji keamanan dan fungsi sebelum diterima.

== Analisis Alternatif Solusi

Penelitian ini menggunakan tiga konfigurasi pembanding. Kondisi tanpa pemeriksaan menunjukkan akibat menerima semua aplikasi. SAST mendeteksi pola kelemahan dalam kode. Penambahan _Triage Agent_ memungkinkan penelaahan konteks setiap peringatan. Ketiga konfigurasi tersebut belum menggunakan hasil eksekusi aplikasi untuk menentukan penerimaan.

Penulis memisahkan triase dan penyusunan kasus uji agar agen lain dapat memeriksa dugaan awal. Untuk menilai pengaruh pemisahan ini, penulis juga menguji satu agen yang menjalankan kedua tugas dengan alat dan anggaran token yang sama. Lampiran A merinci perbandingan.

== Deskripsi Umum Solusi

Pengguna menyerahkan proyek aplikasi _backend_ hasil LLM beserta dependensi, konfigurasi, dan spesifikasi OpenAPI. Penulis menyusun kebijakan keamanan, hasil yang diharapkan, serta uji wajib dari kebutuhan skenario dan spesifikasi API sebelum eksperimen.

_Triage Agent_ menelaah temuan Semgrep dan Bandit, lalu mencatat operasi API, kondisi pengguna, dan dugaan perilaku aplikasi. _Tester Agent_ mengidentifikasi kondisi yang belum diuji serta memilih variasi masukan dan identitas pengguna dari pola uji internal. _Repair Agent_ hanya boleh mengubah kode aplikasi. Kebijakan, pengujian, dan aturan keputusan berada di luar kewenangannya.

_Test Runner_ menjalankan kasus usulan dan uji wajib dalam lingkungan Docker. Uji wajib tetap berjalan tanpa temuan SAST. Validator memeriksa format keluaran, kelengkapan hasil, dan versi. Arbiter mencocokkan operasi API, kondisi awal, dan hak pengguna pada temuan dan kasus uji. Arbiter membandingkan respons aktual dengan dugaan agen serta hasil yang ditetapkan dalam kebijakan dan spesifikasi API.

Jika hasil wajib hilang atau berasal dari versi lain, pengendali mengulangi pemeriksaan terkait. Agen melengkapi keluaran yang tidak sesuai format. Jika kondisi belum tercakup, _Tester Agent_ melengkapi kasus uji. Jika bukti bertentangan, _Triage Agent_ meninjau alasannya dan _Tester Agent_ memilih kasus uji yang sesuai. Setelah satu pemeriksaan ulang pada versi yang sama, arbiter menahan aplikasi (_block_) jika masalah bukti berlanjut.

Arbiter hanya mengesampingkan peringatan jika bukti mendukung alasan _Triage Agent_. Arbiter menerima aplikasi (_pass_) jika semua pemeriksaan wajib selesai, uji fungsi dan keamanan lulus, serta tidak ada temuan yang menghalangi penerimaan.

Arbiter meminta perbaikan (_revise_) jika bukti mengonfirmasi pelanggaran kebutuhan tertentu, perubahan terbatas pada kode sumber yang diizinkan, dan jumlah perbaikan kurang dari dua. Setiap versi baru menjalani pemeriksaan internal di lingkungan bersih. Arbiter menetapkan _block_ jika perbaikan berada di luar cakupan atau pelanggaran masih ditemukan setelah dua perbaikan. Sistem menyimpan versi akhir, keputusan, dan bukti pendukung. Lampiran B, C, dan D memuat diagram komponen, aktivitas, dan urutan interaksi. Tabel E.1 merinci aturan keputusan.

== Alur Pengembangan dan Kakas

Penulis akan mengintegrasikan pemindai, _Test Runner_, dan validator melalui pengendali berbasis Python, kemudian menambahkan ketiga agen dan arbiter. Aturan keputusan disimpan dalam berkas YAML.

Evaluator terpisah menjalankan uji acuan BaxBench hanya pada versi awal dan akhir. Penulis membandingkan keputusan awal, jumlah token, serta waktu pemeriksaan sebelum perubahan kode. Lampiran E memuat aturan keputusan dan ukuran evaluasi.
