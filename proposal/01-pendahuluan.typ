= PENDAHULUAN

== Latar Belakang

Pengembang menggunakan _large language model_ (LLM) untuk menulis dan memperbaiki kode #cite(<stackoverflow2026ai>). Kode yang menghasilkan keluaran sesuai permintaan masih dapat mengandung kerentanan. Dalam pengujian CyberSecEval, model yang diteliti menyarankan kode rentan pada rata-rata sekitar 30% kasus #cite(<bab2-07>).

Pemeriksaan statis atau _static application security testing_ (SAST) menandai bagian kode yang diduga rentan. LLM dapat membantu menilai peringatan tersebut. Pada pengujian QASecClaw, penyaringan oleh LLM mengurangi peringatan keliru, tetapi juga menyisihkan sebagian temuan yang benar #cite(<bab2-05>).

Kesepakatan antaragen juga dapat keliru. Dalam studi Refute-or-Promote, hasil pengujian membantah temuan yang disetujui sejumlah agen #cite(<bab2-01>). Selain itu, hasil uji hanya berlaku untuk versi kode dan kondisi yang diperiksa. Setelah kode berubah, hasil sebelumnya belum cukup untuk menilai versi baru #cite(<almamun2026beyond>).

Penelitian ini mengkaji kapan hasil pemeriksaan cukup untuk menerima kode hasil LLM. Sistem yang diusulkan menggabungkan analisis statis, penilaian agen, serta uji fungsi dan keamanan. Sebuah program yang disebut _Evidence-Based Arbiter_ menerapkan aturan untuk menerima kode, meminta perbaikan, atau menahan kode untuk ditinjau manusia.

== Rumusan Masalah

+ Bagaimana membagi tugas antaragen dan merancang aturan keputusan ketika hasil pemeriksaan tidak lengkap atau bertentangan?
+ Bagaimana ketepatan keputusan dan biaya sistem dibandingkan dengan tiga kondisi pembanding? Seberapa sering perbaikan berhasil mengatasi kerentanan dan mempertahankan fungsi kode?
+ Bagaimana penyaringan komentar dan aturan arbiter memengaruhi deteksi kerentanan serta keputusan akhir ketika kode memuat komentar manipulatif?

== Tujuan dan Ukuran Keberhasilan

Penelitian ini bertujuan mengembangkan dan mengevaluasi sistem pengujian keamanan kode hasil LLM. Evaluasi mengukur seberapa sering sistem menerima kode rentan dan seberapa sering sistem menerima kode yang memenuhi persyaratan. Kedua ukuran diperlukan karena sistem yang menahan semua kode juga akan menahan kode yang memenuhi persyaratan.

Perbaikan dinilai berhasil jika kode memenuhi kebutuhan keamanan dan tetap menjalankan fungsi yang diminta. Lampiran E memuat cara menghitung setiap ukuran serta mencatat biaya dan kegagalan pemeriksaan.

== Batasan Masalah

+ Objek penelitian berupa fungsi atau berkas pendek Python dari tugas SecurityEval dan LLMSecEval #cite(<bab2-31>) #cite(<bab2-35>). Kajian dibatasi pada lima kategori _Common Weakness Enumeration_ (CWE), yaitu CWE-22, CWE-78, CWE-89, CWE-502, dan CWE-798.
+ Sistem menggunakan model yang tersedia tanpa pelatihan tambahan. Semgrep dan Bandit memeriksa kode secara statis. Uji fungsi dan keamanan berjalan di lingkungan terisolasi.
+ Sistem dapat memperbaiki kode hingga dua kali. Peninjauan oleh manusia berada di luar eksperimen.
+ Pengujian menggunakan komentar manipulatif yang tidak mengubah perilaku program. Aturan keputusan dan hasil alat berada di luar jangkauan penulis komentar.

== Metodologi

Penulis menelaah penelitian terdahulu dan memilih tugas yang dapat diuji. Untuk setiap tugas, penulis menetapkan kebutuhan, menyusun uji acuan, dan memisahkan data pengembangan dari data uji. Tugas yang berasal dari sumber yang sama beserta variasinya ditempatkan dalam kelompok yang sama.

Penulis membandingkan sistem dengan tiga kondisi, yaitu tanpa pemeriksaan, SAST saja, serta SAST dengan satu agen penilai. Semua kondisi menggunakan kode awal yang sama. Evaluasi menggunakan label dan uji acuan yang disimpan terpisah dari masukan agen. Hasil dianalisis per tugas dan kategori CWE, termasuk kasus yang gagal diperiksa.
