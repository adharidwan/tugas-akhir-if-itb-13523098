#import "tabel.typ": tab, caption
= RENCANA PELAKSANAAN

== Jadwal

Pelaksanaan Tugas Akhir diusulkan berlangsung dari Januari hingga Agustus 2027. Studi kelayakan menentukan tugas yang dapat diuji secara konsisten. Sebelum eksperimen utama dimulai, penulis menetapkan pembagian data, versi alat, konfigurasi model, dan batas pemakaian sumber daya.

#caption("IV.1", "Jadwal Pelaksanaan Tugas Akhir") <jadwal>
#tab((8%, 34%, 36%, 22%),
  [No.], [Kegiatan], [Luaran], [Waktu],
  [1], [Penyempurnaan proposal dan kajian pustaka], [Lingkup, pertanyaan penelitian, dan rancangan evaluasi], [Januari 2027],
  [2], [Studi kelayakan tugas Python pada lima kategori CWE], [Daftar tugas, kebutuhan, dan alasan eksklusi], [Jan–Feb 2027],
  [3], [Penyusunan acuan pengujian serta pemisahan data], [Uji fungsi dan keamanan, label acuan, serta kelompok tugas], [Februari 2027],
  [4], [Perancangan bukti dan aturan arbiter], [Skema hasil, aturan keputusan, dan contoh kasus uji], [Feb–Mar 2027],
  [5], [Implementasi pemindai, pelaksana uji, validator, dan arbiter], [Alur pemeriksaan dasar serta rekaman keputusan], [Maret 2027],
  [6], [Integrasi agen, sanitizer, dan alur perbaikan], [Prototipe lengkap serta pembanding], [April 2027],
  [7], [Uji awal pada data pengembangan], [Konfigurasi eksperimen dan anggaran per tugas], [Mei 2027],
  [8], [Eksperimen utama, uji kegagalan, dan analisis], [Perbandingan keputusan, hasil patch, ketahanan, dan biaya], [Jun–Jul 2027],
  [9], [Penulisan dan revisi laporan], [Naskah serta artefak eksperimen], [Jan–Agu 2027],
  [10], [Persiapan dan pelaksanaan sidang], [Laporan akhir serta bahan presentasi], [Jul–Agu 2027],
)

#pagebreak()
== Risiko

Lima risiko pada Tabel IV.2 dipilih berdasarkan pengaruhnya terhadap validitas hasil dan kelancaran pelaksanaan. Perkiraan kemungkinan dan dampak bersifat kualitatif dan akan ditinjau kembali setelah studi kelayakan.

#caption("IV.2", "Risiko dan Rencana Mitigasi") <risiko>
#tab((7%, 23%, 14%, 15%, 13%, 28%),
  [No.], [Risiko], [Kategori], [Peluang], [Dampak], [Mitigasi],
  [1], [Tugas memerlukan dependensi atau konteks yang sulit disediakan.], [Teknis], [Tinggi], [Tinggi], [Uji kelayakan per tugas. Catat alasan eksklusi serta jumlah kasus yang tersedia per CWE.],
  [2], [Label acuan keliru atau kasus serupa muncul di dua kelompok data.], [Metode], [Sedang], [Tinggi], [Kelompokkan tugas menurut asalnya. Tinjau sampel label dan pisahkan acuan evaluasi dari masukan agen.],
  [3], [Hasil lama atau hasil yang tidak lengkap memengaruhi keputusan.], [Teknis], [Sedang], [Tinggi], [Periksa identitas versi dan kelengkapan hasil. Uji skenario kegagalan sebelum eksperimen utama.],
  [4], [Biaya model melebihi anggaran atau layanan terputus.], [Operasi], [Sedang], [Tinggi], [Estimasi biaya pada data pengembangan. Batasi token dan simpan hasil tiap tugas agar proses dapat dilanjutkan.],
  [5], [Patch berulang atau menghilangkan fungsi yang diperlukan.], [Teknis], [Sedang], [Tinggi], [Batasi perbaikan hingga dua ronde. Periksa pengulangan versi dan jalankan kembali uji fungsi serta keamanan.],
)

Jika jumlah kasus layak uji berbeda jauh antarkategori, hasil akan dilaporkan per kategori beserta jumlah sampelnya. Pemeriksaan yang gagal dijalankan dicatat secara terpisah agar pengaruh kegagalan terhadap cakupan keputusan dapat ditinjau.
