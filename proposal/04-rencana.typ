#import "tabel.typ": caption

// Minggu dihitung menurut hari Senin pertama hingga terakhir pada tiap bulan.
#let bulan = (
  ("Nov",5), ("Des",4), ("Jan",4), ("Feb",4), ("Mar",5),
  ("Apr",4), ("Mei",5), ("Jun",4), ("Jul",4),
)
#let pekan = bulan.fold((), (hasil, item) => hasil + range(1, item.at(1) + 1).map(n => (item.at(0), n)))
#let bagian-jadwal = (
  (1,10,(
    ([Menelaah pustaka],[Draf Bab II],1,3),
    ([Mematangkan topik, masalah, dan tujuan],[Draf Bab I],4,5),
    ([Menganalisis alternatif dan menyusun rancangan awal],[Draf Bab III],6,8),
    ([Menyusun rencana pelaksanaan],[Draf Bab IV],9,9),
    ([Menyusun dan memfinalisasi proposal],[Naskah proposal dan materi seminar],9,10),
  )),
  (10,23,(
    ([Mengikuti Seminar Proposal],[Catatan masukan penguji],10,11),
    ([Menindaklanjuti masukan Sempro],[Revisi proposal],12,12),
    ([Menganalisis kebutuhan dan menyiapkan aplikasi uji],[Kebutuhan sistem dan aplikasi BaxBench],13,16),
    ([Merancang sistem dan uji internal],[Arsitektur, kebijakan keamanan, uji wajib, dan aturan arbiter],14,17),
    ([Mengimplementasikan pemindai dan pelaksana uji],[Modul pemindaian dan Test Runner],17,20),
    ([Mengimplementasikan validator, arbiter, dan agen],[Prototipe dan konfigurasi pembanding],20,23),
  )),
  (24,39,(
    ([Mengintegrasikan sistem dan pembanding],[Prototipe dengan alur perbaikan dan uji ulang],24,26),
    ([Menguji prototipe pada data pengembangan],[Hasil uji awal pada data pengembangan],26,28),
    ([Menetapkan konfigurasi eksperimen],[Prototipe dan konfigurasi eksperimen final],28,31),
    ([Menjalankan eksperimen],[Keputusan, bukti, hasil acuan, jumlah token, dan durasi],32,36),
    ([Menganalisis hasil],[Perbandingan hasil dan keterbatasan],35,37),
    ([Mempersiapkan sidang TA],[Materi presentasi sidang],38,39),
  )),
)
#let jadwal(bagian) = {
  let (awal, akhir, kegiatan) = bagian-jadwal.at(bagian - 1)
  let rentang = pekan.slice(awal - 1, akhir)
  set par(justify:false,first-line-indent:0pt,leading:3pt,spacing:0pt)
  set text(size:10pt)
  let judul(n,t,r:1) = table.cell(colspan:n,rowspan:r,fill:rgb("#bdbfbd"),t)
  let header = (judul(1,"Aktivitas",r:2),judul(1,"Luaran",r:2))
  for (nama, _) in bulan {
    let jumlah = rentang.filter(item => item.at(0) == nama).len()
    if jumlah > 0 { header.push(judul(jumlah, text(size:9pt,nama))) }
  }
  for (_, nomor) in rentang {
    header.push(table.cell(fill:rgb("#bdbfbd"),str(nomor)))
  }
  let isi = ()
  for (nama,hasil,a,b) in kegiatan {
    isi.push(table.cell(align:left+horizon,inset:(x:5pt,y:3pt),nama))
    isi.push(table.cell(align:left+horizon,inset:(x:5pt,y:3pt),hasil))
    for k in range(awal, akhir + 1) {
      isi.push(table.cell(fill:if a <= k and k <= b {rgb("#636664")} else {white},[]))
    }
  }
  table(
    columns:(106pt,88pt)+(1fr,)*rentang.len(),
    rows:(14pt,14pt)+(auto,)*kegiatan.len(),
    align:center+horizon,inset:0pt,stroke:0.45pt+rgb("#555555"),
    table.header(..header),..isi,
  )
}

= RENCANA PELAKSANAAN

== Jadwal dan Luaran

Tabel IV.1 hingga IV.3 memuat jadwal Tugas Akhir dari November 2026 hingga Juli 2027. Penulis menyusun Bab II, Bab I, Bab III, lalu Bab IV sebelum memfinalisasi proposal. Seminar Proposal dijadwalkan pada minggu pertama dan kedua Januari. Setelah seminar, penulis melanjutkan analisis dan perancangan, mengimplementasikan sistem, lalu melakukan pengujian dan evaluasi. Tahap terakhir adalah persiapan sidang TA.

#block(width:100%,above:12pt,below:6pt,sticky:true)[#align(center,text(size:12pt)[Tabel IV.1. Jadwal Pelaksanaan Tugas Akhir Bagian 1])] <jadwal>
#jadwal(1)

#block(width:100%,above:12pt,below:6pt,sticky:true)[#align(center,text(size:12pt)[Tabel IV.2. Jadwal Pelaksanaan Tugas Akhir Bagian 2])] <jadwal-lanjutan>
#jadwal(2)

#pagebreak()
#block(width:100%,above:12pt,below:6pt,sticky:true)[#align(center,text(size:12pt)[Tabel IV.3. Jadwal Pelaksanaan Tugas Akhir Bagian 3])] <jadwal-sempro>
#jadwal(3)

Penulis mendokumentasikan rancangan dan implementasi selama pengembangan. Setelah integrasi, penulis mengukur durasi dan penggunaan token pada uji awal, lalu menetapkan jumlah skenario, jumlah pengulangan, model, dan batas token sebelum eksperimen utama.

Penulis melengkapi laporan dengan hasil analisis dan menyiapkan materi sidang yang merangkum jawaban atas rumusan masalah serta keterbatasan penelitian.

#pagebreak()
== Risiko dan Mitigasi

Tabel IV.4 merangkum risiko selama implementasi dan evaluasi sistem, dampak setiap risiko, serta langkah mitigasinya.

#caption("IV.4", "Risiko, dampak, dan mitigasi") <risiko>
#[
#set text(font:"Times New Roman",size:11pt)
#set par(justify:false,first-line-indent:0pt,leading:4pt,spacing:0pt)
#table(
  columns:(27%,32%,41%),stroke:0.45pt+black,inset:5pt,
  align:(x,y)=>if y==0 {center+horizon} else {left+horizon},
  table.header([*Risiko*],[*Dampak*],[*Mitigasi*]),
  [Aplikasi gagal dijalankan.],
  [Hasil uji aplikasi tidak tersedia.],
  [Uji lingkungan dan pisahkan kendala teknis dari kegagalan fungsi.],
  [Acuan keliru atau data uji tumpang tindih.],
  [Hasil evaluasi dapat menyimpang dari kinerja sebenarnya.],
  [Pisahkan uji internal dari uji acuan serta skenario pengembangan dari skenario evaluasi.],
  [Bukti tidak lengkap atau kedaluwarsa.],
  [Arbiter dapat menerima versi yang belum teruji.],
  [Periksa versi dan kelengkapan bukti. Ulangi pemeriksaan satu kali.],
  [Anggaran habis atau layanan terputus.],
  [Sebagian percobaan terhenti sebelum selesai.],
  [Perkirakan kebutuhan token dari uji awal dan simpan hasil setiap percobaan.],
  [Perbaikan berulang atau merusak fungsi.],
  [Masalah tetap ada atau fungsi yang semula berjalan gagal.],
  [Batasi perbaikan hingga dua kali. Jalankan uji internal pada setiap versi.],
  [Keluaran agen berbeda antarpercobaan.],
  [Keputusan untuk aplikasi yang sama dapat berubah.],
  [Ulangi percobaan dengan konfigurasi yang sama dan laporkan variasinya.],
  [Terlalu sedikit aplikasi yang dapat dinilai.],
  [Estimasi tingkat kesalahan menjadi kurang presisi.],
  [Tetapkan kriteria pemilihan dan skenario cadangan sebelum eksperimen.],
  [Arbiter menerima keluaran agen yang keliru.],
  [Aplikasi yang melanggar kebijakan dapat lolos.],
  [Uji aturan dengan keluaran yang tidak lengkap, salah format, atau bertentangan dengan hasil uji.],
)
]
