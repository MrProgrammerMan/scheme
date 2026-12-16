(define (map-alt proc lst)
  (if (null? lst)
      '()
      (cons (proc (car lst))
            (map-alt proc (cdr lst)))))

(define (square x) (* x x))

(map-alt square '(1 2 3 4 5))