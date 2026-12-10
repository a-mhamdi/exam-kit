// #let show-answer = (shown: true)
#let show-answer = (
  shown: sys.inputs.at("show-answer", default: "false") == "true",
)

#let ros2 = "ROS 2"
#let ml = "Machine Learning"

#let nlp = "NLP"

#let jlai1 = "FL and ANN"
#let jlai2 = "ML"
#let jlai3 = "DL and RL"

#let docData = (
  term: [ELNI (L3-S5)],
  course: [Midterm Exam | #ros2],  // Midterm|Final|Resit
  month: [October 31, 2026],
  duration: [60]
)

#set page(
  background: {if show-answer.shown {[
    #rotate(-45deg, text(50pt, fill: luma(80, 40%))[#smallcaps[Solutions]])
  ]
  }}
)

#import "@local/exam-kit:0.1.0": *
#show: docBody => examDoc(docData, docBody)

/* START OF TASK */
#task(topic: "Topic", time: 30)[---.
  #part(points: 2)[---.
    #solution(..show-answer)[#lorem(16)]
  ]

  #part(points: 4)[---.]
]
/* END OF TASK */

/* START OF TASK */
#task(topic: "Topic", time: 30)[---.
  #part(points: 2)[---.
    #solution(..show-answer)[#lorem(16)]
  ]

  #part(points: 4)[---.]
]
/* END OF TASK */

#show: docMCQ => mcqDoc(docData, docMCQ)

/* START OF TASK */
#task(time: 10)[
  #part(points: 1)[---?]
  #mcq(..show-answer, layout: h, answer: (4,))[a][b][c][d]
]
/* END OF TASK */

/* TEMPLATE  */
/*
/* START OF TASK */
#task(topic: none, time: 10)[
  #part(points: 2)[QUESTION
    #dottedlines(..show-answer, n: 5, gap: 16pt)
    #solution(..show-answer)[SOLUTION]

    #if show-answer.shown == true {
      important[Important]
      info[Info]
      note[Note]
      warning[Warning]
    }
  ]  // end of part

  #part(points: 1)[
    #mcq(..show-answer, layout: h, answer: (2,))[a][b][c][d]
  ]  // end of part
]
/* END OF TASK */
*/
