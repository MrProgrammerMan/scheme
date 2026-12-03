(define (entry tree) (car tree))
(define (left-branch tree) (cadr tree))
(define (right-branch tree) (caddr tree))

(define (make-tree entry left right) (list entry left right))

(define (print-tree tree)
  (define (indent depth)
    (if (> depth 0)
        (begin (display "    ")
               (indent (- depth 1)))))
  (define (print-node tree depth)
    (if (not (null? tree))
        (begin
          (print-node (right-branch tree) (+ depth 1))
          (indent depth)
          (display (entry tree))
          (newline)
          (print-node (left-branch tree) (+ depth 1)))))
  (print-node tree 0))

(define (tree->list tree)
  (define (copy-to-list tree result-list)
    (if (null? tree)
        result-list
        (copy-to-list (left-branch tree)
                      (cons (entry tree)
                            (copy-to-list (right-branch tree)
                                          result-list)))))
  (copy-to-list tree '()))

(define (list->tree elements)
  (car (partial-tree elements (length elements))))

;; Assumes that elts is sorted aD contains at least n elements
(define (partial-tree elts n)
  (if (= n 0)
      (cons '() elts) ;; Tree of 0 elements is just an empty tree
      (let ((left-size (quotient (- n 1) 2))) ;; Calculate how big the left tree should be
                                              ;; This is done by removing the current node (- n 1) and dividing by 2
                                              ;; Quotient is integer division and rounds down here (because (- n 1 >= 0)
                                              ;; Right size is equal if (- n 1) is even, otherwise it's left-size + 1
        (let ((left-result (partial-tree elts left-size))) ;; Create a balanced tree with the correct amount of
                                                           ;; elements the left tree should have, using the first (smallest)
                                                           ;; left-size elements
          (let ((left-tree (car left-result)) ;; Get the left tree
                (non-left-elts (cdr left-result)) ;; Get the elements not included in the left tree
                (right-size (- n (+ left-size 1)))) ;; Equal to or one more than left-size
            (let ((this-entry (car non-left-elts)) ;; Get element >= all of left tree, <= than all other remaining elts
                  (right-result (partial-tree (cdr non-left-elts) ;; Create a balanced tree with the correct amount of
                                                                  ;; elements the right tree should have, using the next
                                                                  ;; (larger than left-tree and current) right-size elements
                                                                  ;; They are the smallest remaining elements
                                              right-size)))
              (let ((right-tree (car right-result)) ;; Get the right tree
                    (remaining-elts (cdr right-result))) ;; Get the elements not included in the right tree
                                                         ;; These are elements not belonging to the subtree being
                                                         ;; constructed, like parents or other nodes whose common
                                                         ;; ancestor lies above this subtree's root
                (cons (make-tree this-entry left-tree right-tree) ;; Return the tree
                      remaining-elts)))))))) ;; Return the elements not yet processed, '() if this is the root call
                                             ;;                                     (and technically only if n = len(elts))

;; partial-tree generates a tree-recursive process. In terms of efficiency, the operations performed need to be
;; performed per element. A call with n=1 generates 3 calls to partial-tree. n=2 generates 5, n=3 generates 7 and
;; so on. Generally, the procedure has to run for each element in the tree (n times) plus an additional trivial
;; run for each nil-child (leaves + 1-child). There are no heavy traversing operationn outside of the main recursion.
;; All the primitives (+, -, quotient, cons, car, cdr, =, if, let, make-tree) are O(1) per call. Therefore they
;; only contribute a constant factor to the recursion cost. Thus, the total asymptotic efficiency is O(n).

(define (filter pred lst)
  (cond ((null? lst) '())
        ((pred (car lst)) (cons (car lst) (filter pred (cdr lst))))
        (else (filter pred (cdr lst)))))

(define (qs lst)
  (if (null? lst)
      '()
      (let* ((pivot (car lst))
             (lt (filter (lambda (n) (< n pivot)) lst))
             (eqv (filter (lambda (n) (= n pivot)) lst))
             (gt (filter (lambda (n) (> n pivot)) lst)))
        (append (qs lt)
                eqv
                (qs gt)))))

(print-tree (list->tree (qs '())))
(newline)
(newline)
(print-tree (list->tree (qs '(1 2 3))))
(newline)
(newline)
(print-tree (list->tree (qs '(4 7 -2 3 7 1 8 10 8 7 9 5 -2 71 -2))))
(newline)
(newline)
(print-tree (list->tree (qs '(2 2 2))))
(newline)
(newline)
(print-tree (list->tree (qs '(4 7 -2 3 3 7 3 1 8 10 3 8 7 9 5 -2 71 -2))))
(newline)
(newline)
(print-tree (list->tree (qs '(-5 -10 -5))))
(newline)
(newline)
(print-tree (list->tree (qs '(1 3 5 7 9 11))))