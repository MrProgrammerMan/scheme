;;; justinml, jonashba, rmtandb

(load "prekode3.scm")

;;; Oppgave 1

;; (a)/(b)

;; (f 'unmemoize) vil ikke fungere på en
;; "normal" (umemoisert) prosedyre.
(define (mem m f)
  (cond ((eq? m 'memoize) (make-mem f))
        ((eq? m 'unmemoize) (f 'inner-function))
        (else (error "Unknown type" m))))

;; En ting å legge merke til her er at #f behandles
;; som at resultatet ikke er lagret. Med andre ord
;; vil ikke predikater kunne memoiseres særlig bra
;; med denne prosedyren.
(define (make-mem f)
  (let ((table (make-table))
        (inner-f f))
    (lambda args
      (if (equal? args '(inner-function))
          inner-f
          (let ((result (lookup args table)))
            (if result
                result
                (let ((value (apply inner-f args)))
                  (insert! args value table)
                  value)))))))

(set! fib (mem 'memoize fib))
(fib 3)
(fib 3)
(fib 2)
(fib 4)

(set! fac (mem 'memoize fac))
(fac 3)
(fac 3)

(set! fib (mem 'unmemoize fib))
(fib 3)

(set! fac (mem 'unmemoize fac))
(fac 3)

(set! test-proc (mem 'memoize test-proc))

(test-proc)

(test-proc)

(test-proc 40 41 42 43 44)

(test-proc 40 41 42 43 44)

(test-proc 42 43 44)

;; (c)

(define mem-fib (mem 'memoize fib))
(mem-fib 3)
(mem-fib 3)
(mem-fib 2)

;; Vi undesøker kallet:
;; (define mem-f (mem 'memoize f))
;; make-mem returnerer en prosedyre som har et caching-lag
;; foran seg. Ved evaluering av prosedyren med argumenter
;; skjer følgende:
;; - Dersom prosedyren er evaluert tidligere med de gitte
;;   argumentene, returneres det gamle resultatet uten
;;   at prosedyren må kjøres på nytt.
;; - Hvis resultatet ikke er cachet, kjøres prosedyren,
;;   og resultatet lagres.
;; Memoiserings-laget aner ingenting om hvordan prosedyren
;; er implementert (det vet ikke om den er rekursiv eller ikke).
;; Rekursive kall går til f, som fortsatt er en umemoisert
;; prosedyre. Det betyr at det ikke generelt er mulig å
;; optimalisere rekursive kall på denne måten.

;; Hvis vi derimot kjører:
;; (set! f (mem 'memoize f))
;; endrer vi på det globale navnet f (som nå peker på en
;; memoisert prosedyre). Tidligere definerte kall på f,
;; slik som rekursive kall i den originale prosedyren,
;; peker også på den memoiserte versjonen.

;; Resultatet er en funksjon hvor alle kall (inkludert rekursive)
;; er memoisert.

;; Oppgave 2

;; (a)

(define (list-to-stream l)
  (if (null? l)
      the-empty-stream
      (cons-stream (car l) (list-to-stream (cdr l)))))

(list-to-stream '(1 2 3 4 5))

;; stream-to-list kunne ha blitt definert kortere dersom
;; man benytter stream-take definert lenger ned.
(define (stream-to-list s . args)
  (define (stream-to-list-to-n s n)
    (if (or (= n 0) (stream-null? s))
        '()
        (cons (stream-car s)
              (stream-to-list-to-n (stream-cdr s) (- n 1)))))
  (if (null? args)
      (if (stream-null? s)
          '()
          (cons (stream-car s)
                (stream-to-list (stream-cdr s))))
      (let ((n (car args)))
        (stream-to-list-to-n s n))))

(stream-to-list (stream-interval 10 20))

(show-stream nats 15)

(stream-to-list nats 10)

;; (b)

(define (stream-take n s)
  ;; Fungerer også dersom man tar flere elementer
  ;; enn det som er i strømmen
  (if (or (= n 0) (stream-null? s))
      the-empty-stream
      (cons-stream (stream-car s)
                   (stream-take (- n 1) (stream-cdr s)))))

(define foo (stream-take 10 nats))
foo
(show-stream foo 5)
(show-stream foo 20)
(show-stream (stream-take 15 nats) 10)

;; (c)

;; Oppgavens implementasjon av remove-duplicates avgjør
;; om hvert element skal være med i strømmen ved å se
;; på *resten* av strømmen. Siden strømmer kan være
;; uendelige, kan du ikke alltid behandle *resten*. I
;; tillegg vil denne idéen lede til at vi alltid må beregne
;; alle verdiene i hele (endelige) strømmer, som til en viss
;; grad ødelegger poenget med strømmer. For å fjerne
;; duplikater fra uendelige strømmer er vi nødt til å snu
;; logikken. Vi lar den første verdien være med uansett, og
;; filtrerer ut duplikater fra resten. Dette kan gjøres
;; med stream-filter.

;; (d)

(define (remove-duplicates stream)
  (if (stream-null? stream)
      the-empty-stream
      (cons-stream (stream-car stream)
                   (remove-duplicates
                    (stream-filter
                     (lambda (elem)
                       (not (equal? elem (stream-car stream))))
                     (stream-cdr stream))))))

;; For testing av remove-duplicates:
(define (stream-weave s1 s2)
  (cons-stream (stream-car s1)
               (stream-weave s2 (stream-cdr s1))))

;; 3 duplikater av hvert heltall
(define s (stream-weave nats (stream-weave nats nats)))

(define hopefully-no-duplicates (remove-duplicates s))

(stream-to-list hopefully-no-duplicates 20)