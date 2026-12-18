#let judul = "Perancangan dan Implementasi Multi-Agent Security Gate dengan Evidence-Based Arbiter untuk Verifikasi Keamanan Aplikasi Backend Hasil Large Language Model"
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
  for h in query(heading).filter(h => h.numbering != none) {
    let loc = h.location()
    let num = numbering("I.1.1", ..counter(heading).at(loc))
    let body = if h.level == 1 { strong[BAB #num #h.body] } else { [#num #h.body] }
    pad(left: (h.level - 1) * 12pt, bottom: 3pt, row(body,loc))
  }
}
#pagebreak()
#front("DAFTAR LAMPIRAN")
#row([Lampiran A. Perbandingan Penelitian Terdahulu], <studi>)
#row([Lampiran B. Analisis Alternatif Solusi], <alternatif>)
#row([Lampiran C. Rancangan Alur Sistem], <alur>)
#row([Lampiran D. Diagram Urutan Interaksi], <urutan>)
#row([Lampiran E. Evaluasi dan Contoh Kasus Uji], <evaluasi>)
#row([Lampiran F. Jadwal Pelaksanaan], <waktu>)
#row([Lampiran G. Risiko dan Mitigasi], <mitigasi>)
#pagebreak()
#front("DAFTAR TABEL")
#row([Tabel A.1. Ruang Lingkup dan Usulan Pengembangan], <komparasi>)
#row([Tabel B.1. Perbandingan Alternatif Solusi], <banding>)
#row([Tabel E.1. Ukuran Keberhasilan dan Biaya], <ukuran>)
#row([Tabel F.1. Jadwal Pelaksanaan Tugas Akhir], <jadwal>)
#row([Tabel G.1. Risiko dan Rencana Mitigasi], <risiko>)
#pagebreak()
#front("DAFTAR SINGKATAN")
#table(columns: (20%, 65%, 15%), stroke: none, inset: 5pt,
  [AI], [Artificial Intelligence], [I.1],
  [API], [Application Programming Interface], [I.1],
  [LLM], [Large Language Model], [I.1],
  [OWASP], [Open Worldwide Application Security Project], [II.2],
  [SAST], [Static Application Security Testing], [I.1],
  [YAML], [YAML Ain’t Markup Language], [III.4],
)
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
