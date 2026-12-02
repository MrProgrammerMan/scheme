(define (fold-right op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (fold-right op initial (cdr sequence)))))

(define (fold-left op initial sequence)
  (define (iter result rest)
    (if (null? rest)
        result
        (iter (op result (car rest))
              (cdr rest))))
  (iter initial sequence))

(fold-right / 1 '(1 2 3)) ;; Like replacing cons with / and '() with 1, associating to the right
(fold-left / 1 '(1 2 3)) ;; Similar, but associating to the left and moving '() to the front
(fold-right cons '() '(1 2 3))
(fold-left cons '() '(1 2 3))

;; 3/2
;; 1/6
;; '(1 2 3)
;; '(((() . 1) . 2) . 3)

;; If op is associative, the result of foldl and foldr CAN be equivalent
;; So long as init commutes with all the elements.
;; The op being commutative, or init commuting with all elements is sufficient,
;; but technically not a requirement.