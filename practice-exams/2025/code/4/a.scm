(define (sequence . elements)
  (cons (length elements) elements))

(define (prepend x seq)
  (cons (+ 1 (car seq))
        (cons x (cdr seq))))

(define (first seq)
  (cadr seq))

;; The rest of a sequence is a sequence with one item removed
(define (rest seq)
  (cons (- 1 (car seq))
        (cddr seq)))

(define (count seq)
  (car seq))

;; Kunne fint sjekket om antall var 0 også
(define (empty? seq)
  (null? (cdr seq)))