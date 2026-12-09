# Välkommen till dokumentation för Sveriges Dataportal

Den här dokumentationen ger vägledning i två delar. Dels hur information ska beskrivas, det vill säga hur datamängder, API:er, specifikationer och begrepp uttrycks som metadata för att kunna publiceras på Sveriges dataportal. Dels hur man lämnar och redigerar metadata med hjälp av de stödjande tjänsterna på admin.dataportal.se och editera.dataportal.se.
Tjänsterna och tillhörande dokumentation är under utveckling och uppdateras löpande.

## Dataportal.se

På [Sveriges dataportal](https://dataportal.se) kan du söka efter datamängder, specifikationer och begrepp. Informationen på dataportalen uppdateras nattligen genom att information skördas (samlas in) från olika källor. Läs mer om hur insamlingen går till under [Data & API:er](dcat/index.md).

## Frågor och svar

Diggs kundtjänst hanterar löpande frågor och svar. De allra vanligaste frågorna har enkla svar och finns besvarade och förklarade på sidan [Frågor och svar](faq.md).

## Lämna metadata

När du ska lämna metadata till [dataportal.se](https://dataportal.se/) från din organisations egna system använder du [admin.dataportal.se](https://admin.dataportal.se/). Där loggar du in för din organisation, anger varifrån metadata ska skördas, ser skördningsstatus för din metadata och tar del av övergripande statistik. Skördningen sker i enlighet med metadataspecifikationen [DCAT-AP-SE](dcat/index.md).

Läs mer om:

1. [hur du lämnar metadata via admin.dataportal.se](registry/index.md)
2. [metadataspecifikationen DCAT-AP-SE](dcat/index.md)
3. [hur du får konto på admin.dataportal.se](registry/konto.md)

## Redigera metadata

När du ska redigera metadata utan att ha egna system för det använder du [editera.dataportal.se](https://editera.dataportal.se/). Där kan du hantera:

- en delad katalog med datamängder, datamängdsserier och datatjänster,
- specifikationer,
- begrepp.

Begrepp hanteras alltid tillsammans i terminologier som kan innehålla allt från ett fåtal till tusentals begrepp, ibland organiserade i djupa hierarkier. Terminologier kan också skördas in från andra källor än editera.dataportal.se, om de registreras som datamängder enligt metadataspecifikationen [DCAT-AP-SE](dcat/index.md).

När du har publicerat (gjort synligt) något på editera.dataportal.se skördas det automatiskt till dataportalen varje natt, tillsammans med det som skördas via admin.dataportal.se. Du behöver alltså inte registrera någon skördningskälla på admin.dataportal.se för det du redigerar på editera.dataportal.se.

Läs mer om hur du redigerar:

1. [en delad katalog](catalog/index.md)
2. [specifikationer](specs/index.md)
3. [begrepp](concepts/index.md)

Läs mer om [hur du får konto på editera.dataportal.se](editera/konto.md).

## Testmiljöer (sandbox)

Både admin.dataportal.se och editera.dataportal.se har en testmiljö, en så kallad sandbox, där man kan pröva sig fram utan att det påverkar den riktiga dataportalen:

- [sandbox.admin.dataportal.se](https://sandbox.admin.dataportal.se) – för dig som ska lämna metadata kan det vara nyttigt att testa skördningen innan du skördar på riktigt. Här kan du lägga till din datakatalog och se resultatet på [www-sandbox.dataportal.se](https://www-sandbox.dataportal.se).
- [sandbox.editera.dataportal.se](https://sandbox.editera.dataportal.se) – här kan du öva på att redigera en delad katalog, specifikationer och begrepp innan du gör det på riktigt.

Läs mer om [hur du får konto på sandbox.admin.dataportal.se](registry/konto.md#testmiljo).

## Tillgänglighetsredogörelse för denna webbplats

Denna webbplats har granskats och har en [tillgänglighetsredogörelse](accessibility/statement).
