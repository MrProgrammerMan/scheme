(define (replace org new items)
  (cond ((null? items) '())
        ((eq? (car items) org) (cons new (replace org new (cdr items))))
        (else (cons (car items) (replace org new (cdr items))))))