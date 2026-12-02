(define (filter pred seq)
  (cond ((null? seq) '())
        ((pred (car seq)) (cons (car seq) (filter pred (cdr seq))))
        (else (filter pred (cdr seq)))))

(define (quicksort lst)
  (if (null? lst)
      '()
      (let*
          ((x (car lst))
           (lt (filter (lambda (n) (< n x)) (cdr lst)))
           (eqv (filter (lambda (n) (= n x)) (cdr lst)))
           (gte (filter (lambda (n) (> n x)) (cdr lst))))
        (append (quicksort lt)
                (cons x eqv)
                (quicksort gte)))))

(quicksort '(1 7 8 -10 1 2 3 8 10 81 -5 -9 8 -9 3 33))

(define (partition lst pivot)
  (define (iter in lt eqv gt)
    (if (null? in)
        (list lt eqv gt)
        (let ((val (car in)))
          (cond ((< val pivot) (iter (cdr in) (cons val lt) eqv gt))
                ((= val pivot) (iter (cdr in) lt (cons val eqv) gt))
                (else (iter (cdr in) lt eqv (cons val gt)))))))
  (iter lst '() '() '()))


;; The reason this is faster is that it does fewer passes over the list when filtering
;; and fewer comparisons. That said, the assymptotic efficiency is the same.
(define (quicksort-fast lst)
  (if (null? lst)
      '()
      (let*
          ((pivot (car lst))
           (parts (partition (cdr lst) pivot))
           (lt (car parts))
           (eqv (cadr parts))
           (gt (caddr parts)))
        (append (quicksort-fast lt)
                (cons pivot eqv)
                (quicksort-fast gt)))))

(quicksort-fast '(1 7 8 -10 1 2 3 8 10 81 -5 -9 8 -9 3 33))