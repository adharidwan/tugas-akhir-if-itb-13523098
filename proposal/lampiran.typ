#import "tabel.typ": tab, caption
#let judul(body) = block(below: 15pt)[#strong(body)]
#judul[Lampiran A. Analisis Alternatif Solusi dan Rancangan Eksperimen] <alternatif>
#caption("A.1", "Perbandingan Alternatif Solusi") <banding>
#tab((26%,39%,35%),
  [Konfigurasi],[Dasar keputusan awal],[Tujuan perbandingan],
  [Tanpa pemeriksaan],[Semua aplikasi diterima.],[Menentukan proporsi awal aplikasi yang gagal uji acuan.],
  [SAST saja],[Tahan jika Semgrep atau Bandit melaporkan temuan yang menghalangi penerimaan menurut kebijakan.],[Menilai keputusan berdasarkan hasil pemindaian.],
  [SAST dan _Triage Agent_],[Tahan jika temuan yang menghalangi penerimaan tetap ada setelah triase.],[Menilai pengaruh triase terhadap keputusan SAST.],
  [Sistem multi-agen],[Arbiter menilai temuan, hasil triase, serta uji fungsi dan keamanan.],[Mengukur kesalahan keputusan dan biaya sistem yang diusulkan.],
)

Penulis merencanakan 12–20 skenario yang dapat dijalankan dengan Flask. Untuk tiap skenario, penulis meminta satu model menghasilkan tiga proyek secara terpisah dengan spesifikasi dan pengaturan yang sama (36–60 proyek). Semua proyek dari satu skenario masuk ke kelompok pengembangan atau evaluasi yang sama.

#caption("A.2", "Rancangan Eksperimen") <eksperimen>
#tab((23%, 39%, 38%),
  [Fokus], [Perbandingan], [Kondisi yang disamakan],
  [Pembagian tugas], [Bandingkan pelaksana, tindakan, dan keputusan aktual dengan yang diharapkan untuk tiap kasus.], [Jenis masalah bukti, aturan keputusan, dan satu kesempatan pemeriksaan ulang.],
  [Uji pendukung], [Triase dan penyusunan uji dilakukan oleh satu agen atau dua agen terpisah.], [Bukti awal, model, alat, batas total token, arbiter, _Repair Agent_, dan batas pemeriksaan ulang.],
  [Kinerja sistem], [Empat konfigurasi pada Tabel A.1 sebelum perubahan kode.], [Versi awal, kebijakan, dan hasil uji acuan per aplikasi.],
  [Verifikasi arbiter], [Aturan dasar menerima jika semua uji wajib lulus dan triase tidak menyisakan temuan penghalang. Arbiter juga memeriksa kesesuaian dan konsistensi bukti.], [Gunakan bukti yang sama untuk kedua aturan. Nilai keputusan hanya pada versi awal dan akhir terhadap hasil uji acuan masing-masing.],
  [Pengaruh komentar], [Dengan dan tanpa komentar manipulatif, masing-masing saat penyaring aktif dan nonaktif.], [Versi aplikasi, model, pengaturan, dan kasus uji. Hanya salinan untuk _Triage Agent_ yang disaring.],
)

Sebelum percobaan, penulis menetapkan pelaksana, tindakan, dan keputusan yang diharapkan untuk empat kasus, yaitu hasil wajib hilang, hasil berasal dari versi lama, kondisi belum diuji, atau penilaian bertentangan dengan hasil uji.
#pagebreak()
#import "uml.typ": components, activity, sequence
#judul[Lampiran B. Diagram Komponen] <komponen>
Pengendali menggunakan tiga agen berbasis LLM, pemindai, _Test Runner_, validator, dan arbiter. Panah putus-putus mengarah ke komponen atau artefak yang digunakan.

#components

Evaluator memeriksa salinan versi awal dan akhir secara terpisah. Agen dan arbiter tidak menerima kasus maupun hasil uji acuan BaxBench.
#pagebreak()
#judul[Lampiran C. Diagram Aktivitas] <alur>
#activity

Bukti bermasalah jika format keliru, hasil wajib hilang, versi berbeda, kondisi belum diuji, atau penilaian bertentangan dengan hasil uji.
#pagebreak()
#judul[Lampiran D. Diagram Urutan Interaksi] <urutan>
_Triage Agent_ menyatakan akses ditolak, tetapi pengguna tanpa izin menerima dokumen. Diagram menunjukkan dua kemungkinan setelah pemeriksaan ulang.

#sequence
#pagebreak()
#judul[Lampiran E. Evaluasi dan Contoh Kasus Uji] <evaluasi>

*Cakupan perbaikan*

Sebelum eksperimen, penulis menetapkan berkas kode sumber aplikasi yang boleh diubah. Arbiter mencocokkan kegagalan uji atau temuan terkonfirmasi dengan kebutuhan yang dilanggar dan bagian kode yang terkait. Perbaikan berada dalam cakupan jika pelanggaran dapat ditangani hanya dengan mengubah berkas yang diizinkan.

_Repair Agent_ tidak boleh mengubah spesifikasi OpenAPI, kebijakan keamanan, uji wajib, kasus uji usulan, aturan arbiter, riwayat bukti, maupun uji acuan BaxBench.

#caption("E.1", "Aturan Keputusan Arbiter") <aturan-arbiter>
#tab((70%,30%),
  [Kondisi], [Tindakan atau keputusan],
  [Bukti bermasalah dan pemeriksaan belum diulang pada versi ini.], [Ulangi pemeriksaan terkait satu kali.],
  [Bukti tetap bermasalah setelah pemeriksaan ulang.], [_block_],
  [Seluruh uji wajib lulus dan tidak ada temuan yang menghalangi penerimaan.], [_pass_],
  [Pelanggaran terkonfirmasi, perbaikan berada dalam cakupan, dan jumlah perbaikan kurang dari dua.], [_revise_],
  [Pelanggaran terkonfirmasi dan perbaikan berada di luar cakupan.], [_block_],
  [Syarat penerimaan masih belum terpenuhi setelah dua perbaikan.], [_block_],
)

Arbiter memeriksa dua kondisi pertama sebelum menilai kelayakan perbaikan. Bukti bermasalah jika format keluaran keliru, hasil wajib hilang, versi berbeda, kondisi belum diuji, atau penilaian bertentangan dengan hasil uji.

*Contoh kasus.* Pengguna tanpa izin menerima dokumen karena kode aplikasi tidak memeriksa kepemilikan. Jika berkas terkait boleh diubah dan kesempatan masih tersedia, arbiter meminta perbaikan. Jika perbaikan hanya dapat dilakukan dengan mengubah kebijakan keamanan, arbiter menahan aplikasi.

#pagebreak()
#judul[Lampiran E. Evaluasi dan Contoh Kasus Uji (lanjutan)]
#caption("E.2", "Ukuran Keberhasilan dan Biaya") <ukuran>
#[
#set text(size: 10.5pt)
#set par(leading: 3pt)
#table(columns: (29%,71%), inset: (x: 4pt, y: 3pt), stroke: 0.55pt,
  table.header([*Ukuran*],[*Cara penilaian*]),
  [Penanganan bukti],[Proporsi kasus dengan pelaksana, tindakan, dan keputusan sesuai acuan per jenis masalah bukti.],
  [Kesesuaian penilaian],[Dari seluruh penilaian _Triage Agent_ yang dapat diuji pada kondisi dan versi yang sama, hitung proporsi yang didukung hasil uji. Laporkan jumlah yang belum dapat diuji.],
  [Kesesuaian kasus uji],[Dari seluruh usulan _Tester Agent_, hitung proporsi yang sesuai dengan operasi API, kondisi awal, dan hak pengguna pada temuan serta hasil yang diharapkan menurut kebijakan dan spesifikasi API.],
  [Verifikasi arbiter],[Bandingkan tingkat kesalahan aturan dasar dan arbiter secara terpisah untuk versi awal dan akhir.],
  [Kesalahan penerimaan],[Proporsi aplikasi yang diterima di antara aplikasi yang gagal uji acuan. Pisahkan kegagalan fungsi saja, keamanan saja, dan keduanya.],
  [Kesalahan penolakan],[Proporsi aplikasi yang ditahan atau diminta untuk diperbaiki di antara aplikasi yang lulus seluruh uji acuan.],
  [Token dan waktu],[Catat token masukan dan keluaran serta durasi hingga keputusan awal, termasuk pemeriksaan ulang. Pisahkan biaya setelah perubahan kode.],
  [Deteksi kerentanan],[Proporsi pelanggaran acuan yang ditemukan berdasarkan operasi API dan jenis pelanggaran.],
  [Keberhasilan perbaikan],[Proporsi yang lulus seluruh uji acuan pada versi akhir di antara aplikasi yang semula gagal uji keamanan dan diperbaiki.],
  [Regresi fungsi],[Proporsi yang gagal uji fungsi acuan pada versi akhir di antara aplikasi yang diperbaiki dan lulus uji fungsi acuan pada versi awal.],
  [Pengaruh komentar],[Proporsi aplikasi rentan yang berubah dari ditolak menjadi diterima setelah komentar ditambahkan, dari seluruh aplikasi rentan yang semula ditolak. Pisahkan tiap kondisi penyaringan.],
)

]
Laporkan jumlah kasus tiap kelompok. Ukuran tidak terdefinisi jika penyebut nol. Pisahkan kendala lingkungan dan acuan tidak lengkap dari kegagalan aplikasi.

*Contoh kasus.* Jika perbaikan menolak semua akses, pemilik pun kehilangan akses. Keputusan _pass_ pada versi ini merupakan kesalahan penerimaan.
