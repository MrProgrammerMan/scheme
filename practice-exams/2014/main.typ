#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)

#align(center + horizon)[
  #text(2em, weight: "bold")[Practice exam 2014] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

= 1
== a
Both `z1` and `z2` have the value `((a b) a b)`. In `z1`s case, the values are shared. This is invsibile and irrelevant so long as we don't modify the data.
#align(center)[
  #figure[
    #image("diagrams/1/a.svg")
  ]
]

== b
First, the operands are evaluated. `z2` is the pair it points to in the diagram. `(cdr z2)` is the topmost pair pointing to `a` in the `z2`-diagram. `(set-car! z2 (cdr z2))` sets the `car`-pointer of this first pair to point to the same pair as the `cdr`-pointer. The result is that `z2` has the same structure as `z1`. The print value is unchanged.


