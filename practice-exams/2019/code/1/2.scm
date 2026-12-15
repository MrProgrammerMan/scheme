(define (append! xs ys)
  (define (last-pair lst)
    (if (null? (cdr lst))
        lst
        (last-pair (cdr lst))))
  (set-cdr! (last-pair xs) ys)
  xs)