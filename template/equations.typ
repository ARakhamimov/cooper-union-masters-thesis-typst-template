// Numbered equations. Plain $ ... $ display equations stay unnumbered.
//   #numbered($ E = m c^2 $) <eq-energy>        numbered (chapter.n), cite with @eq-energy
//   #numbered-aligned(($ a $, $ b + c $, <eq-1>), ($ d $, $ e $, <eq-2>))   aligned at the = sign
//   #restate(<eq-energy>)                        repeats an equation with its original number

// "(3.2)" in chapter 3, "(A.1)" in appendix A.
#let equation-number-at(loc, n) = {
  let chapters = query(selector(heading.where(level: 1)).before(loc))
  let first = counter(heading).at(loc).first()
  let pattern = if chapters.len() > 0 and chapters.last().numbering != none {
    chapters.last().numbering
  } else { "1" }
  "(" + numbering(pattern, first).split(".").first() + "." + str(n) + ")"
}

#let equation-number(n) = equation-number-at(here(), n)

#let numbered(eq) = math.equation(
  block: true,
  supplement: [Equation],
  numbering: equation-number,
  eq.body,
)

#let numbered-aligned(..rows) = context {
  let rows = rows.pos()
  let side(x) = math.equation(block: false, math.display(x.body))
  let left-width = calc.max(..rows.map(r => measure(side(r.at(0))).width))
  let right-width = calc.max(..rows.map(r => measure(side(r.at(1))).width))
  for r in rows {
    let eq = math.equation(
      block: true,
      supplement: [Equation],
      numbering: equation-number,
      grid(
        columns: (left-width, auto, right-width),
        align: (right + horizon, center + horizon, left + horizon),
        column-gutter: 0.28em,
        side(r.at(0)), $=$, side(r.at(1)),
      ),
    )
    if r.len() > 2 [#eq#r.at(2)] else { eq }
  }
}

#let restate(target) = context {
  let eq = query(target).first()
  let loc = eq.location()
  let n = counter(math.equation).at(loc).first()
  let number = equation-number-at(loc, n)
  math.equation(block: true, numbering: _ => number, eq.body)
  counter(math.equation).update(n => n - 1)
}
