;; Assumes "simple" one-layer list
(define (cycle? list)
  (define (iter fst snd)
    (cond ((or (null? snd) (null? (cdr snd))) #f)
          ((eq? fst snd) #t)
          (else (iter (cdr fst) (cddr snd)))))
  (if (null? list)
      #f
      (iter list (cdr list))))

;; TESTING
(define (last-pair x)
  (if (null? (cdr x))
      x
      (last-pair (cdr x))))

(define (make-cycle x)
  (set-cdr! (last-pair x) x)
  x)

(cycle? (list 1 2))                                               ; #f
(cycle? (list 1 2 3 4))                                           ; #f
(cycle? (make-cycle '(1 2 3)))                                    ; #t
(cycle? (cons 3 (cons 4 (make-cycle '(1 2 3)))))                  ; #t