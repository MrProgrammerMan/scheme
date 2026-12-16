(define (stream-diff-1 s)
  (cons-stream (- (stream-car (stream-cdr s))
                  (stream-car s))
               (stream-diff-1 (stream-cdr s))))