// Typst-native theme, typography, and layout helpers for the technical report

#let palette = (
  primary: rgb("#1f4e78"),
  secondary: rgb("#2f6ea8"),
  accent: rgb("#1b58a6"),
  surface-1: rgb("#f2f4f7"),
  surface-2: rgb("#e8eef5"),
  surface-3: rgb("#e2e8f0"),
  surface-green: rgb("#e2efda"),
  subtotal: rgb("#e6edf5"),
  border: rgb("#b8c4d0"),
  muted: rgb("#4a5568"),
)

#let apply-report-theme(title: "", author: "", body) = {
  set document(title: title, author: author)

  set page(
    paper: "us-letter",
    margin: (top: 2.54cm, bottom: 2.54cm, left: 2.54cm, right: 2.54cm),
    numbering: "1",
    footer: context {
      let page-num = counter(page).get().first()
      align(center, text(size: 10.5pt, fill: palette.muted)[#page-num])
    },
  )

  set text(
    font: "Liberation Serif",
    size: 11.5pt,
    lang: "es",
  )

  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1.0em,
  )

  set heading(numbering: "1.")

  show heading.where(level: 1): it => block(
    above: 1.35em,
    below: 0.6em,
    sticky: true,
    text(weight: "bold", size: 12.5pt, fill: palette.primary)[
      #counter(heading).display() #it.body
    ],
  )

  show heading.where(level: 2): it => block(
    above: 1.0em,
    below: 0.45em,
    sticky: true,
    text(weight: "bold", size: 11.5pt)[#it.body],
  )

  show link: it => text(fill: palette.accent, underline(it))

  set figure(gap: 0.7em)
  show figure.where(kind: table): set block(breakable: true)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: it => block(
    width: 100%,
    align(left)[
      #text(weight: "bold")[#it.supplement #context it.counter.display(it.numbering)] \
      #text(weight: "bold")[#it.body]
    ],
  )

  body
}

// Inline metadata item that participates in level-1 section numbering
#let meta-section(label, value) = {
  heading(level: 1, outlined: true)[#label #text(weight: "regular")[#value]]
}

// Helper for table/figure notes
#let figure-note(body) = block(above: 0.45em, below: 0.8em)[
  #text(size: 10.5pt)[#text(weight: "bold")[Notas:] #body]
]
