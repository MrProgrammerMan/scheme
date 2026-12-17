;; Yes, I ran the code
;; I was really curious and wanted to understand it properly for practice
;; Please judge the part thats the actual task

(define give-advice
  (let ((key (list 'key)))
    (lambda (m proc . args)
      (cond ((eq? m 'add)
             (let* ((embelish (car args))
                    (embelished (embelish proc)))
               (lambda args
                 (if (and (not (null? args)) (eq? (car args) key))
                     proc
                     (apply embelished args)))))
            ((eq? m 'remove) (proc key))))))

(define (logger orig)
  (lambda args
    (let ((result (apply orig args)))
      (display "args: ") (display args) (newline)
      (display "result: ") (display result) (newline)
      result)))

(define (make-table) (list '*table*))

(define (lookup key table)
  (let ((record (assoc key (cdr table))))
    (if record
        (cdr record)
        #f)))

(define (insert! key value table)
  (let ((record (assoc key (cdr table))))
    (if record
        (set-cdr! record value)
        (set-cdr! table (cons (cons key value) (cdr table))))))

;; The actual task
(define (memoize proc)
  (let ((calls (make-table)))
    (lambda args
      (let ((cached (lookup args calls)))
        (or cached
            (begin
              (let ((result (apply proc args)))
                (insert! args result calls)
                result)))))))
;; End of the actual task

(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

(factorial 4)

(set! factorial (give-advice 'add factorial logger))

(factorial 4)

(set! factorial (give-advice 'add factorial memoize))

(factorial 4)
(factorial 4)
(factorial 4)

(set! factorial (give-advice 'remove factorial))

(factorial 4)

(set! factorial (give-advice 'remove factorial))

(factorial 4)