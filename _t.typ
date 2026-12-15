#import "@preview/fletcher:0.5.8": diagram, node, edge
#set text(size: 9pt)
#let v(p, lab, fill: white) = node(p, [#lab], shape: circle, width: 0.62cm, height: 0.62cm, fill: fill, stroke: 0.9pt + rgb("#1b365d"), inset: 0pt)
#align(center)[
#diagram(
  spacing: 1.1cm,
  v((0,0), [1]), v((2,0), [2]), v((3.6,1.4), [3]), v((2,2.4), [4]), v((0,2.4), [5]),
  edge((0,0),(2,0), "-", stroke: 0.9pt),
  edge((2,0),(3.6,1.4), "-", label: [$e_1$], stroke: 0.9pt),
  edge((3.6,1.4),(2,2.4), "-", stroke: 0.9pt),
  edge((2,2.4),(0,2.4), "->", stroke: 0.9pt + rgb("#c98a00")),
  edge((0,2.4),(0,0), "-", stroke: 0.9pt),
  edge((0,0),(3.6,1.4), "-", stroke: (dash: "dashed", paint: rgb("#2f8f6b")), label: [$d$]),
  node((1.6,1.3), [DFS], stroke: none, inset: 0pt),
)
]
