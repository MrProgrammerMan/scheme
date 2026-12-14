#lang sicp

(define (stream-car stream) (car stream))
(define (stream-cdr stream) (force (cdr stream)))

(define (scale-stream x seq)
  (if (stream-null? seq)
      the-empty-stream
      (cons-stream (* x (stream-car seq))
                   (scale-stream x (stream-cdr seq)))))

(define (integers-stream n)
  (cons-stream n (integers-stream (+ 1 n))))

(define integers (integers-stream 1))

(define (take n stream)
  (if (= n 0)
      '()
      (cons (stream-car stream) (take (- n 1) (stream-cdr stream)))))

(take 5 (scale-stream 3 integers))