# Specifikationens delar

En specifikation är sällan ett enskilt dokument. Oftast består den av flera resurser som hör ihop: ett specifikationsdokument, diagram, exempel, scheman, terminologier och så vidare. Dataportalen behandlar därför en specifikation som ett paket av resurser. Paketet har en gemensam identifierare (URI) och versioneras som en helhet. När en datamängd anger att den följer en specifikation är det hela paketet som pekas ut, inte ett enskilt dokument.

![Ett paket med en URI som innehåller resurser med olika syften. Till vänster resurser för människor: specifikationsdokument, diagram, bakgrund, vägledning och exempel. Till höger resurser för maskiner: datavokabulär, terminologi, applikationsprofil, schema och mappningar. Längst ner antyds att paketet kan innehålla fler resurser.](img/specifikation-som-paket.svg)

## Resurser med olika syften

Resurserna i ett paket fyller olika syften. Ett sätt att förstå dem är att se vem resursen i första hand riktar sig till.

**Resurser för människor.** Specifikationsdokumentet är ofta paketets huvudresurs. Det består av löpande text blandad med tabeller, diagram och exempel på hur data kan uttryckas. Till det kommer ofta bakgrund och motiveringar, till exempel i form av användningsfall och scenarier, och vägledningar för den som ska tillämpa specifikationen. Sådana resurser hjälper läsaren att förstå avsikten bakom de val som gjorts.

**Resurser för maskiner.** Datavokabulärer, terminologier, applikationsprofiler, scheman och mappningar är skrivna för att bearbetas av program. De används för att validera data, för att översätta mellan format och för att koppla samman data från olika källor. Det är sådana resurser som [interoperabla specifikationer](inspec.md) gör begripliga för dataportalen, så att delarna kan kännas igen och kopplas samman med andra specifikationer.

Gränsen är inte alltid skarp. Ett diagram kan till exempel både läsas av människor och genereras från en maskinläsbar resurs.

## Att beskriva en resurs syfte

Utöver en titel och beskrivning kan man i metadatan ange tre saker som tillsammans ger en bild av resursens karaktär:

- **Roll** – vilken roll resursen har i specifikationen, till exempel specifikation, vägledning, exempel, schema, validering eller mappning.
- **Format** – vilket format resursen är uttryckt i, till exempel HTML, PDF, Turtle eller JSON Schema.
- **Uppfyller** – vilken specifikation eller standard resursen själv följer, till exempel SHACL för en applikationsprofil eller SKOS för en terminologi.

Inget av fälten räcker ensamt. De fördefinierade rollerna täcker inte alla situationer som kan uppstå, men i kombination med format och uppfyller blir det oftast tydligt vad en resurs är till för. Dataportalen kan använda uppgifterna för att presentera specifikationen på ett bättre sätt, och de hjälper också den som läser specifikationen att hitta rätt bland resurserna.
