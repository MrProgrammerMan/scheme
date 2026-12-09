(define (cycle? list)
  (define (iter lst seen)
    (cond ((not (pair? lst)) #f)
          ((memq lst seen) #t)
          (else (let ((s (cons lst seen)))
                  (or (iter (car lst) s)
                      (iter (cdr lst) s))))))
  (iter list '()))

;; TESTING
(define (last-pair x)
  (if (null? (cdr x))
      x
      (last-pair (cdr x))))

(define (make-cycle x)
  (set-cdr! (last-pair x) x)
  x)

(cycle? '())                                                      ; #f
(cycle? '(1 2 3))                                                 ; #f
(cycle? (cons 1 2))                                               ; #f
(cycle? (list (list 1 2) (list 3 (list 4))))                      ; #f
(cycle? (let ((p (list 'x))) (cons p p)))                         ; #f
(cycle? (let* ((z (cons 'a 'b)) (y (cons z z))) (cons y y)))      ; #f
(cycle? (let ((t (list 3 4))) (cons (cons 1 t) (cons 2 t))))      ; #f
(cycle? (make-cycle (list 'a)))                                   ; #t
(cycle? (make-cycle (list 'a 'b 'c)))                             ; #t
(cycle? (cons 0 (make-cycle (list 1 2))))                         ; #t
(cycle? (list 1 (make-cycle (list 2 3)) 4))                       ; #t
(cycle? (let ((p (cons '() '()))) (set-car! p p) p))              ; #t
(cycle? (let ((l (list 1 2 3 4))) (set-car! (cdddr l) l) l))      ; #t