(define (entry tree) (car tree))
(define (left-branch tree) (cadr tree))
(define (right-branch tree) (caddr tree))

(define (make-tree entry left right) (list entry left right))

;; Traverse in-order
(define (tree->list-1 tree)
  (if (null? tree)
      '()
      (append (tree->list-1 (left-branch tree))            ;; Left branch
              (cons (entry tree)                           ;; Then entry
                    (tree->list-1 (right-branch tree)))))) ;; Then right branch


(define (tree->list-2 tree)
  (define (copy-to-list tree result-list)
    (if (null? tree)
        result-list
        (copy-to-list (left-branch tree) ;; Process the left branch, using the finished list from the rest of the tree
                                         ;; This means that the left subtree always goes left of its parent and sibling
                                         ;; We know this, because the only list manipulation happening on the result is cons
                                         ;; I.e. we can only add on the left side of the list (no append, reverse, etc.)
                      (cons (entry tree) ;; The only "real" work, entry is consed onto the result of processing the right branch
                                         ;; This means that a node always goes left of its right subtree
                            (copy-to-list (right-branch tree) ;; The result of processing the right branch
                                          result-list)))))
  (copy-to-list tree '())) ;; The combination of the two invariants above allow only in-order traversal

;; As explained above, both methods traverse in-order, and produce the same result.
;; Both generate tree-recursive processes, but one is tail recursive in one of its self-calls, saving on memory.
;; Generally, append is a costly operation, and performing it once for every node is costly. Having to traverse its
;; entire left argument can multiply the total operation cost by a function of n. If the tree is right-leaning, the
;; first argument is always the empty tree, and the difference is none (asymptotically). When the tree is left-
;; leaning the opposite is true, and the efficiency goes from O(n) to O(n^2) due to the extra O(n) append traversal
;; per node. In the balanced case, the increase is to O(nlog(n)). This happens because each child has half as many
;; elements as the current tree. The halving is cancelled by the doubling of append calls per level, so each has
;; a cost of n/2. Since there are log(n) levels, the total is (n/2)log(n) = O(nlog(n)). O(nlog(n) + n) = O(nlog(n)).
;; (append is the dominant operation)

(define tree1
  (make-tree 7
             (make-tree 3
                        (make-tree 1 '() '())
                        (make-tree 5 '() '()))
             (make-tree 9
                        '()
                        (make-tree 11 '() '()))))

(define tree2
  (make-tree 3
             (make-tree 1 '() '())
             (make-tree 7
                        (make-tree 5 '() '())
                        (make-tree 9
                                   '()
                                   (make-tree 11 '() '())))))

(define tree3
  (make-tree 5
             (make-tree 3
                        (make-tree 1 '() '())
                        '())
             (make-tree 9
                        (make-tree 7 '() '())
                        (make-tree 11 '() '()))))

(define tree4 '())

(define tree5 (make-tree 42 '() '()))

(define tree6
  (make-tree 1
             '()
             (make-tree 2
                        '()
                        (make-tree 3
                                   '()
                                   (make-tree 4 '() '())))))

(define tree7
  (make-tree 4
             (make-tree 3
                        (make-tree 2
                                   (make-tree 1 '() '())
                                   '())
                        '())
             '()))

(tree->list-1 tree1)
(tree->list-2 tree1)

(tree->list-1 tree2)
(tree->list-2 tree2)

(tree->list-1 tree3)
(tree->list-2 tree3)

(tree->list-1 tree4)
(tree->list-2 tree4)

(tree->list-1 tree5)
(tree->list-2 tree5)

(tree->list-1 tree6)
(tree->list-2 tree6)

(tree->list-1 tree7)
(tree->list-2 tree7)