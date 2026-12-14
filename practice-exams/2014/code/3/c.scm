(define (eval-infix expr)
  (let ((op1 (car expr))
        (operator (cadr expr))
        (op2 (caddr expr)))
    (apply operator (list op1 op2))))

(define exp1 (list 1 + 3))
(car exp1)
(cadr exp1)
(caddr exp1)

(define exp2 (list 10 / 5))
(car exp2)
(cadr exp2)
(caddr exp2)

(eval-infix exp1)

(eval-infix exp2)

;; Using literal list expressions require evaluating terms in an environment:

(define (eval-infix-fr expr env)
  (let ((op1 (car expr))
        (operator (cadr expr))
        (op2 (caddr expr)))
    (apply (eval operator env) (list (eval op1 env) (eval op2 env)))))

(define exp3 '(1 + 3))

(define exp4 '(10 / 5))

(eval-infix-fr exp3 (scheme-report-environment 5))

(eval-infix-fr exp4 (scheme-report-environment 5))