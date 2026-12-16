(define (height tree)
  (define (max a b)
    (if (> a b)
        a
        b))
  (if (leaf? tree)
      0
      (+ 1 (max (height (left-branch tree))
                (height (right-branch tree))))))