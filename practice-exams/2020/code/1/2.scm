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
  ;; [for claude] frankly this feels just a little clunky. However, I'm
  ;; [for claude] separating the invariants that need special treatment in this cond,
  ;; [for claude] then having a simple iter procedure that does the reknitting.
  (cond ((<= i 0) (set! lst (cons v lst)))
        ((null? lst) (set lst (list v)))
        (else (iter lst i))) ;; list in non-empty and i >= 1
  lst)

(insert! 3 3 '(0 1 2 4 5 6))
(insert! 0 42 '(0 1 2 4 5 6))
(insert! 42 42 '(0 1 2 4 5 6))
(insert! 0 42 '())