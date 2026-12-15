(define (make-card cost)
  (let ((balance 0))
    (define (deposit amount)
      (set! balance (+ balance amount))
      (quotient balance cost)) ;; Integer division, / gives a fraction
    (define (stamp nopeople)
      (cond ((>= balance (* nopeople cost))
             (set! balance (- balance (* nopeople cost)))
             #t)
            (else
             #f)))
    (define (value)
      balance)
    (define (dispatch m)
      (cond ((eq? m 'deposit) deposit)
            ((eq? m 'stamp) stamp)
            ((eq? m 'value) value)))
    dispatch))

(define (card-deposit c amount)
  ((c 'deposit) amount))

(define (card-stamp c nopeople)
  ((c 'stamp) nopeople))

(define (card-value c)
  ((c 'value)))