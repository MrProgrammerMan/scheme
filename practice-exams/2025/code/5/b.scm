(define (reductions combine acc items)
  (define (iter in out)
    (if (null? in)
        (reverse out)
        (iter (cdr in) (cons (combine (car out) (car in)) out))))
  (cdr (iter items (list acc)))) ;; Strip leading acc