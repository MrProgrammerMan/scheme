(define (make-monitor proc)
  (let ((count 0))
    (lambda (x)
      (cond ((eq? x 'how-often) count)
            ((eq? x 'reset!) (set! count 0))
            (else
             (set! count (+ count 1))
             (proc x))))))