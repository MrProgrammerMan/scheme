#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)

#align(center + horizon)[
  #text(2em, weight: "bold")[Practice exam 2022-b - IN2040] \
  #v(10pt)
  Jonas Hazeland Baugerud \
  #datetime.today().display()
]

#pagebreak()

= 1
== a
Prosedyrer kan behandles som verdier, dvs. sendes som argumenter til andre prosedyrer, returneres fra prosedyrer, pakkes inn i par, osv. Prosedyrer som tar andre prosedyrer som argumenter eller returnerer prosedyrer kalles høyere-ordens prosedyrer.

== b
Under AO evalueres argumenter først, så sendes verdiene deres til prosedyren ved applikasjon. `if` er en special form med egne evalueringsregler. For koden evaluert under AO:
1. `(= x 0)` gir `#f`, så alternativet evalueres
2. Argumentene til det rekursive kallet på `f` beregnes. `x` blir 0, og y blir selv resultatet av et rekursivt kall på `f`.
  - for det "dypeste" kallet, blir x evaluert til 1 igjen, og y forblir uendret
  - vi anvender `f` på `(1 0)`
Vi kan se at før vi kommer frem til resultatet av `(f 1 0)` må vi vite resultatet av `(f 1 0)`. Programmet henger i en uendelig løkke.

Under NO er trinn 2 annerledes:
2. Det opprettes en thunk per argument til det rekursive kallet med et løfte om å regne ut verdien av argumentet dersom det trengs.
3. Vi anvender `f`
  - `(= x 0)` krever `x`, som derfor tvinges til evaluering og gir resultatet 0
  - `(= x 0)` gir `#t`, og konsevensen evalueres

Resultatet er base-casen, 1.

Det er altså helt gyldig å evaluere `(f 1 0)` under NO, men ikke under AO. Man kunne løst dette ved å legge inn en veldefinert base case når `y` er 0, men i mange situasjoner er det nyttig å jobbe med late argumenter. Det tillater uendelige strømmer og implissitte serier med data som defineres ved seg selv. Det kan også tillate mer modulær kode. En del av koden kan generere alle mulige sjakktrekk og en annen kan traversere og velge i denne uendelige strukturen etterpå.

== c
Returverdiene:
- 17
- (42 2 3)
- (42 2 3)
- (42 2 3)

= 2
#raw(read("code/2.scm"), lang: "scheme", block: true)

= 3
== a
#raw(read("code/3/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/3/b.scm"), lang: "scheme", block: true)

= 4
== a
#raw(read("code/4/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/4/b.scm"), lang: "scheme", block: true)

== c
#raw(read("code/4/c.scm"), lang: "scheme", block: true)

= 5
== a
#raw(read("code/5/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/5/b.scm"), lang: "scheme", block: true)

= 6
== a
#raw(read("code/6/a.scm"), lang: "scheme", block: true)

== b
#raw(read("code/6/b.scm"), lang: "scheme", block: true)

= 7
== a
#raw(read("code/7/a.scm"), lang: "scheme", block: true)

== b
Det er kun mulig dersom strømmene er endelige. Med uendelige strømmer kan det alltid være et tall som er mindre/på feil plass lenger frem i strømmen. Du kan derfor ikke sortere ferdig. Selv hvis man bruker endelige strømmer er man nødt til å tvinge evaluering av hele strømmen, som i praksis konverterer den til en liste. Det gir derfor mer mening å heller konvertere strømmen til en liste først for så å sortere den, dersom man har en endelig strøm man behøver å sortere.

= 8
#raw(read("code/8.scm"), lang: "scheme", block: true)
