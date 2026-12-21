// A sample chapter showing each feature; replace the content with your own.
#import "../template/template.typ": *

// The label after a heading lets other text cite it: @introduction reads "Chapter 1".
= Introduction <introduction>

#lorem(120)

#lorem(80)

== Figures and Tables <figures-and-tables>

// A figure from an image file (png, jpg, svg) in figures/.
#figure(
  image("../figures/example.svg", width: 60%),
  caption: [An example figure.],
) <fig-example>

As @fig-example shows, #lorem(40)

// A figure drawn with CeTZ.
#figure(
  cetz.canvas({
    import cetz.draw: *
    rect((0, 0), (2, 1), name: "a")
    content("a", [Input])
    line((2, 0.5), (3.5, 0.5), mark: (end: ">"))
    rect((3.5, 0), (5.5, 1), name: "b")
    content("b", [Output])
  }),
  caption: [A diagram drawn with CeTZ.],
) <fig-diagram>

// A table; table.header repeats on the next page if the table breaks.
#figure(
  table(
    columns: 3,
    table.header([*Parameter*], [*Value*], [*Unit*]),
    [Length], [1.0], [m],
    [Velocity], [0.5], [m/s],
    [Temperature], [300], [K],
  ),
  caption: [An example table.],
) <tab-example>

@tab-example lists #lorem(30)

== Equations <equations>

// $ ... $ on its own line is a display equation, unnumbered.
$ a^2 + b^2 = c^2 $

// Wrap an equation in numbered(...) to number it and give it a label.
#numbered($ E = m c^2 $) <eq-energy>

// Cite a refs.bib entry with @ and its key; it is numbered here and listed in the bibliography.
@eq-energy is the mass–energy relation @einstein1905. #lorem(20)

// Several numbered equations aligned at the = sign.
#numbered-aligned(
  ($ nabla dot bold(u) $, $ 0 $, <eq-mass>),
  ($ (partial bold(u)) / (partial t) + (bold(u) dot nabla) bold(u) $, $ -nabla p + nu nabla^2 bold(u) $, <eq-momentum>),
)

== Algorithms and Code <algorithms-and-code>

// Pseudocode: + lines are numbered, - lines are not.
#algorithm(caption: [Bisection])[
  - *Input:* $f$, interval $[a, b]$ with $f(a) f(b) < 0$, tolerance $epsilon$
  + *while* $b - a > epsilon$
    + $m <- (a + b) \/ 2$
    + *if* $f(a) f(m) < 0$ *then* $b <- m$ *else* $a <- m$
  - *Output:* $(a + b) \/ 2$
] <alg-bisection>

@alg-bisection halves the interval each step.

// A code block; the tag after ``` picks the language.
```python
def bisect(f, a, b, tol=1e-8):
    while b - a > tol:
        m = (a + b) / 2
        a, b = (a, m) if f(a) * f(m) < 0 else (m, b)
    return (a + b) / 2
```

// Wrap code in a figure to number and caption it.
#figure(
  ```python
  print("Hello, thesis")
  ```,
  caption: [A numbered code listing.],
) <lst-hello>

// Inline code: `x = 1`.
Inline code looks like `x = 1`.

== Callouts <callouts>

// Callout boxes from gentle-clues: clues.info, clues.tip, clues.warning, clues.idea, ...
#clues.tip(title: [A tip])[#lorem(20)]

#lorem(30)

@conclusion summarizes the results.
