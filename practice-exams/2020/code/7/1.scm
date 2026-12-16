(define watch-unwatch-pair
  (let ((key (list 'key)))
    (define (watch proc)
      (lambda args
        (if (and (pair? args) (eq? (car args) key))
            proc
            (let ((result (apply proc args)))
              (if (and (number? result) (= result 0))
                  (begin
                    (display proc)
                    (display " ")
                    (display args)
                    (display " --> 0")
                    (newline)))
              result))))
    (define (unwatch watched)
      (watched key))
    (cons watch unwatch)))

(define watch (car watch-unwatch-pair))
(define unwatch (cdr watch-unwatch-pair))
               
(define sum (watch +))
(sum 47 11)
(sum 12 30 -42)
(set! sum (unwatch sum))
sum

;; Side note, awesome stuff

(define (make-table) (list '*table*))

(define (lookup key table)
  (let ((record (assoc key (cdr table))))
    (if record (cdr record) #f)))

(define (insert! key value table)
  (let ((record (assoc key (cdr table))))
    (if record
        (set-cdr! record value)
        (set-cdr! table (cons (cons key value) (cdr table)))))
  'ok)

(define memoize-unmemoize-pair
  (let ((key (list 'key)))
    (define (memoize proc)
      (let ((inner (make-table)))
        (lambda args
          (if (and (pair? args) (eq? (car args) key))
              proc
              (let ((lu (lookup args inner)))
                (if (pair? lu)
                    (cdr lu)
                    (let ((result (apply proc args)))
                      (insert! args (cons #t result) inner)
                      result)))))))
    (define (unmemoize memoized)
      (memoized key))
    (cons memoize unmemoize)))

(define memoize (car memoize-unmemoize-pair))
(define unmemoize (cdr memoize-unmemoize-pair))

(define (fib n)
  (if (< n 2)
      n
      (+ (fib (- n 1)) (fib (- n 2)))))

(define (fib-even? n) (even? (fib n)))