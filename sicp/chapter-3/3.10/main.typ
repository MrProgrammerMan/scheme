#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set text(lang: "en")

#align(center + horizon)[
  #text(2em, weight: "bold")[SICP - exercise 3.10]
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

When evaluating (define make-withdraw \<body\>), we create a procedure object pointing to the environment in which the define was evaluated (the global environment), bound to the identifier make-withdraw.

Evaluating (define W1 (make-withdraw 100)) binds W1, but first has to evaluate (make-withdraw 100). Since make-withdraw evaluates to a procedure object, this is an application.

Application:
- A frame, A1, is created
- Its parent pointer points to the environment part of the procedure object being applied (global environment)
- The procedure objects formal parameter initial-amount is bound to 100.
- The body of the procedure object is evaluated in A1.

When evaluating A1, we first evaluate the operator. This turns out to be a procedure object, which is created. The environment part of the procedure object points to A1, where it was evaluated. It is not bound by a define, and is an anonymous procedure.

This anonymous procedure is applied to initial-amount (which evaluates to 100). Application proceeds with the same steps as always. A1-sub is created, pointing to the environment part of the procedure object (A1). The formal parameter balance is bound to 100. The result of evaluation comes from evaluating the body of the procedure in this new environment, A1-sub.

This is just a procedure object itself, which is created. There is no more application being done here, the procedure object is the final answer. Therefore, that is what is bound to W1 in the global environment.

#align(center)[
  #figure(
    image("diagrams/W1-defined.svg"),
  )
]

When applying W1 to 50, a frame E1 is created, pointing to A1-sub. amount is bound to 50, and (since the if comes true), balance is reduced by 50. balance is not bound in E1, but is in the parent A1-sub. That's where the deduction happens.

Before the deduction:

#align(center)[
  #figure(
    image("diagrams/before-deduction.svg"),
  )
]

After the deduction:

#align(center)[
  #figure(
    image("diagrams/after-deduction.svg"),
  )
]

The full diagram of environment structures after W2 is defined too, given its own data in its own frames:

#align(center)[
  #figure(
    image("diagrams/W2-defined.svg"),
  )
]

