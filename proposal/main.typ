#let judul = "Perancangan dan Implementasi Multi-Agent Security Gate dengan Evidence-Based Arbiter untuk Verifikasi Keamanan Kode Hasil Large Language Model"
#set document(title: judul, author: "Muhammad Adha Ridwan")
#set page(paper: "a4", margin: (left: 4cm, right: 3cm, top: 3cm, bottom: 4cm))
#set text(font: "Times New Roman", size: 12pt, lang: "id")
#set par(leading: 0.85em)
#align(center)[
  #set text(weight: "bold")
  #text(size: 16pt, judul)
  #v(1fr)
  Disusun sebagai syarat kelulusan mata kuliah \
  IF4091/Penyusunan Proposal
  #v(1fr)
  Oleh \
  #text(size: 14pt)[MUHAMMAD ADHA RIDWAN \
  NIM : 13523098]
  #v(1fr)
  #image("logo-itb.jpg", height: 3.2cm)
  #v(1fr)
  #text(size: 14pt)[PROGRAM STUDI TEKNIK INFORMATIKA \
  SEKOLAH TEKNIK ELEKTRO & INFORMATIKA \
  INSTITUT TEKNOLOGI BANDUNG \
  Desember 2026]
]
#pagebreak()
#align(center)[
  #text(size: 15pt, weight: "bold", upper(judul))
  #v(1fr)
  #text(size: 14pt, weight: "bold")[Laporan Proposal Tugas Akhir]
  #v(1fr)
  Oleh \
  *MUHAMMAD ADHA RIDWAN* \
  *NIM : 13523098* \
  *Program Studi Teknik Informatika* \
  Sekolah Teknik Elektro dan Informatika \
  Institut Teknologi Bandung
  #v(1fr)
  Bandung, #box(width: 4cm, stroke: (bottom: 0.5pt))[] \
  Mengetahui,
  #v(12pt)
  #set text(size: 10pt)
  #grid(columns: (1fr,1fr), gutter: 8pt,
    [Pembimbing I, #v(2.2cm) #underline[Ir. Yudistira Dwi Wardhana Asnar, S.T., Ph.D.] \ NIP. 198008272015041002],
    [Pembimbing II, #v(2.2cm) #underline[Galuh Dipa Bharata, S.T., M.T.]])
]
#pagebreak()
#set page(numbering: "1", number-align: center + bottom, footer-descent: 22%)
#counter(page).update(1)
#let front(title) = {
  align(center, text(size: 14pt, weight: "bold", title))
  v(16pt)
}
#set heading(numbering: "I.1.1")
#show heading.where(level: 1): it => {
  align(center, text(size: 14pt, weight: "bold")[
    BAB #context counter(heading).display("I") \
    #it.body
  ])
}
#show heading.where(level: 2): set text(size: 12pt)
#show heading.where(level: 3): set text(size: 12pt)
#show heading: set block(above: 14pt, below: 8pt, sticky: true)
#let row(body, dest) = context {
  let loc = if type(dest) == label { query(dest).first().location() } else { dest }
  block(width: 100%, link(loc, grid(columns: (auto, 1fr, auto), gutter: 2pt, body, repeat[.], str(counter(page).at(loc).first()))))
}
#front("DAFTAR ISI")
#context {
  set text(size: 10.8pt)
  set par(leading: 3pt, spacing: 3pt)
  pad(bottom: 3pt, row([*DAFTAR ISTILAH*], <istilah>))
  for h in query(heading).filter(h => h.numbering != none) {
    let loc = h.location()
    let num = numbering("I.1.1", ..counter(heading).at(loc))
    let body = if h.level == 1 { strong[BAB #num #h.body] } else { [#num #h.body] }
    pad(left: (h.level - 1) * 12pt, bottom: 3pt, row(body,loc))
  }
}
#pagebreak()
#front("DAFTAR LAMPIRAN")
#row([Lampiran A. Analisis Alternatif Solusi dan Rancangan Eksperimen], <alternatif>)
#row([Lampiran B. Diagram Komponen], <komponen>)
#row([Lampiran C. Diagram Aktivitas], <alur>)
#row([Lampiran D. Diagram Urutan Interaksi], <urutan>)
#row([Lampiran E. Evaluasi dan Contoh Kasus Uji], <evaluasi>)
#pagebreak()
#front("DAFTAR TABEL")
#row([Tabel II.1. Ruang Lingkup dan Usulan Pengembangan], <komparasi>)
#row([Tabel IV.1. Jadwal Pelaksanaan Tugas Akhir Bagian 1], <jadwal>)
#row([Tabel IV.2. Jadwal Pelaksanaan Tugas Akhir Bagian 2], <jadwal-lanjutan>)
#row([Tabel IV.3. Jadwal Pelaksanaan Tugas Akhir Bagian 3], <jadwal-sempro>)
#row([Tabel IV.4. Risiko, dampak, dan mitigasi], <risiko>)
#row([Tabel A.1. Perbandingan Alternatif Solusi], <banding>)
#row([Tabel A.2. Rancangan Eksperimen], <eksperimen>)
#row([Tabel E.1. Aturan Keputusan Arbiter], <aturan-arbiter>)
#row([Tabel E.2. Ukuran Keberhasilan dan Biaya], <ukuran>)
#pagebreak()
#front("DAFTAR SINGKATAN")
#table(columns: (20%, 65%, 15%), stroke: none, inset: 5pt,
  [AI], [Artificial Intelligence], [I.1],
  [API], [Application Programming Interface], [I.1],
  [LLM], [Large Language Model], [I.1],
  [OWASP], [Open Worldwide Application Security Project], [II.2],
  [SAST], [Static Application Security Testing], [I.1],
  [SDLC], [Software Development Life Cycle], [I.5],
  [YAML], [YAML Ain’t Markup Language], [III.4],
)
#pagebreak()
#front("DAFTAR ISTILAH") <istilah>
#[
  #set par(leading: 4pt)
  #table(
    columns: (32%, 68%), stroke: none, inset: (x: 4pt, y: 5pt),
    table.header([*Istilah*], [*Pengertian*]),
    [Arbiter], [Komponen yang menilai bukti berdasarkan aturan untuk menerima aplikasi, meminta perbaikan, atau menahan aplikasi.],
    [BaxBench], [Kumpulan skenario dan uji acuan untuk menilai fungsi dan keamanan aplikasi _backend_ hasil LLM.],
    [_Block_], [Keputusan untuk menahan aplikasi dan menghentikan perbaikan otomatis.],
    [Bukti bertentangan], [Penilaian agen dan hasil uji memberikan kesimpulan berbeda untuk kondisi dan versi aplikasi yang sama.],
    [Bukti tidak lengkap], [Hasil wajib belum tersedia untuk versi yang diperiksa atau pengujian belum mencakup kondisi yang dinilai.],
    [_Multi-Agent Security Gate_], [Sistem yang melibatkan beberapa agen untuk memeriksa aplikasi dan menentukan apakah aplikasi memenuhi syarat penerimaan.],
    [_Pass_], [Keputusan untuk menerima versi aplikasi yang memenuhi seluruh syarat pemeriksaan.],
    [_Repair Agent_], [Agen yang hanya boleh mengubah kode sumber aplikasi atas permintaan arbiter.],
    [_Revise_], [Keputusan untuk meminta perbaikan kode sebelum sistem memeriksa versi baru.],
    [_Test Runner_], [Komponen yang menjalankan uji wajib dan kasus uji usulan agen dalam lingkungan terisolasi.],
    [_Tester Agent_], [Agen yang mengusulkan kasus uji untuk memeriksa kondisi yang mendasari suatu temuan.],
    [_Triage Agent_], [Agen yang menelaah peringatan SAST dan menjelaskan kondisi yang dapat memicu masalah.],
    [Uji acuan], [Uji BaxBench yang dijalankan evaluator secara terpisah untuk menilai ketepatan keputusan sistem dan hasil perbaikan.],
    [Uji internal], [Uji yang digunakan sistem untuk memeriksa aplikasi berdasarkan spesifikasi API dan kebijakan keamanan.],
    [Validator], [Komponen yang memeriksa kelengkapan hasil wajib dan kesesuaiannya dengan versi aplikasi yang dinilai.],
  )
]
#pagebreak()
#set par(justify: true, first-line-indent: (amount: 1.27cm, all: true), leading: 0.83em, spacing: 0.92em)
#set enum(indent: 0pt, body-indent: 0.6em)
#include "01-pendahuluan.typ"
#pagebreak()
#include "02-kajian.typ"
#pagebreak()
#include "03-solusi.typ"
#pagebreak()
#include "04-rencana.typ"
#pagebreak()
#set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
#front("DAFTAR PUSTAKA")
#bibliography("references.bib", style: "apa.csl", title: none)
#pagebreak()
#include "lampiran.typ"
