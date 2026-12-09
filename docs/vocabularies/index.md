# Översikt datavokabulärer

När man tar fram en informationsmodell behöver man byggstenar att bygga den av. Byggstenarna ser olika ut i olika formalismer, till exempel UML, JSON Schema eller RDF, men en genomgående princip är att man arbetar med [klasser](../ordlista.md#klass) (typer) och deras [egenskaper](../ordlista.md#egenskap). Till det kommer fasta värdemängder, som uttrycks med [begrepp i terminologier](../concepts/background.md).

En [datavokabulär](../ordlista.md#datavokabular) är en samling klasser och egenskaper som hör ihop. Den gör för klasser och egenskaper det som en terminologi gör för begrepp. Klasser och egenskaper ges en egen identitet i form av en URI och definieras med RDFS, se [Uttrycka klasser och egenskaper i RDFS](rdfs.md).

## Hur klasser och egenskaper bör definieras

### Egenskaper är självständiga

Till skillnad från i ett UML-klassdiagram hör egenskaper inte till klasserna. En egenskap har en egen identitet, oberoende av klasserna. Ibland väljer man ändå att begränsa i vilka sammanhang en egenskap är tänkt att användas, med `rdfs:domain`, och vilka värden den förväntas ta, med `rdfs:range`. Men egenskapen tillhör inte en viss klass, och samma egenskap kan därför användas i flera klasser och i flera specifikationer.

### Håll klasser och egenskaper generella

Eftersom klasser och egenskaper är byggstenar bör de hållas så generella att de kan återanvändas i flera sammanhang. Det gäller framför allt egenskaperna. Fundera på om en egenskap verkligen måste knytas hårt till specifika klasser med `rdfs:domain` och `rdfs:range`, eller om den kan vara användbar i fler sammanhang.

Ett tydligt exempel är [Dublin Core](https://www.dublincore.org/specifications/dublin-core/dcmi-terms/), som har introducerat många egenskaper med stort värde i många sammanhang. Egenskaperna `dcterms:modified` (senast ändrad) och `dcterms:publisher` (utgivare) kan till exempel användas både på datamängder och på dokument, eftersom de inte är knutna till någon viss klass.

Var en egenskap ska användas anges i stället i en applikationsprofil. Att `dcterms:publisher` och `dcterms:modified` ska användas för att beskriva en datamängd, `dcat:Dataset`, framgår av applikationsprofilen [DCAT-AP](https://docs.dataportal.se/dcat/sv/). Det står varken i definitionen av klassen i datavokabulären DCAT eller i definitionerna av egenskaperna i Dublin Core.

## Slå upp klasser och egenskaper

Som alla URI:er bör klassernas och egenskapernas URI:er vara beständiga och gå att slå upp, se [Identifierare och uppslag](../uppslag.md). Den maskinläsbara representationen uttrycks i RDFS, se [Uttrycka klasser och egenskaper i RDFS](rdfs.md).
