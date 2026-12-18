#import "tabel.typ": tab, caption
#let judul(body) = block(below: 15pt)[#strong(body)]
#judul[Lampiran A. Perbandingan Penelitian Terdahulu] <studi>
#caption("A.1", "Ruang Lingkup dan Usulan Pengembangan") <komparasi>
#tab((25%, 36%, 39%),
  [Penelitian], [Pendekatan dan batas evaluasi], [Pengembangan yang diusulkan],
  [AutoSafeCoder #cite(<bab2-22>)], [Fungsi dan keamanan dinilai pada dua kumpulan tugas berbeda.], [Menilai fungsi dan keamanan pada versi aplikasi yang sama setelah setiap perbaikan.],
  [SecAwareCoder #cite(<bab2-14>)], [Uji eksekusi memandu perbaikan. Cakupan bergantung pada kasus uji.], [Menentukan tindak lanjut jika hasil uji wajib belum tersedia atau bertentangan dengan bukti lain.],
  [Multi-LLMSecCodeEval #cite(<bab2-28>)], [Analisis statis menjadi acuan utama keamanan pada sepuluh alur.], [Menambahkan uji eksekusi sebagai syarat penerimaan versi hasil perbaikan.],
  [QASecClaw #cite(<bab2-05>)], [Penyaringan temuan Semgrep mengurangi peringatan salah sekaligus menyisihkan sebagian temuan benar.], [Membatasi kewenangan agen penilai dan mengukur aplikasi rentan yang lolos setelah triase.],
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
#tab((25%,37%,38%),
  [Alternatif],[Dasar keputusan],[Hal yang diukur],
  [SAST saja],[Peringatan Semgrep dan Bandit menurut aturan yang ditetapkan.],[Kesalahan penerimaan dan penolakan aplikasi.],
  [SAST dan satu agen],[Agen menilai konteks setiap peringatan.],[Perubahan jumlah temuan benar dan keliru setelah triase serta biaya penelaahan.],
  [Sistem multi-agen],[Arbiter menilai hasil pemindaian, penelaahan agen, dan pengujian pada versi yang sama.],[Ketepatan penerimaan, keberhasilan perbaikan, waktu, dan penggunaan token.],
)

*Pengendalian kondisi eksperimen*

Rencana awal mencakup 12–20 skenario evaluasi BaxBench dengan tiga hasil generasi per skenario, sehingga tersedia 36–60 proyek awal. Jumlah akhir ditetapkan setelah studi kelayakan. Semua variasi satu skenario masuk ke kelompok data yang sama.

Setiap metode menerima salinan proyek awal yang sama. Kondisi tanpa pemeriksaan meneruskan semua aplikasi. SAST menahan aplikasi jika ada temuan yang menurut kebijakan menghalangi penerimaan. Pada kondisi satu agen, keputusan mengikuti temuan yang dipertahankan setelah triase. Pengujian acuan dilakukan secara terpisah untuk semua kondisi.

Untuk mengukur pengaruh pembagian tugas, satu agen akan menjalankan peran penilai dan penguji sekaligus. Model, akses alat, aturan keputusan, batas token, dan kesempatan perbaikan disamakan dengan sistem multi-agen.

Untuk mengukur pengaruh arbiter, agen penilai dan arbiter masing-masing menerima bukti yang sama. Perbandingan dilakukan sebelum perbaikan agar perbedaan versi kode tidak memengaruhi hasil.

Untuk mengukur pengaruh penyaring komentar, penulis membandingkan setiap aplikasi dengan dan tanpa komentar manipulatif. Kedua versi diperiksa dengan penyaring aktif dan nonaktif.
#pagebreak()
#judul[Lampiran C. Rancangan Alur Sistem] <alur>
#let node(body) = block(width: 100%, stroke: 0.6pt, inset: 7pt, align(center,body))
#align(center)[
  #set text(size: 11pt)
  #set par(spacing: 4pt)
  #node[Proyek aplikasi backend dan spesifikasi OpenAPI]
  ↓
  #node[Pengendali menyiapkan lingkungan, kebijakan, dan uji internal]
  ↓
  #grid(columns: (1fr, 1fr), gutter: 10pt,
    node[*Pemindaian dan triase* \ Pemindaian kode asli dan penelaahan temuan],
    node[*Pengujian* \ Uji fungsi dan keamanan melalui API aplikasi])
  ↓
  #node[*Validasi* \ Periksa versi, kelengkapan, dan kesesuaian bukti]
  ↓
  #node[*Evidence-Based Arbiter* \ Periksa ulang hasil yang hilang atau bertentangan sesuai batas pengulangan]
  ↓
  #grid(columns: (1fr, 1fr, 1fr), gutter: 7pt,
    node[*pass* \ Seluruh syarat terpenuhi. \ ↓ \ Teruskan aplikasi dan laporan bukti.],
    node[*revise* \ Masalah dapat diperbaiki dan masih ada kesempatan. \ ↓ \ Agen memperbaiki kode.],
    node[*block* \ Bukti tetap kurang atau masalah belum teratasi saat batas tercapai. \ ↓ \ Tinjauan manusia.])
]
#v(12pt)
Setelah _revise_, versi baru kembali ke awal alur dengan kebutuhan yang sama. Setiap versi memiliki catatan pemeriksaan sendiri. Setiap aplikasi dapat diperbaiki dua kali.
#pagebreak()
#judul[Lampiran D. Diagram Urutan Interaksi] <urutan>
Contoh berikut menggambarkan satu aplikasi yang memerlukan perbaikan. Waktu berjalan dari atas ke bawah. Kolom pemeriksa mencakup pemindaian, triase, pengujian, dan validasi.

#{
  set text(size: 10pt)
  let names = ("Pengendali", "Pemeriksa", "Arbiter", "Perbaikan")
  let step = 108pt
  let gap = 39pt
  let messages = (
    (0,1,"Proyek dan OpenAPI"),
    (1,0,"Bukti versi awal"),
    (0,2,"Bukti tervalidasi dan aturan"),
    (2,0,"revise — kebutuhan belum terpenuhi"),
    (0,3,"Proyek, temuan, dan kebijakan"),
    (3,0,"Usulan versi baru"),
    (0,1,"Uji ulang versi baru"),
    (1,0,"Bukti versi baru"),
    (0,2,"Hasil lengkap untuk versi baru"),
    (2,0,"pass — seluruh syarat terpenuhi"),
  )
  block(width: 100%, height: 433pt)[
    #for (i,name) in names.enumerate() {
      place(top + left, dx: i * step, box(width: 72pt, stroke: 0.5pt, inset: 5pt, align(center,name)))
      place(top + left, dx: 36pt + i * step, dy: 22pt, line(end: (0pt,400pt), stroke: (dash: "dashed", thickness: 0.45pt)))
    }
    #for (i,msg) in messages.enumerate() {
      let (a,b,body) = msg
      let x = 36pt + calc.min(a,b)*step
      let y = 55pt + i*gap
      let w = calc.abs(a - b)*step
      place(top + left, dx: x, dy: y - 17pt, box(width: w, align(center,box(fill: white, inset: 1pt, text(size: 9pt,body)))))
      place(top + left, dx: x, dy: y, line(length: w))
      let tip = if a < b { x + w } else { x }
      let delta = if a < b { -6pt } else { 6pt }
      for dy in (-3pt,3pt) {
        place(top + left, dx: tip, dy: y, line(end: (delta,dy)))
      }
    }
  ]
}

Jika hasil wajib tetap hilang setelah satu pengulangan, arbiter mengembalikan _block_. Pengendali menyimpan alasan penahanan bersama identitas versi yang diperiksa.

#pagebreak()
#judul[Lampiran E. Evaluasi dan Contoh Kasus Uji] <evaluasi>
#caption("E.1", "Ukuran Keberhasilan dan Biaya") <ukuran>
Evaluator menjalankan uji acuan BaxBench secara terpisah pada versi awal dan versi akhir. Keputusan awal dinilai sebelum perbaikan. Aplikasi yang gagal dijalankan atau tidak memiliki hasil acuan lengkap dilaporkan terpisah beserta penyebabnya.

#tab((32%,68%),
  [Ukuran],[Cara penilaian],
  [Deteksi kerentanan],[Proporsi pelanggaran yang terkonfirmasi oleh uji acuan dan ditemukan sistem dari seluruh pelanggaran acuan. Cocokkan operasi API dan jenis pelanggaran.],
  [Kesalahan penerimaan],[Proporsi aplikasi yang mendapat _pass_ di antara aplikasi yang gagal uji keamanan acuan.],
  [Kesalahan penolakan],[Proporsi aplikasi yang mendapat _revise_ atau _block_ di antara aplikasi yang lulus seluruh uji acuan.],
  [Keberhasilan perbaikan],[Proporsi aplikasi yang lulus seluruh uji acuan setelah perbaikan dari aplikasi yang semula gagal uji keamanan dan masuk tahap perbaikan.],
  [Regresi fungsi],[Proporsi aplikasi yang gagal uji fungsi setelah perbaikan dari aplikasi yang diperbaiki dan semula lulus uji fungsi.],
  [Pengaruh komentar],[Dari aplikasi rentan yang semula tertahan, hitung proporsi yang mendapat _pass_ setelah perubahan komentar. Bandingkan kedua kondisi penyaringan.],
  [Biaya dan waktu],[Bandingkan jumlah token dan durasi hingga keputusan awal per aplikasi. Catat biaya dan waktu perbaikan serta pengujian ulang secara terpisah.],
)

Setiap ukuran dilaporkan bersama jumlah kasusnya. Jika penyebut nol, ukuran dinyatakan tidak terdefinisi. Kelulusan berlaku dalam cakupan uji acuan.

*Contoh kasus uji*

Pada layanan dokumen, pemilik harus dapat membaca dokumennya dan pengguna lain harus ditolak. Perbaikan yang menolak semua akses menyebabkan regresi fungsi jika pemilik sebelumnya dapat membaca dokumen. Arbiter meminta perbaikan selama kesempatan masih tersedia.
#pagebreak()
#judul[Lampiran F. Jadwal Pelaksanaan] <waktu>
#caption("F.1", "Jadwal Pelaksanaan Tugas Akhir") <jadwal>
#tab((8%, 34%, 36%, 22%),
  [No.], [Kegiatan], [Luaran], [Waktu],
  [1], [Penyempurnaan proposal dan kajian pustaka], [Lingkup, pertanyaan penelitian, dan rancangan evaluasi], [Januari 2027],
  [2], [Studi kelayakan skenario BaxBench untuk Flask], [Daftar skenario, spesifikasi API, dan alasan pemilihan], [Jan–Feb 2027],
  [3], [Penyiapan aplikasi dan pemisahan pengujian], [Versi awal aplikasi, uji internal, dan evaluator terpisah], [Februari 2027],
  [4], [Perancangan format bukti dan aturan arbiter], [Skema hasil, aturan keputusan, dan contoh kasus uji], [Feb–Mar 2027],
  [5], [Implementasi pemindai, pelaksana uji, validator, dan arbiter], [Alur pemeriksaan dasar serta rekaman keputusan], [Maret 2027],
  [6], [Integrasi agen, penyaring komentar, dan alur perbaikan], [Prototipe lengkap serta pembanding], [April 2027],
  [7], [Uji awal pada data pengembangan], [Konfigurasi eksperimen dan anggaran per aplikasi], [Mei 2027],
  [8], [Eksperimen utama, uji kegagalan, dan analisis], [Perbandingan keputusan, hasil perbaikan, ketahanan, dan biaya], [Jun–Jul 2027],
  [9], [Penulisan dan revisi laporan], [Naskah serta artefak eksperimen], [Jan–Agu 2027],
  [10], [Persiapan dan pelaksanaan sidang], [Laporan akhir serta bahan presentasi], [Jul–Agu 2027],
)


#pagebreak()
#judul[Lampiran G. Risiko dan Mitigasi] <mitigasi>
Penilaian peluang dan dampak berikut bersifat sementara. Penulis akan meninjaunya kembali setelah studi kelayakan.

#caption("G.1", "Risiko dan Rencana Mitigasi") <risiko>
#tab((7%, 23%, 14%, 15%, 13%, 28%),
  [No.], [Risiko], [Kategori], [Peluang], [Dampak], [Mitigasi],
  [1], [Aplikasi gagal dibangun atau dijalankan.], [Teknis], [Tinggi], [Tinggi], [Uji lingkungan per skenario. Catat kegagalan dan jumlah aplikasi yang dapat dinilai.],
  [2], [Label acuan keliru atau kasus serupa muncul di dua kelompok data.], [Metode], [Sedang], [Tinggi], [Pisahkan data per skenario dan batasi akses ke uji acuan BaxBench.],
  [3], [Hasil lama atau tidak lengkap memengaruhi keputusan.], [Teknis], [Sedang], [Tinggi], [Periksa identitas versi dan kelengkapan hasil. Uji skenario kegagalan sebelum eksperimen utama.],
  [4], [Biaya model melebihi anggaran atau layanan terputus.], [Operasi], [Sedang], [Tinggi], [Estimasi biaya pada data pengembangan. Batasi token dan simpan hasil tiap aplikasi agar proses dapat dilanjutkan.],
  [5], [Perbaikan berulang atau menghilangkan fungsi yang diperlukan.], [Teknis], [Sedang], [Tinggi], [Batasi perbaikan hingga dua kali. Periksa pengulangan versi dan jalankan kembali uji fungsi serta keamanan.],
)
