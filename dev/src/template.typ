#import "blocks.typ": note-accent, default-note-accent

#let template(
  title: none,
  author: none,
  paper: "a4",
  margin: (x: 23mm, y: 22mm),
  text-fonts: ("Libertinus Serif", "Noto Serif CJK JP"),
  text-size: 11pt,
  accent: default-note-accent,
  heading-numbering: "1.",
  body,
) = {
  note-accent.update(accent)
  set text(font: text-fonts, size: text-size, lang: "ja")
  set par(leading: 0.85em, justify: true)
  set page(paper: paper, margin: margin, numbering: "1")
  set heading(numbering: heading-numbering)
  show heading.where(level: 1): set text(fill: accent)
  if title != none {
    align(center, text(size: 1.7em, weight: "bold", fill: accent, title))
    if author != none {
      align(center, author)
    }
    v(0.8em)
  }
  body
}
