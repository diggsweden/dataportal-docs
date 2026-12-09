# Ange utgivare

Datakataloger, datamängder, datatjänster, specifikationer och terminologier pekar alla ut en utgivare med egenskapen `dcterms:publisher`. Utgivaren är den organisation som ansvarar för att publicera, och den avgör vilken [organisationssida](index.md) något hamnar på.

Utgivaren beskrivs som en aktör, `foaf:Agent`, med organisationens [identifierare](identifierare.md), ett namn och gärna en typ:

```turtle
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix dcat:    <http://www.w3.org/ns/dcat#> .
@prefix foaf:    <http://xmlns.com/foaf/0.1/> .

<http://dataportal.se/organisation/SE2021006883> a foaf:Agent ;
    foaf:name "Myndigheten för digital förvaltning"@sv ;
    dcterms:type <http://purl.org/adms/publishertype/NationalAuthority> .

<https://exempel.se/datamangd/1> a dcat:Dataset ;
    dcterms:publisher <http://dataportal.se/organisation/SE2021006883> .
```

Vilka uppgifter som krävs för en utgivare framgår av respektive metadataspecifikation, till exempel [DCAT-AP-SE](https://docs.dataportal.se/dcat/sv/#foaf:Agent) för datakataloger och [PROF-SE](https://docs.dataportal.se/prof/sv/) för specifikationer.

## Använd samma utgivare överallt

Ange samma utgivare, med samma identifierare, i allt organisationen publicerar. Det gäller både datamängder, datamängdsserier, specifikationer och terminologier, och oavsett om de skördas från en egen skördningskälla eller publiceras på [editera.dataportal.se](../editera/index.md).

Ta hjälp av er IT-avdelning om ni har en egen plattform, eller av er leverantör om er katalog är upphandlad.

## Undvik flera utgivare för samma organisation

Det går att ha flera olika utgivare i samma katalog, till exempel för olika avdelningar eller förvaltningar inom en större organisation. Det som är möjligt är dock inte alltid eftersträvansvärt. Många olika utgivare gör det svårare för den som vill använda datan att hitta rätt.

Tänk därför utifrån användarens perspektiv snarare än utifrån var datan administrativt hör hemma inom organisationen. Om det är viktigt att visa att en viss avdelning eller förvaltning står bakom en datamängd finns det andra egenskaper för det, till exempel upphovsman (`dcterms:creator`). Läs mer under [Andra aktörsroller i DCAT-AP-SE](https://docs.dataportal.se/dcat/sv/#dcat_Dataset-dcterms_creator).

## Beskriv utgivaren en gång

Beskriv utgivaren en enda gång och peka ut den från allt som den ger ut. Den som beskrivs flera gånger får lätt en aning olika namn, till exempel "SKR - Sveriges Kommuner och Regioner" och "Sveriges Kommuner och Regioner". Det går inte att säkert avgöra automatiskt att två sådana namn betyder samma organisation.

Resultatet blir dubbletter på dataportalen och sämre möjligheter att söka fram det organisationen publicerar.

## Ingen separat utgivare för katalogen

Av samma skäl bör katalogen inte ha en egen, separat utgivare. Det kan verka rimligt att skilja katalogens utgivare från datamängdernas, men eftersom DCAT-AP anger exakt samma konstruktion för båda är de svåra att hålla isär.

## Håll isär kontakter och utgivare

Kontaktuppgifter (`dcat:contactPoint`) och utgivare uttrycks på olika sätt i RDF och behandlas olika av dataportalen, även om betydelsen ligger nära. Använd därför aldrig samma identifierare för en kontaktuppgift som för en utgivare.

## Om organisationen ändå visas flera gånger

Om organisationen visas flera gånger på dataportalen, kontrollera först att allt ni själva publicerar anger samma identifierare för utgivaren.

Om ni redan gör det kan det vara en annan aktör som använder en felaktig identifierare för er organisation, till exempel en portal som skördar en del av era datamängder. Kontakta då den aktören och be dem använda er identifierare.
