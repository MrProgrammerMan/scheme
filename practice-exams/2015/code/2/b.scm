(define (replace-rec x y seq)
  (cond ((null? seq) '())
        ((eq? (car seq) x) (cons y (replace-rec x y (cdr seq))))
        (else (cons (car seq) (replace-rec x y (cdr seq))))))