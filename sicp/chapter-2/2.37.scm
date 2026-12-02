(define (accumulate op initial sequence)
  (if (null? sequence)
      initial
      (op (car sequence)
          (accumulate op initial (cdr sequence)))))


(define (accumulate-n op initial s)
  (if (null? (car s))
      '()
      (cons (accumulate op initial (map car s))
            (accumulate-n op initial (map cdr s)))))

(define (dot-product v w)
  (accumulate + 0 (map * v w)))

(define (matrix-*-vector m v)
  (map (lambda (row) (dot-product row v)) m))

(define (transpose mat)
  (accumulate-n cons '() mat))

(define (matrix-*-matrix m n)
  (let ((cols (transpose n)))
    (map (lambda (row)
           (map (lambda (col)
                  (dot-product row col))
                cols))
         m)))


(dot-product '(1 2 3) '(4 5 6))                          ; => 32
(dot-product '() '())                                    ; => 0

(matrix-*-vector '((1 2 3) (4 5 6)) '(1 0 -1))           ; => (-2 -2)
(matrix-*-vector '((1 0) (0 1)) '(7 8))                  ; => (7 8)

(transpose '((1 2 3) (4 5 6)))                           ; => ((1 4) (2 5) (3 6))
(transpose '((1 2 3)))                                   ; => ((1) (2) (3))
(transpose '((1) (2) (3)))                               ; => ((1 2 3))
(transpose (transpose '((1 2) (3 4) (5 6))))             ; => ((1 2) (3 4) (5 6))

(matrix-*-matrix '((1 2) (3 4)) '((5 6) (7 8)))          ; => ((19 22) (43 50))
(matrix-*-matrix '((1 2) (3 4)) '((1 0) (0 1)))          ; => ((1 2) (3 4))
(matrix-*-matrix '((1 2 3) (4 5 6)) '((7 8) (9 10) (11 12)))
                                                         ; => ((58 64) (139 154))
(matrix-*-matrix '((1 2 3)) '((4) (5) (6)))              ; => ((32))
(matrix-*-matrix '((4) (5) (6)) '((1 2 3)))              ; => ((4 8 12) (5 10 15) (6 12 18))