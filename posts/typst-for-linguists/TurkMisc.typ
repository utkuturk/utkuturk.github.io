// Import this file once in your paper's preamble.
// #import "TurkMisc.typ": *

#import "@preview/eggs:0.6.0": example
#import "@preview/larrow:1.2.0": arrow-label, label-arrow

// ==== Semantics ====
// In math mode:
// $sem("Mary left") = lam("x", "left"("x"))$
// $ty(e, t)$
#let sem(x) = $lr(bracket.l.stroked #x bracket.r.stroked)$
#let lam(v, body) = $lambda #v . thin #body$
#let ty(..args) = {
  let a = args.pos()
  $chevron.l #a.join($, $) chevron.r$
}

// ==== Movement and agreement ====
// With arrow labels and a fixed page height:
// #bracket-arrow(<trace>, <landing>, [_wh_-movement])
#let bracket-arrow(from, to, label, depth: 16pt) = label-arrow(
  from, to, tip: ">",
  bend: ((f, t) => (
    (f.at(0), f.at(1) - depth.pt()),
    (t.at(0), t.at(1) - depth.pt()),
  )),
  caption: text(8pt)[#label],
)

// #dependency-node([walks], <verb>)
// #dependency(<subj>, <verb>, [subject–verb agreement], depth: 20)
#let dependency-node(body, tag) = box(context [
  #arrow-label(tag, dx: measure(body).width / 2, dy: -5pt)#body
])

#let dependency(from, to, label, depth: 18) = label-arrow(
  from, to, tip: "o", from-tip: "o",
  stroke: (thickness: 0.6pt, dash: "dashed"),
  bend: ((f, t) => {
    let y = calc.min(f.at(1), t.at(1)) - depth
    ((f.at(0), y), (t.at(0), y))
  }),
  caption: text(8pt)[#smallcaps(label)],
  caption-options: (frame: none, padding: 3pt, anchor: "north"),
)

// ==== Derivations ====
// #derivation(($x$, $=$, $y$, [by definition]))
#let derivation(..steps) = {
  set par(first-line-indent: 0em)
  let cells = ()
  for step in steps.pos() {
    let (lhs, op, rhs, label) = step
    cells.push(align(right, lhs))
    cells.push(op)
    cells.push(rhs)
    cells.push(align(right, text(size: 9pt, fill: luma(100))[#label]))
  }
  block(inset: (left: 0em, y: 0.3em))[
    #grid(columns: (auto, auto, 1fr, auto),
      column-gutter: 0.4em, row-gutter: 0.45em, ..cells)
  ]
}

// ==== Experiment figures ====
// #step([Fixation cross], [500 ms])
// #arrow
#let frame(body) = block(
  width: 3cm, height: 1.9cm,
  stroke: 0.5pt + luma(140), radius: 2pt, inset: 6pt,
)[#align(center + horizon)[#body]]

#let step(body, dur) = stack(
  spacing: 0.45em,
  frame(body),
  align(center, text(8pt, fill: luma(110))[#dur]),
)

#let arrow = align(horizon, text(13pt, fill: luma(160))[#sym.arrow.r])

// #scale-box(3)
#let scale-box(n) = block(
  width: 1.6em, height: 1.6em,
  stroke: 0.5pt + luma(150), radius: 2pt,
)[#align(center + horizon)[#text(9pt)[#n]]]

// ==== CSV examples ====
// In the paper, after importing eggs and adding #show: eggs:
// #let rows = csv("examples.csv", row-type: dictionary)
// #let mylingex = csv-example.with(rows)
// #mylingex("soup")
// See @soup.
#let csv-example(rows, id) = {
  let row = rows.find(row => row.id == id)
  example(label: label(id))[#row.sentence]
}

// ==== CV entries ====
// #let cv = yaml("cv.yml")
// #cv-entry(cv.talks.first())
#let cv-entry(entry) = [
  #entry.name (#entry.year). #emph(entry.title). #entry.venue.
]

// ==== Citations ====
// With a bibliography that has a rooth1992 entry:
// #narr(<rooth1992>)
// #gen(<rooth1992>)
#let narr(key) = cite(key, form: "prose")        // Rooth (1992)
#let gen(key) = {                                 // Atlamaz's (2023)
  cite(key, form: "author")
  [\u{2019}s ]
  cite(key, form: "year")
}
