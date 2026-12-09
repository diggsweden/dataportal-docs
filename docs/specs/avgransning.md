# Vad som räknas som en specifikation

Exakt var gränsen går för vad som är en specifikation kan diskuteras. Gemensamt är att en specifikation i tekniska termer bidrar till att data uttrycks och förstås på ett enhetligt sätt. Det kan den göra på två sätt: genom att beskriva hur ett visst slags data ska se ut, eller genom att tillhandahålla byggstenar, som klasser, egenskaper och begrepp, som andra specifikationer kan bygga vidare på. Det finns många sätt att ta fram en specifikation, men själva processen ligger utanför den här dokumentationen.

## Var man beskriver hur data ska förstås

Den som vill berätta mer i detalj om hur data i en [datamängd](../ordlista.md#datamangd) är strukturerad och ska förstås har tre möjliga ställen att göra det på:

1. **I datamängdens beskrivning**, det vill säga egenskapen `dcterms:description`.
2. **I en webbsida eller ett dokument** (`foaf:Document`) som pekas ut som datamängdens dokumentation med egenskapen `foaf:page`.
3. **I en specifikation** (`dcterms:Standard`) som datamängden uppfyller, med egenskapen `dcterms:conformsTo`.

Datamängdens egen beskrivning blir snabbt begränsande, eftersom fältet inte lämpar sig för längre texter. Beskrivningen har dessutom ett annat huvudsyfte: att berätta om datamängden på en mer konceptuell nivå, så att den som läser förstår vad datamängden handlar om. En detaljerad redogörelse som innefattar en informationsmodell hör inte hemma där.

En webbsida eller ett dokument rymmer mer, men relationen till dokumentationen är vag. Det framgår inte vad det är för slags dokumentation. Lämpligare är att ange att datamängden uppfyller något med `dcterms:conformsTo`. Den relationen är mer stringent och kräver att man pekar på en `dcterms:Standard`, det vill säga något som har en mer formell karaktär än ett `foaf:Document`.

## En svensk tillämpning av PROF

Enligt [DCAT-AP](https://docs.dataportal.se/dcat/sv/) ska `dcterms:conformsTo` peka på en `dcterms:Standard`, men mer än så sägs inte om hur standarden ska beskrivas. I Sverige har vi valt att ge mer stöd till dem som publicerar data, och utgår därför från [Profiles Vocabulary](https://www.w3.org/TR/dx-prof/), eller PROF i korthet. Det främsta skälet är behovet av att kunna gruppera flera resurser som fyller olika roller när det gäller att förklara hur datamängdens data ska förstås. Den svenska tillämpningen beskrivs i [metadataspecifikationen för specifikationer](https://docs.dataportal.se/prof/sv/).

## Specifikation snarare än standard

Vi har valt att tala om specifikationer i stället för standarder. Ordet standard antyder att det krävs en mer omfattande formell process innan man kan säga vad en datamängd uppfyller. Ur dataportalens perspektiv behövs inget formellt godkännande från en standardiseringsorganisation. Det som behövs är en beständig identifierare för en samling resurser, och metadata som gör det möjligt att visa upp specifikationen på dataportalen.

Dataportalen omfamnar här internets decentraliserade karaktär, där tusen blommor får blomma. Det kommer att leda till en stor variation bland specifikationerna. Förhoppningen är att strategin ändå skapar en arena där specifikationer kan publiceras, mogna, konsolideras och återanvändas av många olika aktörer. Det är också fullt möjligt att en del specifikationer överges till förmån för andra som fått större genomslag. Målet är att främja interoperabilitet underifrån.

## Vem tar fram en specifikation

En specifikation kan vara skriven av mer eller mindre erkända standardiseringsorganisationer som ISO, IEEE, OASIS, W3C och SIS. Den kan också vara framtagen av domänspecifika intresseorganisationer, eller av enskilda aktörer som ser ett behov av att vara stringenta och hoppas att deras arbete ska tas upp och användas av andra.

För mer information om standarder, se [Svenskt ramverk för digital samverkan](https://www.digg.se/utveckling-av-digital-forvaltning/svenskt-ramverk-for-digital-samverkan/rekommendationer-for-offentliga-organisationer/tekniskt-perspektiv).

## Informationsmodell snarare än datamodell

En profilspecifikation bör beskriva data oberoende av format och av hur datan lagras i en databas. Det innebär att specifikationen beskriver en informationsmodell snarare än en datamodell. Informationsmodellen talar om vilken information som ska finnas och hur den hänger ihop, medan frågor om filformat, tabeller och kolumner hör till hur modellen realiseras.

Ett bra test är att fråga sig om det går att lägga till resurser i paketet som beskriver hur informationen uttrycks i olika format, till exempel både ett JSON-schema och ett XML-schema. Går det utan att ändra informationsmodellen är specifikationen formatoberoende.

## Läs vidare

- [Identifierare och metadata](metadata.md) – hur en specifikation identifieras och beskrivs.
- [Specifikationens delar](delar.md) – vilka resurser en specifikation består av.
- [Specifikationens relationer](relationer.md) – hur specifikationer hänger ihop med varandra.
