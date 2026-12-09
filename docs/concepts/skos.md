# Uttrycka begrepp i SKOS

Begrepp och terminologier på dataportalen uttrycks med [SKOS](https://www.w3.org/TR/skos-reference/) (Simple Knowledge Organization System), en standard från W3C för att beskriva terminologier, klassifikationer, kodlistor och liknande i RDF. Den här sidan beskriver de viktigaste delarna av SKOS och hur de används. Hur du gör i praktiken på editera.dataportal.se beskrivs under [Redigera begrepp](edit.md).

Genomgående används en terminologi över fordon som exempel, med fokus på begreppet moped.

## Terminologi och begrepp

En [terminologi](../ordlista.md#terminologi) uttrycks som ett `skos:ConceptScheme`, och varje [begrepp](../ordlista.md#begrepp) i den som ett `skos:Concept`. Både terminologin och begreppen identifieras med URI:er, till exempel `https://dataportal.se/concepts/fordon/moped` för begreppet moped. Det är URI:n som används när begreppet återanvänds, till exempel som värde i data eller i beskrivningen av en datamängd. URI:erna bör vara beständiga och gå att slå upp, se [Identifierare och uppslag](../uppslag.md).

Varje begrepp pekar ut den terminologi det tillhör med `skos:inScheme`. Relationen används ofta för att hitta alla begrepp som hör till en viss terminologi.

## Termer

Ett begrepp har ofta flera benämningar, termer, som alla syftar på samma sak. SKOS skiljer på tre slags termer:

* **Föredragen term** (`skos:prefLabel`) – den term som i första hand ska användas. Ett begrepp får ha högst en föredragen term per språk.
* **Alternativ term** (`skos:altLabel`) – synonymer, förkortningar och andra benämningar som också används. Det får finnas flera per språk.
* **Dold term** (`skos:hiddenLabel`) – termer som inte rekommenderas, men som är bra att kunna matcha mot. Det kan till exempel vara äldre benämningar, vanliga felstavningar eller vardagliga uttryck. De förbättrar sökresultat och bakåtkompatibilitet, men visas normalt inte.

För begreppet moped är den föredragna termen rimligen *moped*. Alternativa termer är *moppe* och *motorvelociped*, medan *knarr* och *vespa* kan vara dolda termer.

## Dokumentation

För att alla ska tolka ett begrepp på samma sätt behövs mer än dess termer. SKOS erbjuder följande fält för att dokumentera ett begrepp:

* **Definition** (`skos:definition`) – en kortfattad text som någorlunda stringent beskriver hur begreppet ska förstås. Var noga med att definitionen inte går att förväxla med homonymer, alltså ord som stavas likadant men betyder något annat. Moppe syftar till exempel här inte på att ge någon stryk.
* **Användningsanmärkning** (`skos:scopeNote`) – en text som sätter begreppet i sitt sammanhang och avgränsar hur det ska användas. Till exempel att moped här ska tolkas utifrån trafiklagstiftningen, inte populärkulturen.
* **Exempel** (`skos:example`) – exempel på vad som avses med begreppet.
* **Historisk anmärkning** (`skos:historyNote`) – hur begreppet har vuxit fram och om dess betydelse har ändrats över tid.
* **Redaktionell anmärkning** (`skos:editorialNote`) – information som riktar sig till den som förvaltar begreppet.
* **Förändringsanmärkning** (`skos:changeNote`) – en slags redaktionell anmärkning som beskriver vilka ändringar som gjorts över tid.
* **Anmärkning** (`skos:note`) – för information som inte passar i något av de andra fälten.

Alla fält kan anges på flera språk.

## Hierarki och relationer inom terminologin

Begreppen i en terminologi kan ordnas i en hierarki:

* **Överordnat begrepp** (`skos:broader`) – ett begrepp med en bredare definition. Det överordnade begreppet kan användas i alla situationer där det underordnade används, men med sämre precision. Motorfordon är till exempel överordnat moped.
* **Underordnat begrepp** (`skos:narrower`) – motsatsen till `skos:broader`. Elmoped kan till exempel vara underordnat moped.
* **Toppbegrepp** (`skos:topConceptOf` och `skos:hasTopConcept`) – begreppen högst upp i hierarkin, som pekar direkt på terminologin och tvärtom.

Utöver hierarkin kan begrepp som ligger på olika ställen i hierarkin, men som ändå hör ihop, förbindas med **relaterat begrepp** (`skos:related`). Elbil ligger till exempel under bil och elmoped under moped. De har uppenbart något gemensamt eftersom båda är elfordon, men de hör hemma på olika ställen i hierarkin. Det kan uttryckas med `skos:related` mellan dem.

`skos:broader` och `skos:narrower` är varandras inverser, liksom `skos:topConceptOf` och `skos:hasTopConcept`. `skos:related` gäller åt båda hållen.

## Mappningar till andra terminologier

Relationerna ovan gäller begrepp inom samma terminologi. För att länka till begrepp i andra terminologier används i stället mappningsrelationer.

Det går inte alltid att använda ett befintligt begrepp rakt av. Definitionen kan vara för allmän, eller så kan sammanhanget, som det till exempel beskrivs i användningsanmärkningen, göra det olämpligt. Då är det god sed att skapa ett eget begrepp och ändå koppla det till det befintliga med en mappningsrelation. Följande mappningsrelationer finns:

* **Exakt motsvarande** (`skos:exactMatch`) – begreppet har samma definition och avgränsning. Används till exempel när ett begrepp av praktiska skäl har kopierats till en annan terminologi och fått en egen URI.
* **Snarlikt** (`skos:closeMatch`) – begreppet motsvarar i stora drag samma definition och avgränsning.
* **Relaterat** (`skos:relatedMatch`) – motsvarar `skos:related`, men till ett begrepp i en annan terminologi.
* **Överordnat** (`skos:broadMatch`) – motsvarar `skos:broader`, men till ett begrepp i en annan terminologi.
* **Underordnat** (`skos:narrowMatch`) – motsvarar `skos:narrower`, men till ett begrepp i en annan terminologi.

Mappningar kan göras till begrepp i vilken terminologi som helst, även sådana som inte finns på dataportalen. Om begreppet som mappningen pekar på inte är skördat till dataportalen visas dess URI i stället för dess föredragna term, eftersom termen då inte är känd.

## Exempel

Så här kan begreppet moped uttryckas i SKOS, skrivet i formatet Turtle:

```turtle
@prefix skos:   <http://www.w3.org/2004/02/skos/core#> .
@prefix fordon: <https://dataportal.se/concepts/fordon/> .

fordon:moped a skos:Concept ;
    skos:inScheme     <https://dataportal.se/concepts/fordon> ;
    skos:prefLabel    "moped"@sv ;
    skos:altLabel     "moppe"@sv , "motorvelociped"@sv ;
    skos:hiddenLabel  "knarr"@sv , "vespa"@sv ;
    skos:definition   "Motordrivet fordon på två eller tre hjul med en konstruktiv hastighet på högst 45 km/h."@sv ;
    skos:scopeNote    "Begreppet avser moped i trafiklagstiftningens mening."@sv ;
    skos:broader      fordon:motorfordon ;
    skos:narrower     fordon:elmoped .
```
