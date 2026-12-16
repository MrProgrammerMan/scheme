(define (insert i v lst)
  (if (or (= i 0) (null? lst))
      (cons v lst)
      (cons (car lst)
            (insert (- i 1) v (cdr lst)))))

(insert 3 3 '(0 1 2 4 5 6))
(insert 0 42 '(0 1 2 4 5 6))
(insert 42 42 '(0 1 2 4 5 6))
(insert 0 42 '())

(define (insert! i v lst)
  (define (iter p j)
    (if (or (= j 1) (null? (cdr p))) ;; Insert after p?
        (set-cdr! p (cons v (cdr p)))
        (iter (cdr p) (- j 1))))
  (if (or (<= i 0) (null? lst))
      (cons v lst)
      (begin (iter lst i) lst))) ;; list in non-empty and i >= 1

(insert! 3 3 '(0 1 2 4 5 6))
(insert! 0 42 '(0 1 2 4 5 6))
(insert! 42 42 '(0 1 2 4 5 6))
(insert! 0 42 '())