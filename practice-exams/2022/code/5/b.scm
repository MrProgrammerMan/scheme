;; O(n²):
(define (longest-path tree)
  (cons (entry tree)
        (if (leaf? tree)
            '()
            (if (> (height (left-branch tree))
                   (height (right-branch tree)))
                (longest-path (left-branch tree))
                (longest-path (right-branch tree))))))

;; O(n):
(define (longest-path tree)
  (define (iter t)
    (if (leaf? t) ;; Leaf?
        (cons (list (entry t)) ;; Pair of path with only leaf
              1)               ;; and length 1
        (let ((left-res (iter (left-branch t))) ;; Get the left longest path
              (right-res (iter (right-branch t)))) ;; Get the right
          (let ((chosen-path (if (> (cdr left-res) (cdr right-res)) ;; Pick the longest one
                                 left-res
                                 right-res)))
            (cons ;; Return a pair
             (cons (entry t) ;; Add this nodes entry
                   (car chosen-path)) ;; To the chosen paths list
             (+ 1 (cdr chosen-path))))))) ;; Add 1 to the length
  (car (iter tree))) ;; Return only the list, not the length