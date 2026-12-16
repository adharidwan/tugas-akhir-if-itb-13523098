#let tab(cols, ..cells) = {
  set par(justify: false, first-line-indent: 0pt, leading: 0.48em)
  set text(size: 10.5pt)
  let n = cols.len()
  table(columns: cols, stroke: 0.55pt, inset: 5pt,
    align: (x,y) => if y == 0 { center + horizon } else { left + top },
    table.header(..cells.pos().slice(0,n)), ..cells.pos().slice(n))
}
#let caption(num, title) = block(above: 10pt, below: 5pt, sticky: true)[#text(size: 11pt, style: "italic")[Tabel #num. #title]]
