(define (scale! x seq)
  (define (iter point)
    (if (null? point)
        seq
        (begin
          (set-car! point (* x (car point)))
          (iter (cdr point)))))
  (iter seq))

(scale! 3 '(1 2 3 4 5))