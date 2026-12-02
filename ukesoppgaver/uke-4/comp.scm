(define (comp . funcs)
  (define (join g f)
    (lambda args
      (call-with-values
       (lambda () (apply f args))
       g)))
  
  (define (iter func todo)
    (if (null? todo)
        func
        (iter (join func (car todo)) (cdr todo))))
  
  (iter values funcs))

(define (inc x) (+ x 1))

(define (square x) (* x x))

(define (double x) (+ x x))

(define f (comp inc double square))

;; Inc after double after square. x -> x^2 -> 2x^2 -> 2x^2+1

(f 0)    ; => 1
(f 1)    ; => 3
(f 2)    ; => 9
(f 3)    ; => 19
(f -3)   ; => 19

;; zero and one function
((comp) 5)                  ; => 5
((comp square) 4)           ; => 16

;; order matters
((comp square inc) 4)       ; => 25
((comp inc square) 4)       ; => 17

;; several arguments to the first function applied
((comp square +) 1 2 3)     ; => 36
((comp inc *) 2 3 4)        ; => 25

;; no arguments
(define (five) 5)
((comp inc five))           ; => 6

;; multiple values between functions
(define (swap a b) (values b a))
((comp list swap) 1 2)      ; => (2 1)
((comp - swap) 10 3)        ; => -7
((comp list swap swap) 1 2) ; => (1 2)

;; a returned list stays one argument
((comp length list) 1 2 3)  ; => 3
((comp car list) 1 2)       ; => 1

;; composing compositions
((comp f inc) 1)            ; => 9
((comp (comp inc double) square) 3)  ; => 19