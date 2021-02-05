# Välkommen till dokumentation för Sveriges Dataportal

På [Sveriges dataportal](https://dataportal.se) kan du söka efter datamängder, specifikationer och begrepp. 

Nedan följer en övergripande beskrivning som en introduktion till de olika tjänsterna på dataportalen. 
För fördjupad information om hur du publicerar dina data och api:er, dina begrepp och specifikationer till dataportal.se läser du mer om respektive tjänst i toppmenyn. 

## Data och api:er
Sveriges dataportal tillhandahåller den nationella katalogen för data och API:er i Sverige. Här kan användare söka och utforska data och API:er som har publicerats av hundratals organisationer. 

För att göra dina data och API:er sökbara på Sveriges dataportal publicerar du metadata i en maskinläsbar fil enligt en gemensam specifikation. Filen publiceras på en stabil webbadress hos er, som ni sedan registrerar på Sveriges dataportal. Sveriges dataportal inhämtar sedan automatiskt er metadata och synliggör den på dataportalen. Notera att det är inte möjligt att skriva in metadata om data och API:er direkt till dataportalen. Ni som tillhandahållande organisation av metadata till Sveriges dataportal ansvarar själva för att beskriva er metadata på ett bra sätt och att detta underhålls över tid.

Det finns inga systemkrav för att publicera metadata, men många organisationer använder i praktiken ett verktygsstöd för att skapa, publicera och förvalta metadata i syfte för att undvika manuell hantering och behov av teknisk kompetens. Vissa använder katalogiseringstjänster och exporterar automatiskt ut metadata från existerande system. Det kräver teknisk kompetens att ta fram och underhåller metadata utan verktygsstöd. Verktygstöd finns både kommersiellt och nedladdningsbara som öppen källkod. 

Sveriges dataportal erbjuder stödjande tjänster för att kontrollera, testa och underhålla er metadata innan och under er publicering. Förutom en testmiljö med en verktygslåda kan du som tillhandahållande aktör kontrollera er metadata, se statistik och prenumerera på notifieringar. 

Läs mer om hur du gör data och api:er sökbara (länkat)

## Specifikationer
På Sveriges dataportal kan användare söka efter öppna specifikationer för hur data ska uttryckas och förstås. Specifikationer är i huvudsak framtagna för att läsas av människor, inte maskiner. Utöver informationsmodellen kan den beskriva bakgrund och motiveringar, till exempel i form av användarfall / scenarier. Detta för att hjälpa den tekniska läsaren att förstå intentionen bakom de val som gjorts. I specifikationen kan det finnas relaterade resurser som scheman, profiler och ontologier. Den typen av resurser är oftast ämnade för maskinell bearbetning. Andra resurser kan vara terminologier, kodexempel, mappningar eller valideringstjänster. 

Det finns flera fördelar med att publicera information om öppna specifikationer till Sveriges dataportal. Målsättningen är att det skapas en nationell katalog över tillgängliga specifikationer med syftet att främja vidareutnyttjande av data och API:er samt bidra till ökad enhetlighet och interoperabilitet i publicerad data.

Läs mer om hur du gör specifikationer sökbara (länkat)

## Begrepp
Det finns flera behov i allmänhet av att stabilisera termer och begrepp. I samband med publicering av data förbättrar stabila och maskinläsbara terminologier möjligheterna att bearbeta, förstå och kombinera data. 

Sveriges dataportal låter dig ladda upp, förvalta och publicera begrepp öppet och gör det möjligt för andra att hänvisa till samma definitioner. Begreppen samlas och publiceras i terminologier. Att publicera begrepp skapar möjligheter att andra också kan återanvända det vilket på sikt främjar en ökad interoperabilitet. 

Läs mer om hur du gör begrepp sökbara (länkat)

## Relationer sinsemellan
I metadata för data och api:er kan du referera till den specifikation som er data följer. Specifikationen kan i sin tur pekar ut vilka begrepp och terminologier som används. 





## OBS nedan info läggs / inkluderas någon annanstans



## Dataportal.se

På [Sveriges dataportal](https://dataportal.se) kan du söka efter datamängder, specifikationer och begrepp. Informationen på dataportalen uppdateras nattligen genom att information skördas (samlas in) från olika källor. Läs mer om hur insamlingen går till under [metadata](dcat/index.md).

## Registrera.oppnadata.se
"Registrera" är en tjänst som riktar sig till de som levererar information till dataportal.se. På Registrera kan man logga in för sin organisation, ställa in vad som ska skördas, se skördningsstatus för sin metadata och övergripande statistik. Skördningen sker i enlighet med metadataspecifikationen [DCAT-AP-SE](dcat/index.md).

Läs mer om:

1. [hur registrera fungerar](registry)
2. [metadataspecifikationen DCAT-AP-SE](dcat)

Notera att registrera.oppnadata.se snart kommer flytta till registrera.dataportal.se.

## Editera.dataportal.se

Editera är en tjänst som erbjuder en central lösning för att hantera specifikationer och begrepp. Begrepp hanteras alltid tillsammans i terminologier som kan innehålla allt från ett fåtal till tusentals begrepp, ibland organiserade i djupa hierarkier. Terminologier 
 kan också skördas in från andra källor än Editera ifall de registreras som datamängder enligt metadataspecifikationen [DCAT-AP-SE](dcat/index.md). Specifikationer och begrepp som hanteras på editera skördas automatiskt in till registrera tillsammans med datamängder och övriga terminologier nattligen.

Läs mer om hur Editera fungerar för:

1. [hantering av specifikationer](specifications/index.md)
2. [hantering av begrepp](concepts/index.md)

Läs mer om hur du får konto på editera.

## Sandbox.dataportal.se och registrera.sandbox.dataportal.se
För dataägare som ska leverera information till dataportal.se kan det vara nyttigt att först kunna testa sina skördningar innan man skördar på riktigt. För det syftet kan man lägga till sin datakatalog på [registrera.sandbox.dataportal.se](https://registrera.sandbox.dataportal.se) och se resultatet på [www-sandbox.dataportal.se](https://www-sandbox.dataportal.se).
