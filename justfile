src := "exam.typ"
out := "exam.pdf"

me:
    typst watch --input show-answer=true {{ src }} {{ out + ".pdf"}}

student:
    typst watch --input show-answer=false {{ src }} {{ "NoAns-" + out}}
