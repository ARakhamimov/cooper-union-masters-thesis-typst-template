// Code blocks (codly): line numbers, a language name in the corner, a light frame.

#import "@preview/codly:1.3.0": codly, codly-init, local

// Name shown in a code block's corner, by the language tag after ```. Add your own.
#let code-languages = (
  python: (name: "Python", color: luma(110)),
  matlab: (name: "MATLAB", color: luma(110)),
  julia: (name: "Julia", color: luma(110)),
  r: (name: "R", color: luma(110)),
  c: (name: "C", color: luma(110)),
  cpp: (name: "C++", color: luma(110)),
  rust: (name: "Rust", color: luma(110)),
  js: (name: "JavaScript", color: luma(110)),
  bash: (name: "Bash", color: luma(110)),
)

// True inside a source-listing, which draws its own frame.
#let in-listing = state("in-listing", false)

// Frame around a code block, kept on one page unless taller than a page.
#let code-frame(it) = context {
  if in-listing.get() { it } else {
    let framed(breakable) = block(width: 100%, breakable: breakable,
      stroke: 0.5pt + luma(200), inset: (x: 3pt, y: 6pt), align(left, it))
    layout(size => {
      let tall = type(size.height) == length and measure(framed(true), width: size.width).height > size.height
      framed(tall)
    })
  }
}

// Applied to the whole document by conf.typ.
#let code-snippets(body) = {
  // Keeps the frame on code inside a figure, where codly-init would drop it.
  show figure.where(kind: raw): fig => {
    show raw.where(block: true): code-frame
    fig
  }
  show: codly-init
  show raw.where(block: true): code-frame
  codly(
    languages: code-languages,
    display-name: true,
    display-icon: false,
    lang-fill: none,
    lang-stroke: none,
    lang-format: (lang, icon, color) => text(size: 0.8em, fill: luma(110), lang),
    lang-outset: (x: 0.32em, y: -9pt),
    fill: none,
    zebra-fill: none,
    stroke: none,
    radius: 0pt,
    number-format: n => text(fill: luma(110), str(n)),
    number-align: right + top,
    inset: (x: 0.32em, y: 5.5pt),
  )
  body
}

// A whole source file, e.g. for an appendix: numbered, shaded every other line, breaks across pages.
//   #source-listing(read("../code/main.py"), "python")
//   #source-listing(excerpt, "python", offset: 120)   numbering starts at 121
#let source-listing(code, lang, offset: 0) = {
  in-listing.update(true)
  local(
    zebra-fill: luma(242),
    stroke: 0.5pt + luma(200),
    number-format: n => text(fill: luma(110), str(n)),
    display-name: false,
    display-icon: false,
    breakable: true,
    inset: (x: 0.32em, y: 0.12em),
    number-align: right + top,
    offset: offset,
  )[
    #set par(justify: false, leading: 0.5em)
    #raw(code, lang: lang, block: true)
  ]
  in-listing.update(false)
}
