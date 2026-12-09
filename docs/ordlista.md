# Ordlista

Här förklaras de begrepp som används i dokumentationen och på Sveriges dataportal.

**admin.dataportal.se** – tjänsten du använder när du ska [lämna metadata](#lamna-metadata). Här registreras [organisationer](#organisation) och deras [skördningskällor](#skordningskalla), och här följer man upp resultatet av skördningen, till exempel med statusrapporter och länkkontroll. Läs mer under [Lämna metadata](registry/index.md).
{: #admin }

**Begrepp** – något som människor eller maskiner kommunicerar kring, med en definition av vad det betyder och en eller flera termer eller koder som används för att referera till det. Begrepp ingår alltid i en [terminologi](#terminologi). Läs mer i [Översikt begrepp och terminologier](concepts/background.md).
{: #begrepp }

**Datakatalog** – en organisations samling av beskrivningar av [datamängder](#datamangd), [datamängdsserier](#datamangdsserie) och [datatjänster](#datatjanst). En datakatalog kan hanteras i organisationens eget system eller som en [delad katalog](#delad-katalog) på editera.dataportal.se.
{: #datakatalog }

**Datamängd** – en samling data som publiceras och beskrivs som en helhet, till exempel ett register eller en statistiktabell.
{: #datamangd }

**Dataportalen** – [Sveriges dataportal](https://dataportal.se), där man söker efter data och API:er, specifikationer, datastrukturer och organisationer. Informationen samlas in från många olika källor genom [skördning](#skordning).
{: #dataportalen }

**Datamängdsserie** – en grupp [datamängder](#datamangd) som hör ihop, till exempel samma statistik publicerad år för år.
{: #datamangdsserie }

**Datastrukturer** – samlingsnamn på dataportalen för [begrepp](#begrepp), [klasser](#klass) och [egenskaper](#egenskap), samt de [datavokabulärer](#datavokabular) och [terminologier](#terminologi) som binder samman dem. De beskriver vad data betyder och hur den är uppbyggd, och är återanvändbara byggstenar i olika [specifikationer](#specifikation). Klasser och egenskaper återanvänds var för sig, medan begrepp oftast återanvänds som hela terminologier. Läs mer under [Datastrukturer](structs/index.md).
{: #datastrukturer }

**Datatjänst** – ett API eller en annan tjänst som ger maskinell åtkomst till data.
{: #datatjanst }

**Datavokabulär** – en samling [klasser](#klass) och [egenskaper](#egenskap) som hör ihop och används för att beskriva data inom ett visst område. En datavokabulär gör för klasser och egenskaper det som en [terminologi](#terminologi) gör för begrepp.
{: #datavokabular }

**DCAT-AP-SE** – den svenska metadataspecifikationen som beskriver hur [datakataloger](#datakatalog) ska uttryckas för att kunna skördas till dataportalen. Läs mer under [Data & API:er](dcat/index.md).
{: #dcat-ap-se }

**Delad katalog** – en [datakatalog](#datakatalog) som en organisation hanterar på [editera.dataportal.se](#editera) i stället för i ett eget system. Läs mer under [Delad katalog](catalog/index.md).
{: #delad-katalog }

**Distribution** – en tillgänglig form av en [datamängd](#datamangd), till exempel en nedladdningsbar fil eller en åtkomst via en [datatjänst](#datatjanst). En datamängd kan ha flera distributioner, till exempel i olika format.
{: #distribution }

**editera.dataportal.se** – tjänsten du använder när du ska [redigera metadata](#redigera-metadata) utan att ha egna system för det. Här hanterar man en [delad katalog](#delad-katalog), [specifikationer](#specifikation) och [begrepp](#begrepp). Det som publiceras (görs synligt) här skördas automatiskt till dataportalen, utan att någon [skördningskälla](#skordningskalla) behöver registreras på [admin.dataportal.se](#admin). Läs mer under [Redigera metadata](editera/index.md).
{: #editera }

**Egenskap** – en uppgift som kan anges för en [klass](#klass), till exempel *födelsedatum* för en person.
{: #egenskap }

**Interoperabel basspecifikation** – en [specifikation](#specifikation) som tillhandahåller byggstenar i form av [datavokabulärer](#datavokabular) eller [terminologier](#terminologi). Kallas ofta bara basspecifikation. En basspecifikation säger inte ensam hur ett visst slags data ska se ut, utan används av [interoperabla profilspecifikationer](#interoperabel-profilspecifikation). Läs mer under [Specifikationer som byggstenar](specs/relationer.md#specifikationer-som-byggstenar).
{: #interoperabel-basspecifikation }

**Interoperabel profilspecifikation** – en [specifikation](#specifikation) som väljer ut och kombinerar delar från en eller flera [interoperabla basspecifikationer](#interoperabel-basspecifikation) och anger hur de ska användas för att beskriva ett visst slags data. Kallas ofta bara profilspecifikation. Det är oftast en profilspecifikation som en [datamängd](#datamangd) anger att den följer. Läs mer under [Specifikationer som byggstenar](specs/relationer.md#specifikationer-som-byggstenar).
{: #interoperabel-profilspecifikation }

**Klass** – en typ av sak som data beskriver, till exempel *Person* eller *Fastighet*.
{: #klass }

**Lämna metadata** – att göra en organisations [metadata](#metadata) tillgänglig för [skördning](#skordning) till dataportalen från organisationens egna system. Det görs genom att ange en eller flera [skördningskällor](#skordningskalla) på [admin.dataportal.se](#admin).
{: #lamna-metadata }

**Metadata** – beskrivningar av data, till exempel titel, beskrivning, utgivare och licens. Det är metadata, inte själva datan, som samlas in till dataportalen.
{: #metadata }

**Organisation** – en myndighet eller annan aktör som publicerar information på dataportalen. Organisationer loggar in på [admin.dataportal.se](#admin) och [editera.dataportal.se](#editera) med ett användarkonto. Läs mer om användarkonton på [admin.dataportal.se](registry/konto.md) och på [editera.dataportal.se](editera/konto.md). Hur en organisation identifieras och anges som utgivare beskrivs under [Organisationer](orgs/index.md).
{: #organisation }

**Redigera metadata** – att beskriva en organisations [metadata](#metadata) direkt på [editera.dataportal.se](#editera) i stället för i egna system. Det som publiceras (görs synligt) där skördas automatiskt till dataportalen.
{: #redigera-metadata }

**Sandbox** – en testmiljö där man kan pröva sig fram utan att det påverkar den riktiga dataportalen. Både [admin.dataportal.se](#admin) och [editera.dataportal.se](#editera) har en sandbox, på [sandbox.admin.dataportal.se](https://sandbox.admin.dataportal.se) respektive [sandbox.editera.dataportal.se](https://sandbox.editera.dataportal.se). Resultatet av skördningar i sandbox.admin.dataportal.se visas på [www-sandbox.dataportal.se](https://www-sandbox.dataportal.se).
{: #sandbox }

**Skördning** – den automatiska insamlingen av [metadata](#metadata) från organisationernas [skördningskällor](#skordningskalla) till dataportalen. Skördningen sker nattligen.
{: #skordning }

**Skördningskälla** – en adress där en [datakatalog](#datakatalog) eller annan metadata kan hämtas vid [skördning](#skordning). En organisation kan ha flera skördningskällor.
{: #skordningskalla }

**Specifikation** – ett eller flera dokument som tekniskt beskriver hur data ska uttryckas och förstås, oftast i form av en informationsmodell. Läs mer under [Specifikationer](specs/index.md).
{: #specifikation }

**Terminologi** – en samling [begrepp](#begrepp) som hör ihop, från ett fåtal till tusentals, ibland ordnade i hierarkier. Begrepp återanvänds oftast genom att hela terminologin återanvänds. I datauttryck motsvarar en terminologi ofta en värdelista eller en klassificering.
{: #terminologi }

**URI** – en global identifierare i form av en webbadress, till exempel `https://exempel.se/vok/Laddstation`. URI:er används för att peka ut datamängder, specifikationer, begrepp, klasser och egenskaper. En URI bör vara beständig och gå att slå upp. Läs mer i [Identifierare och uppslag](uppslag.md) och i [Profil för beständiga identifierare](https://www.dataportal.se/profil-for-bestandiga-identifierare).
{: #uri }
