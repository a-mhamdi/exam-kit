#let inkgray = rgb("#2b2b2b")
#let important-color = rgb("#ef4444")
#let hint-color = rgb("#004400")
#let info-color = rgb("#3b82f6")
#let note-color = rgb("#8b5cf6")
#let warning-color = rgb("#f59e0b")

// Blank ruled lines for written answers
#let dottedlines(shown: false, n: 3, gap: 16pt) = if not shown {
  v(6pt)
  for _ in range(n) {
    line(length: 100%, stroke: (thickness: 0.5pt, dash: "dotted"))
    v(gap)
  }
}

// Inline fill-in-the-blank underline
#let fillin(width: 3cm) = box(width: width, line(length: 100%, stroke: 0.6pt))

#let solution(shown: false, body) = if shown [
  #v(6pt)
  #block(
    fill: rgb("#FEEFEF"),
    stroke: (left: 2.5pt + maroon),
    width: 100%,
    inset: 10pt,
    radius: 6pt,
  )[#body]
]

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#let code-box(body) = block(
  width: 100%, fill: rgb("#faf5ff"), stroke: 0.6pt + black,
  inset: 8pt, radius: 3pt, breakable: false, body,
)

#let task-counter = counter("task")
#let part-counter = counter("part")

#let task(topic: none, time: 10, points: none, body) = {
  task-counter.step()
  part-counter.update(0)

  let theTask = context task-counter.display()

  let total = if points != none {
	  points
	} else {
	context query(<part-points>)
	  .filter(x => x.value.theTask == task-counter.display())
	  .map(x => x.value.points)
	  .sum(default: none)
	}

  v(10pt)
  grid(
    columns: (1fr, auto),
    align: horizon,
    [
      #text(weight: 500)[#underline[#smallcaps[Task] №#context task-counter.display()] #if topic != none [#smallcaps[— #topic]]]
    ],
    align(right + top)[#text[⏳#time min | (#total points)]]
  )
  v(5pt)
  body
}

#let part(points: 0, body) = {

  let letter = context part-counter.display("a")
  part-counter.step()
  context {
    let theTask = task-counter.display()
    [#metadata((
      theTask: theTask,
      points: points,
    )) <part-points>]
  }
  v(4pt)
  pad(left: 14pt)[
    (#letter) #text[(#points #if points <= 1 [pt] else [pts])] #body
  ]
}

#let mcq(
  shown: false,
  layout: v,
  answer: none,
  ..options,
) = {
  v(2pt)
  pad(left: 30pt)[
    #let symbol = circle(radius: 4pt, stroke: .7pt)
    #if answer.len() > 1 {
      let symbol = square(size: 8pt, stroke: .7pt)
    }

    #for (i, opt) in options.pos().enumerate() [
      #let content(ans) = box[#box(width: 12pt)[ #ans ] #opt ]
      #if layout == v [ #v(4pt) ] else [ #h(8pt) ]
      #if shown and answer.contains(i + 1) {
        text(fill: red)[#content("\u{2713}")] } else {
          content(if answer.len() == 1  { circle(radius: 4pt, stroke: .7pt) } else { square(size: 8pt, stroke: .7pt) })
        }
    ]]
}

#let arrow-down = align(center)[
  #text(fill: inkgray.lighten(20%), size: 15pt)[↓]
]

// icon map
#let _icons = (
  hint: "👉",
  info: "ℹ",
  warning: "!",
  note: "✎",
  important: "✦",
)

#let fancy-block(kind, accent, body) = block(
  width: 100%,
  radius: 6pt,
  clip: true,
  stroke: accent + 1pt,
  fill: accent.lighten(90%),
)[
  #grid(
    columns: (auto, 1fr),
    // left colored sidebar
    block(
      fill: accent,
      inset: (x: 10pt, y: 12pt),
    )[
      #set text(fill: white, size: 12pt)
      #_icons.at(kind)
    ],
    // right content
    block(
      inset: (x: 16pt, y: 12pt),
    )[
      // #set text(fill: accent.darken(30%), weight: "bold")
      // #upper(kind)
      // #v(4pt)
      #set text(fill: luma(40), weight: "regular")
      #emph(body)
    ],
  )
]

// public callouts
#let hint(body) = fancy-block("hint", hint-color, body)
#let info(body) = fancy-block("info", info-color, body)
#let warning(body) = fancy-block("warning", warning-color, body)
#let note(body) = fancy-block("note", note-color, body)
#let important(body) = fancy-block("important", important-color, body)

#let examDoc(docData, docBody) = {
    set document(title: docData.course, author: "A. Mhamdi")
  set par(justify: true)
  set text(font: "Fira Sans", weight: "regular", size: 11pt)
  set math.equation(numbering: "(1)", supplement: "Eq.")
  show math.equation.where(block: false): math.display
  show raw: set text(font: "FiraCode Nerd Font Ret", size: 10pt, stylistic-set: 1)
  show math.equation: set text(font: "Fira Math", size: 11pt)

  show strong: set text(weight: 250)

  show: codly-init.with()
  codly(languages: codly-languages, zebra-fill: none)

  set page(
    paper: "a4",
    margin: (top: 3.5cm, bottom: 3cm, x: 2.2cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 [
        #set text(size: 9pt, style: "italic", fill: rgb("#555"))
        #grid(
          columns: (1fr, 1fr),
          [ISET Bizerte — Dept. of EE],
          // [ESPRIT — Dept. of EME],
          align(right)[#docData.course]
        )
        #v(2pt)
        #line(length: 100%, stroke: 0.5pt + rgb("#ccc"))
      ]
    },
    footer: context {
      let current = counter(page).get().first()
      let total = counter(page).final().first()
      line(length: 100%, stroke: 0.5pt + rgb("#ccc"))
      v(2pt)
      grid(
        columns: (1fr, 1fr, 1fr),
        align(left)[#text(size: 9pt, style: "italic", fill: rgb("#555"))[Task №#context task-counter.display()]],
        align(center)[#if current == total {
          text(size: 9pt, style: "italic", fill: rgb("#555"))[--- ✦ End of exam ✦ ---]
        }],
        align(right)[#text(size: 9pt, style: "italic", fill: rgb("#555"))[Page #current of #total]]
      )
    }
  )

  set table(inset: 6pt, stroke: 0.5pt)

  let exam-header(
    institute: "Higher Institute of Technological Studies of Bizerte",
    term: "",
    course: "",
    teacher: "A. Mhamdi",
    ay: "2026–2027",
    month: "",
    duration: "",
  ) = [
    #v(-1.5cm)
    #align(center)[
      #text(
        size: 14pt,
        weight: 500,
      )[#smallcaps[#institute]]

      #grid(
        columns: (7cm, 20pt, 7cm),
        align: center + horizon,
        gutter: .8em,
        line(length: 100%),
        [❦],
        line(length: 100%),
        align(right)[
          *#term --- Dept. of EE*

          *#smallcaps[#course]*

          *Teacher: #teacher*
        ], [],
        align(left)[
          *Academic Year: #ay*

          *Date: #month*

          *Duration: #duration~min*

        ],
      )
    ]]

  let preface = text[
    #v(5pt) // .. numbered from *1* to #context [*#counter(page).final().first()*]

	This document consists of #context [*#counter(page).final().first()*] pages. Please check that your copy is complete and report any missing page immediately. The #context [*#task-counter.final().first()*] tasks are independent and may be solved in any order. The following rules apply:

	#enum(numbering: "①", indent: 4pt, body-indent: 8pt, spacing: 10pt,
		[*One handwritten, double-sided A4 sheet* is allowed.],
		[*No electronic devices* may be used, except for a non-programmable calculator.],
		[*Round all numerical results* to #underline[three decimal places].],
		[*Justify your reasoning* to receive full credit.],
		[*Correct solutions* earn the points indicated, with no negative marking.],
		[*Write only* on the answer sheets: anything written on this exam paper will be ignored.]
	)

	#align(center)[#image("ornament.svg", width: 55%)]
  ]

  // Grading table
  /*
    let gradetable(entries) = {
    // let points =
    let total = entries.map(e => e.at(1)).sum()
    table(
    columns: entries.len() + 1,
    align: center,
    stroke: 0.6pt,
    inset: (x: 7pt, y: 7pt),
    ..entries.map(e => [*T#e.at(0)*]),
    [*Total*],
    ..entries.map(e => [#e.at(1)]),
    [#total],
    ..entries.map(_ => []),
    [],
    )
    }
    */

  exam-header(..docData)

  preface

  /*
    align(center + horizon)[#gradetable((
    (1, 5),
    (2, 5),
    (3, 5),
    (4, 5),
    ))]*/


  docBody

}

/* ANSWER DOCUMENT */
#let mcqDoc(docData, docMCQ) = {

  pagebreak()

  [#metadata(none)<task:ans-doc>]

  show strong: set text(weight: 250)

  show: codly-init.with()
  codly(languages: codly-languages, zebra-fill: none)

  let ansDoc(
    institute: "Higher Institute of Technological Studies of Bizerte",
    term: "",
    course: "",
    teacher: "A. Mhamdi",
    ay: "2026–2027",
    month: "",
    duration: "",
  ) = {
    align(center)[
      #text(
        size: 14pt,
        weight: "bold",
      )[#smallcaps[#institute]]
      #grid(
        columns: (7cm, 20pt, 7cm),
        align: center + horizon,
        gutter: .8em,
        line(length: 100%),
        [❦],
        line(length: 100%),
        align(right)[
        #v(.5cm)
          #grid(columns: 1, gutter: 15pt, [*#term --- Dept. of EE*], [*#smallcaps[#course]*], [*Teacher: #teacher*], [*#month*])
        ],[],
        align(left)[
        #v(.5cm)
          #grid(columns: 2, gutter: 15pt, [*Full Name:*], line(length: 85%, stroke: (thickness: .7pt, dash: "dashed")), [*ID:*], line(length: 85%, stroke: (thickness: .7pt, dash: "dashed")), [*Class:*], line(length: 85%, stroke: (thickness: .7pt, dash: "dashed")), [*Room:*], line(length: 85%, stroke: (thickness: .7pt, dash: "dashed")))
        ]
      )]
      v(1cm)
  }

  set page(margin: (top: 220pt), header: context {
    let loc = locate(<task:ans-doc>)
    let pageAnsDoc = counter(page).at(loc).first()
    let p = counter(page).get().first()
    if calc.rem(p - pageAnsDoc, 4) == 0 {
    // align(center)[#text(weight: "bold", size: 14pt)[✦ ANSWER DOCUMENT ✦]]
      ansDoc(..docData)
    } else {
      v(2cm)
      align(center + horizon)[#box(radius: 5pt, stroke: 1pt, inset: 10pt)[#text(weight: "medium", size: 12pt)[DO NOT WRITE ANYTHING HERE]]\ #v(10pt)]

    }
    grid(columns: 2, align: center, [✀], line(length: 98%, stroke: (dash: "dashed")))
    v(-1.5cm)
  })

  block(
	  width: 100%,
	  fill: rgb("#fff4e5"),
	  stroke: (left: 4pt + rgb("#e67e00"), rest: 0.5pt + rgb("#e67e00")),
	  radius: 4pt,
	  inset: 12pt,
	)[
	  From this page onward, mark or write your answers directly on the exam paper, and hand in all remaining pages. This replaces the earlier instruction to use the separate answer sheet.
	]

  docMCQ

}
