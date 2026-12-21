// Numbered pseudocode (lovelace), cited as "Algorithm 2.1".
//   #algorithm(caption: [Name])[
//     - *Input:* ...        lines starting with - are not numbered
//     + first step          lines starting with + are numbered
//       + nested step       indent to nest
//   ] <alg-name>

#import "@preview/lovelace:0.3.0": pseudocode-list

#let algorithm(caption: none, body) = figure(
  kind: "algorithm",
  supplement: [Algorithm],
  caption: caption,
  block(width: 100%, stroke: (top: 1pt, bottom: 1pt), inset: (y: 0.6em),
    align(left, pseudocode-list(hooks: 0.4em, line-gap: 0.9em, body))),
)
