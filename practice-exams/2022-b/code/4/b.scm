(define (repeat2 proc n)
  (lambda (x)
    (if (= n 0)
        x
        (proc ((repeat2 proc (- n 1)) x)))))