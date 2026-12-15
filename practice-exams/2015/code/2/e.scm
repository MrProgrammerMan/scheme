(define (replace-stream x y seq)
  (cond ((stream-null? seq) the-empty-stream)
        ((eq? (stream-car seq) x)
         (cons-stream y
                      (replace-stream x y (stream-cdr seq))))
        (else
         (cons-stream (stream-car seq)
                      (replace-stream x y (stream-cdr seq))))))