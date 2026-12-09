# Begreppens livscykel

Begrepp refereras med sina URI:er från data, andra system och specifikationer. Därför behöver det planeras hur en terminologi får förändras över tid. Här beskrivs två arbetssätt som båda är god praxis, men som passar i olika situationer.

## Levande terminologier

En levande terminologi består av begrepp som är desamma över tid. Att terminologin är levande betyder att den växer och förbättras, inte att begreppens betydelse förändras. Nya begrepp kan tillkomma, men gamla begrepp tas aldrig bort. Ett begrepp som inte längre ska användas kan i stället markeras som inaktuellt med en status.

Arbetssättet passar när begreppen förvaltas kontinuerligt. Termer, definitioner, redaktionella anmärkningar och andra fält får förbättras, men ändringarna får aldrig ändra begreppets ursprungliga betydelse. Den som redan pekar på ett begrepp ska kunna lita på att det fortfarande betyder samma sak. Förändringar kan med fördel dokumenteras i begreppets förändringsanmärkning eller historiska anmärkning, se [Uttrycka begrepp i SKOS](skos.md#dokumentation).

## Låsta terminologier

I en låst terminologi arbetar man med låsta versioner av alla begrepp. Typiskt har alla begrepp URI:er som innehåller en versionsmärkning. Varje version är låst. Förändringar görs genom att en ny version släpps, och då får alla begrepp nya URI:er.

Eftersom begreppen förväntas ha stabila identifierare som refereras från andra system kräver arbetssättet en större process och eftertanke innan man ersätter en hel terminologi. Det innefattar ofta att informera externa aktörer om att de behöver byta till de nya URI:erna. Därför är det rimligt att släppa nya versioner sällan, kanske med flera års mellanrum.

Med så glesa versioner kan det vara rimligt att använda årtalet som en del av URI:ns struktur, i stället för [semantisk versionshantering](../specs/relationer.md#versionsnummer) som rekommenderas för specifikationer. Begreppet moped kan till exempel ha URI:n `https://exempel.se/concepts/fordon/2024/moped` i en version och `https://exempel.se/concepts/fordon/2027/moped` i nästa.

### Koppla ihop versioner med mappningar

När en ny version släpps finns den gamla kvar. Begreppen i den nya versionen bör därför kopplas till motsvarande begrepp i den gamla med [mappningsrelationer](skos.md#mappningar-till-andra-terminologier):

* **`skos:exactMatch`** – när ett begrepp har samma grundbetydelse i båda versionerna. Det är det vanligaste fallet.
* **`skos:broadMatch`** och **`skos:narrowMatch`** – när ett begrepp har delats upp i flera eller när flera begrepp har slagits samman. Om ett begrepp har delats upp pekar vart och ett av de nya, smalare begreppen på det gamla med `skos:broadMatch`. Om flera begrepp har slagits samman pekar det nya, bredare begreppet på vart och ett av de gamla med `skos:narrowMatch`.
* **`skos:closeMatch`** – när relationen inte är fullt så enkel, men begreppen ändå i stora drag motsvarar varandra.

I exemplet nedan har begreppet bil samma betydelse i båda versionerna. Moped har delats upp i två klasser i 2027 års version, medan lätt och tung lastbil har slagits samman till lastbil. Elsparkcykel är ett nytt begrepp som saknar motsvarighet i den gamla versionen och därför inte mappas.

![Två låsta versioner av terminologin Fordon, 2024 till vänster och 2027 till höger, med årtalet i begreppens URI:er. Bil i 2027 pekar på bil i 2024 med skos:exactMatch. Moped klass I och moped klass II pekar båda på moped med skos:broadMatch. Lastbil pekar på både lätt lastbil och tung lastbil med skos:narrowMatch. Elsparkcykel är nytt och saknar mappning. Mappningarna pekar från den nya versionen till den gamla, som finns kvar.](img/lasta-versioner.svg)

Mappningarna i bilden uttrycks så här i Turtle:

```turtle
@prefix skos:  <http://www.w3.org/2004/02/skos/core#> .
@prefix f2024: <https://exempel.se/concepts/fordon/2024/> .
@prefix f2027: <https://exempel.se/concepts/fordon/2027/> .

f2027:bil           skos:exactMatch f2024:bil .
f2027:moped-klass-1 skos:broadMatch f2024:moped .
f2027:moped-klass-2 skos:broadMatch f2024:moped .
f2027:lastbil       skos:narrowMatch f2024:latt-lastbil , f2024:tung-lastbil .
```
