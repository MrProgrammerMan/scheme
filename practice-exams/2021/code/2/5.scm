;; I know, not line-for-line like 2.1, but I like this better
(define (replace org new items)
  (if (stream-null? items)
      the-empty-stream
      (cons-stream (if (eq? org (stream-car items))
                       new
                       (stream-car items))
                   (replace org new (stream-cdr items)))))