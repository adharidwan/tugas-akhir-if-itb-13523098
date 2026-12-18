= ANALISIS MASALAH DAN RANCANGAN SOLUSI

== Analisis Masalah

_Triage Agent_ dan _Tester Agent_ dapat memeriksa operasi API yang sama dalam kondisi berbeda. Misalnya, _Triage Agent_ menduga pengguna tanpa izin dapat membaca dokumen, sedangkan _Tester Agent_ hanya mengusulkan uji akses pemilik. Keberhasilan pemilik membaca dokumen belum menjawab dugaan tersebut. Bukti baru bertentangan jika penilaian dan hasil uji mengarah pada kesimpulan berbeda untuk kondisi yang sama.

Sistem perlu menentukan siapa yang melengkapi bukti dan kapan temuan cukup kuat untuk mendasari perubahan kode. Perbaikan yang menolak semua permintaan dapat mencegah akses tanpa izin sekaligus menghalangi pemilik. Karena itu, setiap versi hasil perbaikan perlu menjalani uji keamanan dan fungsi sebelum diterima.

== Analisis Alternatif Solusi

Penelitian ini menggunakan tiga konfigurasi pembanding. Kondisi tanpa pemeriksaan menunjukkan akibat menerima semua aplikasi. SAST mendeteksi pola kelemahan dalam kode. Penambahan _Triage Agent_ memungkinkan penelaahan konteks setiap peringatan. Ketiga konfigurasi tersebut belum menggunakan hasil eksekusi aplikasi untuk menentukan penerimaan.

Penulis memilih sistem multi-agen agar dugaan _Triage Agent_ dapat diperiksa melalui kasus uji yang diusulkan _Tester Agent_. Penelitian ini mengukur apakah pembagian tugas tersebut memengaruhi ketepatan keputusan dan biaya pemeriksaan. Lampiran A merangkum konfigurasi pembanding.

== Deskripsi Umum Solusi

Pengguna menyerahkan proyek aplikasi _backend_ hasil LLM yang mencakup kode sumber, dependensi, konfigurasi layanan, dan spesifikasi OpenAPI. Pengendali mencatat versi proyek serta menyiapkan lingkungan, kebijakan keamanan, dan uji internal sesuai skenario.

Dari tiga agen berbasis LLM, _Triage Agent_ dan _Tester Agent_ menggunakan persona _Tester_, sedangkan _Repair Agent_ menggunakan persona _Developer_. _Triage Agent_ menelaah temuan Semgrep dan Bandit serta menjelaskan kondisi yang mendasari setiap dugaan. _Tester Agent_ memilih variasi masukan dari pola uji internal untuk memeriksa kondisi tersebut. _Repair Agent_ mengubah kode atas permintaan arbiter.

_Test Runner_ menjalankan uji wajib dan kasus usulan dalam lingkungan Docker yang terisolasi. Validator memeriksa kelengkapan hasil wajib dan kesesuaian versi. Arbiter memeriksa apakah kasus uji mencakup operasi dan kondisi yang dinilai serta apakah hasilnya mendukung kesimpulan agen.

Jika hasil wajib hilang atau berasal dari versi lain, pengendali menjadwalkan ulang pemeriksaan terkait. Jika kasus uji belum mencakup kondisi yang dinilai, _Tester Agent_ melengkapinya. Jika bukti bertentangan, _Triage Agent_ meninjau kembali alasannya dan _Tester Agent_ memilih kasus uji untuk kondisi yang diperselisihkan. Pengendali menjalankan pemeriksaan ulang satu kali pada versi yang sama. Arbiter menahan aplikasi (_block_) jika bukti tetap tidak lengkap atau bertentangan.

Arbiter hanya mengesampingkan peringatan jika bukti mendukung alasan _Triage Agent_. Arbiter menerima aplikasi (_pass_) jika semua pemeriksaan wajib selesai, uji fungsi dan keamanan lulus, serta tidak ada temuan yang menghalangi penerimaan.

Untuk masalah yang dapat diperbaiki, arbiter meminta perubahan kode (_revise_) hingga dua kali. Setiap versi baru menjalani seluruh pemeriksaan di lingkungan bersih. Arbiter menahan aplikasi jika masalah tidak dapat diperbaiki atau tetap ada setelah dua perbaikan. Sistem menyimpan versi akhir, keputusan, dan bukti pendukung. Lampiran B dan C menggambarkan alur dan interaksi antarkomponen.

== Alur Pengembangan dan Kakas

Penulis akan mengintegrasikan pemindai, _Test Runner_, dan validator melalui pengendali berbasis Python, kemudian menambahkan ketiga agen dan arbiter. Aturan keputusan disimpan dalam berkas YAML.

Evaluasi mencakup penanganan bukti oleh agen, perbandingan kesalahan keputusan dan biaya sebelum perbaikan, serta verifikasi keluaran agen. Evaluator terpisah menjalankan uji acuan BaxBench pada versi awal dan akhir. Lampiran D memuat aturan keputusan dan ukuran evaluasi.
