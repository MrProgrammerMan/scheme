#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set text(lang: "en")

#align(center + horizon)[
  #text(2em, weight: "bold")[SICP - exercise 3.11]
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

The following diagrams show the environment structures created at different points in the evaluation process:

#align(center)[
  #figure(
    image("diagrams/acc-defined.svg")
  )
]

D1 is created by applying dispatch, D2 by applying deposit:
#align(center)[
  #figure(
    image("diagrams/pre-deposit.svg")
  )
]

Balance is changed to 90:
#align(center)[
  #figure(
    image("diagrams/post-deposit.svg")
  )
]

W1 is created by applying dispatch, W2 by applying withdraw:
#align(center)[
  #figure(
    image("diagrams/pre-withdraw.svg")
  )
]

Balance is changed to 30:
#align(center)[
  #figure(
    image("diagrams/post-withdraw.svg")
  )
]
