(define (insertion-sort lst)
  (define (insert elem lst)
    (cond ((null? lst) (list elem))
          ((>= elem (car lst)) (cons (car lst) (insert elem (cdr lst))))
          (else (cons elem lst))))

  (define (iter in out)
    (if (null? in)
        out
        (iter (cdr in) (insert (car in) out))))

  (iter lst '()))

(insertion-sort '(1 7 8 -10 1 2 3 8 10 81 -5 -9 8 -9 3 33))

;; With a fold
(define (fold-left op init seq)
  (if (null? seq)
      init
      (fold-left op (op init (car seq)) (cdr seq))))

(define (insert elem lst)
    (cond ((null? lst) (list elem))
          ((>= elem (car lst)) (cons (car lst) (insert elem (cdr lst))))
          (else (cons elem lst))))

(define (insertion-sort-fold lst)
  (fold-left (lambda (sorted elem) (insert elem sorted)) '() lst))

(insertion-sort-fold '(1 7 8 -10 1 2 3 8 10 81 -5 -9 8 -9 3 33))