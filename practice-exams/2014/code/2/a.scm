(let ((foo (list 1 2))
      (bar (* 2 2)))
  (cons bar foo))

((lambda (foo bar)
   (cons bar foo))
 (list 1 2)
 (* 2 2))

;; Return-value: (4 1 2)
;; Effects: none