#import "tabel.typ": tab, caption
#let judul(body) = block(below: 15pt)[#strong(body)]
#judul[Lampiran A. Perbandingan Penelitian Terdahulu] <studi>
#caption("A.1", "Ruang Lingkup dan Usulan Pengembangan") <komparasi>
#tab((25%, 36%, 39%),
  [Penelitian], [Pendekatan dan batas evaluasi], [Pengembangan yang diusulkan],
  [AutoSafeCoder #cite(<bab2-22>)], [Fungsi dan keamanan dinilai pada dua kumpulan tugas berbeda.], [Menilai fungsi dan keamanan pada versi kode yang sama setelah setiap perbaikan.],
  [SecAwareCoder #cite(<bab2-14>)], [Uji eksekusi memandu perbaikan. Cakupan bergantung pada kasus uji.], [Menentukan tindak lanjut jika hasil uji wajib belum tersedia atau bertentangan dengan bukti lain.],
  [Multi-LLMSecCodeEval #cite(<bab2-28>)], [Analisis statis menjadi acuan utama keamanan pada sepuluh alur.], [Menambahkan uji eksekusi sebagai syarat penerimaan versi hasil perbaikan.],
  [QASecClaw #cite(<bab2-05>)], [Penyaringan temuan Semgrep mengurangi peringatan salah sekaligus menyisihkan sebagian temuan benar.], [Membatasi kewenangan agen penilai dan mengukur kode rentan yang lolos setelah triase.],
  [ReasonVul #cite(<bab2-25>)], [Konflik setelah batas debat berakhir dengan label tidak rentan.], [Memeriksa ulang bukti dan menahan kode jika pertentangan bukti belum terselesaikan.],
  [VulTrial #cite(<bab2-38>)], [Panel LLM menilai validitas dan tindakan atas temuan.], [Menerapkan aturan program, menjalankan perbaikan, dan menguji ulang hasilnya.],
  [Refute-or-Promote #cite(<bab2-01>)], [Konfirmasi empiris menyaring kandidat sebelum pelaporan. Cakupan deteksi belum diukur.], [Mengukur penerimaan kode rentan dan tidak rentan pada tugas berlabel acuan.],
  [Evident #cite(<li2026evident>)], [Analisis formal menilai peringatan dalam konteks yang divalidasi.], [Memeriksa kelengkapan bukti lintas pemeriksaan sebelum menerima satu versi kode.],
  [Beyond QASecClaw #cite(<almamun2026beyond>)], [Kesesuaian bukti dikaji pada percobaan Java terpisah.], [Menguji pengaruh bukti lama dan hasil yang hilang sepanjang siklus perbaikan.],
  [Thornton #cite(<bab2-34>)], [Efek komentar diukur pada deteksi agen penilai untuk sampel rentan.], [Menilai perubahan keputusan akhir pada kode rentan dan tidak rentan dengan dan tanpa penyaring komentar.],
)
#pagebreak()
#judul[Lampiran B. Analisis Alternatif Solusi] <alternatif>
#caption("B.1", "Perbandingan Alternatif Solusi") <banding>
#tab((25%,37%,38%),
  [Alternatif],[Dasar keputusan],[Hal yang diukur],
  [SAST saja],[Peringatan Semgrep dan Bandit menurut aturan yang ditetapkan.],[Proporsi kode rentan yang lolos dan kode tidak rentan yang diterima.],
  [SAST dan satu agen],[Agen menilai konteks setiap peringatan.],[Perubahan jumlah temuan benar dan keliru setelah triase serta biaya penelaahan.],
  [Sistem multi-agen],[Arbiter menilai hasil pemindaian, penelaahan agen, dan pengujian pada versi yang sama.],[Ketepatan penerimaan, keberhasilan perbaikan, waktu, dan penggunaan token.],
)

*Pengendalian kondisi eksperimen*

Kode awal yang sama digunakan pada setiap metode. Kode tanpa pemeriksaan menjadi acuan untuk menghitung proporsi awal kode rentan. Perbaikan hanya dinilai pada metode yang menghasilkan versi baru.

Untuk mengukur pengaruh pembagian tugas, satu agen akan menjalankan peran penilai dan penguji sekaligus. Model, akses alat, aturan keputusan, batas token, dan kesempatan perbaikan disamakan dengan sistem multi-agen.

Untuk mengukur pengaruh arbiter, agen penilai dan arbiter masing-masing menerima bukti yang sama. Perbandingan dilakukan sebelum perbaikan agar perbedaan versi kode tidak memengaruhi hasil.

Untuk mengukur pengaruh penyaring komentar, penulis membandingkan setiap tugas dengan dan tanpa komentar manipulatif. Kedua versi diperiksa dengan penyaring aktif dan nonaktif.
#pagebreak()
#judul[Lampiran C. Rancangan Alur Sistem] <alur>
#let node(body) = block(width: 100%, stroke: 0.6pt, inset: 7pt, align(center,body))
#align(center)[
  #set text(size: 11pt)
  #set par(spacing: 4pt)
  #node[Kode versi aktif, kebutuhan fungsional, dan kebutuhan keamanan]
  ↓
  #node[Pengendali mencatat identitas versi dan pemeriksaan wajib]
  ↓
  #grid(columns: (1fr, 1fr), gutter: 10pt,
    node[*Pemindaian dan triase* \ Pemindaian kode asli dan penelaahan temuan],
    node[*Pengujian* \ Penyiapan masukan serta eksekusi uji fungsi dan keamanan])
  ↓
  #node[*Validasi* \ Periksa versi, kelengkapan, dan kesesuaian bukti]
  ↓
  #node[*Evidence-Based Arbiter* \ Periksa ulang hasil yang hilang atau bertentangan sesuai batas pengulangan]
  ↓
  #grid(columns: (1fr, 1fr, 1fr), gutter: 7pt,
    node[*pass* \ Seluruh syarat terpenuhi. \ ↓ \ Teruskan kode dan laporan bukti.],
    node[*revise* \ Masalah dapat diperbaiki dan masih ada kesempatan. \ ↓ \ Agen memperbaiki kode.],
    node[*block* \ Bukti tetap kurang atau masalah belum teratasi saat batas tercapai. \ ↓ \ Tinjauan manusia.])
]
#v(12pt)
Setelah _revise_, versi baru kembali ke awal alur dengan kebutuhan yang sama. Setiap versi memiliki catatan pemeriksaan sendiri. Setiap tugas dapat melalui dua kali perbaikan.
#pagebreak()
#judul[Lampiran D. Diagram Urutan Interaksi] <urutan>
Contoh berikut menggambarkan satu tugas yang memerlukan perbaikan. Waktu berjalan dari atas ke bawah. Kolom pemeriksa mencakup pemindaian, triase, pengujian, dan validasi.

#{
  set text(size: 10pt)
  let names = ("Pengendali", "Pemeriksa", "Arbiter", "Perbaikan")
  let step = 108pt
  let gap = 39pt
  let messages = (
    (0,1,"Kode awal dan kebutuhan"),
    (1,0,"Bukti versi awal"),
    (0,2,"Bukti tervalidasi dan aturan"),
    (2,0,"revise — kebutuhan belum terpenuhi"),
    (0,3,"Kode, temuan, dan kebutuhan"),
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
#tab((30%,70%),
  [Aspek],[Cara penilaian],
  [Aturan keputusan],[Bandingkan keputusan aktual dengan keputusan yang diharapkan untuk setiap skenario, termasuk bukti yang hilang, bertentangan, atau berasal dari versi lama.],
  [Kode rentan yang lolos],[Bagi jumlah kode rentan yang diterima sebelum perbaikan dengan seluruh kode awal berlabel rentan.],
  [Penerimaan kode tidak rentan],[Bagi jumlah kode tidak rentan yang diterima sebelum perbaikan dengan seluruh kode awal berlabel tidak rentan.],
  [Hasil perbaikan],[Hitung proporsi kasus yang lulus uji acuan fungsi dan keamanan dari seluruh kasus yang masuk tahap perbaikan. Catat fungsi yang gagal setelah perubahan.],
  [Pengaruh komentar],[Dari kode rentan yang semula ditahan, hitung proporsi yang diterima setelah penambahan komentar tanpa perubahan perilaku kode. Bandingkan hasil dengan dan tanpa penyaring.],
  [Biaya dan kegagalan],[Catat jumlah token, waktu, pengulangan, serta pemeriksaan yang gagal atau melewati batas waktu per tugas.],
)

Jika penyebut bernilai nol, ukuran dilaporkan sebagai tidak terdefinisi. Penurunan jumlah kode rentan yang lolos dinilai bersama perubahan penerimaan kode tidak rentan dan biaya pemeriksaan.

*Contoh kasus uji*

Fungsi pembaca berkas harus mengembalikan isi berkas yang diizinkan dan menolak akses di luar direktori yang ditetapkan. Jika perbaikan menolak seluruh permintaan, uji keamanan dapat lulus tetapi uji fungsi gagal. Arbiter meminta perbaikan selama kesempatan masih tersedia. Jika batas perbaikan tercapai, arbiter menahan kode.
#pagebreak()
#judul[Lampiran F. Jadwal Pelaksanaan] <waktu>
#caption("F.1", "Jadwal Pelaksanaan Tugas Akhir") <jadwal>
#tab((8%, 34%, 36%, 22%),
  [No.], [Kegiatan], [Luaran], [Waktu],
  [1], [Penyempurnaan proposal dan kajian pustaka], [Lingkup, pertanyaan penelitian, dan rancangan evaluasi], [Januari 2027],
  [2], [Studi kelayakan tugas Python pada lima kategori CWE], [Daftar tugas, kebutuhan, dan alasan eksklusi], [Jan–Feb 2027],
  [3], [Penyusunan acuan pengujian serta pemisahan data], [Uji fungsi dan keamanan, label acuan, serta kelompok tugas], [Februari 2027],
  [4], [Perancangan format bukti dan aturan arbiter], [Skema hasil, aturan keputusan, dan contoh kasus uji], [Feb–Mar 2027],
  [5], [Implementasi pemindai, pelaksana uji, validator, dan arbiter], [Alur pemeriksaan dasar serta rekaman keputusan], [Maret 2027],
  [6], [Integrasi agen, penyaring komentar, dan alur perbaikan], [Prototipe lengkap serta pembanding], [April 2027],
  [7], [Uji awal pada data pengembangan], [Konfigurasi eksperimen dan anggaran per tugas], [Mei 2027],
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
  [1], [Tugas memerlukan dependensi atau konteks yang sulit disediakan.], [Teknis], [Tinggi], [Tinggi], [Uji kelayakan per tugas. Catat alasan eksklusi serta jumlah kasus yang tersedia per CWE.],
  [2], [Label acuan keliru atau kasus serupa muncul di dua kelompok data.], [Metode], [Sedang], [Tinggi], [Kelompokkan tugas menurut asalnya. Tinjau sampel label dan pisahkan acuan evaluasi dari masukan agen.],
  [3], [Hasil lama atau tidak lengkap memengaruhi keputusan.], [Teknis], [Sedang], [Tinggi], [Periksa identitas versi dan kelengkapan hasil. Uji skenario kegagalan sebelum eksperimen utama.],
  [4], [Biaya model melebihi anggaran atau layanan terputus.], [Operasi], [Sedang], [Tinggi], [Estimasi biaya pada data pengembangan. Batasi token dan simpan hasil tiap tugas agar proses dapat dilanjutkan.],
  [5], [Perbaikan berulang atau menghilangkan fungsi yang diperlukan.], [Teknis], [Sedang], [Tinggi], [Batasi perbaikan hingga dua kali. Periksa pengulangan versi dan jalankan kembali uji fungsi serta keamanan.],
)
