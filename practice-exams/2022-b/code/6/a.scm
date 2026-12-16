(define (tree-mirror tree)
  (if (leaf? tree)
      tree
      (make-tree (entry tree)
                 (tree-mirror (right-branch tree))
                 (tree-mirror (left-branch tree)))))