# Nyttan med specifikationer

## Varför dataportalen samlar specifikationer

Sveriges dataportal samlar beskrivningar av specifikationer i en gemensam förteckning. Syftet är att:

1. främja vidareutnyttjande av data och API:er,
2. ge andra aktörer vägledning om hur de kan publicera liknande data,
3. bidra till ökad enhetlighet i publicerad data och interoperabilitet mellan datamängder.

## Fördelar för publicering och användning av data

### Ett konkret stöd för den som ska publicera

En utmaning för den som ska börja publicera data är att veta var man ska börja. Genom att söka upp öppna specifikationer som andra redan använt för att publicera sin data blir det konkret nog att lägga upp en plan för vilka datamängder man ska börja med. Det är särskilt värdefullt för datamängder som många aktörer var för sig ska publicera.

### Effektivare användning av data

Om det finns en specifikation inom ett område kan användare av data enklare bygga egna lösningar utifrån den. De kan också samla in data, eller anropa API:er direkt, utan att behöva göra komplicerade konverteringar.

När det saknas gemensamma specifikationer inom ett område behöver användarna sätta sig in i en ny informationsmodell för varje datamängd. De behöver dessutom både skriva och underhålla kod för varje datamängd för att konvertera till ett gemensamt uttryck.

## Fördelar i systemutveckling

Specifikationer är också en viktig del i många faser av systemutveckling. Här är några vanliga situationer där man har nytta av en specifikation.

### Val av system

Ett system som uppfyller en specifikation är lättare att utvärdera av flera skäl. För det första innebär en specifikation en viss stabilitet, eftersom specifikationer inte ändras lika ofta som system. För det andra kan den som utvärderar läsa på om specifikationen och därmed förstå flera möjliga system på en gång. För det tredje går det att testa systemet tekniskt på ett enklare sätt, ibland med befintliga tester.

Det starkaste argumentet är kanske att det blir möjligt att byta system i ett senare skede. Specifikationer skrivs nämligen oberoende av system, till skillnad från systemdokumentation.

### Kravställning och verifiering

Vid kravställning är det viktigt att vara tydlig med hur lösningen ska realiseras för att undvika missförstånd. Att utgå från en befintlig specifikation ger stora fördelar, eftersom någon annan redan har gjort misstagen och samlat erfarenheterna. Det måste förstås vägas mot risken att specifikationen inte stämmer tillräckligt väl med de egna behoven.

En kravställning i form av en specifikation har också oftast en detaljnivå som underlättar verifiering i slutet av ett utvecklingsprojekt. Det ger en trygghet för alla inblandade under hela projektet.

### Utveckling

En kravställning som bygger på befintliga specifikationer gör att utvecklingen kan gå smidigare. Risken att något har missats minskar, och det finns ofta erfarenheter från andra utvecklare att luta sig mot. Det minskar risken för oväntade avbrott på grund av sådant som inte var tillräckligt definierat.

### Dokumentation

System som bygger på befintliga specifikationer behöver mindre egen dokumentation, eftersom en del redan finns. Att skriva tydlig dokumentation i nivå med en specifikation innebär dessutom att man tänker igenom sina designval en gång till. Är en design svår att förklara väljer man ofta att göra om den så att den blir enklare, och då blir den nästan alltid både bättre och lättare att underhålla.

### Utbildning

En utvecklare som är ny för ett system behöver alltid tid att lära sig det. Om en del av den tiden går till att lära sig en specifikation är det en bättre investering, både för personen och för arbetsgivaren, eftersom kunskapen kan användas i fler sammanhang. Det är samma princip som när man hellre lär ut principerna för ordbehandling än hur ett visst program fungerar.

### Systemintegration

I bästa fall kan system integreras med varandra direkt, eftersom de redan implementerar samma specifikationer. Annars kan det finnas bibliotek från tredje part som översätter mellan informationsmodeller i olika specifikationer.
