# Exam Kit

A Typst template for writing exams where **questions and answers live in the same source file**. Write once, then compile two versions: a student sheet and a teacher answer key.

## Features

- **Tasks and parts**: structure an exam into tasks (with topic and time) and sub-parts (with points)
- **Answer toggle**: one switch shows or hides all solutions
- **Dotted answer lines**: blank writing lines for students, which disappear in the answer key
- **Multiple choice**: `mcq` questions with the correct answer highlighted in the key
- **Callout boxes**: `important`, `info`, `note` and `warning` boxes, shown only in the answer key
- **Points and time**: per-part points and per-task time estimates

## Quick start

```typ
#import "@local/exam-isetbz:0.1.0": *
#import "@preview/exam-kit:0.1.0": *

#let docData = (
  term: [Some Term],
  course: [Midterm Exam | Some Module],  // Midterm|Final|Resit
  date: [October 31, 2026],
  duration: [60]
)

#show: docBody => examDoc(docData, docBody)

#task(topic: "Algebra", time: 10)[
  #part(points: 2)[
    Solve for $x$: $2x + 3 = 11$.
    #dottedlines(..show-answer, n: 5, gap: 16pt)
    #solution(..show-answer)[$x = 4$]
  ]

  #part(points: 1)[
    Which of these is prime?
    #mcq(..show-answer, layout: h, answer: (2,))[4][7][9][12]
  ]
]
```

## Student vs. answer key

All answer-dependent elements receive `..show-answer`, so one setting controls the whole document.

| Mode | Dotted lines | Solutions | MCQ answer | Callouts |
|------|--------------|-----------|------------|----------|
| Student sheet | possibly shown | hidden | not marked | hidden |
| Answer key | hidden | shown | marked | shown |

```bash
typst compile --input show-answer=true exam.typ
```

## Reference

### `task(topic, time)[body]`

A top-level exam question.

| Parameter | Type | Description |
|-----------|------|-------------|
| `topic` | string or `none` | Label shown in the task header (`none` hides it) |
| `time` | int | Suggested time in minutes |

### `part(points)[body]`

A sub-question inside a task.

| Parameter | Type | Description |
|-----------|------|-------------|
| `points` | int or float | Points awarded for this part |

### `dottedlines(..show-answer, n, gap)`

Draws blank answer lines for the student.

| Parameter | Type | Description |
|-----------|------|-------------|
| `n` | int | Number of lines |
| `gap` | length | Vertical spacing between lines (e.g. `16pt`) |

### `solution(..show-answer)[body]`

Content that is only visible in the answer key.

### `mcq(..show-answer, layout, answer)[options...]`

A multiple-choice question. Each content block is one option.

| Parameter | Type | Description |
|-----------|------|-------------|
| `layout` | `h` / `v` | Horizontal or vertical option layout |
| `answer` | array of int | Index(es) of the correct option(s). `(2,)` marks the second option. |

### Callouts

`important[...]`, `info[...]`, `note[...]`, `warning[...]` produce colored boxes. They are typically wrapped in `#if show-answer.shown { ... }` so they only appear in the answer key.

```typ
#if show-answer.shown == true {
  important[Remember to show your work.]
  warning[Common mistake: forgetting to flip the sign.]
}
```

## Installation

**From Typst Universe**
```typ
#import "@preview/exam-kit:0.1.0": *
```

**Local use**: copy the package folder to `{data-dir}/typst/packages/local/exam-kit/0.1.0/` and import it as `@local/exam-kit:0.1.0`.
