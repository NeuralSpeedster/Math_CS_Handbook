#let diagram(cont) = {
  set math.equation(numbering: none)
    align(center, rect(cont))
}

// --- Палитра ---
#let c-navy = rgb("#1b365d")
#let c-blue = rgb("#2c4a70")
#let c-accent = rgb("#7b86e8")
#let c-teal = rgb("#2f8f6b")
#let c-amber = rgb("#c98a00")
#let c-lilac = rgb("#8088f3")

// Блок доказательства: светло-зелёный фон, зелёная линия слева
#let proof(markup) = {
  block(
    width: 100%, fill: rgb("#eef7f1"), stroke: (left: 2.5pt + c-teal, rest: 0.5pt + rgb("#bfd9cc")),
    radius: 2pt, inset: (left: 10pt, right: 8pt, y: 7pt), markup,
  )
}

// Блок теоремы: светло-жёлтый фон, янтарная линия слева
#let theorem(content) = {
  block(
    width: 100%, fill: rgb("#fdf8e6"), stroke: (left: 2.5pt + rgb("#d9a400"), rest: 0.5pt + rgb("#e2d5a6")),
    radius: 2pt, inset: (left: 10pt, right: 8pt, y: 7pt), content,
  )
}

// Код-блок с шапкой (для ручных вставок)
#let code_block(content, lang) = {
  block(
    width: 100%, radius: 2pt, clip: true, stroke: 0.5pt + rgb("#c7cbdc"),
  )[
    #block(width: 100%, fill: rgb("#e9ecf8"), inset: (x: 8pt, y: 4pt), stroke: (bottom: 0.5pt + rgb("#c7cbdc")))[
      #text(size: 8.6pt, weight: "bold", fill: c-navy)[#raw("▸ " + lang)]
    ]
    #block(width: 100%, fill: rgb("#f8f8fc"), inset: (x: 8pt, y: 6pt))[
      #set text(size: 8.8pt)
      #content
    ]
  ]
}

// «Карточка реализации»: листинг подтягивается из реального файла репозитория,
// в шапке — ссылка на файл на GitHub. Файл должен существовать при сборке.
#let codecard(path, lang: "python") = {
  let src = read("/" + path)
  let name = path.split("/").last()
  let url = "https://github.com/NeuralSpeedster/Math_CS_Handbook/blob/main/" + path
  block(width: 100%, radius: 2pt, clip: true, stroke: 0.5pt + rgb("#c7cbdc"))[
    #block(width: 100%, fill: rgb("#e9ecf8"), inset: (x: 8pt, y: 4pt), stroke: (bottom: 0.5pt + rgb("#c7cbdc")))[
      #text(size: 8.6pt, fill: c-navy)[
        #raw(name)#h(1fr)#link(url)[#text(size: 8pt, fill: rgb("#3d55c7"))[github ↗]]
      ]
    ]
    #block(width: 100%, fill: rgb("#f8f8fc"), inset: (x: 8pt, y: 6pt))[
      #set text(size: 8.8pt)
      #show raw.where(block: true): it => it
      #raw(src.trim(), lang: lang, block: true)
    ]
  ]
}

#let empty = $cancel(circle, length: #95%)$

#let ints  = $op("int")$ 

#let int = $op(integral, limits: #true)$

// Функция для получения текущего заголовка
#let currentH(level: 1) = {
  return context query(
  selector(heading.where(level: level)).before(here())
).len()
}

#let pp = $upright(bold(P))$ 

#let cov(x, y) = $op("Cov") (#x, #y)$

#let Res(f, a) = $limits(op("Res"))_#a #f$
