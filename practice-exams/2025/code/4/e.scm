(define (concat . seqs)
  (if (null? seqs)
      (sequence) ;; Empty sequence
      (cons
       (reduce + 0 (map car seqs)) ;; Sum counts
       (apply append (map cdr seqs))))) ;; Append inner lists