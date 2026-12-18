= PENDAHULUAN

== Latar Belakang

Pengembang dapat menggunakan _large language model_ (LLM) untuk menghasilkan kode dari deskripsi kebutuhan dalam bahasa alami #cite(<stackoverflow2026ai>). Dengan spesifikasi antarmuka pemrograman aplikasi (_application programming interface_ atau API), LLM juga dapat menghasilkan aplikasi _backend_ yang menangani permintaan pengguna #cite(<vero2025baxbench>).

Aplikasi yang menjalankan fungsi sesuai permintaan masih dapat mengandung kerentanan. Dalam penelitian BaxBench, Vero dkk. menguji aplikasi backend yang dihasilkan oleh sejumlah LLM. Rata-rata per model, sekitar separuh aplikasi yang lulus uji fungsi masih menunjukkan kerentanan saat diuji keamanannya #cite(<vero2025baxbench>).

Kebutuhan keamanan menetapkan batasan yang harus dipatuhi aplikasi saat menjalankan fungsinya. Pada layanan penyimpanan dokumen, misalnya, pemilik harus dapat membaca dokumennya, sedangkan pengguna lain yang tidak berhak harus ditolak. Kedua kondisi ini menjadi acuan pengujian, termasuk setelah aplikasi diperbaiki #cite(<black2021verification>).

Pengembang dapat memeriksa pemenuhan kebutuhan tersebut melalui analisis kode dan pengujian API. Analisis statis atau _static application security testing_ (SAST) menandai bagian kode yang diduga rentan. Untuk menilai peringatan itu, pengembang perlu menelaah konteks kode dan memeriksa perilaku aplikasi saat dijalankan. Pada contoh layanan dokumen, pengujian perlu mencakup permintaan dari pemilik dan pengguna lain.

Salah satu cara membantu pengembang menelaah peringatan adalah menggunakan agen kecerdasan buatan (_AI agent_). Dalam tugas ini, agen menggunakan LLM untuk membaca peringatan beserta kode terkait, lalu menilai apakah peringatan tersebut perlu ditindaklanjuti. Pada penelitian QASecClaw, penyaringan oleh agen mengurangi peringatan keliru, tetapi juga menyisihkan sebagian temuan yang benar #cite(<bab2-05>).

Saat membaca kode, agen juga menerima komentar yang dapat berisi instruksi untuk mengabaikan temuan. Thornton menemukan bahwa pengaruh komentar manipulatif terhadap deteksi secara keseluruhan tidak signifikan secara statistik. Namun, penghapusan komentar menurunkan kemampuan deteksi sebagian model #cite(<bab2-34>). Karena itu, pengaruh penyaringan komentar perlu diukur pada aplikasi dengan dan tanpa komentar manipulatif.

Penelaahan peringatan, penyusunan pengujian, dan perbaikan kode memerlukan langkah yang berbeda. Dalam sistem multi-agen, tugas tersebut dapat dibagi agar dugaan satu agen dapat diperiksa melalui pengujian yang disiapkan agen lain. AutoSafeCoder menggunakan pembagian peran serupa untuk menghubungkan penelaahan kode, pengujian, dan perbaikan #cite(<bab2-22>).

Pembagian tugas menimbulkan pertanyaan tentang dasar penerimaan aplikasi. Dalam studi Refute-or-Promote, hasil pengujian membantah temuan yang disepakati beberapa agen #cite(<bab2-01>). Hasil uji pun perlu diperiksa kesesuaiannya dengan versi aplikasi dan kondisi yang dinilai #cite(<almamun2026beyond>). Jika hasil uji belum lengkap atau bertentangan dengan penilaian agen, sistem memerlukan aturan untuk menentukan tindak lanjut.

Tugas Akhir ini mengusulkan _multi-agent security gate_ yang menerima aplikasi backend hasil LLM. _Triage Agent_ menelaah temuan SAST, _Tester Agent_ mengusulkan kasus uji, dan _Repair Agent_ memperbaiki kode. _Evidence-Based Arbiter_ (arbiter) menilai bukti pemeriksaan pada versi aplikasi yang sama. Arbiter menerima aplikasi jika seluruh syarat terpenuhi atau meminta perbaikan jika masalah masih dapat diatasi. Sistem menguji ulang setiap versi hasil perbaikan. Jika bukti wajib tetap kurang atau bertentangan setelah pemeriksaan ulang, arbiter menahan aplikasi untuk ditinjau manusia.

Penulis membandingkan sistem dengan tiga konfigurasi pada salinan aplikasi awal yang sama. Tanpa pemeriksaan, semua aplikasi diterima. SAST saja menunjukkan hasil keputusan berdasarkan peringatan alat. SAST dengan _Triage Agent_ menunjukkan pengaruh triase. Penulis juga menguji pemisahan tugas dan verifikasi arbiter secara terpisah.

== Rumusan Masalah

+ Bagaimana pembagian tugas antaragen ketika bukti pemeriksaan tidak lengkap atau saling bertentangan?
+ Bagaimana perbandingan tingkat kesalahan penerimaan dan penolakan aplikasi serta biaya pemeriksaan antara sistem multi-agen dan ketiga konfigurasi pembanding?
+ Bagaimana arbiter memverifikasi hasil penilaian, usulan pengujian, dan perbaikan kode dari agen agar aplikasi memenuhi kebutuhan keamanan dan fungsional?

== Tujuan dan Ukuran Keberhasilan

+ Merancang dan mengevaluasi pembagian tugas antaragen dalam menangani bukti pemeriksaan yang tidak lengkap atau saling bertentangan.
+ Membandingkan tingkat kesalahan penerimaan dan penolakan aplikasi serta biaya pemeriksaan antara sistem multi-agen dan ketiga konfigurasi pembanding. Biaya diukur dari jumlah token dan waktu hingga keputusan awal.
+ Merancang dan mengevaluasi mekanisme arbiter dalam memverifikasi hasil penilaian, usulan pengujian, dan perbaikan kode berdasarkan kebutuhan keamanan dan fungsional aplikasi.

Penulis menilai ketepatan tindak lanjut, kesesuaian penilaian dan kasus uji, keberhasilan perbaikan, serta regresi fungsi. Lampiran A memuat rancangan eksperimen dan Lampiran E merinci ukuran evaluasi.

== Batasan Masalah

+ Sistem menerima proyek aplikasi Python dengan Flask hasil LLM beserta spesifikasi OpenAPI sesuai skenario BaxBench #cite(<vero2025baxbench>). Pembangkitan aplikasi merupakan tahap penyiapan sampel.
+ Sistem menggunakan model yang tersedia tanpa pelatihan tambahan. Semgrep dan Bandit memeriksa kode secara statis. Uji fungsi dan keamanan berjalan di lingkungan terisolasi.
+ Untuk membatasi waktu dan penggunaan token, sistem melakukan paling banyak satu pemeriksaan ulang per versi dan dua perbaikan per aplikasi. Peninjauan manusia berada di luar eksperimen.
+ Pengujian tambahan menggunakan komentar manipulatif tanpa mengubah perilaku aplikasi. Penyaring hanya menghapus komentar pada salinan kode yang dibaca _Triage Agent_.

#pagebreak()
== Metodologi

Penulis menggunakan siklus hidup pengembangan perangkat lunak (_Software Development Life Cycle_, SDLC) sebagai kerangka pengembangan sistem. Penulis mengembangkan dan menguji komponen secara bertahap serta memperbaikinya berdasarkan hasil pengujian. Setelah integrasi, penulis melakukan eksperimen terkontrol pada salinan aplikasi awal yang sama.

Pelaksanaan Tugas Akhir mencakup tujuh tahap berikut.

+ *Analisis kebutuhan.* Penulis mengidentifikasi kebutuhan fungsional dan keamanan sistem, menetapkan kriteria penerimaan aplikasi, serta memilih skenario BaxBench untuk pengembangan dan evaluasi.
+ *Perancangan sistem dan evaluasi.* Penulis merancang arsitektur sistem, pembagian tugas antaragen, mekanisme verifikasi bukti, dan aturan keputusan arbiter. Penulis juga menentukan konfigurasi pembanding dan ukuran keberhasilan.
+ *Implementasi sistem.* Penulis mengembangkan dan mengintegrasikan pemindai kode, _Triage Agent_, _Tester Agent_, _Repair Agent_, _Test Runner_, validator, dan arbiter.
+ *Pengujian dan perbaikan sistem.* Penulis menguji alur pemeriksaan, penanganan bukti, dan perbaikan kode pada skenario pengembangan. Hasil pengujian digunakan untuk memperbaiki sistem dan menetapkan konfigurasi eksperimen.
+ *Pelaksanaan eksperimen.* Penulis menguji pembagian tugas antaragen, membandingkan sistem dengan ketiga konfigurasi pembanding, serta menguji mekanisme verifikasi keluaran agen. Evaluator menjalankan uji acuan BaxBench secara terpisah.
+ *Analisis hasil.* Penulis menganalisis penanganan bukti yang tidak lengkap atau bertentangan, tingkat kesalahan penerimaan dan penolakan aplikasi, biaya pemeriksaan, serta keberhasilan perbaikan kode.
+ *Dokumentasi dan penyusunan laporan.* Penulis mendokumentasikan rancangan dan implementasi sistem, menyusun laporan Tugas Akhir yang memuat hasil eksperimen dan keterbatasan penelitian, serta menyiapkan materi sidang.
