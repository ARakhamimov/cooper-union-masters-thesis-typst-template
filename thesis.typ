// Main file: compile this one (typst watch thesis.typ).

#import "template/template.typ": *

#show: thesis.with(
  // ---- Title page ----
  title: [Thesis Title],
  short-title: auto,                    // shorter title for the running header; auto = title
  author: "First Last",
  advisor: "First Last, Ph.D.",         // two advisors: ("First Last, Ph.D.", "First Last, Ph.D.")
  degree: [Master of Engineering],
  date: datetime.today(),               // fixed date: datetime(year: 2027, month: 5, day: 1)
  institution: auto,                    // auto = Cooper Union wording in template/conf.typ
  submission: auto,                     // sentence under the title; auto = "A thesis submitted ..."
  header-author: auto,                  // right side of the running header; auto = "Last, F. 2027"

  // ---- Signature page (remove all entries to leave the page out) ----
  signers: (
    ("First Last, Ph.D.", [Dean, Albert Nerken School of Engineering]),
    ("First Last, Ph.D.", [Professor of [Major] Engineering]),
  ),
  approval: auto,                       // statement above the signatures; auto = school wording

  // ---- Front matter (none leaves a section out) ----
  acknowledgements: include "frontmatter/acknowledgements.typ",
  abstract: include "frontmatter/abstract.typ",
  nomenclature: include "frontmatter/nomenclature.typ",
  list-of-figures: true,
  list-of-tables: true,
  list-of-listings: false,              // list of code figures
  listing-name: [Listing],              // what code figures are called: [Code Snippet], ...

  // ---- Look ----
  font: "New Computer Modern",
  code-font: "DejaVu Sans Mono",
  font-size: 12pt,
  line-spacing: 1.3em,                  // 1.3em ≈ double spaced, 0.65em = single
  paper: "us-letter",
  margin: 1in,
  title-color: black,                   // a color, rgb("#1f4e79"), or gradient.linear(red, blue), etc.
  heading-color: black,
  link-color: blue,                     // none = plain links
  draft: false,                         // true = DRAFT watermark on body pages
)

// ---- Chapters, in order. New chapter: copy a file in chapters/ and add its line here. ----
#include "chapters/introduction.typ"
// ... include more chapters here as you need
#include "chapters/conclusion.typ"

// Other styles: "apa", "chicago-author-date", "american-chemical-society", ...
#bibliography("refs.bib", style: "ieee")

// ---- Appendices: everything after this line is lettered A, B, ... ----
#show: appendix
#include "backmatter/appendix-a.typ"
// ... include more appendices here as you need
