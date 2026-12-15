;; Dersom resultatet skal være en strøm:
(define (search-and-replace pred compute lst)
  (cond ((null? lst) the-empty-stream)
        ((pred (car lst)) (cons-stream (compute (car lst))
                                (search-and-replace pred compute (cdr lst))))
        (else (cons-stream (car lst)
                    (search-and-replace pred compute (cdr lst))))))

;; Dersom lst også er en strøm:
(define (search-and-replace pred compute lst)
  (cond ((stream-null? lst) the-empty-stream)
        ((pred (stream-car lst)) (cons-stream (compute (stream-car lst))
                                (search-and-replace pred compute (stream-cdr lst))))
        (else (cons-stream (stream-car lst)
                    (search-and-replace pred compute (stream-cdr lst))))))