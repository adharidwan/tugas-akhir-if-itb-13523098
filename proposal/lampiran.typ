#import "tabel.typ": tab, caption
#let judul(body) = block(below: 15pt)[#strong(body)]
#judul[Lampiran A. Analisis Alternatif Solusi] <alternatif>
#caption("A.1", "Perbandingan Alternatif Solusi") <banding>
#tab((26%,39%,35%),
  [Konfigurasi],[Dasar keputusan awal],[Tujuan perbandingan],
  [Tanpa pemeriksaan],[Semua aplikasi diterima.],[Menentukan proporsi awal aplikasi yang gagal uji acuan.],
  [SAST saja],[Tahan jika Semgrep atau Bandit melaporkan temuan yang menghalangi penerimaan menurut kebijakan.],[Menilai keputusan berdasarkan hasil pemindaian.],
  [SAST dan _Triage Agent_],[Tahan jika temuan yang menghalangi penerimaan tetap ada setelah triase.],[Menilai pengaruh triase terhadap keputusan SAST.],
  [Sistem multi-agen],[Arbiter menilai temuan, hasil triase, serta uji fungsi dan keamanan.],[Mengukur kesalahan keputusan dan biaya sistem yang diusulkan.],
)

Penulis merencanakan 12–20 skenario BaxBench dengan tiga aplikasi per skenario (36–60 proyek). Jumlah akhir mengikuti hasil studi kelayakan. Seluruh variasi satu skenario masuk ke kelompok yang sama, baik pengembangan maupun evaluasi.
#pagebreak()
#judul[Lampiran B. Rancangan Alur Sistem] <alur>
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
#judul[Lampiran C. Diagram Urutan Interaksi] <urutan>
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
#judul[Lampiran D. Evaluasi dan Contoh Kasus Uji] <evaluasi>

*Aturan keputusan arbiter*

Pengendali mengulangi pemeriksaan satu kali jika bukti hilang, berasal dari versi lain, tidak mencakup kondisi yang dinilai, atau bertentangan. Jika masalah bukti berlanjut, arbiter menetapkan _block_. Jika bukti lengkap dan konsisten, berlaku aturan berikut.

+ _Pass_ jika uji fungsi dan keamanan lulus serta semua temuan yang menghalangi penerimaan telah diselesaikan.
+ _Revise_ jika salah satu atau kedua jenis uji gagal atau masih ada temuan yang menghalangi penerimaan, selama masalah dapat diperbaiki dan batas dua perbaikan belum tercapai.
+ _Block_ jika masalah tidak dapat diperbaiki oleh sistem atau masih ada setelah dua perbaikan.

#caption("D.1", "Ukuran Keberhasilan dan Biaya") <ukuran>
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
