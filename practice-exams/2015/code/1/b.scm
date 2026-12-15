(define (list? s)
  (or (eq? s '())
      (and (pair? s)
           (list? (cdr s)))))