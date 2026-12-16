#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)

#align(center + horizon)[
  #text(2em, weight: "bold")[Typix report] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

= 1
== 1.1
#raw(read("code/1/1.scm"), lang: "scheme", block: true)

== 1.2
#raw(read("code/1/2.scm"), lang: "scheme", block: true)

== 1.3
Antallet cons-celler for den funksjonelle prosedyren avhenger av hvor mye som kan gjenbrukes av den originale strukturen.
I rekkefølge opprettes det 4, 1, 7 og 1 cons-celle(r) for kallene. For den destruktive trenger vi kun en ny celle for den nye verdien. Derfor opprettes det alltid en og ikke flere.

== 1.4
#align(center)[
  #figure[
    #image("diagrams/1/4.svg")
  ]
]

== 1.5
De regnes alle som sirkulære. Det er en `cdr`-syklus med 3 par som gjentas. Alle bindinger peker på samme par.

= 2
== 2.1
Prosedyrene transformerer hvert element i en liste med en prosedyre x og returnerer en ny liste med disse resultatene. Vanligvis kaller man denne prosedyren `map`, en standard høyere-ordens prosedyre.
1 og 2 er funksjonelle or modifiserer ikke argumentene sine. 1 genererer en rekursiv prosess, 2 en iterativ(halerekursjon). Minnebruken er derfor lavere for 2. Denne krever et reverseringspass til slutt grunnet naturen av `cons`.
2 bygger to lister (pga `reverse`).
3 er destruktiv og lager ingen nye `cons`-celler. Den er også halerekursiv. Imidlertid vil den kunne være uforutsigbar og vanskeligere å jobbe med i en komplisert kontekst fordi den modifiserer argumentet sitt.
2 og 3 benytter blokkstruktur for å innkapsle hjelpe-prosedyrer. (intern define)
`(to-all (lambda (x) (* x 10)) '(1 2 3))` -> `(10 20 30)`

= 3
== 3.1
Eager evaluation evaluerer argumenter før prosedyreapplikasjon. (call-by-value). `if`-uttrykk bruker spesielle evaluaringsregler. Predikatet evalueres først, deretter kun ett av uttrykkene som følger. Dette er verken "plain call-by-value" eller "plain call-by-name/call-by-need". Det er en `special form`. Ingenting blir delayed.

== 3.2
I lazy evaluering risikerer man å evaluere et argument til en prosedyre en gang per bruk i prosedyrens kropp. Dette er en vesentlig motivasjon til memoisering, mer enn i call-by-value.

== 3.3
Lazy evaluering gir ingen garantier for rekkefølge uttrykk evalueres i, ei heller om alle uttrykk i det hele tatt evalueres. Dette passer veldig dårlig med effekter. Det er ikke et problem i funksjonell kode fordi `proc 5` ALLTID er `proc 5` og `proc` KUN gir returverdi, ingen effekter.

= 4
== 4.1 / 4.2
#raw(read("code/4/1.scm"), lang: "scheme", block: true)

= 5
== 5.1
#align(center)[
  #figure[
    #image("diagrams/5/1.svg")
  ]
]

= 6
== 6.1
#raw(read("code/6/1.scm"), lang: "scheme", block: true)

== 6.2
#raw(read("code/6/2.scm"), lang: "scheme", block: true)

= 7
== 7.1
#raw(read("code/7/1.scm"), lang: "scheme", block: true)
