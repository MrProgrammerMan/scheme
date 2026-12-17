(define (concat s1 s2)
  (if (empty? s1)
      s2
      (prepend (first s1)
               (concat (rest s1) s2))))