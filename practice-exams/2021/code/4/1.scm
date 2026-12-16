(define (make-gift name description price)
  (let ((bought #f))
    (lambda (m)
      (cond ((eq? m 'to-person) name)
            ((eq? m 'description) description)
            ((eq? m 'price) price)
            ((eq? m 'bought?) bought)
            ((eq? m 'buy-gift) (set! bought #t))))))

(define (price p)
  (p 'price))

(define (description p)
  (p 'description))

(define (to-person p)
  (p 'to-person))

(define (bought? p)
  (p 'bought?))

(define (buy-gift p)
  (p 'buy-gift))