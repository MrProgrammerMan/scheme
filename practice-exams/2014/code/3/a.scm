;; A production implementation would likely utilize values to allow procedures of arbitrary number of arguments
(define (compose p1 p2)
  (lambda (a)
    (p1 (p2 a))))

(define (add1 n)
  (+ n 1))

(define (add100 n)
  (+ n 100))

((compose add1 add100) 5)