# Skördning av specifikationer

Specifikationerna på dataportalen kommer från skördning. Dataportalen hämtar regelbundet in specifikationer från ett antal skördningskällor och visar upp dem tillsammans.

## Var specifikationerna kommer ifrån

Det finns två sätt att få sina specifikationer skördade:

- **Lägg upp dem på editera.dataportal.se.** Det enklaste sättet är att beskriva specifikationerna direkt i tjänsten. Allt som publiceras där skördas automatiskt, och du behöver inte göra något mer. Läs mer i [Komma igång med specifikationer](../specifications/start.md).
- **Registrera en egen skördningskälla.** Om specifikationerna redan beskrivs i ett eget system kan du i stället registrera en egen skördningskälla på [admin.dataportal.se](../registry/organisationer.md).

## Krav på en egen skördningskälla

En egen skördningskälla behöver uppfylla följande:

1. **Källan är en URL som levererar RDF/XML.** Innehållet ska beskriva en eller flera specifikationer enligt [PROF-SE](https://docs.dataportal.se/prof/sv/), dataportalens svenska tillämpning av PROF.
2. **Specifikationer och resurser identifieras med URI:er.** Både specifikationerna och deras resurser måste ha URI:er. Det är dem som andra pekar ut, till exempel när en datamängd anger att den följer en specifikation. Läs mer under [Identifierare och metadata](metadata.md).
3. **Utgivaren bör vara densamma som för datakataloger.** Peka med fördel ut samma utgivare som organisationen redan använder i sina datakataloger. Då hålls organisationens datamängder och specifikationer ihop på dataportalen. Läs mer under [Ange utgivare](../orgs/utgivare.md).

## Skördning av interoperabla specifikationer

För specifikationer på nivå 1 räcker det att metadatan skördas. När dataportalen skördar en [interoperabel specifikation](inspec.md) görs mer än så, i tre steg:

1. **Konvertering** – resurser som levererats i [andra format](#konvertering-fran-andra-format) än grundformatet översätts till datavokabulärer och informationsmodeller i RDFS och SHACL.
2. **Inhämtning** – klasser, egenskaper, begrepp och informationsmodeller läses in från specifikationens resurser.
3. **Berikning** – dataportalen tar reda på hur delarna hänger ihop, till exempel vilka specifikationer som introducerar vilka klasser, egenskaper och terminologier.

Det som gör skördningen möjlig är att specifikationen är beskriven enligt PROF. Varje resurs har en [roll, ett format och kan ange vilken specifikation eller standard den själv uppfyller](delar.md#att-beskriva-en-resurs-syfte). Utifrån det vet dataportalen om en resurs till exempel är en UML-modell, en tabellbeskrivning enligt CSVW eller ett LinkML-schema, och därmed vilken konvertering som ska göras.

Oavsett hur en specifikation levereras hamnar den i samma gemensamma representation, uttryckt i RDF: datavokabulärer i RDFS, terminologier i SKOS och informationsmodeller i SHACL. Specifikationer som redan följer INSPEC i grundformatet behöver ingen konvertering. Inhämtning och berikning arbetar sedan med den gemensamma representationen.

![Överst fyra sätt att leverera en specifikation: UML, CSVW, LinkML och INSPEC i grundformatet, alla beskrivna med PROF där resursernas roll, format och vad de uppfyller anger hur de ska hanteras. Steg 1: UML, CSVW och LinkML konverteras vid skördning, medan INSPEC i grundformatet går direkt. Alla hamnar i en gemensam representation uttryckt i RDF: datavokabulärer i RDFS, terminologier i SKOS och informationsmodeller i SHACL. Steg 2: inhämtning, där klasser, egenskaper, begrepp och informationsmodeller läses in. Steg 3: berikning, där dataportalen utifrån SHACL tar reda på vilka specifikationer som introducerar vilka klasser, egenskaper och terminologier.](img/gemensam-representation.svg)

## Konvertering från andra format

INSPEC:s grundformat bygger på RDF: datavokabulärer uttrycks i RDFS, terminologier i SKOS, informationsmodellen i SHACL och diagram i SVG. Om en interoperabel specifikation levereras med resurser i andra format kan de konverteras till grundformatet vid skördning. Resultatet läggs till som nya resurser i specifikationen. Varje ny resurs pekar med `dcterms:source` tillbaka till den resurs den är konverterad från. På så sätt framgår det vad som är originalet och vad som är härlett. Originalet ligger kvar i specifikationen.

Stödet för andra format är under uppbyggnad. Nedan följer exempel för de format som stöds eller planeras. Exakt hur respektive format översätts kommer att beskrivas i separat dokumentation.

### UML

UML (Unified Modeling Language) är ett vanligt sätt att rita och beskriva informationsmodeller, ofta som klassdiagram i ett modelleringsverktyg. En UML-modell innehåller ofta både diagram och en ontologi i form av klasser, attribut och associationer. Ur ontologin tas en datavokabulär och en informationsmodell fram.

![Till vänster specifikation A som den levereras, med en UML-modell som innehåller diagram och ontologi samt ett specifikationsdokument. Till höger samma specifikation efter konvertering vid skördning: en datavokabulär i RDFS och en informationsmodell i SHACL har lagts till. Båda pekar med dcterms:source tillbaka till UML-modellen.](img/konvertering-uml.svg)

### CSVW

CSVW (CSV on the Web) är en standard från W3C för att beskriva innehållet i CSV-filer, och passar när informationen redan finns i tabellform. En tabellbeskrivning enligt CSVW är en JSON-fil som beskriver kolumnerna i en tabell och vilka datatyper de har. Ur tabellbeskrivningen tas en datavokabulär och en informationsmodell fram.

![Till vänster specifikation A som den levereras, med en tabellbeskrivning enligt CSVW som beskriver kolumner och datatyper samt ett specifikationsdokument. Till höger samma specifikation efter konvertering vid skördning: en datavokabulär i RDFS och en informationsmodell i SHACL har lagts till. Båda pekar med dcterms:source tillbaka till tabellbeskrivningen.](img/konvertering-csvw.svg)

### LinkML

LinkML (Linked Data Modeling Language) är ett språk för datamodeller, med verktyg för att generera bland annat scheman och dokumentation från modellen. Ett LinkML-schema skrivs i YAML och beskriver klasser, deras egenskaper (slots) och uppräkningar av tillåtna värden (enums). Ur schemat tas en datavokabulär och en informationsmodell fram.

![Till vänster specifikation A som den levereras, med ett LinkML-schema i YAML med klasser, slots och enums samt ett specifikationsdokument. Till höger samma specifikation efter konvertering vid skördning: en datavokabulär i RDFS och en informationsmodell i SHACL har lagts till. Båda pekar med dcterms:source tillbaka till LinkML-schemat.](img/konvertering-linkml.svg)

## Inhämtning

När specifikationen finns i grundformatet läser dataportalen in innehållet i dess maskinläsbara resurser: klasser och egenskaper från datavokabulärer, begrepp från terminologier och informationsmodeller i SHACL. Delarna blir därmed sökbara och kan visas upp var för sig på dataportalen, inte bara som länkar till filer.

## Berikning

I det sista steget tar dataportalen reda på hur delarna hänger ihop. Utifrån vad som står i informationsmodellerna i SHACL avgörs vilka klasser, egenskaper och terminologier som används, och vilka specifikationer som introducerar dem. Det gör det möjligt att visa vilka specifikationer som bygger på vilka, och var en viss klass, egenskap eller terminologi återanvänds.
