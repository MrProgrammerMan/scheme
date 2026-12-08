#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set text(lang: "en")

#align(center + horizon)[
  #text(2em, weight: "bold")[SICP - exercise 3.12] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]


#pagebreak()

After x, y and z are defined, the structure looks like this:
#align(center)[
  #figure(
    image("diagrams/pre-w.svg")
  )
]
(cdr x) is '(b), regardless of z being defined.

On the other hand, append! modifies x, and after defining w, x is '(a b c d). (cdr x) is '(b c d).
#align(center)[
  #figure(
    image("diagrams/post-w.svg")
  )
]
