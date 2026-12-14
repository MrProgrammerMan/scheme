(define (scale-map x seq)
  (map (lambda (n) (* n x)) seq))

(scale-map 3 '(1 2 3 4 5))