# Typst Thesis Template

A thesis template for Typst, set up for the Cooper Union's title and signature pages. Works for any major.
`Sample render.pdf` is an example with some filler text so you can see what it looks like!

## Getting started

1. Install Typst (https://typst.app/open-source) or use the VS Code extension Tinymist, which previews as you type. The web app at typst.app also works: upload this folder.
2. Compile once: `typst compile thesis.typ`. To rebuild on every save, run `typst watch thesis.typ`. The packages download by themselves the first time.
3. Fill in your name, title, advisor and signers at the top of `thesis.typ`.

## Where things go

| Folder / file          | What it holds                                                    |
| ---------------------- | ---------------------------------------------------------------- |
| `thesis.typ`           | Settings, and the list of chapters in order                      |
| `frontmatter/`         | Abstract, acknowledgements, nomenclature                         |
| `chapters/`            | One file per chapter                                             |
| `backmatter/`          | Appendices                                                       |
| `figures/`             | Images                                                           |
| `refs.bib`             | References (BibTeX); export from Zotero, Mendeley or Google Scholar |
| `template/`            | The formatting; you shouldn't need to edit it                   |

## Common tasks

- **New chapter:** copy `chapters/conclusion.typ`, rename it, and add an `#include` line for it in `thesis.typ`.
- **New appendix:** the same, in `backmatter/`, after the `#show: appendix` line.
- **Change the look:** fonts, colors, spacing, paper and margins are the "Look" settings in `thesis.typ`.
- **Examples:** `chapters/introduction.typ` shows figures, tables, equations, algorithms, code, callouts and citations, each with a one-line comment.

## What comes on top of plain Typst

| Command                 | Does                                                          |
| ----------------------- | ------------------------------------------------------------- |
| `#numbered($ ... $)`    | A numbered equation, (chapter.n); plain `$ ... $` stays unnumbered |
| `#numbered-aligned(...)`| Several numbered equations aligned at the = sign              |
| `#restate(<label>)`     | Repeats an earlier equation with its original number          |
| `#algorithm[...]`       | Numbered pseudocode ("Algorithm 2.1")                         |
| `#source-listing(...)`  | A whole source file with line numbers, for an appendix        |
| `#cetz.canvas(...)`     | Drawings ([CeTZ](https://typst.app/universe/package/cetz))    |
| `#clues.tip[...]`       | Callout boxes ([gentle-clues](https://typst.app/universe/package/gentle-clues)) |

Everything else is plain Typst: see https://typst.app/docs.
