// Everything a chapter can use, imported at the top of each chapter file:
//   #import "../template/template.typ": *

#import "conf.typ": thesis, appendix
#import "equations.typ": numbered, numbered-aligned, restate
#import "algorithms.typ": algorithm
#import "code.typ": source-listing

// Packages, used by prefix:
//   #cetz.canvas({ ... })     drawings and diagrams
//   #clues.tip[...]           callout boxes: info, tip, warning, idea, question, ...
#import "@preview/cetz:0.4.0"
#import "@preview/gentle-clues:1.3.1" as clues
