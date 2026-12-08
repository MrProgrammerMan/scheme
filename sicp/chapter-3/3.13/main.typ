#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set text(lang: "en")

#align(center + horizon)[
  #text(2em, weight: "bold")[SICP - exercise 3.13] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

#align(center)[
  #figure(
    image("diagrams/cons-diagram.svg")
  )
]

Attempting to evaluate (last-pair z) results in an infinite loop.
