#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)

#align(center + horizon)[
  #text(2em, weight: "bold")[Practice exam 2022 - IN2040] \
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

#raw(read("code/scheme.scm"), lang: "scheme", block: true)

= 1
== a
Memoization er en teknikk hvor resultatet av kall til en prosedyre lagres, slik at vi ikke trenger å regne ut resultatet på nytt dersom prosedyren kalles på nytt med samme argumenter.

En memoisert prosedyre sjekker først om den allerede har blitt kalt med argumentene i en intern tilstandstabell. Dersom det er tilfellet returneres resultatet fra tabellen uten at koden i prosedyrens kropp kjøres igjen.

Dette fungerer godt dersom det eneste prosedyren gjør er å regne ut en returverdi basert på argumentverdiene. En slik prosedyre kalles rent funksjonell, og vi kan memoisere den uten at oppførselen den endres uttad (utenom effektiviteten). En prosedyre med bieffekter (implisitte inputs/outputs) vil kunne gi feil svar eller hoppe over viktige effekter av prosedyren hvis den memoiseres.

"Hva er klokka?" er implisitt avhengig av tiden, og kan ikke memoiseres. "Gjør et API-kall" har det samme problemet, og en memoisert versjon vil bare gjøre API-kallet første gang.

= 2
== a
(1 . 7)
(resultatet av (cons 1 7))

== b
(1 2 3)
`set!` endrer bindingen `bar`. Vi endrer ikke på datastrukturen `foo` og `bar` deler (for dette måtte vi brukt `set-car!` eller `set-cdr!`)

== c
Går ut ifra det skal stå `set-cdr!` og ikke `set cdr!`.
(1 17 2 3)

= 3
== a
#raw(read("code/3/a.scm"), lang: "scheme", block: true)

== b
append
ja

Dette er her utelukkende for mitt eget ressonement, og ville nok ikke gitt mening å levere på en faktisk eksamen:
Nøkkelen er at '() ligger bakerst, men når vi snur om på `cons`-par er det viktig at den ikke havner forrest. Vi må få den vekk, og legge til en '() bakerst. Hvis vi går ut ifra at vi har et par på gyldig listeform, er det noen muligheter.
1. `car` kan være en atomær verdi eller en liste. Dersom vi har `list` vil dette bli til en list med ett element som enten er en atomær verdi eller en liste 
2. `cdr` kan være '() eller en liste.
Hvis vi nå går ut ifra at `reverse-all` har reversert disse delene riktig, hvordan setter vi de sammen?
Husk at vi bytter plass på `car` og `cdr`.
Hvis vi ikke har `list`:
- `cons`: vil ikke produsere en gyldig liste, fordi argument 2 ikke er en liste i alle tilfeller
- `list`: vil lage en 2-elements liste hvor det første elementet er resten av listen reversert. Dette vil introdusere et ekstra lag med liste der det ikke skal være noe.
- `append`: vil ikke produsere en gyldig liste, fordi argument 2 ikke er en liste i alle tilfeller
Hvis vi har `list`:
- `cons`: Vil introdusere et ekstra listenivå, fordi `cdr` bare boltes på `car`.
- `list`: Vil introdusere et ekstra listenivå, men for begge elementer.
- `append`: Vil korrekt ta listen med `car` (reversert) og smelte den sammen med listen med resten (reversert)

= 4
#raw(read("code/4.scm"), lang: "scheme", block: true)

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

== c
#raw(read("code/6/c.scm"), lang: "scheme", block: true)

== d
#raw(read("code/6/d.scm"), lang: "scheme", block: true)

= 7
#raw(read("code/7.scm"), lang: "scheme", block: true)

= 8
#raw(read("code/8.scm"), lang: "scheme", block: true)
