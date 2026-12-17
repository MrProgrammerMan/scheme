#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)

#align(center + horizon)[
  #text(2em, weight: "bold")[Practice exam 2025 - IN2040]\
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

#align(center)[
  #figure[
    #image("diagrams/image.png")
  ]
]

= 1. Diverse lister
== a
((a b a b) . (a b))
Det er det samme som resultatet av `(cons '(a b a b) '(a b))`.

== b
5

== c
#raw(read("code/1/c.scm"), lang: "scheme", block: true)
Det skrives ut som (always always bring a towel).

== d
Et kall på (list) (uten argumenter) gir den tomme listen ().
(list list) gir listen hvor det eneste elementet er porsedyren list er bundet til.
Totalt kan man representere verdien av hele uttrykket som:
(() 'list (\<procedure#list\>))

= 2. Et mysterium
Dette er en vanlig funksjon som plukker `y` elementer fra en liste `z`. Meningen er tydeligere hvis man endrer på navnene fra `(x y z)` til `(take n items)`. Ved tom liste gis tom liste ut (i.e.: (take 100 '(a))) gir (a). Prosedyren er rekursiv, med to base cases:
- å ta 0 elementer fra en liste gir den tomme listen
- å ta fra en tom liste gir en tom liste
Den rekursive casen sier at å ta n elementer fra en ikke-tom liste er det samme som å ta et element, å sette det sammen med resultatet av å ta n-1 elementer fra halen til listen.

Prosedyren er ikke hale-rekursiv, og genererer derfor en rekursiv prosess med tidskompleksitet O(min(y n)), hvor n er lengden til listen z.

Dersom man anvender prosedyren slik: `(x 3 '(1 2 3 4 5))` får man `(1 2 3)`.
Et interessant bruksområde er uendelig lister. I scheme er dette strømmer, så prosedyren måtte ha blitt endret til strøm-interfacet for å fungere på de. Har man da en uendelig strøm med primtall, kan man hente 5 ved `(x 5 primes)`.

= 3. `and` ved `cond`
Konseptuelt gir dette oftest samme resultat. Problemet er at `and` er en special form med egne evalueringsregler. Dersom `a` er `#f`, trenger ikke `b` å evalueres i det hele tatt. Dersom `and` er definert som en vanlig prosedyre vil både `a` og `b` evalueres _før_ `and` anvendes. Dette er fordi scheme er _strict_ (har applicative-order/call-by-value evaluering) by default.

`(and #f (/ 1 0))` er gyldig når `and` er en special form (og evalueres til `#f`), men kræsjer hvis `(/ 1 0)` blir evaluert, slik som hvis `and` er en vanlig prosedyre. Et annet eksempel er `(and #f (last-elem primes))`, hvor `last-elem` traverserer den uendelige strømmen `primes` for å finne siste element (som er udefinert og vil henge/kræsje litt avhengig av om prosedyren som aldri tar slutt generer en rekursiv eller iterativ prosess).

= 4. `sequence`
== a
#raw(read("code/4/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/4/b.scm"), lang: "scheme", block: true)

== c
#raw(read("code/4/c.scm"), lang: "scheme", block: true)

== d
#raw(read("code/4/d.scm"), lang: "scheme", block: true)

== e
#raw(read("code/4/e.scm"), lang: "scheme", block: true)

= 5. `reductions`
== a
(a b c d e f)
Samme som `(apply append in)`.

== b
#raw(read("code/5/b.scm"), lang: "scheme", block: true)

== c
#raw(read("code/5/c.scm"), lang: "scheme", block: true)

== d
Strømmen som inneholder tallene (1 2 3 4 5 ...)
Strømmen som inneholder tallene (1 3 6 10 15 ...)
Uten forcing vises kun først element og et løfte om å produsere flere.

= 6
== a
Vi returnere en prosedyre som sjekker for kun den nøkkelen vi setter inn. Dersom noen bruker ordboken vår på noe som allerede lå i denn før insert ble kalt, ligger dette allerede i `dict`-objektet. Vi må altså fallback til å sjekke dette:
```scheme
(define (insert dict key value)
  (lambda (k)
    (if (eq? key k)
        value
        (dict k))))
```

= 7
== a
#raw(read("code/7/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/7/b.scm"), lang: "scheme", block: true)

== c
Et advice fungerer på en vilkårlig prosedyre. Den har ikke kjennskap til prosedyrens implementasjon, og ved fjerning av advice returnerer den prosedyren uendret. Det inkluderer uten å røre advice som allerede var festet til prosedyren før _dette_ advicet ble lagt til. Derfor kan man legge til advice som lag utenpå hverandre, og plukke lagene av igjen.

Vi ser i kallsekvensen at `factorial` først får en logger, som gjør at kall skrives ut. Vi legger så til memoisering, og begge lagene er da aktive samtidig. Imidlertid ser vi at når det ytterste laget, nemlig memoiseringen, ikke velger å kalle på laget under blir kjeden avbrutt tidlig og vi ser ingen resultater fra det indre laget. Memoize kaller ikke på [factorial med logger] hvis den har et cached resultat. Da ser vi ingen logg-meldinger. Når vi fjerner det ytterste laget er vi tilbake til `factorial` med logger, og vi ser logg-utskrifter som før. Vi kan fjerne dette også med enda et kall, og komme tilbake til plain `factorial`. Dette er et vanlig mønster, eksempelvis for å implementere middleware for forespørselsbehandling (eks HTTP med authentication, extra headers lagt til, osv).
