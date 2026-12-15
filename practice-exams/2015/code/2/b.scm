(define (replace-rec x y seq)
  (cond ((null? seq) '())
        ((eq? (car in) x) (cons y (replace-rec x y (cdr seq))))
        (else (cons (car in) (replace-rec x y (cdr seq))))))