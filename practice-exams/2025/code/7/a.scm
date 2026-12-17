;; Man trenger faktisk ikke tabeller for å få til dette
;; [prepare to be amazed]

(define give-advice
  (let ((key (list 'key))) ;; Universal key to un-advice procs
    (lambda (m proc . args)
      (cond ((eq? m 'add)
             (let* ((embelish (car args))  ;; Get the embelishment
                    (embelished (embelish proc))) ;; Embelish the procedure
               (lambda args ;; The embelished procs take arbitrary args
                 (if (and (not (null? args)) (eq? (car args) key)) ;; If there is at least one arg and the first one is the unforgable key
                     proc ;; Return OG proc
                     (apply embelished args))))) ;; Otherwise apply the embellished proc
            ((eq? m 'remove) (proc key))))))

(define (logger orig)
  (lambda args
    (let ((result (apply orig args)))
      (display "args: ") (display args) (newline)
      (display "result: ") (display result) (newline)
      result)))

(define sum +)
(sum 1 2 3 (sum 4 5))
(set! sum (give-advice 'add sum logger))
(sum 1 2 3 (sum 4 5))
(set! sum (give-advice 'remove sum))
(sum 1 2 3 (sum 4 5))