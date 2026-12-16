(define (make-account balance password)
  (define (deposit amount)
    (set! balance (+ balance amount))
    balance)
  (let ((failed-attempts 0))
    (lambda (p-in m . args)
      (cond ((>= failed-attempts 3) "error: account blocked")
            ((eq? p-in password)
             (set! failed-attempts 0)
             (cond ((eq? m 'deposit) (apply deposit args)))) ;; Only op supported is deposit
            (else
             (set! failed-attempts (+ 1 failed-attempts))
             "error: wrong password")))))

(define (deposit acc amount pass)
  (acc pass 'deposit amount))