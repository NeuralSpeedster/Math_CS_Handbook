#import "util.typ": *
#import "@preview/headcount:0.1.0": *

#set text(12pt, lang: "ru", )

#set heading(numbering: "A.1.",)

#let eq_num(n) = {
  return [(#currentH(level: 2).#n)] 
}


#set math.equation(supplement: none,
numbering: eq_num
)

#show heading: reset-counter(counter(math.equation), levels: 2)
#show heading: reset-counter(counter(math.equation), levels: 1)

// --- Оформление: заголовки, ссылки, код, таблицы ---
#show heading.where(level: 1): it => block(above: 1.2em, below: 0.75em)[
  #set text(fill: c-navy)
  #it
  #v(-0.55em)
  #line(length: 100%, stroke: 1.1pt + c-navy)
]
#show heading.where(level: 2): it => block(above: 1em, below: 0.45em)[
  #set text(fill: c-blue)
  #it
  #v(-0.35em)
  #line(length: 100%, stroke: 0.5pt + rgb("#9db3cc"))
]
#show heading.where(level: 3): it => block(above: 0.85em, below: 0.35em, stroke: (left: 2pt + rgb("#8fb3c9")), inset: (left: 6pt, y: 1pt))[
  #set text(fill: rgb("#3a5f7d"))
  #it
]
#show link: set text(fill: rgb("#2f5fd0"))
#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#f8f8fc"),
  stroke: (left: 2.5pt + c-accent, rest: 0.5pt + rgb("#d6d9ea")),
  radius: 2pt, inset: (x: 8pt, y: 6pt), it,
)
#show table: it => block(above: 0.7em, below: 0.7em, it)


#set par(
  leading: 1em,
  first-line-indent: (amount: 1.25em, all: true),
  justify: true, spacing: 1.5em,
)

#set enum(full: true, numbering: "1.1.", indent: 1.25em)
#set list(indent: 1.25em)
#align(horizon, align(center, stack(spacing: 1.5em, 
text(size: 24pt, weight: "bold", "Хэндбук по математике"),
text(size: 18pt,"Автор: @neuralspeedster"), 
text(size: 14pt, datetime.today().display("[day].[month].[year]"))
)))


#pagebreak()

#set page(width: 210mm, height: 297mm, margin: 2.5cm, numbering: "1",)

#let sections(s1, s2, s3, s4, s5, s6) = {
  if s1 == 1 {
    include "sections_full/algebra.typ"
    pagebreak()
  }
  if s2 == 1 {
    include "sections_full/calculus.typ"
    pagebreak()
  }
  if s3 == 1 {
    include "sections_full/combinatorics.typ"
    pagebreak()
  }
  if s4 == 1 {
    include "sections_full/probability.typ"
    pagebreak()
  }
  if s5 == 1 {
    include "sections_full/topology.typ"
    pagebreak()
  }
  if s6 == 1 {
    include "sections_full/algorithms.typ"
  }
}

#outline(title: "Содержание")

#pagebreak()

#sections(1, 1, 1, 1, 1, 1)
