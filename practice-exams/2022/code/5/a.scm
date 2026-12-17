(define (height tree)
  (define (max a b)
    (if (> a b)
        a
        b))
  (if (leaf? tree)
      1
      (+ 1 (max (height (left-branch tree))
                (height (right-branch tree))))))