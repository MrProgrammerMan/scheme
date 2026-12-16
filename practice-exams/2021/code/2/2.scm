(define (replace org new items)
  (map (lambda (v) (if (eq? v org) new v)) items))