// Page layout, title page, signature page, front matter and numbering.
// Change the look from thesis.typ; edit this file only to change the formatting itself.

#import "code.typ": code-snippets

// After the last chapter, `#show: appendix` letters the chapters that follow: A, B, ...
#let appendix(body) = {
  counter(heading).update(0)
  set heading(numbering: "A.1", supplement: [Appendix])
  set figure(numbering: n => {
    let h = counter(heading).get()
    numbering("A.1", if h.len() > 0 { h.first() } else { 1 }, n)
  })
  body
}

// Running header text: the current chapter's number and title, blank on its first page.
#let running-chapter() = context {
  let page = here().page()
  let current = none
  for h in query(heading.where(level: 1)) {
    let p = h.location().page()
    if p == page { return }
    if p > page { break }
    current = h
  }
  if current == none { return }
  if current.numbering != none {
    numbering(current.numbering, ..counter(heading).at(current.location()))
    [ ]
  }
  current.body
}

// Approval statement, then one signature line per (name, role), alternating right and left.
#let signature-page(institution, statement, signers) = {
  place(top + center, dy: 2em, {
    show linebreak: v(3em, weak: true)
    institution
  })
  place(horizon + left, dy: -8em, statement)
  for (i, (name, role)) in signers.enumerate() {
    place(horizon + if calc.even(i) { right } else { left }, dy: 6em + 12em * i, [
      #line(stroke: 1pt, length: 48%) #v(1em, weak: true)
      #name — Date \
      #role
    ])
  }
}

#let thesis(
  title: [Thesis Title],
  short-title: auto,
  author: "First Last",
  advisor: "First Last, Ph.D.",
  degree: [Master of Engineering],
  institution: auto,
  submission: auto,
  date: datetime.today(),
  header-author: auto,
  signers: (),
  approval: auto,
  acknowledgements: none,
  abstract: none,
  nomenclature: none,
  list-of-figures: true,
  list-of-tables: true,
  list-of-listings: false,
  listing-name: [Listing],
  font: "New Computer Modern",
  code-font: "DejaVu Sans Mono",
  font-size: 12pt,
  line-spacing: 1.3em,
  paper: "us-letter",
  margin: 1in,
  title-color: black,
  heading-color: black,
  link-color: blue,
  draft: false,
  body,
) = {
  // ---- Defaults that depend on other parameters ----
  let short-title = if short-title == auto { title } else { short-title }
  let advisors = if type(advisor) == array { advisor } else { (advisor,) }
  let institution = if institution == auto [
    THE COOPER UNION FOR THE ADVANCEMENT OF SCIENCE AND ART \
    ALBERT NERKEN SCHOOL OF ENGINEERING
  ] else { institution }
  let submission = if submission == auto [
    A thesis submitted in partial fulfillment of the requirements for the
    degree of \ #degree
  ] else { submission }
  let approval = if approval == auto [
    This thesis was prepared under the direction of the Candidate's Thesis
    Advisor and has received approval. It was submitted to the Dean of the
    School of Engineering and the full Faculty, and was approved as partial
    fulfillment of the requirements for the degree of #degree.
  ] else { approval }
  let header-author = if header-author == auto {
    let names = author.split(" ")
    names.last() + ", " + names.first().first() + ". " + date.display("[year]")
  } else { header-author }

  // ---- Document-wide settings ----
  set document(title: title, author: author, date: date)
  set page(paper: paper, margin: margin)
  set text(font: font, size: font-size)
  show raw: set text(font: code-font)
  show heading: set text(fill: heading-color)

  // External links are colored and underlined; cross-references are not.
  show link: it => if type(it.dest) == str and link-color != none {
    underline(text(fill: link-color, it))
  } else { it }

  // References read "Chapter 3", "Section 3.2", "Appendix A", in bold.
  set heading(supplement: [Chapter])
  show ref: it => {
    let el = it.element
    if el != none and el.func() == heading and el.level > 1 {
      let n = counter(heading).at(el.location())
      let word = if el.supplement == [Appendix] { [Appendix] } else { [Section] }
      strong(link(el.location(), [#word #numbering(el.numbering, ..n)]))
    } else {
      strong(it)
    }
  }

  // Inline math never breaks across lines.
  show math.equation.where(block: false): box

  // ---- Title page ----
  page(numbering: none, {
    place(top + center, align(center, text(size: 12pt, institution)))
    place(horizon + center, dy: -8em, align(center, {
      text(fill: title-color, size: 36pt, box(title))
      v(1.5em, weak: true)
      [By]
      v(1.5em, weak: true)
      text(size: 18pt, author)
    }))
    place(bottom + center, dy: -12em, align(center, submission))
    place(bottom + center, dy: -2em, align(center, {
      if advisors.len() == 1 [Advisor] else [Advisors]
      v(1.5em, weak: true)
      advisors.join(linebreak())
    }))
  })

  // ---- Spacing ----
  // Body text uses line-spacing; figures, tables, captions and lists stay single spaced.
  set par(leading: line-spacing, spacing: 1.5 * line-spacing)
  show heading: set block(above: 2em, below: 1em)
  show figure: set par(leading: 0.65em, spacing: 1em)
  show table: set par(leading: 0.65em, spacing: 1em)
  let single-spaced(body) = {
    set par(leading: 0.65em, spacing: 1.2em)
    body
  }

  // ---- Chapters ----
  // Each chapter starts a new page and restarts figure and equation numbers.
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    for kind in (image, table, raw, "algorithm") {
      counter(figure.where(kind: kind)).update(0)
    }
    counter(math.equation).update(0)
    if it.supplement == [Appendix] {
      // Appendix titles print as "A. Title".
      block(context {
        let number = counter(heading).display("A.") + h(0.3em)
        set par(hanging-indent: measure(number).width)
        number
        it.body
      })
    } else { it }
  }

  // ---- Figures ----
  // Captions read "Figure 3.1: ...", label in bold.
  show figure.caption: it => [
    #strong(it.supplement)
    #strong(context it.counter.display(it.numbering)): #it.body
  ]
  // Tables and code figures break across pages only when taller than a page.
  let break-if-tall(it) = context {
    let m = if type(margin) == length { margin } else { 1in }
    let width = page.width - 2 * m
    let height = page.height - 2 * m
    set block(breakable: measure(it.body, width: width).height > 0.9 * height)
    it
  }
  show figure.where(kind: table): break-if-tall
  show figure.where(kind: raw): break-if-tall
  // Code figures are called listing-name ("Listing 2.1").
  show figure.where(kind: raw): set figure(supplement: listing-name)

  // ---- Front matter (roman page numbers) ----
  if signers.len() > 0 { signature-page(institution, approval, signers) }

  set page(numbering: "i")
  counter(page).update(1)

  if acknowledgements != none { acknowledgements }
  if abstract != none { abstract }

  // Table of contents: chapters in bold; a chapter's entries stay on one page.
  show outline: set heading(outlined: true)
  show outline.entry.where(level: 1): set block(above: 2em)
  show outline.entry: it => context {
    let entries = query(heading.where(outlined: true)).filter(h => h.level <= 2)
    let i = entries.position(h => h.location() == it.element.location())
    let sticky = i != none and i + 1 < entries.len() and entries.at(i + 1).level > 1
    set block(sticky: sticky, breakable: false)
    it
  }
  single-spaced({
    show outline.entry.where(level: 1): it => strong(it)
    outline(depth: 2, title: [Table of Contents])
  })

  // Lists of figures, tables and listings; citations in captions are hidden there.
  let figure-list(name, kind) = single-spaced({
    show cite: none
    outline(title: name, target: figure.where(kind: kind))
  })
  if list-of-figures { figure-list([List of Figures], image) }
  if list-of-tables { figure-list([List of Tables], table) }
  if list-of-listings { figure-list([List of #listing-name;s], raw) }

  // Nomenclature tables number N.1, N.2, ... to keep them apart from chapter tables.
  if nomenclature != none {
    single-spaced({
      set figure(numbering: n => "N." + str(n))
      nomenclature
    })
  }

  // ---- Body (arabic page numbers, running header) ----
  set heading(numbering: "1.1")
  set figure(numbering: n => {
    let h = counter(heading).get()
    numbering("1.1", if h.len() > 0 { h.first() } else { 0 }, n)
  })
  set page(
    numbering: "1",
    header: [
      #set text(10pt)
      #short-title *#running-chapter()*
      #h(1fr) #header-author
      #v(0.5em, weak: true)
      #line(length: 100%, stroke: 0.5pt)
    ],
    background: if draft {
      rotate(45deg, text(144pt, fill: luma(238))[*DRAFT*])
    },
  )
  counter(page).update(1)

  show: code-snippets
  body
}
