(define (make-queue n)
  (let* ((inner (list 'q)) ;; Inner list seeded with marker for last
        (last inner) ;; Last needs to be set to identifyable pair
        (size 0)) ;; 0 items in queue
    (lambda (item) ;; Take an item
      (set-cdr! last (list item)) ;; Add to the back of the queue
      (set! last (cdr last)) ;; Move last pointer
      (if (= size n) ;; Queue full?
          (set! inner (cons 'q (cddr inner)));; Remove from front of queue
          (set! size (+ size 1))) ;; Else increase the size
      (cdr inner)))) ;; Strip marker and return inner queue