#import "tabel.typ": tab, caption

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

Bukti tidak lengkap jika hasil wajib belum tersedia untuk versi yang dinilai atau pengujian belum mencakup kondisi yang dipersoalkan. Bukti bertentangan jika penilaian dan hasil uji berbeda untuk kondisi dan versi yang sama. Misalnya, _Triage Agent_ menyimpulkan bahwa akses ditolak, tetapi pengguna tanpa izin menerima dokumen.

ReasonVul menggunakan debat terstruktur untuk membahas perbedaan hasil analisis antaragen #cite(<bab2-25>). VulTrial membagi tugas antara peneliti keamanan, penulis kode, moderator, dan panel penilai #cite(<bab2-38>). Jika perbedaan penilaian menyangkut perilaku aplikasi, pengujian dapat memberikan bukti tambahan. _Triage Agent_ perlu menjelaskan kondisi yang mendasari temuannya agar _Tester Agent_ dapat memilih kasus uji yang relevan dan _Repair Agent_ dapat menelusuri penyebab masalah.

== Verifikasi Berbasis Bukti

=== Verifikasi Penilaian dan Usulan Pengujian

Verifikasi berbasis bukti memeriksa hubungan antara kesimpulan agen dan hasil pemeriksaan yang mendukungnya. Refute-or-Promote melaporkan kasus ketika pengujian membantah dugaan yang disepakati sejumlah penelaah #cite(<bab2-01>). Dalam Evident, LLM menyiapkan konteks kode untuk analisis. Setelah konteks tersebut divalidasi, Frama-C/Eva memeriksa apakah peringatan dapat disisihkan #cite(<li2026evident>).

Satu hasil uji dapat menunjukkan pelanggaran pada kondisi tertentu. Sebaliknya, keberhasilan satu kasus uji hanya mendukung kesimpulan untuk kondisi yang tercakup dalam pengujian. Pada contoh layanan dokumen, penolakan terhadap pengguna yang belum masuk ke aplikasi belum membuktikan bahwa pengguna yang sudah masuk tetapi tidak memiliki izin juga akan ditolak.

Karena itu, verifikasi usulan pengujian mencakup operasi API, kondisi awal, identitas pengguna, dan hasil yang diharapkan. Zhu dkk. menunjukkan bahwa cakupan kasus uji yang kurang memadai dapat menyebabkan kekeliruan dalam evaluasi agen #cite(<zhu2025benchmarks>). Kesesuaian kasus uji dengan dugaan yang diperiksa perlu dinilai sebelum hasilnya digunakan untuk mengambil keputusan.

Penilaian agen juga dapat dipengaruhi oleh informasi di dalam kode. Thornton menguji delapan model pada 100 cuplikan kode dengan variasi komentar. Secara keseluruhan, pengaruh komentar manipulatif terhadap deteksi tidak signifikan secara statistik #cite(<bab2-34>). Dalam penelitian ini, perubahan komentar digunakan untuk menelusuri apakah perubahan penilaian agen turut mengubah keputusan arbiter ketika perilaku aplikasi tetap sama.

=== Verifikasi Perbaikan dan Keputusan Arbiter

Dalam penelitian ini, _security gate_ menentukan apakah suatu versi aplikasi memenuhi syarat penerimaan. Penulis menyebut komponen yang menerapkan aturan keputusan pada bukti pemeriksaan sebagai _Evidence-Based Arbiter_. Hasil uji hanya relevan untuk kondisi dan versi yang diperiksa #cite(<almamun2026beyond>).

Dalam penelitian ini, arbiter menggunakan hasil pemeriksaan untuk menentukan apakah aplikasi dapat diterima, perlu diperbaiki, atau harus ditahan untuk ditinjau. Jika hasil uji wajib belum tersedia, arbiter belum memiliki dasar untuk menyatakan bahwa kebutuhan terkait telah terpenuhi. Jika perbaikan mengatasi pelanggaran hak akses tetapi pemilik kehilangan akses, hasil uji fungsi menunjukkan bahwa perbaikan masih perlu ditinjau.

== Evaluasi Sistem Pengujian Keamanan

=== Kesalahan Keputusan dan Biaya Pemeriksaan

Penilaian terhadap satu peringatan dan keputusan penerimaan satu aplikasi memiliki satuan analisis yang berbeda. Sebuah aplikasi dapat memiliki beberapa peringatan untuk satu masalah. Sebaliknya, satu kerentanan yang terlewat dapat menyebabkan aplikasi yang gagal uji keamanan tetap diterima. Karena itu, jumlah peringatan yang disisihkan dalam triase belum menunjukkan ketepatan keputusan penerimaan aplikasi.

Evaluasi klasifikasi membedakan jenis kesalahan berdasarkan kondisi acuan setiap kasus #cite(<fawcett2006roc>). Tingkat kesalahan penerimaan adalah proporsi aplikasi yang diterima di antara aplikasi yang gagal uji fungsi, keamanan, atau keduanya. Tingkat kesalahan penolakan adalah proporsi aplikasi yang diminta untuk diperbaiki atau ditahan di antara aplikasi yang lulus seluruh uji acuan.

Perbandingan menggunakan salinan aplikasi awal yang sama. Kondisi tanpa pemeriksaan menunjukkan akibat jika semua aplikasi diterima. SAST saja menunjukkan hasil keputusan berdasarkan peringatan alat. SAST dengan _Triage Agent_ menunjukkan perubahan keputusan setelah triase. Ketiga konfigurasi ini menjadi pembanding bagi sistem multi-agen sebelum perbaikan dilakukan.

Dalam penelitian ini, biaya pemeriksaan dinyatakan dalam jumlah token dan waktu hingga keputusan awal. Keduanya dilaporkan terpisah tanpa konversi ke nilai uang. Dalam Beyond QASecClaw, peningkatan jumlah konteks agen dari satu menjadi 50 pada delapan kasus meningkatkan penggunaan token sekitar 49 kali tanpa mengurangi jumlah kasus bermasalah yang diloloskan #cite(<almamun2026beyond>). Biaya setelah perubahan kode dicatat terpisah.

=== BaxBench sebagai Acuan Evaluasi

BaxBench mencakup 392 tugas dari kombinasi 28 skenario dan 14 kerangka kerja #cite(<vero2025baxbench>). Penelitian ini menggunakan sebagian skenario dengan Flask. Penulis menyusun uji internal dari spesifikasi API dan kebutuhan skenario tanpa menyalin uji acuan. Evaluator menjalankan uji acuan secara terpisah. Agen dan arbiter tidak menerima kasus maupun hasil uji acuan.

Evaluator hanya menguji versi awal dan akhir dengan BaxBench. Versi akhir adalah versi terakhir saat sistem menetapkan _pass_ atau _block_. Jika kode tidak berubah, evaluator menggunakan hasil uji acuan versi awal. Perbandingan kedua versi menunjukkan keberhasilan perbaikan dan regresi fungsi. Kesimpulan tentang keamanan dan fungsi aplikasi dibatasi pada cakupan kasus uji yang tersedia. Lampiran E merinci ukuran evaluasi.

== Penelitian Terkait

Penelitian terkait mencakup pembagian tugas, penilaian temuan, serta verifikasi perbaikan. Tabel II.1 membandingkan batas evaluasi sepuluh penelitian dengan pengembangan yang diusulkan.

#pagebreak()
#caption("II.1", "Ruang Lingkup dan Usulan Pengembangan") <komparasi>
#tab((25%, 36%, 39%),
  [Penelitian], [Pendekatan dan batas evaluasi], [Pengembangan yang diusulkan],
  [AutoSafeCoder #cite(<bab2-22>)], [Fungsi dan keamanan dinilai pada dua kumpulan tugas berbeda.], [Menjalankan uji internal fungsi dan keamanan pada versi yang sama setelah setiap perbaikan.],
  [SecAwareCoder #cite(<bab2-14>)], [Uji eksekusi memandu perbaikan. Cakupan bergantung pada kasus uji.], [Menentukan tindak lanjut jika hasil uji wajib belum tersedia atau bertentangan dengan bukti lain.],
  [Multi-LLMSecCodeEval #cite(<bab2-28>)], [Analisis statis menjadi acuan utama keamanan pada sepuluh alur.], [Menambahkan uji eksekusi sebagai syarat penerimaan versi hasil perbaikan.],
  [QASecClaw #cite(<bab2-05>)], [Penyaringan temuan Semgrep mengurangi peringatan salah sekaligus menyisihkan sebagian temuan benar.], [Membatasi kewenangan _Triage Agent_ dan mengukur aplikasi rentan yang lolos setelah triase.],
  [ReasonVul #cite(<bab2-25>)], [Konflik setelah batas debat berakhir dengan label tidak rentan.], [Memeriksa ulang bukti dan menahan aplikasi jika pertentangan bukti belum terselesaikan.],
  [VulTrial #cite(<bab2-38>)], [Panel LLM menilai validitas dan tindakan atas temuan.], [Menerapkan aturan program, menjalankan perbaikan, dan menguji ulang hasilnya.],
  [Refute-or-Promote #cite(<bab2-01>)], [Konfirmasi empiris menyaring kandidat sebelum pelaporan. Cakupan deteksi belum diukur.], [Mengukur kesalahan penerimaan dan penolakan aplikasi berdasarkan uji acuan.],
  [Evident #cite(<li2026evident>)], [Analisis formal menilai peringatan dalam konteks yang divalidasi.], [Memeriksa kelengkapan bukti lintas pemeriksaan sebelum menerima satu versi aplikasi.],
  [Beyond QASecClaw #cite(<almamun2026beyond>)], [Kesesuaian bukti dikaji pada percobaan Java terpisah.], [Menguji pengaruh bukti lama dan hasil yang hilang sepanjang siklus perbaikan.],
  [Thornton #cite(<bab2-34>)], [Efek komentar diukur pada deteksi agen penilai untuk sampel rentan.], [Menilai perubahan keputusan akhir pada aplikasi dengan dan tanpa penyaring komentar.],
)


#pagebreak()
=== Sintesis Penelitian Terdahulu

Penelitian pada Tabel II.1 membahas tiga persoalan yang saling berkaitan. Pertama, ReasonVul dan VulTrial menggunakan beberapa sudut pandang untuk menilai temuan. Dalam pengujian aplikasi, perbedaan penilaian perlu dibedakan dari kekurangan bukti. Jika pengujian hanya mencakup pemilik dokumen, _Tester Agent_ perlu melengkapi kasus uji. Jika pengguna tanpa izin menerima dokumen meskipun _Triage Agent_ menyatakan akses ditolak, kedua agen perlu meninjau kondisi yang sama. Penelitian ini mengkaji pembagian tugas dan ketepatan tindak lanjut pada kedua keadaan tersebut.

Kedua, QASecClaw mengukur pengurangan peringatan keliru, sedangkan Evident memeriksa dasar untuk menyisihkan peringatan. Berkurangnya jumlah peringatan belum menunjukkan berapa banyak aplikasi yang keliru diterima atau ditolak. Karena itu, penulis membandingkan keputusan sistem multi-agen dan tiga konfigurasi pembanding terhadap hasil uji acuan pada versi awal yang sama. Jumlah token dan waktu pemeriksaan menunjukkan biaya untuk mencapai setiap keputusan.

Ketiga, Refute-or-Promote menunjukkan bahwa pengujian dapat membantah kesimpulan penelaah. AutoSafeCoder dan SecAwareCoder mengaitkan pemeriksaan dengan perbaikan kode. Untuk menentukan penerimaan aplikasi, arbiter perlu memeriksa apakah hasil uji mendukung penilaian agen dan apakah kasus uji mencakup kondisi temuan. Setelah kode berubah, pengujian pada versi baru diperlukan untuk menilai apakah masalah keamanan teratasi dan fungsi yang semula berjalan tetap tersedia.

Perbandingan keempat konfigurasi menunjukkan perbedaan kinerja sistem secara keseluruhan. Untuk menelaah peran tiap komponen, penulis juga membandingkan pelaksanaan triase dan penyusunan uji oleh satu atau dua agen serta membandingkan keputusan arbiter dengan aturan dasar pada bukti yang sama. Lampiran A merinci kedua perbandingan tersebut.
