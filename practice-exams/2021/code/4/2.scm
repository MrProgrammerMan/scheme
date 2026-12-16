(define (total-amount-used gifts)
  (reduce + 0 (map price (filter bought? gifts))))