(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))

(define horner
  (lambda coefficients
    (lambda (x)
      (accumulate
       (lambda (an-1 an) (+ (* an x) an-1))
       0
       coefficients))))

((horner 1 2 3) 0)
((horner 1 2 3) 1)
((horner 1 2 3) 2)
((horner 1 2 3) 3)

((horner 1 1 1) 0)
((horner 1 1 1) 1)
((horner 1 1 1) 2)
((horner 1 1 1) 3)