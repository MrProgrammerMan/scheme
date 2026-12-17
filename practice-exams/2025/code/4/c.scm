;; ZERO cons-cells created
;; all data is reused
;; This would be cleaner if we returned the new head, but since an empty sequence is still a pair, this is actually possible without doing that.
;; 
(define (remove! pred seq)
  ;; Start by removing the head recursively until we want to keep the head we got
  ;; This has to be seperate because we need to use set-cdr! on seq itself. Using set! only rebinds locally.
  (define (remove-head-items!)
    (if (and (not (empty? seq))
             (pred (first seq)))
        (begin
          (set-car! seq (- (car seq) 1)) ;; Decrease count
          (set-cdr! seq (cddr seq)) ;; Move seq-pointer
          (remove-head-items!)))) ;; Recurse
  (remove-head-items! seq)
  ;; At this point, seq is a (potentially empty) sequence where the first item (if it exists) should stay
  ;; That means we can iterate on them and use set-car! and set-cdr! without ruining our top binding (which is not the same as the binding held outside this procedure).
  ;; If we did this and tried to remove the very first pair p, we would be rebinding p,
  ;; but not affecting seq itself. set! will not do, and to use set-cdr! we need a stable front pair.
  (define (iter p)
    (let ((next-p (cdr p)))
      (cond ((null? next-p)) ;; Do nothing, we reached the end of the list
            ((pred (car next-p)) ;; next-p needs to be removed
             (set-cdr! p (cdr next-p)) ;; knit out next-p
             (set-car! seq (- (car seq) 1)) ;; decrease count
             (iter p)) ;; Iter on same pair
            (else
             (iter next-p))))) ;; Iter on next pair
  (iter (cdr seq)))