(define (stream-diff n s)
  (if (= n 0)
      s
      (stream-diff-1 (stream-diff (- n 1) s))))