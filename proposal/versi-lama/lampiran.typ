#import "tabel.typ": tab, caption
#let judul(body) = block(below: 15pt)[#strong(body)]
#judul[ Lampiran A. Perbandingan Penelitian Terdahulu] <studi>
#tab((25%, 36%, 39%),
  [Penelitian], [Pendekatan dan batas evaluasi], [Pengembangan yang diusulkan],
  [AutoSafeCoder #cite(<bab2-22>)], [Fungsi dan keamanan dinilai pada dua benchmark berbeda.], [Menilai fungsi dan keamanan pada versi kode yang sama setelah setiap patch.],
  [SecAwareCoder #cite(<bab2-14>)], [Uji eksekusi memandu perbaikan. Cakupan bergantung pada kasus uji.], [Menentukan tindak lanjut jika hasil uji wajib belum tersedia atau bertentangan dengan bukti lain.],
  [Multi-LLMSecCodeEval #cite(<bab2-28>)], [Analisis statis menjadi acuan utama keamanan pada sepuluh alur.], [Menambahkan uji eksekusi sebagai syarat penerimaan versi hasil patch.],
  [QASecClaw #cite(<bab2-05>)], [Triase Semgrep mengurangi peringatan salah sekaligus menyisihkan sebagian temuan benar.], [Membatasi kewenangan reviewer dan mengukur kode rentan yang lolos setelah triase.],
  [ReasonVul #cite(<bab2-25>)], [Konflik setelah batas debat berakhir dengan label tidak rentan.], [Memeriksa ulang bukti dan menahan kode jika konflik wajib belum terselesaikan.],
  [VulTrial #cite(<bab2-38>)], [Panel LLM menilai validitas dan tindakan atas temuan.], [Menerapkan aturan program, menjalankan perbaikan, dan menguji ulang hasilnya.],
  [Refute-or-Promote #cite(<bab2-01>)], [Konfirmasi empiris menyaring kandidat sebelum pelaporan. Cakupan deteksi belum diukur.], [Mengukur penerimaan kode rentan dan tidak rentan pada tugas berlabel acuan.],
  [Evident #cite(<li2026evident>)], [Analisis formal menilai peringatan dalam konteks yang divalidasi.], [Memeriksa kelengkapan bukti lintas pemeriksaan sebelum menerima satu versi kode.],
  [Beyond QASecClaw #cite(<almamun2026beyond>)], [Kesesuaian bukti dikaji pada percobaan Java terpisah.], [Menguji pengaruh bukti lama dan hasil yang hilang sepanjang siklus perbaikan.],
  [Thornton #cite(<bab2-34>)], [Efek komentar diukur pada deteksi reviewer untuk sampel rentan.], [Menilai perubahan keputusan akhir pada kode rentan dan tidak rentan dengan serta tanpa sanitizer.],
)
#pagebreak()
#judul[Lampiran B. Analisis Alternatif Solusi] <alternatif>
*B.1 Kriteria dan Rubrik Penilaian*

Bobot mengutamakan cakupan dan dasar keputusan karena penelitian menilai kecukupan bukti. Skor berikut merupakan penilaian awal atas kemampuan yang direncanakan pada setiap alternatif. Biaya aktual dan ketepatan keputusan akan diukur secara empiris.

#tab((10%,25%,13%,16%,18%,18%),
  [Kode],[Kriteria],[Bobot],[1],[2],[3],
  [K1],[Cakupan pemeriksaan],[30%],[Statis],[Statis dan triase],[Statis, triase, dan eksekusi],
  [K2],[Dasar keputusan],[30%],[Hasil alat],[Alat dan reviewer],[Bukti tervalidasi per versi],
  [K3],[Tindak lanjut],[25%],[Laporan],[Saran revisi],[Patch dan uji ulang],
  [K4],[Kebutuhan komputasi],[15%],[Beberapa peran LLM],[Satu reviewer],[Tanpa LLM],
)
#v(12pt)
*B.2 Penilaian Alternatif*

Setiap skor dikalikan dengan bobot kriterianya, kemudian hasilnya dijumlahkan. Kondisi tanpa gate menjadi acuan keluaran awal dalam eksperimen.

#tab((42%,10%,10%,10%,10%,18%),
  [Alternatif],[K1],[K2],[K3],[K4],[Total],
  [SAST saja],[1],[1],[1],[3],[1,30],
  [SAST dan satu reviewer untuk triase],[2],[2],[1],[2],[1,75],
  [Gate multi-agen dengan arbiter],[3],[3],[3],[1],[2,70],
)

Alternatif ketiga memperoleh skor tertinggi karena mendukung pemeriksaan bukti dan pengujian ulang. Kebutuhan komputasinya lebih tinggi. Untuk menilai manfaat tambahan pembagian peran, eksperimen juga menyertakan satu reviewer dengan akses alat dan batas token yang sama.
#pagebreak()
#judul[Lampiran C. Rancangan Alur Sistem] <alur>
#let node(body) = block(width: 100%, stroke: 0.6pt, inset: 7pt, align(center,body))
#align(center)[
  #set text(size: 11pt)
  #set par(spacing: 4pt)
  #node[Kode versi aktif, kebutuhan fungsional, dan kebutuhan keamanan]
  ↓
  #node[Orkestrator mencatat identitas versi dan pemeriksaan wajib]
  ↓
  #grid(columns: (1fr, 1fr), gutter: 10pt,
    node[*Analyse dan Triage* \ Pemindaian kode asli dan penelaahan temuan],
    node[*Testing dan Runner* \ Penyiapan masukan serta eksekusi uji fungsi dan keamanan])
  ↓
  #node[*Validation* \ Periksa versi, kelengkapan, dan kesesuaian bukti]
  ↓
  #node[*Evidence-Based Arbiter* \ Periksa ulang hasil yang hilang atau bertentangan sesuai batas pengulangan]
  ↓
  #grid(columns: (1fr, 1fr, 1fr), gutter: 7pt,
    node[*pass* \ Seluruh syarat terpenuhi. \ ↓ \ Teruskan kode dan laporan bukti.],
    node[*revise* \ Masalah dapat diperbaiki dan kuota tersedia. \ ↓ \ Fixer membuat versi baru.],
    node[*block* \ Bukti tetap kurang atau masalah belum teratasi saat kuota habis. \ ↓ \ Tinjauan manusia.])
]
#v(12pt)
Setelah _revise_, versi baru kembali ke awal alur dengan kebutuhan yang sama. Setiap versi memiliki catatan pemeriksaan sendiri. Batas dua ronde perbaikan berlaku untuk satu tugas.
#pagebreak()
#judul[Lampiran D. Diagram Urutan Interaksi] <urutan>
Contoh berikut menggambarkan satu tugas yang memerlukan perbaikan. Waktu berjalan dari atas ke bawah. Kolom pemeriksa mencakup Analyse, Triage, Testing, Runner, dan Validation.

#{
  set text(size: 10pt)
  let names = ("Orkestrator", "Pemeriksa", "Arbiter", "Fixer")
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

Jika hasil wajib tetap hilang setelah satu pengulangan, arbiter mengembalikan _block_. Orkestrator menyimpan alasan penahanan bersama identitas versi yang diperiksa.
