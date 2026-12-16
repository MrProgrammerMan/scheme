(define (repeat proc init n)
  (if (= n 0)
      init
      (repeat proc (proc init) (- n 1))))