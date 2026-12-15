(define make-keeper
  (let ((shared (list 't)))
    (lambda ()
      (let ((private (list 't)))
        (lambda (m item)
          (let ((lst
                 (cond ((eq? m 'shared) shared)
                       ((eq? m 'private) private))))
            (set-cdr! lst (cons item (cdr lst)))
            (cdr lst)))))))

(define (keep-shared item obj)
  (obj 'shared item))

(define (keep-private item obj)
  (obj 'private item))