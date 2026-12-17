(define (remove pred seq)
  (cond ((empty? seq) (sequence)) ;; Ny tom sekvens, men kunne fint vært seq i rent funksjonell kode
        ((pred (first seq)) (remove pred (rest seq)))
        (else (prepend (first seq)
                       (remove pred (rest seq))))))