(define (stream-reductions combine acc items)
  (if (stream-null? items)
      the-empty-stream
      (cons-stream (combine acc (stream-car items))
                   (stream-reductions combine (combine acc) (stream-cdr items)))))