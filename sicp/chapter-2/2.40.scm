(define (accumulate op init seq)
  (if (null? seq)
      init
      (op (car seq)
          (accumulate op init (cdr seq)))))

(define (flatmap op seq)
  (accumulate append '() (map op seq)))

(define (enumerate-interval a b)
  (if (> a b)
      '()
      (cons a (enumerate-interval (+ a 1) b))))

(define (unique-pairs n)
  (flatmap (lambda (i)
             (map (lambda (j)
                    (list i j))
                  (enumerate-interval 1 (- i 1))))
           (enumerate-interval 1 n)))

(unique-pairs 5)

(define (make-pair-sum p)
  (let ((fst (car p))
        (snd (cadr p)))
    (list fst snd (+ fst snd))))

(define (prime? n)
  (define (iter test)
    (cond ((= test n) #t)
          ((= (gcd test n) 1) (iter (+ test 1)))
          (else #f)))
  (iter 2))        

(define (prime-sum? p)
  (prime? (+ (car p) (cadr p))))

(define (filter pred seq)
  (cond ((null? seq) '())
        ((pred (car seq)) (cons (car seq) (filter pred (cdr seq))))
        (else (filter pred (cdr seq)))))

(define (prime-sum-pairs n)
  (map make-pair-sum
       (filter prime-sum?
               (unique-pairs n))))

(prime-sum-pairs 5)