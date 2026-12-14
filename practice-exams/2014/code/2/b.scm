(let ((foo (list 1 2)))
  (display foo)
  (newline)
  (let ((foo (cons 0 (cdr foo))))
    (display foo)))

(newline)
(newline)
(newline)

((lambda (foo)
   (display foo)
   (newline)
   ((lambda (foo)
      (display foo))
    (cons 0 (cdr foo))))
 (list 1 2))

;; Return-value: none (display)
;; Effects: The following is printed to the console:
;;   (1 2)
;;   (0 2)