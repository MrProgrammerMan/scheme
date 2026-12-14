(define (nested-count sym lst)
  (cond ((not (pair? lst)) (if (eq? lst sym) 1 0))
        ((null? lst) 0)
        (else (+ (nested-count sym (car lst))
                 (nested-count sym (cdr lst))))))

(nested-count 'b '((b) ((b a) b) a))            ; 3
(nested-count 'b '())                           ; 0
(nested-count 'b 'b)                            ; 1
(nested-count 'b 'a)                            ; 0
(nested-count 'b '(b b b))                      ; 3
(nested-count 'b '(a c d))                      ; 0
(nested-count 'a '((b) ((b a) b) a))            ; 2
(nested-count 'c '((b) ((b a) b) a))            ; 0
(nested-count 'b '(((((b))))))                  ; 1
(nested-count 'b '((b b) (b (b (b)))))          ; 5
(nested-count 'b '(a (b . b) c))                ; 2
(nested-count 'b '(() (()) ((b))))              ; 1
(nested-count 'x '(x (y x) ((x z) x) (((x)))))  ; 5