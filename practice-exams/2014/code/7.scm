;; Assuming here that the undo functionality should represent a simple "linear history".
;; I.e.: no branching future/past with picking.
;; Every action is assumed uniquely invertible. Undo itself is not part of the history.
;; The method of inversion implemented here makes no assumption that the operations always take one argument.
;; The invert-procedure implements unique logic for each action to produce its inverse.
;; It would work perfectly well for actions with more than one argument.
(define (make-accumulator)
  (let ((sum 0)
        (log '()))
    (define (add n)
      (set! sum (+ sum n))
      (set! log (cons (cons 'add (list n)) log)) ;; Add log entry for this add
      sum)
    (define (sub n)
      (set! sum (- sum n))
      (set! log (cons (cons 'sub (list n)) log))
      sum)
    (define (undo-iter n log-point) ;; Assumes n is <= length of log
      (if (= n 0)
          sum ;; Nothing more to undo
          (let* ((last-action (car log-point)) ;; Get the last logged action to undo, consisting of the pair (message, args)
                 (inverted-action (apply invert last-action)) ;; Invert the action
                 (inv-m (car inverted-action)) ;; Message of inverse action
                 (inv-args (cdr inverted-action))) ;; Args to undo action with inverse message
            (apply (dispatch inv-m) inv-args) ;; Apply the inverse procedure to the inverse args (adds to the log)
            (undo-iter (- n 1) (cdr log-point))))) ;; Recurse until n is 0
    (define (undo n)
      (undo-iter n log))
    (define (invert m . args)
      (cond ((eq? m 'add) (cons 'sub args)) ;; Arg is unchanged for add/sub undo
            ((eq? m 'sub) (cons 'add args))
            (else (error "Unknown op -- ACC" m))))
    (define (dispatch m)
      (cond ((eq? m 'add) add)
            ((eq? m 'sub) sub)
            ((eq? m 'undo) undo)
            ((eq? m 'log) log)
            (else (error "Unknown op -- ACC" m))))
    dispatch))

(define acc (make-accumulator))

(define acc2 (make-accumulator))

((acc 'add) 5)

((acc 'add) 15)

((acc 'add) 80)

((acc 'add) 10)

((acc 'sub) 20)

(acc 'log)

((acc 'undo) 3)

(acc 'log)

((acc2 'sub) 5)

(acc2 'log)
