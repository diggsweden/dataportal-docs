# Bakgrund


Kärt barn har många namn och vi ser att de ord vi använder för att fånga det vi nedan kallar begrepp och terminologier skiljer sig åt mellan personer, domäner och sektorer. I detta dokumentation kommer vi konsekvent och bara använda bara dessa två ord:

**Begrepp** - ett begrepp motsvarar något mer eller mindre abstrakt som vi eller maskiner kommunicerar kring. Ett begrepp bör ha en definition och en eller flera ord eller koder som används för att referera till det. T.ex. begreppet “Sambo” kan också refereras till som “Sammanboende” och eller kanske med en fyrsiffrig kod som används internt i olika system.

**Terminologi** - är en namngiven samling begrepp som har en gemensam tematik och förvaltas gemensamt. Snarlika och rena synonymer till terminologi inkluderar kodverk, taxonomier och vokabulärer.

## Behov av begrepp i allmänhet
Myndigheter konfronteras idag allt som oftast med behovet att stabilisera den terminologi de använder. Även om det finns stor variation mellan organisationer så finns gemensamma behov, listan nedan visar på några vanliga behov som dock är långt ifrån kompletta.

### Förtydliga kommunikation
För att man ska kunna kommunicera internt och externt behöver man ofta en terminologi som är fack-specifik. Det kan vara antingen nya begrepp eller en förtydling om hur vanliga begrepp används i en viss kontext eller en kombination av båda.

### Förtydliga variabler i statistik
Att ta fram statistik kräver stringens. Statistiska variabler/dimensioner som grundas i olika begrepp med tydliga definitioner ger både stabilitet över tid och förtydligar hur olika statistiska undersökningar kompletterar varandra.

### Systemintegrationer
Det vanliga scenariot är att en organisation har flera system som innehåller överlappande information. Systemintegrationer kan innefatta processer som spänner över flera system såväl som replikering av delar av data för att systemen ska fungera. I dessa lägen är det viktigt att datauttrycken är kompatibla, dvs att de information uttryckt i ett system kan förstås av ett annat. Pragmatiskt handlar det om olika kodlistor som bör synkroniseras och då kan central förvaltning av underliggande begrepp och dess koder medföra att onödigt arbete undviks och också minska risken för att inkompatibel data skapas.

### Interoperabilitet mellan organisationer
När kommunikation behöver etableras mellan organisationer, må det vara systemintegrationer eller människor som ska förstå varandras domäner, behövs tydliga begreppsdefinitioner. Kunskap som finns implicit i hur system är byggda / konfigurerade eller vad som tas för givet i vardaglig kommunikation inom en organisation görs med fördel explicit i form av begrepp.

## Behov av begrepp för öppna data
Det finns två huvudsakliga användningsområden för begrepp kring öppna data:
1. Beskriva en datamängd
2. Uttrycka data

### Beskriva en datamängd
Beskrivningar av datamängder sker idag med hjälp av DCAT-AP som innehåller ett 70 tal properties på olika nivåer. En av dessa properties motsvarar “tema” där man ska använda ett eller flera av 13 begrepp definierade av EU. Dessa kategorier är grova och infördes för att täcka ett behov från olika dataportaler för att ge en översiktlig ingång till datamängder. DCAT-AP föreskriver också att man kan använda begrepp från EuroVoc för mer detaljerad kategorisering. Den nuvarande rekommendationen i Sverige är under revidering och fler kategoriseringar kan upkomma, inklusive att medge domänspecifika kategorier. Utöver tema finns ett tiotal ytterligare terminologier som är rekommenderade i DCAT-AP, t.ex. uppdateringsfrekvens och organisationstyp. I dagsläget är det inte enkelt att hitta dessa terminologier. De finns refererade till i DCAT-AP specifikationen och naturligtvis inbyggda i den nuvarande lösningen för oppnadata.se för att gränssnittet ska fungera.

Att göra terminologier som behövs för att beskriva datamängder tillgängliga centralt, både nuvarande och framtida behov, både förenklar för implementatörer och för oppnadata.se att på ett kompetent sätt hantera information om datamängder.

Central terminologihantering öppnar upp för ett mer komplett sök och navigeringsstöd för datamängder. T.ex. finna datamängder som är kategoriserade med “sötvatten” från EuroVoc istället för den grova kategorin “Miljö” som används idag. Det är också sannolikt att det kommer sektorsspecifika behov, t.ex. när sjukvårdssektorn dyka upp på oppnadata.se med Socialstyrelsen i spetsen kanske de föredrar att använda den etablerade terminologin SNOMED-CT.

### Uttrycka data
Det finns en stark förväntan om att öppna data ska leda till mer mervärden i form av bland annat innovation då personer, ofta utan koppling till data producenter, kan vidareutnyttja data för nya syften. Vidareutnyttjande ska kunna ske på basis av metadata som tydliggör hur data får användas utan att en kontakt behöver tas för att få acceptans eller förtydliganden.

Utifrån detta perspektiv leder eventuella oklarheter i hur data ska tolkas snarare till showstoppers än startpunkter för dialog. Detta skiljer sig markant från när systemintegrationer och interoperabilitet mellan organisationer ska realiseras då det är en självklar del av processen att avsätta personal som kan föra dialogen och göra anpassningar till system och data för att få det att fungera. Detta innebär att öppna data har större krav på sig att vara tydlig än annan data. 

De flesta datamängder uttrycks med hjälp av datastrukturer som innehåller förbestämda koder, vad dessa koder betyder kräver oftast förklaringar. Dessa förklaringar introducerar i praktiken olika begrepp som refereras via dessa koder. För små mängder koder väljer dataleverantörer ofta att beskriva dem i teknisk dokumentation som tillhandahålls i anslutning till datamängden. Det föredragna sättet är dock att erbjuda maskinläsbara format för begreppen separat snarare än att uttrycka begreppen i textuell form som en del av en större dokumentation. Goda exempel på terminologier som används av aktörer inom öppna data är SNI koder från SCB och AID koder från SKL.

Vi är övertygade om att en enhetlig strategi för begreppsförvaltning i samband med öppna data leder till flera positiva effekter:
1. Tydlighet och enkelhet för den som ska vidareutnyttja öppna data.
2. Tydlighet för den som ska jobba med att publicera öppna data, det ska finnas en process att följa kring hur man publicerar terminologier som används i öppna data.
3. Ökad återanvändning av samma begrepp mellan olika datamängder leder till ökad interoperabilitet, dvs möjlighet att kombinera datamängder ökar.
4. Förbättrad stöd för olika sektorer och bättre sök och navigeringsmöjligheter.
