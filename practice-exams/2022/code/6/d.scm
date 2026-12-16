(define (stream-of-list lst)
  (define (iter p)
    (if (null? p)
        (iter lst)
        (cons-stream (car p)
                     (iter (cdr p)))))
  (if (null? lst)
      the-empty-stream
      (iter lst)))