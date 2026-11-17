# Vad är en specifikation?

Exakt var gränsen går för vad som är en specifikation kan diskuteras. Gemensamt är att en specifikation i tekniska termer bidrar till att data uttrycks och förstås på ett enhetligt sätt. Det kan den göra på två sätt: genom att beskriva hur ett visst slags data ska se ut, eller genom att tillhandahålla byggstenar, som klasser, egenskaper och begrepp, som andra specifikationer kan bygga vidare på. Det finns många sätt att ta fram en specifikation, men själva processen ligger utanför den här dokumentationen.

## En specifikation är ett paket

En specifikation är sällan ett enskilt dokument. Oftast består den av flera resurser som hör ihop: ett specifikationsdokument, diagram, exempel, scheman, terminologier och så vidare. Dataportalen behandlar därför en specifikation som ett paket av resurser. Paketet har en gemensam identifierare (URI) och versioneras som en helhet. När en datamängd anger att den följer en specifikation är det hela paketet som pekas ut, inte ett enskilt dokument.

![Ett paket med en URI som innehåller resurser med olika syften. Till vänster resurser för människor: specifikationsdokument, diagram, bakgrund, vägledning och exempel. Till höger resurser för maskiner: datavokabulär, terminologi, applikationsprofil, schema och mappningar. Längst ner antyds att paketet kan innehålla fler resurser.](img/specifikation-som-paket.svg)

## Resurser med olika syften

Resurserna i ett paket fyller olika syften. Ett sätt att förstå dem är att se vem resursen i första hand riktar sig till.

**Resurser för människor.** Specifikationsdokumentet är ofta paketets huvudresurs. Det består av löpande text blandad med tabeller, diagram och exempel på hur data kan uttryckas. Till det kommer ofta bakgrund och motiveringar, till exempel i form av användningsfall och scenarier, och vägledningar för den som ska tillämpa specifikationen. Sådana resurser hjälper läsaren att förstå avsikten bakom de val som gjorts.

**Resurser för maskiner.** Datavokabulärer, terminologier, applikationsprofiler, scheman och mappningar är skrivna för att bearbetas av program. De används för att validera data, för att översätta mellan format och för att koppla samman data från olika källor. Det är sådana resurser som [interoperabla specifikationer](inspec.md) gör begripliga för dataportalen, så att delarna kan kännas igen och kopplas samman med andra specifikationer.

Gränsen är inte alltid skarp. Ett diagram kan till exempel både läsas av människor och genereras från en maskinläsbar resurs.

### Att beskriva en resurs syfte

Utöver en titel kan man i metadatan ange tre saker som tillsammans ger en bild av resursens karaktär:

- **Roll** – vilken roll resursen har i specifikationen, till exempel specifikation, vägledning, exempel, schema, validering eller mappning.
- **Format** – vilket format resursen är uttryckt i, till exempel HTML, PDF, Turtle eller JSON Schema.
- **Uppfyller** – vilken specifikation eller standard resursen själv följer, till exempel SHACL för en applikationsprofil eller SKOS för en terminologi.

Inget av fälten räcker ensamt. De fördefinierade rollerna täcker inte alla situationer som kan uppstå, men i kombination med format och uppfyller blir det oftast tydligt vad en resurs är till för. Dataportalen kan använda uppgifterna för att presentera specifikationen på ett bättre sätt, och de hjälper också den som läser specifikationen att hitta rätt bland resurserna.

## Basspecifikationer och profilspecifikationer

Specifikationer kan ha två olika syften. I [INSPEC](inspec.md) skiljer man därför på basspecifikationer och profilspecifikationer.

**Basspecifikationer** introducerar datavokabulärer eller terminologier, det vill säga klasser, egenskaper och begrepp. En basspecifikation är inte tillräckligt specifik för att vägleda hur ett visst datauttryck, till exempel en datamängd, ska se ut. Den är snarare en byggsten som andra specifikationer kan bygga vidare på.

**Profilspecifikationer** väljer ut och kombinerar delar från en eller flera basspecifikationer och anger hur de ska användas tillsammans. En profilspecifikation har därmed ett beroende till de basspecifikationer den bygger på. Till skillnad från en basspecifikation är den tillräckligt specifik för att beskriva ett datauttryck. Det är därför oftast en profilspecifikation som en datamängd anger att den följer.

## Informationsmodell snarare än datamodell

En profilspecifikation bör beskriva data oberoende av format och av hur datan lagras i en databas. Det innebär att specifikationen beskriver en informationsmodell snarare än en datamodell. Informationsmodellen talar om vilken information som ska finnas och hur den hänger ihop, medan frågor om filformat, tabeller och kolumner hör till hur modellen realiseras.

Ett bra test är att fråga sig om det går att lägga till resurser i paketet som beskriver hur informationen uttrycks i olika format, till exempel både ett JSON-schema och ett XML-schema. Går det utan att ändra informationsmodellen är specifikationen formatoberoende.

## Vem tar fram en specifikation

En specifikation kan vara skriven av mer eller mindre erkända standardiseringsorganisationer som ISO, IEEE, OASIS, W3C och SIS. Den kan också vara framtagen av domänspecifika intresseorganisationer, eller av enskilda aktörer som ser ett behov av att vara stringenta och hoppas att deras arbete ska tas upp och användas av andra.

För mer information om standarder, se [Svenskt ramverk för digital samverkan](https://www.digg.se/utveckling-av-digital-forvaltning/svenskt-ramverk-for-digital-samverkan/rekommendationer-for-offentliga-organisationer/tekniskt-perspektiv).
