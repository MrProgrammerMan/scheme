(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))


(define (accumulate-n op initial s)
  (if (null? (car s))
      '()
      (cons (accumulate op initial (map car s))
            (accumulate-n op initial (map cdr s)))))

(accumulate-n + 0 '((1 2 3) (4 5 6) (1 1 1)))