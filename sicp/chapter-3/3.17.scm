(define (count-pairs x)
  (define (unique-pairs p seen)
    (if (or (not (pair? p)) (memq p seen)) ;; We're not looking a a pair or we've already seen it.
        seen
        (unique-pairs (cdr p) (unique-pairs (car p) (cons p seen))))) ;; The pairs encountered in car MUST be included as already seen when processing the cdr
  (length (unique-pairs x '())))

(count-pairs '())                                                                                 ; 0
(count-pairs '(a b c))                                                                            ; 3
(count-pairs (cons 1 2))                                                                          ; 1
(count-pairs (list (list 1 2) (list 3 (list 4))))                                                 ; 7
(count-pairs (let ((p (cons 'x '()))) (cons p p)))                                                ; 2
(count-pairs (let* ((c (cons 'b '())) (b (cons 'a c))) (cons c b)))                               ; 3
(count-pairs (let* ((z (cons 'a 'b)) (y (cons z z))) (cons y y)))                                 ; 3
(count-pairs (let ((t (cons 3 (cons 4 '())))) (cons (cons 1 t) (cons 2 t))))                      ; 5
(count-pairs (let ((p (cons '() '()))) (set-car! p p) p))                                         ; 1
(count-pairs (let ((l (cons 'a (cons 'b (cons 'c '()))))) (set-cdr! (cddr l) l) l))               ; 3
(count-pairs (let ((l (cons 1 (cons 2 (cons 3 (cons 4 '())))))) (set-cdr! (cdddr l) (cdr l)) l))  ; 4
(count-pairs (let ((r (cons 'a (cons 'b '())))) (set-cdr! (cdr r) r) (cons r (cons 'x r))))       ; 4