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
I ren funksjonell programmering kan prosedyrer kun returnere verdier basert på eksplisitte argumenter. Det er ingen gjemte inputs eller outputs (som tid eller globale variabler, man er tvunget til å gjøre slikt til eksplisitte argumenter). `f(5)` kan kun benytte 5 til å regne ut resultatet av kallet, og funksjonen har ingen effekter.

= 2
== 2.1
#raw(read("code/2/1.scm"), lang: "scheme", block: true)

== 2.2
Prosedyren gir opphav til en tre-rekursiv prosedyre. Kall på par generer to nye kall. Det blir et kall per node i treet(både interne og blader).

== 2.3
#align(center)[
  #figure[
    #image("diagrams/2/3.svg")
  ]
]

= 3
== 3.1
Begge prosedyrene er rekursive, men de genererer forskjellige prosesser. A genererer en rekursiv prosess. For hvert kall returneres enten base-casen eller resultatet av rekursivt kall ganget med `b`. Disse kallene til `(* b _)` blir "ventende" på resultatet av videre kall. Derfor vil vi nå bunnen av rekursjonen før vi kan slette noe av den dataen kallene genererer underveis (frames på callstacken). B, derimot, genererer en iterativ prosess fordi det rekursive kallet er i haleposisjon (prosedyren er halerekursiv). Her lagres all tilstandsinformasjon i tilstandsvariablene `prod` og `count`. Ved neste rekursive kall er vi ferdig med forrige frame totalt og kan deallokere denne umiddelbart (tail call optimization, krav for implementasjoner av R5RS). Effektivitetsmessig er begge prosessene lineære og O(n) i prosessorbruk. I minnebruk er den rekursive O(n) og den iterative O(1). Kostnaden kommer i form av lenger kode som gjerne er mer komplisert å forstå.

= 4
== 4.1
I applicative-order evaluation evalueres argumenter før verdien av disse benyttes i prosedyre-applikasjon. Kalles også call-by-value, fordi det er verdien av argumentene som sendes til prosedyren istedenfor en thunk.

== 4.2
Memoisering vil si å huske returverdien for tidligere kall på en prosedyre. Ved videre kall kan denne returneres direkte uten utregning dersom argumentene er de samme. Det er spesielt relevant å implementere med lazy evaluation for å unngå kostbare gentatte utregninger av argumenter til prosedyrer. Hvis et argument er kostbart å utregne vil det lagres som en thunk (en utsatt evaluering). Hvis så argumentet blir benyttet 5 ganger i prosedyren er det kostbart hvis vi må evaluere thunken 5 ganger (call-by-name). Memoisering løser dette (call-by-need). Merk at prosedyrer med bieffekter ikke enkelt kan memoiseres da bieffektene ikke gjentas ved gjentakende kall.

= 5
== 5.1
Høyere-ordens prosedyrer tar prosedyrer som argumenter, returnerer nye prosedyrer, eller begge.

== 5.2
#raw(read("code/5/2.scm"), lang: "scheme", block: true)

== 5.3
#raw(read("code/5/3.scm"), lang: "scheme", block: true)

== 5.4
For listeversjonen vil det genereres et kall til `cons` per par i input-listen. For `(1 2 3 4 5)` blir dette 5 kall. I tilfellet med strømmer er det kun ett kall til `cons` som blir generert inntil elementer fra listen blir generert. Dette skyldes måten `cons-stream` er implementert, som lager et par av første verdi (ferdi evaluert, derav ett kall til `cons`), og et løfte om å generere flere verdier ved behov. Med standard-implementasjonen av `cons-stream` vil ett kall være det minste antallet. Man kunne ha implementert `cons-stream` slik at hverken første element eller resten ble evaluert før elemententene ble aksessert. I så fall kunne man fått null kall til `cons`. For strøm-inn-liste-ut må hele strømmen konsumeres og svaret blir 5.

= 6
== 6.1
#raw(read("code/6/1.scm"), lang: "scheme", block: true)

== 6.2
Message passing er en måte å implementere funksjonaliteten, men ikke den eneste. For de som benytter kortsystemet vårt er det en implementasjonsdetalj. Vi kan gjemme detaljene i grensesnittet og på den måten sette opp en abstraksjonsbarriere. Vi burde ikke behøve å blande behovene for implementasjonen av funksjonaliteten med behovene til de som bruker den. Ved å definere et eget grensesnitt skiller vi klart disse to tingene. Vi kan endre implementasjonen slik at vi ikke lenger bruker message passing. Hvis vi oppdaterer grensesnitt-prosedyrene våre deretter vil ikke konsumenter av biblioteket vårt trenge å endre koden sin i det hele tatt. Denne formen for "compartmentalization" er nyttig for å strukturere store systemer å holde det modulært.

= 7
== 7.1
#align(center)[
  #figure[
    #image("diagrams/7/1.svg")
  ]
]

== 7.2
Både `let` og `define (proc arg)` er syntaktisk sukkker for `lambda`. `let` oppretter et lambda-uttrykk og anvender dette umiddelbart. `define (proc arg)` binder proc til et lambda-uttrykk som tar `arg` som parameter. Bruk av `let` gir mer leselig innkapsling som er lettere å jobbe med. Når let anvendes bindes den lokale tilstanden i en egen frame. Det eneste som har tilgang til denne framen er prosedyrer selv definert i den. Man får derfor effektiv innkapsling.
