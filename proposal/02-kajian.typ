= KAJIAN PUSTAKA

== Keamanan Aplikasi Hasil LLM

Uji fungsi memeriksa apakah program memberikan hasil yang diminta. Uji keamanan memeriksa apakah program mematuhi batasan yang ditetapkan, termasuk saat menerima masukan di luar kondisi normal. Spesifikasi program menjadi dasar pemilihan kedua jenis uji #cite(<black2021verification>).

Hasil pengukuran keamanan bergantung pada jenis tugas, bahasa pemrograman, dan alat yang digunakan. CyberSecEval mengukur kecenderungan model menghasilkan kode rentan pada tugas tertentu #cite(<bab2-07>). Studi pada percakapan pengembang menggunakan potongan kode dengan konteks yang beragam #cite(<bab2-06>) #cite(<bab2-15>). Perbedaan sampel ini membatasi perbandingan langsung antarstudi.

=== Pengujian Aplikasi dengan BaxBench

SecurityEval dan LLMSecEval menyediakan tugas pembuatan kode #cite(<bab2-31>) #cite(<bab2-35>). Penelitian ini memerlukan aplikasi yang dapat dijalankan agar perilakunya bisa diamati melalui API.

BaxBench memasangkan skenario layanan dengan kerangka kerja untuk menghasilkan 392 tugas pembuatan aplikasi backend. Setiap skenario menjelaskan API yang harus disediakan. Pengujian mencakup fungsi layanan dan keamanan aplikasi saat dijalankan #cite(<vero2025baxbench>). Penelitian ini menggunakan sebagian skenario untuk menilai keputusan arbiter dan hasil perbaikan pada aplikasi yang sama.

== Pemeriksaan Statis dan Penilaian Temuan

SAST memeriksa kode tanpa menjalankannya. Semgrep mencocokkan kode dengan aturan, sedangkan Bandit menelusuri struktur sintaksis Python #cite(<semgrepclireference>) #cite(<banditdocumentation>). Cakupan setiap alat bergantung pada aturan yang digunakan. Alat dapat melewatkan kerentanan atau menandai kode yang sebenarnya memenuhi persyaratan #cite(<bab2-12>) #cite(<bab2-28>).

Penelaahan awal atas peringatan disebut triase. SAST-Genius dan QASecClaw menggunakan LLM untuk menilai konteks peringatan #cite(<bab2-02>) #cite(<bab2-05>). Pada 2.740 kasus Java dalam OWASP Benchmark, QASecClaw mengurangi peringatan keliru dari 560 menjadi 64. Jumlah temuan benar juga turun dari 1.273 menjadi 1.233 #cite(<bab2-05>). Karena itu, evaluasi triase perlu memperhitungkan temuan benar yang ikut tersisih.

== Pengambilan Keputusan dalam Sistem Multi-Agen

Agen dapat menilai kode dari sudut pandang berbeda. ReasonVul menggunakan tiga cara penalaran dan menggunakan debat antaragen ketika hasilnya berbeda. Jika batas debat tercapai tanpa kesepakatan, sistem menggolongkan kode sebagai tidak rentan #cite(<bab2-25>). VulTrial menyerahkan penilaian akhir kepada panel berbasis LLM setelah agen membahas temuan dan sanggahan #cite(<bab2-38>).

Refute-or-Promote mensyaratkan konfirmasi melalui pengujian sebelum temuan dilaporkan #cite(<bab2-01>). Dalam Evident, LLM menyiapkan konteks analisis. Setelah konteks tersebut divalidasi, Frama-C/Eva menilai apakah peringatan dapat disisihkan #cite(<li2026evident>). Kedua pendekatan menunjukkan cara memeriksa alasan yang diajukan agen.

Beyond QASecClaw menguji kesesuaian bukti dengan program dan sifat yang diperiksa. Pada delapan kasus kontrol, penambahan jumlah konteks agen dari satu menjadi 50 meningkatkan pemakaian token sekitar 49 kali tanpa mengurangi jumlah kasus bermasalah yang dinyatakan lolos #cite(<almamun2026beyond>). Temuan ini mendasari perbandingan jumlah agen dengan batas penggunaan model yang sama.

== Perbaikan dan Pengujian Ulang

AutoSafeCoder memadukan pembuatan kode, penelaahan, dan pengujian dengan variasi masukan. Pada SecurityEval, Bandit menandai 44 dari 121 keluaran AutoSafeCoder dan 59 dari 121 keluaran model pembanding. Peneliti mengukur fungsi pada kumpulan tugas lain, yaitu HumanEval #cite(<bab2-22>). Hasil tersebut belum menjelaskan apakah setiap perbaikan mempertahankan fungsi kode yang sama.

CodeSecEval menyediakan uji fungsi dan keamanan untuk setiap tugas. SecAwareCoder menggunakan hasil eksekusi untuk memperbaiki kode #cite(<bab2-14>). Pendekatan ini memungkinkan peneliti memeriksa apakah perbaikan mengatasi masalah awal sekaligus mempertahankan fungsi yang diminta.

== Pengaruh Komentar terhadap Penilaian Agen

Komentar dalam kode dapat memuat instruksi yang ditujukan kepada agen penilai. Thornton menguji delapan model pada 100 cuplikan kode rentan. Secara keseluruhan, perubahan deteksi akibat komentar manipulatif tidak signifikan secara statistik. Penghapusan komentar justru menurunkan deteksi pada sebagian model #cite(<bab2-34>). Evaluasi penyaringan komentar perlu mencakup kode dengan dan tanpa komentar manipulatif.

== Penelitian Terkait

Studi terdahulu telah menguji perbaikan kode, penyaringan peringatan, serta kesesuaian bukti. Lampiran A membandingkan sepuluh studi berdasarkan keputusan yang diambil dan cara mengevaluasinya.

Penelitian ini mengkaji keputusan penerimaan satu versi aplikasi ketika hasil pemeriksaan wajib hilang, bertentangan, atau berasal dari versi sebelumnya. Evaluasi menelusuri apakah perubahan penilaian agen turut mengubah keputusan akhir dan apakah kode yang diperbaiki tetap memenuhi kebutuhan semula.
