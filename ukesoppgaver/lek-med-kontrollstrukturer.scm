(define (& a b)
  (if a
      (if b
          b
          b)
      a))

(& "foo fighters" (& "bar brawl" "baz guitar"))

;; & gir samme resultat som and, men evalueres som en vanlig prosedyre.
;; Det vil derfor være situasjoner hvor and (en spesiell form) ikke evaluerer
;; alle parameterne, mens & vil gjøre det likevel.

(define (fi a b c)
  (or (and a b)
      c))

(fi (= 1 2)
    "det kan ikke stemme!"
    "kan det ikke?")

;; Fi ligner på if. Parameterene er et predikat a, en konsekvens b og et
;; alternativ c. Dersom a er sant (med andre ord ikke eksplisitt #f)
;; returneres verdien av b. Ellers returneres verdien av c. Unntaket er
;; dersom b evaluerer til #f. Da returneres verdien av c likevel.