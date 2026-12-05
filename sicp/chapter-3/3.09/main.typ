#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set text(lang: "en")

#align(center + horizon)[
  #text(2em, weight: "bold")[SICP - exercise 3.09]
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()
Note: Throughout this entire task, frames constructed are pointing to the frame of the previous call to the procedure. This is not accurate. They should all be pointing to the global environment. I cannot be bothered to redo all the diagrams.

#pagebreak()

= Evaluation of recursive factorial

To begine with, factorial is defined in the global environment. As per the environment evaluation rule, evaluate (factorial 6), a new frame, E1, is created with the formal parameter n bound to the argument 6.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/1-e1.svg",
    ),
  )
]

After the symbol factorial is evaluated to its corresponding procedure, this procedure needs to be applied to 6. This is done by evaluating the body of the procedure in the new environment created. In this case, the body consists of an if (special form), that asks if n equals 1. It does not, so the alternative branch is evaluated, (\* n (factorial (- n 1))).
#align(center)[
  #figure(
    image(
      "diagrams/recursive/2-e1-substituted.svg",
    ),
  )
]

Before \* can be applied, the arguments must be evaluated recursively. (- n 1) is first evaluated to be 5 [not pictured], and a call is made to (factorial 5).
#align(center)[
  #figure(
    image(
      "diagrams/recursive/3-e2.svg",
    ),
  )
]

factorial is substituted, and the if branch stills gives the alternative since n is not 1. Here, when the = procedure is applied, n is encuntered in the immidiate frame the call is made in. Here, n is 5. Therefore, n is "updated", and the old n (in the parent frame) is not seen. n is shadowed.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/4-e2-substituted.svg",
    ),
  )
]

The process of evaluating the argument (i.e.: decrementing n) and making a new call to factorial continues, creating a line of calls (a stack). This is the recursive process shown. Note that in addition to making new calls to itself, factorial actually ends by multiplying the result of that call with n. In other words, \* n is a deferred computation that's waiting on the result of n. This is important when comparing to the iterative version later.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/5-eval-fully-expanded.svg",
    ),
  )
]

In the end, we get to a point where n is 1, and the if test chooses the consequence expression. The consequence in factorial is just 1.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/6-eval-fully-expanded-substituted.svg",
    ),
  )
]

Below you can see the calls with (- n 1) substituted. In reality this happend before a new call to factorial is made, but I forgot to change it when the diagram was made.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/7-fully-expanded-simplified.svg",
    ),
  )
]

Since (factorial 1) has returned the value of 1, the parent call (shown in frame E5), is left with evaluating (\* n 1), where n is 2.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/8-eval-contraction-start.svg",
    ),
  )
]

The result is 2*1=2.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/9-eval-contraction-step-2-simplified.svg",
    ),
  )
]

The process repeats, giving n*2=3*2=6.
#align(center)[
  #figure(
    image(
      "diagrams/recursive/10-eval-step-3-contraction.svg",
    ),
  )
]

The whole stack of calls contracts, ending in 720 as the final result of (factorial 6).
#align(center)[
  #figure(
    image(
      "diagrams/recursive/11-eval-last-step-contraction.svg",
    ),
  )
]

Note that this is a simplified model. It shows the details of how evalution and application of the factorial procedure is done. In reality there are also calls to the primitive procedures =, \* and -, as well as the special form if. The constant number 1 is self-evaluating. Calls to these primitive procedures are not pictured, and in general primitive procedure application as well as special forms are handled by the interpreter differently than regular procedures. We can conseptualize that the process is similar, though it's worth noting that certain language constructs actually need to be implemented specially, either because the language won't work without them or more commonly for efficiency reasons.

#pagebreak()

= Evaluation of iterative factorial

We start much the way as with the recursive process, by creating a new frame with the arguments bound to the formal parameters, and evaluating the body of the procedure in that frame.
#align(center)[
  #figure(
    image(
      "diagrams/iterative/1-E.svg",
    ),
  )
]

Like last time, the body consists of an if-expression that differentiates the recursive case from the base case. Unlike last time, the whole alternative branch is a single recursion on the same procedure we are currently in. (factorial 6) evaluates to (fact-iter 1 1 6).
#align(center)[
  #figure(
    image(
      "diagrams/iterative/2-E-substituted.svg",
    ),
  )
]

To evalute fact-iter, we create a new frame, etc... The interesting thing to notice here is that the result of (factorial 6) is the same as the result of (fact-iter 1 1 6). While factorial does do work (it sets up the arguments for fact-iter), all this work is done first, and then it simply defers the rest of the work to fact-iter. factorial is done. Once fact-iter returns, that result will just be passed on up to whoever called factorial, without factorial contributing anything more to it at that point. The reason this is very interesting is that after we have set up the call to fact-iter, the frame where the call to factorial happens is irrelevant. The data stored in it is never accessed again. We can evaluate the complete result of the call to factorial by only looking at the call to fact-iter and its frame.
#align(center)[
  #figure(
    image(
      "diagrams/iterative/3-E1-fact-iter.svg",
    ),
  )
]

The reason this matters, has to do with implementation and efficiency. The frames we create to bind (remember) arguments have a cost, mainly in terms of the memory they take up. If we know we'll never use the data stored in them any more, we can clean it up and free that memory. For a general procedure, we cannot do this. We can only do it if none of the data is used after a certain point. One simple way to identify a class of procedures that allow this is to look at the body in the procedure. If the body is a recursive call, then this is the final thing that happens. By definition, the job of the procedure is to perform work on its arguments, THEN pass new arguments to itself and repeat. We say the procedure iterates, and generates an iterative process. Another name for this is that the procedure is tail-recursive, because the recursion is the last thing that happens (the tail). Compare this to the recursive process we evaluated above, where each call to factorial _defers_ a call to the primitive \*-procedure. This call took n (stored in the factorial-calls frame) as an argument, and thus that frame was prevented from being cleaned up until that call to \* was finished. The result is that as the chain of recursive calls build up, it gets longer and longer until the base case is reached. For a recusion depth of thousands or millions this takes a lot of memory. For tail-recursive procedures, we can deallocate the frame and it's data immidiately upon recursion. This is called tail-call optimization and is mandatory for compliance with the R5RS spec. For this illustration, we will show tail call optimization by not drawing the intermittent frames, like below.

*Interestingly, Java, one of the most widely used programming languages in industry, does not implement tail call optimization. This makes it wildly inefficient and inconvenient for implementing recursive functions, which will always generate recursive processes (often resulting in a stack overflow error for large recursion depth). This is despite the fact that Lisp has had tail-call optimization since 1961, and Java was released in 1996. The same is true for Python and Go. C added support in 2025. Kotlin, Scala and Rust have limited support. All major functional languages (like Haskell, Elm, OCaml and Erlang) have full support.*
#align(center)[
  #figure(
    image(
      "diagrams/iterative/4-E1-short-circuit.svg",
    ),
  )
]

fact-iter itself simplifies down to another call to fact-iter with updated arguments. It's tail-recursive and can be optimized!
#align(center)[
  #figure(
    image(
      "diagrams/iterative/5-E1-substituted.svg",
    ),
  )
]

The following 3 figures show another expanded case of evaluating an iteration of fact-iter and removing the frame that won't be used anymore.
#align(center)[
  #figure(
    image(
      "diagrams/iterative/6-E2.svg",
    ),
  )
]
#align(center)[
  #figure(
    image(
      "diagrams/iterative/7-E2-simplified.svg",
    ),
  )
]
#align(center)[
  #figure(
    image(
      "diagrams/iterative/8-E2-short-circuit.svg",
    ),
  )
]

We keep iterating, updating the arguments each call.
#align(center)[
  #figure(
    image(
      "diagrams/iterative/9-E3.svg",
    ),
  )
]
#align(center)[
  #figure(
    image(
      "diagrams/iterative/10-E3-simplified.svg",
    ),
  )
]
#align(center)[
  #figure(
    image(
      "diagrams/iterative/11-E4.svg",
    ),
  )
]
#align(center)[
  #figure(
    image(
      "diagrams/iterative/12-E5.svg",
    ),
  )
]
#align(center)[
  #figure(
    image(
      "diagrams/iterative/13-E6.svg",
    ),
  )
]

Finally, we arrive at a call (fact-iter 720 7 6). This is the first and only call in our example where the if-expression returns the consequence branch. The result is the value of product, which is 720.
#align(center)[
  #figure(
    image(
      "diagrams/iterative/14-E7.svg",
    ),
  )
]

720 is passed all the way up the call stack to the original of factorial... is what I would say if we hadn't prematurely eliminated that stack! With tail-call optimization, we drastically reduce memory usage. Since this is an example of a linear recursion, memore usage is O(1). All the state required to describe the computation at the present moment is contained within the bound arguments in the currently deapest call. We could pause the computation, look at the current procedure being evaluated and know everything about the computations progress and state. In recursive processes, we don't have the full picture, because the state and result is spread between all the frames the recursion creates.
#align(center)[
  #figure(
    image(
      "diagrams/iterative/15-E7-simplified.svg",
    ),
  )
]

