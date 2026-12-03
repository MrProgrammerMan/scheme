(define (make-tree value left right)
  (list value left right))

(define (entry tree) (car tree))
(define (left-branch tree) (cadr tree))
(define (right-branch tree) (caddr tree))

(define the-empty-tree '())
(define (empty-tree? t) (null? t))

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
  (define (partial-tree elts n)
    (if (= n 0)
        (cons '() elts)
        (let ((left-size (quotient (- n 1) 2)))
          (let ((left-result (partial-tree elts left-size)))
            (let ((left-tree (car left-result))
                  (non-left-elts (cdr left-result))
                  (right-size (- n (+ left-size 1))))
              (let ((this-entry (car non-left-elts))
                    (right-result (partial-tree (cdr non-left-elts)
                                                right-size)))
                (let ((right-tree (car right-result))
                      (remaining-elts (cdr right-result)))
                  (cons (make-tree this-entry left-tree right-tree)
                        remaining-elts))))))))
  (car (partial-tree elements (length elements))))

(define (filter pred lst)
  (cond ((null? lst) '())
        ((pred (car lst)) (cons (car lst) (filter pred (cdr lst))))
        (else (filter pred (cdr lst)))))

(define (qs-dedup lst)
  (if (null? lst)
      '()
      (let* ((pivot (car lst))
             (lt (filter (lambda (n) (< n pivot)) lst))
             (gt (filter (lambda (n) (> n pivot)) lst)))
        (append (qs-dedup lt)
                (cons pivot (qs-dedup gt))))))

(define (list->tree-safe lst)
  (list->tree (qs-dedup lst)))

;; THE TASK
(define (make-record key data)
  (cons key data))

(define (key rec)
  (car rec))

(define (datum rec)
  (cdr rec))

(define (zipWith proc . lists)
  (if (null? (car lists))
      '()
      (cons (apply proc (map car lists))
            (apply zipWith (cons proc (map cdr lists))))))

(define (cons-records keys data)
  (zipWith make-record keys data))

(define (lookup given-key tree)
  (if (empty-tree? tree)
      #f
      (let* ((record (car tree))
             (rkey (key record)))
        (cond ((< given-key rkey) (lookup given-key (left-branch tree)))
              ((> given-key rkey) (lookup given-key (right-branch tree)))
              (else record)))))

;; TESTS
(define (test-equal result expected)
  (display (if (equal? result expected) "SUCCESS" "ERROR!"))
  (newline))

(define tree-a
  (list->tree (cons-records '(1 3 5 7 9 11 13)
                            '(one three five seven nine eleven thirteen))))

(define tree-b
  (list->tree (cons-records '(-10 -2 0 4 100 250)
                            '("alice" "bob" "carol" "dave" "erin" "frank"))))

(define tree-single (list->tree (cons-records '(42) '(answer))))

(define tree-none (list->tree (cons-records '() '())))

;; every key in tree-a
(test-equal (lookup 1 tree-a) (make-record 1 'one))
(test-equal (lookup 3 tree-a) (make-record 3 'three))
(test-equal (lookup 5 tree-a) (make-record 5 'five))
(test-equal (lookup 7 tree-a) (make-record 7 'seven))
(test-equal (lookup 9 tree-a) (make-record 9 'nine))
(test-equal (lookup 11 tree-a) (make-record 11 'eleven))
(test-equal (lookup 13 tree-a) (make-record 13 'thirteen))

;; missing keys: below, between and above
(test-equal (lookup 0 tree-a) #f)
(test-equal (lookup 6 tree-a) #f)
(test-equal (lookup 14 tree-a) #f)

;; negative keys, uneven gaps, string data
(test-equal (lookup -10 tree-b) (make-record -10 "alice"))
(test-equal (lookup 0 tree-b) (make-record 0 "carol"))
(test-equal (lookup 250 tree-b) (make-record 250 "frank"))
(test-equal (lookup -3 tree-b) #f)
(test-equal (lookup 99 tree-b) #f)

;; extracting the datum from a found record
(test-equal (datum (lookup 4 tree-b)) "dave")

;; single node and empty tree
(test-equal (lookup 42 tree-single) (make-record 42 'answer))
(test-equal (lookup 41 tree-single) #f)
(test-equal (lookup 43 tree-single) #f)
(test-equal (lookup 1 tree-none) #f)