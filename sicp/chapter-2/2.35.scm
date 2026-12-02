(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))

(define (count-leaves t)
  (accumulate
   +
   0
   (map
    (lambda (elem)
      (if (pair? elem)
          (count-leaves elem)
          1))
    t)))

(count-leaves '())
(count-leaves '(1))
(count-leaves '(1 2 3))
(count-leaves '(1 (2 3) 4))
(count-leaves '((1 2) (3 4)))
(count-leaves '(1 (2 (3 (4 5)))))
(count-leaves '((((1) 2) 3) 4))
(count-leaves '(1 2))
(count-leaves '(a (b c) d))