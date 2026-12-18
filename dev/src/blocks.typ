#let default-note-accent = rgb("#295e7a")
#let note-accent = state("typst-note-accent", default-note-accent)

#let statement(kind, label, body, title: none, numbered: true, accent: auto) = {
  let count = counter("typst-note-" + kind)
  if numbered {
    count.step()
  }
  context {
    let color = if accent == auto { note-accent.get() } else { accent }
    block(
      width: 100%,
      above: 0.8em,
      below: 0.8em,
      inset: 0.7em,
      stroke: (left: 2pt + color),
      radius: 3pt,
      fill: rgb("#f5f7f8"),
    )[
      #block(sticky: true)[
        #text(weight: "bold", fill: color)[
          #label#if numbered { [ #count.display("1")] }
          #if title != none { [ — #title] }
        ]
      ]
      #body
    ]
  }
}

#let definition(body, title: none, numbered: true) = {
  statement("definition", [定義], body, title: title, numbered: numbered)
}

#let theorem(body, title: none, numbered: true) = {
  statement("theorem", [定理], body, title: title, numbered: numbered)
}

#let example(body, title: none, numbered: true) = {
  statement("example", [例], body, title: title, numbered: numbered)
}

#let remark(body, title: none) = {
  statement("remark", [補足], body, title: title, numbered: false)
}

#let warning(body, title: none) = {
  statement("warning", [注意], body, title: title, numbered: false, accent: rgb("#9b581d"))
}

#let proof(body, title: [証明], qed: [□]) = {
  block(width: 100%, above: 0.6em, below: 0.6em)[
    #block(sticky: true, strong(title))
    #body
    #if qed != none {
      align(right, qed)
    }
  ]
}

#let code-example(source, lang: none, title: none, numbered: true) = {
  let body = if type(source) == str {
    raw(source, lang: lang, block: true)
  } else {
    source
  }
  statement("code-example", [コード例], body, title: title, numbered: numbered)
}
