#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set text(lang: "en")

#align(center + horizon)[
  #text(2em, weight: "bold")[SICP - exercise 3.14] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

mystery reverses a list in place, without creating new pairs.

v is defined as normal:
#align(center)[
  #figure(
    image("diagrams/v-defined.svg")
  )
]

The procedure returns the list reversed, but also leaves v pointing at what is now the last pair in the list.

v is '(a). w is '(d c b a).
#align(center)[
  #figure(
    image("diagrams/w-defined.svg")
  )
]
