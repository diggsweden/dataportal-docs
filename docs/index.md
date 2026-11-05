# Välkommen till dokumentation för Sveriges Dataportal

Den här dokumentationen ger vägledning i två delar. Dels hur information ska beskrivas, det vill säga hur datamängder, API:er, specifikationer och begrepp uttrycks som metadata för att kunna publiceras på Sveriges dataportal. Dels hur man använder de tjänster som stödjer arbetet, det centrala registret och den gemensamma editorn.
Tjänsterna och tillhörande dokumentation är under utveckling och uppdateras löpande.

## Dataportal.se

På [Sveriges dataportal](https://dataportal.se) kan du söka efter datamängder, specifikationer och begrepp. Informationen på dataportalen uppdateras nattligen genom att information skördas (samlas in) från olika källor. Läs mer om hur insamlingen går till under [Data & API:er](dcat/index.md).

## Frågor och svar

Diggs kundtjänst hanterar löpande frågor och svar. De allra vanligaste frågorna har enkla svar och finns besvarade och förklarade på sidan [Frågor och svar](faq.md).

## Centralt register

Det centrala registret finns på [admin.dataportal.se](https://admin.dataportal.se/) och riktar sig till de som levererar information till [dataportal.se](https://dataportal.se/). I det centrala registret loggar man in för sin organisation, ställer in vad som ska skördas, ser skördningsstatus för sin metadata och tar del av övergripande statistik. Skördningen sker i enlighet med metadataspecifikationen [DCAT-AP-SE](dcat/index.md).

Läs mer om:

1. [hur det centrala registret fungerar](registry/index.md)
2. [metadataspecifikationen DCAT-AP-SE](dcat/index.md)
3. [hur du får konto i det centrala registret](registry/konto.md)

## Gemensam editor

Den gemensamma editorn finns på [editera.dataportal.se](https://editera.dataportal.se/) och är till för organisationer som vill beskriva sin information utan att ha egna system för det. I den gemensamma editorn kan man hantera:

- en delad katalog med datamängder, dataserier och datatjänster,
- specifikationer,
- begrepp.

Begrepp hanteras alltid tillsammans i terminologier som kan innehålla allt från ett fåtal till tusentals begrepp, ibland organiserade i djupa hierarkier. Terminologier kan också skördas in från andra källor än den gemensamma editorn, om de registreras som datamängder enligt metadataspecifikationen [DCAT-AP-SE](dcat/index.md).

Allt som hanteras i den gemensamma editorn skördas automatiskt till dataportalen varje natt, tillsammans med det som skördas via det centrala registret.

Läs mer om hur den gemensamma editorn fungerar för:

1. [hantering av en delad katalog](catalog/index.md)
2. [hantering av specifikationer](specs/index.md)
3. [hantering av begrepp](concepts/index.md)

Läs mer om [hur du får konto i den gemensamma editorn](editera/konto.md).

## Testmiljöer (sandbox)

Både det centrala registret och den gemensamma editorn har en testmiljö, en så kallad sandbox, där man kan pröva sig fram utan att det påverkar den riktiga dataportalen:

- **Centralt register:** [sandbox.admin.dataportal.se](https://sandbox.admin.dataportal.se). För dataägare som ska leverera information till dataportal.se kan det vara nyttigt att testa sina skördningar innan man skördar på riktigt. Här kan man lägga till sin datakatalog och se resultatet på [www-sandbox.dataportal.se](https://www-sandbox.dataportal.se).
- **Gemensam editor:** [sandbox.editera.dataportal.se](https://sandbox.editera.dataportal.se). Här kan man öva på att beskriva en delad katalog, specifikationer och begrepp innan man gör det på riktigt.

Läs mer om [hur du får konto i det centrala registrets testmiljö](registry/konto.md#testmiljo).

## Tillgänglighetsredogörelse för denna webbplats

Denna webbplats har granskats och har en [tillgänglighetsredogörelse](accessibility/statement).
