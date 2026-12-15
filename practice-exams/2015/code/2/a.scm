(define (replace-iter x y seq)
  (define (iter in out)
    (if (null? in)
        out
        (if (eq? (car in) x)
            (iter (cdr in) (cons y out))
            (iter (cdr in) (cons (car in) out)))))
  (reverse (iter seq '())))