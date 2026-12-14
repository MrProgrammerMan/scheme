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

== c
#raw(read("code/1/c.scm"), lang: "scheme", block: true)

== d
The process generated is tree-recursive. For the base case in the `cond`-expression, no calls are made. For the recursive case, 2 self calls are always made.

= 2
== a
#raw(read("code/2/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/2/b.scm"), lang: "scheme", block: true)

= 3
== a
#raw(read("code/3/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/3/b.scm"), lang: "scheme", block: true)

== c
#raw(read("code/3/c.scm"), lang: "scheme", block: true)

= 4
== a
#raw(read("code/4/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/4/b.scm"), lang: "scheme", block: true)

== c
#raw(read("code/4/c.scm"), lang: "scheme", block: true)

== d
#raw(read("code/4/d.scm"), lang: "scheme", block: true)

== e
#raw(read("code/4/e.scm"), lang: "scheme", block: true)

== f
`b` generates an entirely new list. Ordinary lists store one element in each pair. The list has 4 elements, so 4 pairs are created, and thus 4 calls to `cons` are evaluated.

For `d`, 0 calls to `cons` are made. There are 0 in the code.

For `e`, we use lazy streams. We create a pair of our first result and a promise to generate more. Since we don't force any more calculation here, the single call to `cons` is the only one.

= 5
By looking at the procedures, you can see that their structure is very similar. In fact, syntactically you only need to replace the base case value and cons for begin to change one for the other. However, they are not the same. They both process each item in a list with some procedure proc. However, map preserves the result of the computation and collects it using the cons operator. Thus, we create a new list that can be viewed as a transformation on the input list. for-each, on the other hand, discards the results of proc. It will always return the symbol 'done, regardless of proc. This makes sense when one considers the intended use cases for map and for-each. Map is for pure functions that transform data. It processes its input and returns the result for further processing. For-each is meant for function with side-effects. Side effects don't generate meaningful return values, and for-each is more suited to such procedures. `begin` in fact evaluates its expressions in order, discarding their output and returning only the value of the final expression (always 'done here).

= 6
#align(center)[
  #figure[
    #image("diagrams/6.svg")
  ]
]

= 7
#raw(read("code/7.scm"), lang: "scheme", block: true))

= 8
With applicative-order-evaluation, the arguments are evaluated before being passed to a procedure. In the procedure body, the arguments may be used several times. They still only need to be evaluated once, because the evaluation is done before the procedure is applied. In normal-order-evaluation, a thunk is created instead, only being evaluated if the value is actually used. To avoid having to evaluate the argument many times (call-by-name) we implement memoization (call-by-need). (As opposed to eager evaluation, call-by-value).
