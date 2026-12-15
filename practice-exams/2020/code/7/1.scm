;; TODO; try this with a key and no assignment

(define unwatch 'undefined)

(define watch
  (let ((procs '()))
    (define (remove item lst)
      (if (eq? item (car lst))
          (cdr lst)
          (cons (car lst) (remove item (cdr lst)))))
    (set! unwatch
          (lambda (watched)
            (let ((lu (assq watched procs)))
              (if lu
                  (begin
                    (set! procs (remove lu procs))
                    (cdr lu))
                  watched))))
    (lambda (proc)
      (define (watched . args)
        (let ((result (apply proc args)))
          (if (= result 0)
              (begin
                (display proc)
                (display " ")
                (display args)
                (newline)))
          result))
      (set! procs (cons (cons watched proc) procs))
      watched)))

(define sum (watch +))
(define product (watch *))
(sum 47 11)
(sum 12 30 -42)
(set! sum (unwatch sum))
sum