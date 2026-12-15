(define (deep-map proc lst)
  (cond ((null? lst) '())
        ((pair? (car lst))
         (cons (deep-map proc (car lst))
               (deep-map proc (cdr lst))))
        (else
         (cons (proc (car lst))
               (deep-map proc (cdr lst))))))