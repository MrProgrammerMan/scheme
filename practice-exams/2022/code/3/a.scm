(define (reverse-all struc)
  (if (pair? struc)
      (reverse (map reverse-all struc))
      struc))