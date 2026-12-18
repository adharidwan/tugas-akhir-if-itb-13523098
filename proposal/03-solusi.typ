= ANALISIS MASALAH DAN RANCANGAN SOLUSI

== Analisis Masalah

Masukan utama sistem adalah satu proyek aplikasi backend hasil LLM. Proyek mencakup kode sumber, daftar dependensi, konfigurasi untuk menjalankan layanan, dan spesifikasi OpenAPI. Sistem menyediakan lingkungan eksekusi, pengujian internal, serta kebijakan keamanan yang berlaku untuk skenario tersebut.

Spesifikasi OpenAPI menjelaskan operasi, masukan, dan respons layanan. Kebijakan keamanan melengkapi spesifikasi dengan batasan seperti hak akses pengguna. Keduanya menjadi dasar penilaian sehingga pengguna cukup menyerahkan proyek beserta spesifikasi API tanpa menyusun dokumen kebutuhan terpisah.

Perubahan pada satu bagian aplikasi dapat memengaruhi beberapa operasi API. Karena itu, arbiter perlu memastikan seluruh hasil pemeriksaan berasal dari versi aplikasi yang sama. Lampiran E memuat contoh keputusan.

== Analisis Alternatif Solusi

SAST saja dapat mendeteksi pola kelemahan sesuai aturan alat. Penambahan satu agen memungkinkan penelaahan konteks peringatan. Alternatif ketiga menggabungkan kedua langkah tersebut dengan uji fungsi, uji keamanan, dan perbaikan kode.

Penelitian ini memilih alternatif ketiga untuk menguji cara mengambil keputusan ketika bukti tidak lengkap atau bertentangan. Dua alternatif pertama menjadi pembanding. Lampiran B menjelaskan cara mengukur pengaruh setiap komponen terhadap keputusan dan biaya.

== Deskripsi Umum Solusi

Sistem menggunakan tiga agen dengan dua persona. Agen penilai dan agen penguji menggunakan persona penguji, sedangkan agen perbaikan menggunakan persona pengembang.

Pengendali mencatat versi proyek, spesifikasi API, konfigurasi, dan kebijakan. Agen penilai menelaah temuan Semgrep dan Bandit dalam konteks kode sumber. Agen penguji memilih variasi masukan dari pola uji internal yang telah divalidasi.

Pelaksana uji menjalankan aplikasi dalam lingkungan Docker yang terisolasi dan memeriksa respons API. Pengendali mencocokkan hasil dengan versi aplikasi dan daftar pemeriksaan wajib. Arbiter memeriksa apakah usulan pengujian mencakup operasi API dan kondisi yang dinilai. Arbiter hanya mengesampingkan temuan alat jika hasil pemeriksaan mendukung penilaian agen.

Jika hasil wajib belum tersedia atau bukti saling bertentangan, pengendali mengulangi pemeriksaan terkait satu kali. Untuk menelusuri pertentangan bukti, agen penilai meninjau kembali dasar temuannya dan agen penguji memilih kasus uji yang sesuai. Arbiter menahan aplikasi (_block_) jika bukti tetap tidak lengkap atau saling bertentangan.

Arbiter menerima aplikasi (_pass_) jika seluruh pemeriksaan wajib selesai, fungsi dan kebijakan keamanan terpenuhi dalam cakupan uji, serta semua temuan yang menghalangi penerimaan telah diselesaikan. Jika masalah dapat diperbaiki dan kesempatan masih tersedia, arbiter meminta perbaikan (_revise_). Agen perbaikan kemudian mengubah kode berdasarkan temuan yang telah dikonfirmasi.

Sistem membangun ulang aplikasi dan mengulangi pemeriksaan di lingkungan yang bersih. Jika masalah belum teratasi setelah dua perbaikan, arbiter menahan aplikasi. Sistem menyimpan versi akhir aplikasi, keputusan, dan laporan pemeriksaan. Lampiran C dan D memperlihatkan alur dan interaksi antarkomponen.

== Alur Pengembangan dan Kakas

Penulis akan membangun program pengendali dengan Python. Tahap pertama mencakup integrasi pemindai, pelaksana uji, dan pencatatan hasil. Tahap berikutnya mencakup integrasi agen dan arbiter. Aturan keputusan disimpan dalam berkas YAML agar setiap perubahan aturan dapat ditelusuri.

Penyaring komentar (_sanitizer_) hanya mengubah salinan kode yang dibaca agen penilai. Pemindai dan pelaksana uji menggunakan proyek asli. Pengaruh penyaringan diukur pada pasangan aplikasi yang hanya berbeda pada komentar.
