src := "exam.typ"
out := "exam.pdf"

build:
    typst compile {{ src }} {{ out }}

watch:
    typst watch {{ src }} {{ out }}
