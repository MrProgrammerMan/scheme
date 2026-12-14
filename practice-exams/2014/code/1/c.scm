(define (nested-count sym lst)
  (cond ((not (pair? lst)) (if (eq? lst sym) 1 0))
        ((null? lst) 0)
        (else (+ (nested-count sym (car lst))
                 (nested-count sym (cdr lst))))))

(nested-count 'b '((b) ((b a) b) a))