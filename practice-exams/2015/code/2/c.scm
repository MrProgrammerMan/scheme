(define (replace-map x y seq)
  (map (lambda (sym)
         (if (eq? sym x)
             y
             sym))
       seq))