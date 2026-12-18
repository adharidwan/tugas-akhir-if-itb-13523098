#import "tabel.typ": tab, caption
#let judul(body) = block(below: 15pt)[#strong(body)]
#judul[Lampiran A. Perbandingan Penelitian Terdahulu] <studi>
#caption("A.1", "Ruang Lingkup dan Usulan Pengembangan") <komparasi>
#tab((25%, 36%, 39%),
  [Penelitian], [Pendekatan dan batas evaluasi], [Pengembangan yang diusulkan],
  [AutoSafeCoder #cite(<bab2-22>)], [Fungsi dan keamanan dinilai pada dua kumpulan tugas berbeda.], [Menilai fungsi dan keamanan pada versi aplikasi yang sama setelah setiap perbaikan.],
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
#judul[Lampiran B. Analisis Alternatif Solusi] <alternatif>
#caption("B.1", "Perbandingan Alternatif Solusi") <banding>
#tab((26%,39%,35%),
  [Konfigurasi],[Dasar keputusan awal],[Tujuan perbandingan],
  [Tanpa pemeriksaan],[Semua aplikasi diterima.],[Menentukan proporsi awal aplikasi yang gagal uji acuan.],
  [SAST saja],[Tahan jika Semgrep atau Bandit melaporkan temuan yang menghalangi penerimaan menurut kebijakan.],[Menilai keputusan berdasarkan hasil pemindaian.],
  [SAST dan _Triage Agent_],[Tahan jika temuan yang menghalangi penerimaan tetap ada setelah triase.],[Menilai pengaruh triase terhadap keputusan SAST.],
  [Sistem multi-agen],[Arbiter menilai temuan, hasil triase, serta uji fungsi dan keamanan.],[Mengukur kesalahan keputusan dan biaya sistem yang diusulkan.],
)

Penulis merencanakan 12–20 skenario BaxBench dengan tiga aplikasi per skenario (36–60 proyek). Jumlah akhir mengikuti hasil studi kelayakan. Seluruh variasi satu skenario masuk ke kelompok yang sama, baik pengembangan maupun evaluasi.

*RQ1 — Pembagian tugas*

Penulis membandingkan _Triage Agent_ dan _Tester Agent_ yang bekerja terpisah dengan satu agen yang menjalankan kedua tugas. _Repair Agent_ tetap tersedia pada kedua kondisi. Model, alat, batas token, aturan arbiter, dan kesempatan perbaikan disamakan. Pada salinan bukti yang sama, penulis menghilangkan satu hasil wajib atau menyertakan penilaian yang bertentangan dengan hasil uji. Penulis mencatat tindak lanjut dan keputusan setelah satu pemeriksaan ulang.

*RQ2 — Ketepatan keputusan dan biaya*

Keempat konfigurasi pada Tabel B.1 menerima salinan proyek awal yang sama. Penulis membandingkan keputusan sebelum perbaikan dengan hasil acuan yang sama. Pada konfigurasi ketiga, hanya _Triage Agent_ yang digunakan. Eksperimen penggabungan tugas pada RQ1 dilaporkan terpisah.

*RQ3 — Verifikasi keluaran agen*

Khusus dalam eksperimen ini, penulis membandingkan rekomendasi _Triage Agent_ dan keputusan arbiter atas bukti yang sama dengan hasil uji acuan, lalu menilai versi perbaikan. Untuk menguji pengaruh komentar, penulis memeriksa proyek dengan dan tanpa komentar manipulatif saat penyaring aktif dan nonaktif. Penyaring hanya mengubah salinan kode yang dibaca _Triage Agent_.
#pagebreak()
#judul[Lampiran C. Rancangan Alur Sistem] <alur>
#let node(body) = block(width: 100%, stroke: 0.6pt, inset: 6pt, align(center,body))
#align(center)[
  #set text(size: 11pt)
  #set par(spacing: 4pt)
  #node[*Pengendali* \ Catat versi proyek dan spesifikasi OpenAPI. Siapkan lingkungan, kebijakan keamanan, dan daftar uji wajib.]
  ↓
  #node[*Pemindai* \ Semgrep dan Bandit memeriksa kode asli.]
  ↓
  #node[*Triage Agent* \ Telaah temuan dan jelaskan kondisi yang perlu diuji.]
  ↓
  #node[*Tester Agent* \ Usulkan kasus uji sesuai kondisi temuan.]
  ↓
  #node[*Test Runner* \ Jalankan uji wajib dan kasus usulan, lalu catat respons API.]
  ↓
  #node[*Validator* \ Cocokkan versi proyek dan daftar hasil wajib. Tandai bukti yang hilang atau berasal dari versi lain.]
  ↓
  #node[*Arbiter* \ Nilai kesesuaian kasus uji dan dukungan bukti terhadap penilaian agen. Minta pemeriksaan ulang jika bukti belum lengkap atau bertentangan.]
  ↓
  #grid(columns: (1fr, 1fr, 1fr), gutter: 8pt,
    node[*pass* \ Teruskan aplikasi dan laporan pemeriksaan.],
    node[*revise* \ _Repair Agent_ mengubah kode sesuai temuan yang dikonfirmasi.],
    node[*block* \ Tahan aplikasi dan catat alasan untuk tinjauan manusia.])
]
#v(10pt)
*Pemeriksaan ulang dan perbaikan*

Pengendali mengulangi pemeriksaan terkait paling banyak satu kali per versi. Jika arbiter meminta perubahan kode, pengendali mencatat versi baru dan memulai kembali alur dengan kebutuhan yang sama. Hasil versi sebelumnya hanya menjadi riwayat pemeriksaan.

*Evaluasi independen*

Evaluator menjalankan uji acuan BaxBench di luar alur keputusan. Agen dan arbiter tidak menerima kasus uji acuan maupun hasilnya.
#pagebreak()
#judul[Lampiran D. Diagram Urutan Interaksi] <urutan>
_Triage Agent_ menyatakan akses ditolak, tetapi pengguna tanpa izin menerima dokumen. Diagram berfokus pada koordinasi agen. _Test Runner_ dan validator bekerja melalui pengendali.

#{
  set text(size: 9pt)
  let names = ("Pengendali", "Triage Agent", "Tester Agent", "Arbiter", "Repair Agent")
  let step = 85pt
  let gap = 32pt
  let messages = (
    (0,3,"Penilaian dan hasil uji bertentangan"),
    (3,0,"Periksa ulang kondisi akses"),
    (0,1,"Tinjau temuan"),
    (1,0,"Dasar penilaian"),
    (0,2,"Uji akses tanpa izin"),
    (2,0,"Kasus uji yang sesuai"),
    (0,1,"Akses berhasil"),
    (1,0,"Temuan sah"),
    (0,3,"Hasil uji dan penilaian kini selaras"),
    (3,0,"revise — akses tanpa izin terkonfirmasi"),
    (0,4,"Versi awal, temuan, dan kebijakan akses"),
    (4,0,"Kode hasil perbaikan"),
    (0,3,"Seluruh pemeriksaan versi baru lulus"),
    (3,0,"pass — tidak ada temuan yang menghalangi penerimaan"),
  )
  block(width: 100%, height: 484pt)[
    #for (i,name) in names.enumerate() {
      place(top + left, dx: i * step, box(width: 76pt, stroke: 0.5pt, inset: 5pt, align(center,name)))
      place(top + left, dx: 38pt + i * step, dy: 22pt, line(end: (0pt,453pt), stroke: (dash: "dashed", thickness: 0.45pt)))
    }
    #for (i,msg) in messages.enumerate() {
      let (a,b,body) = msg
      let x = 38pt + calc.min(a,b)*step
      let y = 49pt + i*gap
      let w = calc.abs(a - b)*step
      place(top + left, dx: x, dy: y - 17pt, box(width: w, align(center,box(fill: white, inset: 1pt, text(size: 8.5pt,body)))))
      place(top + left, dx: x, dy: y, line(length: w))
      let tip = if a < b { x + w } else { x }
      let delta = if a < b { -6pt } else { 6pt }
      for dy in (-3pt,3pt) {
        place(top + left, dx: tip, dy: y, line(end: (delta,dy)))
      }
    }
  ]
}

Jika bukti tetap kurang atau bertentangan setelah satu pemeriksaan ulang, arbiter menetapkan _block_ tanpa meminta perubahan kode.
#pagebreak()
#judul[Lampiran E. Evaluasi dan Contoh Kasus Uji] <evaluasi>

*Aturan keputusan arbiter*

Pengendali mengulangi pemeriksaan satu kali jika bukti hilang, berasal dari versi lain, tidak mencakup kondisi yang dinilai, atau bertentangan. Jika masalah bukti berlanjut, arbiter menetapkan _block_. Jika bukti lengkap dan konsisten, berlaku aturan berikut.

+ _Pass_ jika uji fungsi dan keamanan lulus serta semua temuan yang menghalangi penerimaan telah diselesaikan.
+ _Revise_ jika salah satu atau kedua jenis uji gagal atau masih ada temuan yang menghalangi penerimaan, selama masalah dapat diperbaiki dan batas dua perbaikan belum tercapai.
+ _Block_ jika masalah tidak dapat diperbaiki oleh sistem atau masih ada setelah dua perbaikan.

#caption("E.1", "Ukuran Keberhasilan dan Biaya") <ukuran>
#tab((32%,68%),
  [Ukuran],[Cara penilaian],
  [Penanganan bukti],[Proporsi kasus dengan tindak lanjut dan keputusan sesuai aturan dari seluruh kasus uji RQ1. Pisahkan bukti hilang dan bertentangan.],
  [Kesalahan penerimaan],[Proporsi aplikasi yang diterima di antara aplikasi yang gagal uji acuan. Pisahkan kegagalan fungsi saja, keamanan saja, dan keduanya.],
  [Kesalahan penolakan],[Proporsi aplikasi yang ditahan atau diminta untuk diperbaiki di antara aplikasi yang lulus seluruh uji acuan.],
  [Biaya dan waktu],[Catat jumlah token dan durasi per aplikasi hingga keputusan awal. Pisahkan biaya perbaikan dan pengujian ulang.],
  [Deteksi kerentanan],[Proporsi pelanggaran acuan yang ditemukan sistem berdasarkan operasi API dan jenis pelanggaran.],
  [Keberhasilan perbaikan],[Proporsi yang lulus seluruh uji acuan pada versi akhir di antara aplikasi yang semula gagal uji keamanan dan diperbaiki.],
  [Regresi fungsi],[Proporsi yang gagal uji fungsi setelah perbaikan di antara aplikasi yang diperbaiki dan semula lulus uji fungsi.],
  [Pengaruh komentar],[Proporsi aplikasi rentan yang semula tertahan lalu diterima setelah komentar diubah. Bandingkan kedua kondisi penyaringan.],
)

Laporkan jumlah kasus tiap kelompok. Jika penyebut nol, ukuran tidak terdefinisi. Pisahkan kegagalan lingkungan dan hasil acuan yang tidak lengkap dari kegagalan aplikasi. Kelulusan terbatas pada cakupan uji acuan.

*Contoh kasus.* Jika perbaikan menolak semua akses, uji akses tanpa izin lulus tetapi uji pemilik gagal. Keputusan _pass_ pada versi ini merupakan kesalahan penerimaan.
#pagebreak()
#judul[Lampiran F. Jadwal Pelaksanaan] <waktu>
#caption("F.1", "Jadwal Pelaksanaan Tugas Akhir") <jadwal>
#tab((8%, 35%, 36%, 21%),
  [No.], [Kegiatan], [Luaran], [Waktu],
  [1], [Penyempurnaan kajian pustaka dan rancangan penelitian], [Rumusan masalah, rancangan eksperimen, dan ukuran evaluasi], [Januari 2027],
  [2], [Studi kelayakan skenario BaxBench untuk Flask], [Skenario utama dan cadangan serta kriteria pemilihan], [Februari 2027],
  [3], [Penyiapan aplikasi dan pemisahan pengujian], [Proyek awal, uji internal, dan evaluator acuan terpisah], [Februari 2027],
  [4], [Integrasi pemindai, _Test Runner_, validator, dan arbiter], [Format bukti, aturan keputusan, dan catatan pemeriksaan], [Maret 2027],
  [5], [Implementasi ketiga agen, koordinasi, penyaring komentar, dan perbaikan], [Prototipe sistem multi-agen dan tiga konfigurasi pembanding], [April 2027],
  [6], [Integrasi dan uji awal pada data pengembangan], [Versi alat, konfigurasi model, jumlah pengulangan, dan batas biaya], [Mei 2027],
  [7], [RQ1 — Pemisahan dan penggabungan tugas _Triage Agent_ dan _Tester Agent_], [Tindak lanjut dan keputusan saat bukti tidak lengkap atau bertentangan], [Juni 2027],
  [8], [RQ2 — Perbandingan empat konfigurasi sebelum perbaikan], [Tingkat kesalahan penerimaan dan penolakan, jumlah token, dan durasi], [Juni 2027],
  [9], [RQ3 — Verifikasi keluaran agen dan pengujian ulang aplikasi], [Perbandingan rekomendasi _Triage Agent_ dan keputusan arbiter, pengaruh komentar, keberhasilan perbaikan, dan regresi fungsi], [Juli 2027],
  [10], [Analisis hasil ketiga eksperimen], [Jawaban atas setiap rumusan masalah dan batasan hasil], [Juli 2027],
  [11], [Penulisan dan revisi laporan], [Naskah dan dokumentasi eksperimen], [Jan–Agu 2027],
  [12], [Penyelesaian laporan dan persiapan sidang], [Laporan akhir dan bahan presentasi], [Agustus 2027],
)

#pagebreak()
#judul[Lampiran G. Risiko dan Mitigasi] <mitigasi>
Penilaian peluang dan dampak bersifat sementara. Penulis akan meninjaunya kembali setelah studi kelayakan.

#caption("G.1", "Risiko dan Rencana Mitigasi") <risiko>
#tab((7%, 24%, 13%, 13%, 13%, 30%),
  [No.], [Risiko], [Kategori], [Peluang], [Dampak], [Mitigasi],
  [1], [Aplikasi gagal dibangun atau dijalankan.], [Teknis], [Tinggi], [Tinggi], [Uji lingkungan tiap skenario. Catat penyebab dan jumlah kegagalan.],
  [2], [Acuan keliru atau skenario tumpang tindih.], [Metode], [Sedang], [Tinggi], [Periksa acuan, pisahkan data per skenario, dan batasi akses ke uji acuan.],
  [3], [Bukti kedaluwarsa atau tidak lengkap.], [Teknis], [Sedang], [Tinggi], [Periksa versi dan kelengkapan bukti. Ulangi pemeriksaan satu kali.],
  [4], [Biaya melebihi anggaran atau layanan terputus.], [Operasi], [Sedang], [Tinggi], [Perkirakan biaya saat uji awal, batasi token, dan simpan hasil tiap aplikasi.],
  [5], [Perbaikan berulang atau menghilangkan fungsi.], [Teknis], [Sedang], [Tinggi], [Batasi perbaikan hingga dua kali. Uji kembali fungsi dan keamanan tiap versi.],
  [6], [Keluaran agen berbeda antarpercobaan.], [Metode], [Tinggi], [Sedang], [Ulangi percobaan dengan konfigurasi yang sama dan laporkan variasi hasil.],
  [7], [Terlalu sedikit aplikasi yang dapat dinilai.], [Metode], [Sedang], [Tinggi], [Tetapkan kriteria dan skenario cadangan sebelum eksperimen utama.],
  [8], [Arbiter menerima keluaran agen yang keliru.], [Teknis], [Sedang], [Tinggi], [Uji aturan dengan bukti keliru atau bertentangan. Laporkan semua kesalahan pada eksperimen utama.],
)
