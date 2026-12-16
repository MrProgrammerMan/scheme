(define (repeat2 proc n)
  (define (compose g f) ;; g after f
    (lambda (x)
      (g (f x))))
  (define (identity x) x)
  (define (iter p i)
    (if (= i 1)
        p
        (iter (compose proc p)
              (- i 1))))
  (if (= n 0) ;; Well-defined for 0 rounds of proc
      identity
      (iter proc n)))