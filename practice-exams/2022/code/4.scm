(define (magic n)
  (define (iter n sum)
    (if (= n 0)
        sum
        (lambda (x)
          (iter (- n 1) (+ sum x)))))
  (iter n 0))