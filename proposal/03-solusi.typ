= ANALISIS MASALAH DAN RANCANGAN SOLUSI

== Analisis Masalah

Sistem menerima tiga masukan, yaitu kode hasil LLM, kebutuhan fungsional, dan kebutuhan keamanan. Penulis merumuskan kebutuhan fungsional dari deskripsi tugas dan kebutuhan keamanan dari batasan tugas serta kategori CWE yang relevan. Keduanya ditetapkan sebelum kode dinilai. Instruksi awal dapat disertakan sebagai konteks.

Masalah muncul ketika hasil pemeriksaan memberi petunjuk berbeda. Peringatan alat dapat tetap muncul meskipun kode lulus uji pada beberapa masukan. Uji yang lulus hanya menunjukkan perilaku kode pada kondisi yang diuji. Sistem perlu memeriksa apakah pengujian tersebut mencakup kondisi yang memicu peringatan.

Perubahan kode juga dapat mengubah perilaku yang sebelumnya sudah benar. Karena itu, keputusan penerimaan harus mengacu pada hasil pemeriksaan versi terbaru. Lampiran E memberikan contoh hubungan antara kebutuhan, uji, dan keputusan.

== Analisis Alternatif Solusi

SAST saja dapat mendeteksi pola kelemahan sesuai aturan alat. Penambahan satu agen memungkinkan penelaahan konteks peringatan. Alternatif ketiga menggabungkan kedua langkah tersebut dengan uji fungsi, uji keamanan, dan perbaikan kode.

Penelitian ini memilih alternatif ketiga untuk menguji cara mengambil keputusan ketika bukti tidak lengkap atau bertentangan. Dua alternatif pertama menjadi pembanding. Lampiran B menjelaskan cara mengukur pengaruh setiap komponen terhadap keputusan dan biaya.

== Deskripsi Umum Solusi

Sistem mencatat versi kode dan kebutuhan yang akan diperiksa. Semgrep dan Bandit memindai kode asli. Agen penilai menelaah peringatan, sedangkan agen pengujian mengusulkan variasi masukan berdasarkan pola uji yang telah divalidasi. Kebutuhan tugas menentukan hasil yang diharapkan.

Pelaksana uji menjalankan kode di lingkungan terisolasi. Sistem kemudian memeriksa kelengkapan hasil serta kecocokannya dengan versi kode, kebutuhan, dan konfigurasi alat. Penilaian agen menjadi salah satu pertimbangan arbiter. Untuk menutup temuan yang menghalangi penerimaan, arbiter memerlukan bukti pemeriksaan yang mendukung penilaian tersebut.

Arbiter menerima kode (_pass_) jika seluruh pemeriksaan wajib selesai, kebutuhan terpenuhi dalam cakupan uji, dan semua temuan yang menghalangi penerimaan telah diselesaikan. Jika masalah dapat diperbaiki dan kesempatan masih tersedia, arbiter meminta perbaikan (_revise_). Agen perbaikan mengubah kode, lalu sistem mengulang seluruh pemeriksaan wajib.

Jika hasil wajib hilang atau bertentangan, sistem mengulang pemeriksaan terkait satu kali. Arbiter menahan kode untuk ditinjau manusia (_block_) jika bukti tetap tidak memadai atau masalah masih ada setelah dua kali perbaikan. Sistem mengeluarkan versi akhir kode, keputusan, dan laporan pemeriksaan. Lampiran C dan D menggambarkan alur serta interaksi antarkomponen.

== Alur Pengembangan dan Kakas

Penulis akan membangun program pengendali dengan Python. Tahap pertama mencakup integrasi pemindai, pelaksana uji, dan pencatatan hasil. Tahap berikutnya mencakup integrasi agen dan arbiter. Aturan keputusan disimpan dalam berkas YAML agar setiap perubahan aturan dapat ditelusuri.

Pada pengujian pengaruh komentar, penyaring komentar (_sanitizer_) hanya mengubah salinan yang dibaca agen penilai. Pemindai dan pelaksana uji tetap menggunakan kode asli. Penulis akan membandingkan keputusan pada tugas yang sama dengan dan tanpa penyaring.
