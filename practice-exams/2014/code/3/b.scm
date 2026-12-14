(define (compose p1 p2)
  (lambda (a)
    (p1 (p2 a))))

(define (repeat p n)
  (if (= n 1)
      p
      (compose p (repeat p (- n 1)))))

(define (add1 n)
  (+ n 1))

((repeat add1 10) 20)