(define (scale-rec x seq)
  (if (null? seq)
      '()
      (cons (* x (car seq))
            (scale-rec x (cdr seq)))))

(scale-rec 3 '(1 2 3 4 5))