#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)

#align(center + horizon)[
  #text(2em, weight: "bold")[Practice exam 2021 - IN2040] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

= 1
== 1.1
`define` creates a binding in the current environment. It does not return any values. The exception is `(define y (+ (2) 2))`, which is malformed. `(2)` is evaluated first, and `2` is not a procedure. This results in an error, displayed in the console. For `(define x (+ 2 2))`, x is bound to 4. y remains unbound.

== 1.2
#align(center)[
  #figure[
    #image("diagrams/1/2.svg")
  ]
]

== 1.3
#raw(read("code/1/3.scm"), lang: "scheme", block: true)

== 1.4
Tidskompleksiteten er logaritmisk. (O(log(n)), hvor n er antall noder i treet). Dominerende operasjon er traversering av treet for å finne verdien. For hver rekursjon halverer man søkeområdet ved å velge en av grenene. Dette antar at treet er balansert. Dersom treet er ubalansert får algoritmen en worst-case kompleksitet på O(n) (ekstremt skjevt).

== 1.5
Trær er en generell datatype som kan brukes til mye nyttig. Konseptuelt vet vi hvordan vi kan bruke et tre og hvordan det burde "oppføre seg". Dette kan vi samle i et _abstrakt grensesnitt_. Grensesnittet er en samling prosedyrer med deres signaturer. "color" tar et tre og returnerer en farge. "left-branch" tar et tre og returnerer et tre. Med denne samlingen av prosedyrer kan vi manipulere og arbeide med trær uten å bry oss om (eller i det hele tatt vite) hvordan et tre er implementert. Vi har satt opp en _abstraksjonsbarriere_ mellom implementasjonen av trær og bruken av trær. Dette er nyttig av 2 grunner:
1. Koden vår blir mer modulær. Vi kan endre implementasjonen av grensesnittene våre, men så lenge grensesnittene i seg selv(kontrakten de presenterer til resten av koden) er uendret trenger vi garantert ikke å endre på kode som benytter grensesnittene.
2. Det lar oss abstrahere vekk detaljer slik at vi kan fokusere på en liten del av kodebasen av gangen. Det er helt uviktig _hvordan_ "color" virker eller hva den underliggende datastrukturen til trær er; Så lenge det abstrakte grensesnittet holder kontraktene sine trenger vi ikke holde informasjon om implementasjon i hodet for å bruke det. Dette er ekstremt viktig fordi det er begrenset hvor mye informasjon vi kan holde i hodet på en gang.
Abstraksjonsbarrierer er altså viktig for strukturering av store og kompliserte programmer.

Det finnes flere måter å representer et farget binærtre. Vi er nødt til å lagre informasjonen som må huskes, inkludert verdi, farge, venstre tre og høyre tre. Et eksempel kan være en enkel liste med disse:
```scheme
(define (make-tree value color left right)
  (list value color left right))
```
Importantly, we can do something completely different!
Maybe we really needed to optimize memory usage. Say we will be holding millions of trees in memory but very rarely accessing them. We might create a special serialization format that compresses tree data into a very short string, then deserializes it on tree data access:
```scheme
(define (make-tree value color left right)
  (let ((datum (serialize value color left right)))
    (lambda (m)
      (cond ((eq? m 'value) (car (deserialize datum)))
            ((eq? m 'color) (cadr (deserialize datum)))
            ((eq? m 'left) (caddr (deserialize datum)))
            ((eq? m 'right) (cadddr (deserialize datum)))))))
```

= 2
== 2.1
#raw(read("code/2/1.scm"), lang: "scheme", block: true)

== 2.2
#raw(read("code/2/2.scm"), lang: "scheme", block: true)

== 2.3
#raw(read("code/2/3.scm"), lang: "scheme", block: true)

== 2.4
#raw(read("code/2/4.scm"), lang: "scheme", block: true)

== 2.5
#raw(read("code/2/5.scm"), lang: "scheme", block: true)

== 2.6
For vanlig rekursjon opprettes en kopi av listen med symbolene byttet. Det blir like mange kall til `cons` som det er `cons`-celler i input, altså 5. For destruksjon blir det 0, `cons`-cellene gjenbrukes. For strømmer blir det ett kall, fordi implementasjonen av `cons-stream` beregner første element og utsetter videre evaluering til det trengs. Siden vi ikke ber om flere elementer fra strømmen her blir det kun det ene kallet til `cons`.

= 3
== 3.1
#align(center)[
  #figure[
    #image("diagrams/3/1.svg")
  ]
]

== 3.2
Verdiene til `x` og `y` er uendret. Selvom kall til `set!` endrer `x` og `y` er dette navnene på lokale variabler (parametere) til `swap`, som skygger over de globale bindingene.

= 4
== 4.1
#raw(read("code/4/1.scm"), lang: "scheme", block: true)

== 4.2
#raw(read("code/4/2.scm"), lang: "scheme", block: true)

= 5
== 5.1
Scheme er strict/applicative-order (call-by-value). `body` blir evaluert før argumentene bindes ved applikasjon av `when`. Resultatet av kallene blir derfor at "foobar" printes _først_, så vurderes `when`. Det `when` får som `body` blir verdien av å evaluere `display`, som er udefinert. For at dette skulle fungert måtte man implementert `when` som en special form i evaluatoren. Dette kan man oppnå med Scheme sitt makro-system uten å modifisere evaluatoren selv!

== 5.2
Memoisering lagrer verdien av kall sammen med parametere, slik at disse kan returneres direkte uten ny utregning hvis prosedyren kalles igjen med samme parametere. For lazy evaluation risikerer man å regne ut verdien av argumentene til en prosedyre hver gang argumentet benyttes i kroppen (call-by-name). Dette er veldig vanlig, og derfor veldig kostbart. Memoisering gjør at vi regner de ut en gang istedenfor (call-by-need). Hvert argument blir en egen _thunk_. Når en thunk evalueres, lagres resultatet i thunken og returneres uten reevaluering senere. Siden argumenter evalueres før prosedyre-kall med strict(applicative-order) evaluation er ikke dette like nødvendig.

== 5.3
Funksjonell kode blir ofte omtalt som å bety forskjellige ting. Noe som er sentralt er at funksjoner er viktig, og vanligvis at funksjonene fungerer som mattematiske funksjoner. Dette vil si at funksjonene er rene (ikke har side effects) og derfor har noen egenskaper som gjør de veldig lette å jobbe med/resonnere med. Noe av det viktigste her er at funksjoner alltid kan erstattes med kroppen deres med argumentene erstattet med de for det gitte kallet uten å endre resultatet av koden. Dette kalles _referential transperancy_.

For å få mest mulig ut av funksjonell kode er det et behov for førsteklasses funksjoner (muligheten til å behandle funksjoner som verdier). Dette åpner for høyere-ordens funksjoner.

Som et resultat av at funksjoner i funksjonell kode ikke har bieffekter sier mange at funksjonell koding er koding med verdier, fremfor variabler. Når x er definert til å være 5, vil det alltid være 5.

Funksjonell kode fokuserer på å bygge abstraksjoner med høyere-ordens funksjoner fremfor mutasjon og tilstandsgjemming.

Ikke-funksjonell kode passer ofte ikke inn i mønstrene i funksjonell programmering, fordi bieffekter som printing, API-kall og mutering av globale variabler gjør det markant vanskeligere å være sikker på noe som helst (om hvordan koden fungerer/ikke fungerer) uten å ha total oversikt over hele kodebasen og benytte informasjonsgjemming aggressivt.

Alle språk som fokuserer på funksjonelle mønstre og prinsipper inkluderer en mekanisme for å kontrollere effekter. Uten dette ville språkene vært lite nyttige og vanskelige å bruke. Scheme har strict evaluation og sekvensiell evaluering av uttrykk tross mulighet for funksjonell kode.
