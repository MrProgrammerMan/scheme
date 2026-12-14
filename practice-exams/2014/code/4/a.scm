(define (scale-tail x seq)
  (define (iter in out)
    (if (null? in)
        out
        (iter (cdr in)
              (cons (* x (car in))
                    out))))
  (reverse (iter seq '())))

(scale-tail 3 '(1 2 3 4 5))