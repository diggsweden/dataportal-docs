# Ordlista

Här förklaras de begrepp som används i dokumentationen och på Sveriges dataportal.

**Begrepp** – en definierad term med en förklaring av vad den betyder. Begrepp ingår alltid i en [terminologi](#terminologi). Läs mer under [Begrepp](concepts/index.md).
{: #begrepp }

**Centralt register** – tjänsten på [admin.dataportal.se](https://admin.dataportal.se) där [organisationer](#organisation) och deras [skördningskällor](#skordningskalla) registreras. Här loggar en organisation in för att ange vad som ska skördas till dataportalen och för att följa upp resultatet av skördningen, till exempel med statusrapporter och länkkontroll. Läs mer under [Centralt register](registry/index.md).
{: #centralt-register }

**Datakatalog** – en organisations samling av beskrivningar av [datamängder](#datamangd), [dataserier](#dataserie) och [datatjänster](#datatjanst). En datakatalog kan hanteras i organisationens eget system eller som en [delad katalog](#delad-katalog) i den gemensamma editorn.
{: #datakatalog }

**Datamängd** – en samling data som publiceras och beskrivs som en helhet, till exempel ett register eller en statistiktabell.
{: #datamangd }

**Dataportalen** – [Sveriges dataportal](https://dataportal.se), där man söker efter data och API:er, specifikationer, datastrukturer och organisationer. Informationen samlas in från många olika källor genom [skördning](#skordning).
{: #dataportalen }

**Dataserie** – en grupp [datamängder](#datamangd) som hör ihop, till exempel samma statistik publicerad år för år.
{: #dataserie }

**Datastrukturer** – samlingsnamn på dataportalen för [begrepp](#begrepp), [klasser](#klass) och [egenskaper](#egenskap), samt de [datavokabulärer](#datavokabular) och [terminologier](#terminologi) som binder samman dem. De beskriver vad data betyder och hur den är uppbyggd, och är återanvändbara byggstenar i olika [specifikationer](#specifikation). Klasser och egenskaper återanvänds var för sig, medan begrepp oftast återanvänds som hela terminologier. Läs mer under [Datastrukturer](structs/index.md).
{: #datastrukturer }

**Datatjänst** – ett API eller en annan tjänst som ger maskinell åtkomst till data.
{: #datatjanst }

**Datavokabulär** – en samling [klasser](#klass) och [egenskaper](#egenskap) som hör ihop och används för att beskriva data inom ett visst område. En datavokabulär gör för klasser och egenskaper det som en [terminologi](#terminologi) gör för begrepp.
{: #datavokabular }

**DCAT-AP-SE** – den svenska metadataspecifikationen som beskriver hur [datakataloger](#datakatalog) ska uttryckas för att kunna skördas till dataportalen. Läs mer under [Data & API:er](dcat/index.md).
{: #dcat-ap-se }

**Delad katalog** – en [datakatalog](#datakatalog) som en organisation hanterar i den [gemensamma editorn](#gemensam-editor) i stället för i ett eget system. Läs mer under [Delad katalog](catalog/index.md).
{: #delad-katalog }

**Distribution** – en tillgänglig form av en [datamängd](#datamangd), till exempel en nedladdningsbar fil eller en åtkomst via en [datatjänst](#datatjanst). En datamängd kan ha flera distributioner, till exempel i olika format.
{: #distribution }

**Egenskap** – en uppgift som kan anges för en [klass](#klass), till exempel *födelsedatum* för en person.
{: #egenskap }

**Gemensam editor** – tjänsten på [editera.dataportal.se](https://editera.dataportal.se) där organisationer som saknar egna system kan beskriva sin information. I den gemensamma editorn hanterar man en [delad katalog](#delad-katalog), [specifikationer](#specifikation) och [begrepp](#begrepp). Det som beskrivs här skördas automatiskt till dataportalen. Läs mer under [Gemensam editor](editera/index.md).
{: #gemensam-editor }

**Klass** – en typ av sak som data beskriver, till exempel *Person* eller *Fastighet*.
{: #klass }

**Metadata** – beskrivningar av data, till exempel titel, beskrivning, utgivare och licens. Det är metadata, inte själva datan, som samlas in till dataportalen.
{: #metadata }

**Organisation** – en myndighet eller annan aktör som publicerar information på dataportalen. Organisationer loggar in i det [centrala registret](#centralt-register) och den [gemensamma editorn](#gemensam-editor) med ett användarkonto. Läs mer om användarkonton i [det centrala registret](registry/konto.md) och i [den gemensamma editorn](editera/konto.md).
{: #organisation }

**Sandbox** – en testmiljö där man kan pröva sig fram utan att det påverkar den riktiga dataportalen. Både det [centrala registret](#centralt-register) och den [gemensamma editorn](#gemensam-editor) har en sandbox, på [sandbox.admin.dataportal.se](https://sandbox.admin.dataportal.se) respektive [sandbox.editera.dataportal.se](https://sandbox.editera.dataportal.se). Resultatet av skördningar i det centrala registrets sandbox visas på [www-sandbox.dataportal.se](https://www-sandbox.dataportal.se).
{: #sandbox }

**Skördning** – den automatiska insamlingen av [metadata](#metadata) från organisationernas [skördningskällor](#skordningskalla) till dataportalen. Skördningen sker nattligen.
{: #skordning }

**Skördningskälla** – en adress där en [datakatalog](#datakatalog) eller annan metadata kan hämtas vid [skördning](#skordning). En organisation kan ha flera skördningskällor.
{: #skordningskalla }

**Specifikation** – ett eller flera dokument som tekniskt beskriver hur data ska uttryckas och förstås, oftast i form av en informationsmodell. Läs mer under [Specifikationer](specs/index.md).
{: #specifikation }

**Terminologi** – en samling [begrepp](#begrepp) som hör ihop, från ett fåtal till tusentals, ibland ordnade i hierarkier. Begrepp återanvänds oftast genom att hela terminologin återanvänds. I datauttryck motsvarar en terminologi ofta en värdelista eller en klassificering.
{: #terminologi }
