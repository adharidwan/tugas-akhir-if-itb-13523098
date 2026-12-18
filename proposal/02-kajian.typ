= KAJIAN PUSTAKA

== Keamanan Aplikasi Hasil LLM

Aplikasi _backend_ hasil LLM dapat terdiri atas beberapa berkas dan fungsi yang bersama-sama menangani permintaan melalui API. Pada layanan penyimpanan dokumen, misalnya, aplikasi perlu mengenali pengguna, memeriksa hak akses, mengambil dokumen, dan mengirimkan respons. Pengujian satu fungsi secara terpisah belum menunjukkan apakah seluruh langkah tersebut berjalan sesuai kebutuhan saat pengguna mengakses layanan #cite(<vero2025baxbench>).

Kebutuhan fungsional menjelaskan layanan yang harus tersedia, sedangkan kebutuhan keamanan membatasi siapa yang boleh menggunakan layanan tersebut dan dalam kondisi apa. Pada contoh penyimpanan dokumen, pemilik harus dapat membaca dokumennya. Pengguna lain yang tidak memiliki izin harus ditolak. Kedua kebutuhan ini berlaku pada operasi API yang sama sehingga pengujian perlu membedakan kondisi pengguna yang mengajukan permintaan.

Dalam penelitian BaxBench, rata-rata sekitar separuh aplikasi yang lulus uji fungsi pada setiap model masih menunjukkan kerentanan saat diuji keamanannya #cite(<vero2025baxbench>). Sebaliknya, perubahan kode yang mencegah seluruh pengguna membaca dokumen dapat menghentikan akses tanpa izin sekaligus menghilangkan fungsi yang diperlukan. Karena itu, hasil uji fungsi dan keamanan perlu diperiksa pada versi aplikasi yang sama.

== Pengujian Keamanan dan Fungsional

=== Analisis Statis dan Penilaian Temuan

Analisis statis atau SAST memeriksa kode sumber tanpa menjalankan aplikasi. Semgrep mencocokkan kode dengan aturan pemeriksaan #cite(<semgrepclireference>). Bandit menelusuri struktur sintaksis kode Python dan menerapkan pemeriksaan pada bagian yang relevan #cite(<banditdocumentation>). Peringatan yang dihasilkan menunjukkan lokasi dan dugaan masalah yang perlu ditelaah.

Penelaahan awal atas peringatan disebut triase. Pada tahap ini, penilai memeriksa apakah kondisi yang memicu peringatan dapat terjadi dalam aplikasi. Sebagai contoh, pemeriksaan hak akses dapat berlangsung sebelum permintaan mencapai fungsi pengambilan dokumen. Untuk menilai peringatan pada fungsi tersebut, penilai perlu menelusuri cara aplikasi memanggilnya.

QASecClaw menggunakan agen berbasis LLM untuk menelaah peringatan Semgrep beserta konteks kode. Pada 2.740 kasus Java dalam OWASP Benchmark, jumlah peringatan keliru turun dari 560 menjadi 64, tetapi sebagian temuan yang benar juga tersisih #cite(<bab2-05>). Hasil ini menunjukkan perlunya bukti pendukung ketika agen menyarankan agar suatu peringatan diabaikan.

=== Pengujian melalui API dan Pengujian Ulang

Pengujian melalui API membandingkan respons aplikasi dengan hasil yang diharapkan berdasarkan spesifikasi dan kebijakan keamanan. Spesifikasi menjelaskan operasi, masukan, dan respons layanan. Kebijakan keamanan menentukan kondisi yang harus dipenuhi agar suatu operasi diizinkan. Keduanya menjadi dasar penyusunan kasus uji #cite(<black2021verification>).

Pada layanan dokumen, dua pengguna dapat meminta dokumen yang sama. Pengujian memeriksa apakah pemilik menerima isi dokumen yang benar dan apakah pengguna tanpa izin ditolak. Jika aplikasi hanya diuji dengan akun pemilik, hasilnya belum menjawab apakah aplikasi membatasi akses pengguna lain.

Setelah kode berubah, pengujian ulang memeriksa apakah masalah semula telah teratasi. Uji regresi memeriksa apakah perubahan tersebut mengganggu fungsi yang sebelumnya berjalan. CodeSecEval menyediakan uji fungsi dan keamanan untuk setiap tugas. SecAwareCoder memanfaatkan hasil eksekusi untuk mengarahkan perbaikan kode #cite(<bab2-14>). Dengan pasangan uji tersebut, dampak perbaikan terhadap keamanan dan fungsi dapat dinilai pada tugas yang sama.

== Pembagian Tugas dalam Sistem Multi-Agen

Agen berbasis LLM menerima tujuan dan informasi yang relevan, lalu menentukan tindakan sesuai tugasnya. Dalam sistem multi-agen, satu agen dapat menggunakan hasil kerja agen lain. Pembagian tugas menentukan informasi yang perlu diteruskan dan pihak yang bertanggung jawab memeriksanya.

AutoSafeCoder membagi pekerjaan antara agen pembuat kode, agen analisis statis, dan agen penguji yang memvariasikan masukan saat program dijalankan #cite(<bab2-22>). CodeAgent menggunakan agen pengawas untuk memeriksa apakah kontribusi setiap agen menjawab pertanyaan awal dalam penelaahan kode #cite(<bab2-33>). Kedua pendekatan ini memperlihatkan dua kebutuhan dalam koordinasi, yaitu pembagian pekerjaan dan pemeriksaan kesesuaian hasil kerja dengan tujuan bersama.

Cemri dkk. mengelompokkan kegagalan sistem multi-agen ke dalam tiga kategori yang mencakup rancangan sistem, ketidakselarasan antaragen, dan verifikasi tugas #cite(<cemri2025fail>). Dalam pengujian aplikasi, ketidakselarasan dapat terjadi ketika _Triage Agent_ mempertanyakan akses pengguna tanpa izin, tetapi _Tester Agent_ hanya mengusulkan uji akses pemilik. Masing-masing agen dapat menyelesaikan tugasnya tanpa menjawab dugaan yang sama.

Bukti yang tidak lengkap dan bukti yang bertentangan memerlukan tindak lanjut berbeda. Bukti belum lengkap jika hasil yang diperlukan belum tersedia. Bukti bertentangan jika dua hasil mendukung kesimpulan yang berbeda untuk kondisi yang sama. Misalnya, _Triage Agent_ menyimpulkan bahwa pemeriksaan izin selalu dijalankan, tetapi hasil uji menunjukkan bahwa pengguna tanpa izin menerima dokumen.

ReasonVul menggunakan debat terstruktur untuk membahas perbedaan hasil analisis antaragen #cite(<bab2-25>). VulTrial membagi tugas antara peneliti keamanan, penulis kode, moderator, dan panel penilai #cite(<bab2-38>). Jika perbedaan penilaian menyangkut perilaku aplikasi, pengujian dapat memberikan bukti tambahan. _Triage Agent_ perlu menjelaskan kondisi yang mendasari temuannya agar _Tester Agent_ dapat memilih kasus uji yang relevan dan _Repair Agent_ dapat menelusuri penyebab masalah.

== Verifikasi Berbasis Bukti

=== Verifikasi Penilaian dan Usulan Pengujian

Verifikasi berbasis bukti memeriksa hubungan antara kesimpulan agen dan hasil pemeriksaan yang mendukungnya. Refute-or-Promote melaporkan kasus ketika pengujian membantah dugaan yang disepakati sejumlah penelaah #cite(<bab2-01>). Dalam Evident, LLM menyiapkan konteks kode untuk analisis. Setelah konteks tersebut divalidasi, Frama-C/Eva memeriksa apakah peringatan dapat disisihkan #cite(<li2026evident>).

Satu hasil uji dapat menunjukkan pelanggaran pada kondisi tertentu. Sebaliknya, keberhasilan satu kasus uji hanya mendukung kesimpulan untuk kondisi yang tercakup dalam pengujian. Pada contoh layanan dokumen, penolakan terhadap pengguna yang belum masuk ke aplikasi belum membuktikan bahwa pengguna yang sudah masuk tetapi tidak memiliki izin juga akan ditolak.

Karena itu, verifikasi usulan pengujian mencakup operasi API, kondisi awal, identitas pengguna, dan hasil yang diharapkan. Zhu dkk. menunjukkan bahwa cakupan kasus uji yang kurang memadai dapat menyebabkan kekeliruan dalam evaluasi agen #cite(<zhu2025benchmarks>). Kesesuaian kasus uji dengan dugaan yang diperiksa perlu dinilai sebelum hasilnya digunakan untuk mengambil keputusan.

Penilaian agen juga dapat dipengaruhi oleh informasi di dalam kode. Thornton menguji delapan model pada 100 cuplikan kode dengan variasi komentar. Secara keseluruhan, pengaruh komentar manipulatif terhadap deteksi tidak signifikan secara statistik #cite(<bab2-34>). Dalam penelitian ini, perubahan komentar digunakan untuk menelusuri apakah perubahan penilaian agen turut mengubah keputusan arbiter ketika perilaku aplikasi tetap sama.

=== Verifikasi Perbaikan dan Keputusan Arbiter

Arbiter merupakan komponen yang menerapkan aturan keputusan pada bukti pemeriksaan. Kesesuaian bukti dengan program dan kondisi yang dinilai penting karena hasil yang benar untuk satu kondisi dapat menghasilkan kesimpulan keliru jika diterapkan pada kondisi lain #cite(<almamun2026beyond>). Setelah kode diperbaiki, hasil uji versi awal tetap berguna untuk menelusuri masalah, tetapi penerimaan versi baru memerlukan hasil pemeriksaan atas versi tersebut.

Dalam penelitian ini, arbiter menggunakan hasil pemeriksaan untuk menentukan apakah aplikasi dapat diterima, perlu diperbaiki, atau harus ditahan untuk ditinjau. Jika hasil uji wajib belum tersedia, arbiter belum memiliki dasar untuk menyatakan bahwa kebutuhan terkait telah terpenuhi. Jika perbaikan mengatasi pelanggaran hak akses tetapi pemilik kehilangan akses, hasil uji fungsi menunjukkan bahwa perbaikan masih perlu ditinjau.

== Evaluasi Sistem Pengujian Keamanan

=== Kesalahan Keputusan dan Biaya Pemeriksaan

Penilaian terhadap satu peringatan dan keputusan penerimaan satu aplikasi memiliki satuan analisis yang berbeda. Sebuah aplikasi dapat memiliki beberapa peringatan untuk satu masalah. Sebaliknya, satu kerentanan yang terlewat dapat menyebabkan aplikasi yang gagal uji keamanan tetap diterima. Karena itu, jumlah peringatan yang disisihkan dalam triase belum menunjukkan ketepatan keputusan penerimaan aplikasi.

Evaluasi klasifikasi membedakan jenis kesalahan berdasarkan kondisi acuan setiap kasus #cite(<fawcett2006roc>). Tingkat kesalahan penerimaan adalah proporsi aplikasi yang diterima di antara aplikasi yang gagal uji fungsi, keamanan, atau keduanya. Tingkat kesalahan penolakan adalah proporsi aplikasi yang diminta untuk diperbaiki atau ditahan di antara aplikasi yang lulus seluruh uji acuan.

Perbandingan menggunakan salinan aplikasi awal yang sama. Kondisi tanpa pemeriksaan menunjukkan akibat jika semua aplikasi diterima. SAST saja menunjukkan hasil keputusan berdasarkan peringatan alat. SAST dengan _Triage Agent_ menunjukkan perubahan keputusan setelah triase. Ketiga konfigurasi ini menjadi pembanding bagi sistem multi-agen sebelum perbaikan dilakukan.

Biaya penggunaan model diukur melalui jumlah token, sedangkan waktu pemeriksaan diukur melalui durasi hingga keputusan awal. Dalam Beyond QASecClaw, peningkatan jumlah konteks agen dari satu menjadi 50 pada delapan kasus meningkatkan penggunaan token sekitar 49 kali tanpa mengurangi jumlah kasus bermasalah yang diloloskan #cite(<almamun2026beyond>). Biaya perbaikan dan pengujian ulang dicatat terpisah agar perbandingan awal mencakup tahap yang sama.

=== BaxBench sebagai Acuan Evaluasi

BaxBench menyediakan 392 tugas pembuatan aplikasi _backend_ beserta pengujian fungsi dan keamanan #cite(<vero2025baxbench>). Penelitian ini menggunakan sebagian skenario BaxBench untuk mengevaluasi aplikasi yang sudah dihasilkan oleh LLM. Pengujian internal memandu pemeriksaan dan perbaikan. Evaluator terpisah menjalankan uji acuan BaxBench tanpa memberikan kasus uji maupun hasilnya kepada agen dan arbiter.

Hasil acuan pada versi awal digunakan untuk menilai keputusan penerimaan. Pada versi akhir, hasil acuan menunjukkan apakah aplikasi yang semula gagal uji keamanan kemudian lulus seluruh pengujian. Regresi fungsi dinilai pada aplikasi yang semula lulus uji fungsi. Kesimpulan tentang keamanan dan fungsi aplikasi dibatasi pada cakupan kasus uji yang tersedia. Lampiran E merinci ukuran evaluasi.

== Penelitian Terkait

AutoSafeCoder membagi tugas pengembangan dan pengujian #cite(<bab2-22>), sedangkan ReasonVul dan VulTrial membahas perbedaan penilaian antaragen #cite(<bab2-25>) #cite(<bab2-38>). Penelitian ini mengkaji siapa yang melengkapi bukti dan siapa yang meninjau kembali temuan ketika hasil uji bertentangan dengan penilaian awal.

QASecClaw mengukur dampak triase #cite(<bab2-05>) dan Evident memeriksa dasar untuk mengesampingkan peringatan #cite(<li2026evident>). Penelitian ini menelusuri dampak penilaian tersebut hingga keputusan penerimaan aplikasi serta membandingkan tingkat kesalahan dan biaya pemeriksaan.

Seperti pada CodeSecEval, uji fungsi dan keamanan diterapkan pada tugas yang sama #cite(<bab2-14>). Penelitian ini mengaitkan hasil kedua uji pada aplikasi yang diperbaiki dengan bukti yang digunakan arbiter. Lampiran A membandingkan sepuluh penelitian terdahulu.
