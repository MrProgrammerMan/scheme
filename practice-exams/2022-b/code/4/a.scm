(define (repeat proc n init)
  (if (= n 0)
      init
      (repeat proc (proc init) (- n 1))))