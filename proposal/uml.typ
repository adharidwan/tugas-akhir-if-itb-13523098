// Koordinat dalam pt pada bidang selebar 396 pt.
#let ink = 0.65pt + black
#let dashed = (thickness: 0.65pt, dash: (3pt, 2pt))
#let at(x,y,b) = place(top + left, dx:x*1pt, dy:y*1pt, b)
#let panel(x,y,w,h,b, border:ink, bg:white, r:0) = at(x - w/2,y - h/2,
  rect(width:w*1pt,height:h*1pt,stroke:border,fill:bg,radius:r*1pt,inset:1pt,align(center+horizon,b)))
#let tag(x,y,w,b) = panel(x,y,w,12,b,border:none)
#let edge(x,y,u,v,pen:ink) = at(0,0,line(start:(x*1pt,y*1pt),end:(u*1pt,v*1pt),stroke:pen))
#let arrow(x,y,u,v,dash:false,solid:false) = {
  edge(x,y,u,v,pen:if dash {dashed} else {ink})
  let sign(n) = if n == 0 {0} else if n > 0 {1} else {-1}
  let a = sign(u - x)
  let b = sign(v - y)
  let p = ((u - 5*a+2.5*b)*1pt,(v - 5*b - 2.5*a)*1pt)
  let q = ((u - 5*a - 2.5*b)*1pt,(v - 5*b+2.5*a)*1pt)
  if solid { at(0,0,polygon(p,(u*1pt,v*1pt),q,stroke:ink,fill:black)) } else {
    at(0,0,line(start:p,end:(u*1pt,v*1pt),stroke:ink))
    at(0,0,line(start:q,end:(u*1pt,v*1pt),stroke:ink))
  }
}
#let canvas(h,body) = block(width:396pt,height:h*1pt,breakable:false,{
  set text(size:9pt)
  set par(leading:3.5pt,spacing:0pt,justify:false)
  body
})

#let components = canvas(438,{
  panel(198,178,394,352,[],bg:none)
  tag(198,16,200,[*Multi-Agent Security Gate*])
  let comp(x,y,w,name,role) = panel(x,y,w,58,[«component» \ *#name* \ #role])
  panel(198,152,96,168,[«component» \ *Pengendali* #v(5pt) Atur pemeriksaan dan catat versi],bg:luma(245))
  for (i,item) in (
    ([Triage Agent],[Telaah temuan],[Pemindai],[Semgrep dan Bandit]),
    ([Tester Agent],[Usulkan kasus uji],[Test Runner],[Jalankan pengujian]),
    ([Repair Agent],[Perbaiki kode],[Validator],[Periksa format, \ hasil wajib, dan versi]),
  ).enumerate() {
    let y = 80+72*i
    comp(64,y,104,item.at(0),item.at(1))
    comp(332,y,104,item.at(2),item.at(3))
    arrow(150,y,116,y,dash:true)
    arrow(246,y,280,y,dash:true)
  }
  tag(64,34,104,[*Agen berbasis LLM*])
  tag(332,34,112,[*Alat dan pemeriksaan*])
  comp(198,310,174,[Evidence-Based Arbiter],[Tentukan _pass_, _revise_, atau _block_])
  arrow(198,236,198,281,dash:true)
  panel(93,405,172,54,[«artifact» \ *Salinan proyek* \ Versi awal dan akhir])
  comp(303,405,174,[Evaluator independen],[Jalankan uji acuan BaxBench])
  arrow(216,405,179,405,dash:true)
})

#let activity = canvas(528,{
  let action(x,y,w,b) = panel(x,y,w,30,b,r:8)
  let diamond(x,y) = at(x - 9,y - 8,polygon((0pt,8pt),(9pt,0pt),(18pt,8pt),(9pt,16pt),stroke:ink,fill:white))
  let end(x,y) = {
    at(x - 7,y - 7,circle(radius:7pt,stroke:ink))
    at(x - 4.5,y - 4.5,circle(radius:4.5pt,fill:black))
  }
  at(160,1,circle(radius:5pt,fill:black))
  arrow(165,11,165,24)
  diamond(165,32)
  arrow(165,40,165,51)
  action(165,66,204,[*Pengendali* — Catat versi, siapkan \ lingkungan bersih, lalu pindai kode.])
  arrow(165,81,165,94)
  action(165,109,204,[*Triage Agent* — Telaah temuan yang ada. \ *Tester Agent* — Usulkan kasus uji.])
  arrow(165,124,165,135)
  action(165,150,204,[*Test Runner* — Jalankan semua uji wajib \ dan kasus usulan.])
  arrow(165,165,165,176)
  diamond(165,184)
  arrow(165,192,165,203)
  action(165,218,204,[*Validator* — Periksa hasil dan versi. \ *Arbiter* — Nilai kesesuaian bukti.])
  arrow(165,233,165,247)
  diamond(165,255)
  arrow(174,255,322,255)
  tag(246,246,136,[\[bukti bermasalah\]])
  diamond(331,255)
  arrow(331,247,331,199)
  panel(362,224,53,26,[\[belum \ diulang\]],border:none)
  action(331,184,116,[Lengkapi bukti dan ulangi pemeriksaan terkait.])
  arrow(273,184,174,184)
  arrow(331,263,331,401)
  panel(362,289,53,26,[\[sudah \ diulang\]],border:none)
  arrow(165,263,165,298)
  tag(236,279,136,[\[bukti lengkap dan konsisten\]])
  action(165,313,194,[*Arbiter* — Periksa kelulusan uji \ dan temuan yang tersisa.])
  arrow(165,328,165,348)
  diamond(165,356)
  edge(156,356,77,356)
  tag(98,345,94,[\[semua syarat lulus\]])
  arrow(77,356,77,375)
  action(77,390,102,[*pass* \ Terima aplikasi.])
  arrow(77,405,77,422)
  end(77,429)
  arrow(165,364,165,401)
  tag(210,368,76,[\[syarat gagal\]])
  diamond(165,409)
  arrow(174,409,322,409)
  panel(256,393,124,24,[\[tidak dapat diperbaiki atau \ sudah dua perbaikan\]],border:none)

  diamond(331,409)
  arrow(331,417,331,464)
  action(331,479,116,[*block* \ Tahan aplikasi.])
  arrow(331,494,331,509)
  end(331,516)
  arrow(165,417,165,464)
  panel(93,449,136,24,[\[dapat diperbaiki dan jumlah \ perbaikan kurang dari dua\]],border:none)
  action(165,479,170,[*revise* \ _Repair Agent_ memperbaiki kode.])
  edge(80,479,10,479)
  edge(10,479,10,32)
  arrow(10,32,156,32)
})

#let sequence = canvas(520,{
  let x(i) = 33+55*i
  for (i,name) in ([Pengendali],[Triage \ Agent],[Tester \ Agent],[Test \ Runner],[Validator],[Arbiter],[Repair \ Agent]).enumerate() {
    panel(x(i),16,53,29,name)
    edge(x(i),31,x(i),514,pen: dashed)
  }
  let frame(y,h,op,guard) = {
    panel(198,y+h/2,394,h,[],bg:none)
    panel(19,y+7,36,14,strong(op))
    at(43,y+2,box(fill:white,inset:1pt,guard))
  }
  let call(i,y,request,response,step:21) = {
    let u = x(i)
    panel(u,y+step/2,6,step,[],bg:luma(235))
    arrow(33,y,u - 3,y,solid:true)
    arrow(u - 3,y+step,33,y+step,dash:true)
    for (off,label) in ((0,request),(step,response)) {
      at(39,y+off - 13,box(fill:white,inset:1pt,label))
    }
  }
  call(5,49,[Nilai bukti akses dokumen],[Penilaian dan hasil uji bertentangan])
  frame(84,232,[loop],[\[bukti bertentangan dan belum diulang\] (maksimal satu kali)])
  call(1,122,[Tinjau bukti],[Penilaian])
  call(2,170,[Pilih uji akses tanpa izin],[Kasus uji])
  call(3,218,[Jalankan uji akses tanpa izin],[Dokumen diterima])
  call(4,266,[Periksa format, hasil wajib, dan versi],[Hasil lengkap untuk versi yang sama])
  arrow(33,307,308,307,solid:true)
  tag(164,299,110,[Nilai ulang bukti])
  frame(327,180,[alt],[\[penilaian tetap bertentangan dengan hasil uji\]])
  arrow(308,360,33,360,dash:true)
  tag(165,352,143,[*block* — Tahan aplikasi])
  edge(1,378,395,378,pen:dashed)
  at(9,382,box(fill:white,inset:1pt,[\[pelanggaran terkonfirmasi dan perbaikan masih diizinkan\]]))
  arrow(308,416,33,416,dash:true)
  tag(165,408,154,[*revise* — Minta perbaikan kode])
  call(6,441,[Perbaiki pemeriksaan hak akses],[Kode versi baru])
  panel(198,487,370,24,[Pemeriksaan versi baru])
  panel(30,487,34,24,[*ref*])
})
