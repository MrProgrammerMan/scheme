(define (make-accumulator)
  (let ((sum 0)
        (log '()))
    (define (add n)
      (set! sum (+ sum n))
      sum)
    (define (sub n)
      (set! sum (- sum n))
      sum)
    (define (undo n)
      (if (= n 0)
          sum
          (begin
            (set! sum (car log))
            (set! log (cdr log))
            (undo (- n 1)))))
    (define (dispatch m . args)
      (if (not (or (eq? m 'log) (eq? m 'undo))) (set! log (cons sum log)))
      (cond ((eq? m 'add) (apply add args))
            ((eq? m 'sub) (apply sub args))
            ((eq? m 'undo) (apply undo args))
            ((eq? m 'log) log)
            (else (error "Unknown op -- ACC" m))))
    dispatch))

(define acc (make-accumulator))

(define acc2 (make-accumulator))

(acc 'add 5)

(acc 'add 15)

(acc 'add 80)

(acc 'add 10)

(acc 'sub 20)

(acc 'log)

(acc 'undo 3)

(acc 'log)

(acc2 'sub 5)

(acc2 'log)