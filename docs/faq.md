# Vanliga frågor och svar

Här kan du hitta svar på vanliga frågor som kommer till Diggs kundtjänst gällande de olika problem som kan uppstå.

**Observera: Digg erbjuder aldrig support för att hjälpa rätta till fel som orsakats av leverantörer eller egna lösningar. Däremot är felrapporter alltid välkomna. Kontakta då Diggs kundtjänst via [e-post](mailto:info@digg.se).**

## "Jag kan inte logga in"

När en inloggning inte fungerar så använder verksamhetens personer fel lösenord på respektive system till exempel [Admin](https://admin.dataportal.se/), [Editera](https://editera.dataportal.se/), eller [Sandbox Admin](https://sandbox.admin.dataportal.se/). Gör då **endast 1 lösenordsåterställning** och låt behövd tid gå - gör inte flera lösenordsåterställningar. Bekräfta via länk i mejl och logga in med rätt lösenord. Vid problem, aktivera visning av lösenordet och kopiera det till ett textdokument som du sedan kopierar det från och klistrar in vid inloggning. Detta för att undvika stavfel och fel med skift-tangenter med mera. Felmeddelandet när du eller ditt e-postsystem redan klickat på länken ser ut som i bilden nedan.

![Skärmdump ogiltig bekräftelselänk](img/ogiltig-bekraftelse-lank.png)

## "När jag skapar konto så står det att länken har gått ut"

Detta problem förekommer ofta med e-postsystemet Microsoft Outlook där leverantörens lösning klickar på alla länkar i mejl för att skanna efter phishing-försök och virus. Det innebär att den också klickar på länken för bekräftelse av lösenordsåterställning per automatik. Detta görs även om mejlet för att aktivera ändring av lösenord hamnar i Spam eller Inkorg. 

## "Vår organisation syns som flera stycken av samma organisation - hur gör vi för att rätta till detta?"

Det här behöver du rätta till i din metadatakatalog och ange rätt identifierare i varje del ni pekar på er organisation. Ta hjälp av de ansvariga i din organisation eller din systemleverantör som tagit fram er lösning. Ni behöver rätta den felaktiga utgivarens identifierare, det vill säga dubblettens identifierare. Ange samma korrekta identifierare som den korrekta utgivaren. Om det inte är ni själva som har korrekt identifierare men att någon annan använder fel identifierare för er som organisation så behöver ni kontakta denna aktör och så behöver de rätta till detta enligt instruktioner nedan.

### Exempel på hur dubbletter kan uppstå

Om Myndigheten för digital förvaltning i vissa fall anger "Digg" och i andra fall "Myndigheten för digital förvaltning" som utgivare, kommer det att se ut som om två olika organisationer finns representerade – trots att det i själva verket är samma organisation. 

### Gör så här för att undvika dubbletter

För att säkerställa att det som tillgängliggörs från din organisation visas korrekt på Sveriges dataportal, i den nya organisationsvyn, behöver du ange en och samma utgivare när du publicerar metadata. Det innebär att din organisation behöver använda samma organisationsnummer, oavsett om ni delar med er av datamängder, datamängdsserier, specifikationer eller begreppsterminologier.

Din organisations identifierare behöver anges enligt följande format:
http://dataportal.se/organisation/SE<organisationsnummer> där organisationsnumret motsvarar det som finns i SCB:s och Bolagsverkets register.

Exempel: För Myndigheten för digital förvaltning (Digg) ser organisationsidentifieraren ut som följer: [https://dataportal.se/organisation/SE2021006883](https://dataportal.se/organisation/SE2021006883).

Mer information om hur du anger identifierare för utgivare finns att läsa på [Skördningsspecifikation - Dokumentation - Utgivande organisation](https://docs.dataportal.se/dcat/docs/harvesting/#utgivande-organisation).

### När det finns behov av att använda flera utgivare för samma organisation

Om du och din organisation har behov av att informera om att en specifik avdelning eller förvaltning delar med sig av datamängder finns det andra fält för att informera om det. Läs mer på [DCAT-AP-SE version 3.0.1 - Andra aktörsroller](https://docs.dataportal.se/dcat/sv/#dcat_Dataset-dcterms_creator).

Det här löstes i samband med nyheten på [dataportal.se](https://www.dataportal.se/nyheter/dataproducenter-kan-behova-se-over-sin-metadata-for-organisationssidorna ).

## "Varför ser vi fel antal publiceringar på Dataportal.se?" 

Det här beror på tre olika möjliga fel:
1. att din metadatakatalog inte följer skördningsspecifikationen korrekt.
2. att din organisation inte har publicerat entiteter, till exempel datamängder publikt, eller endast publicerat de internt. Det här kan bero på vilken typ av lösning din verksamhet använder.
3. att konfigurationen av er metadatakatalog inte är korrekt med till exempel underkataloger som har publiceringar som är felinställda. Se över er katalog för publiceringar och se till extern skördning är aktiverad i er lösning.

## "Validatorn fungerar inte"

I 99% av fallen är det i själva verket fel på katalogen hos den som försöker lämna metadata till nationella dataportalen.

[Validatorn](https://sandbox.admin.dataportal.se/toolkit/catalog) fungerar och är inställd på att följa den senaste versionen av skördningsspecifikationen [DCAT-AP-SE](https://docs.dataportal.se/dcat/sv/) som utvecklas varje år på EU- och Sverige-nivå. Om du har en fungerande katalog så ger den återkoppling på vilka delar som inte fungerar perfekt och vad som kan bli bättre. Validatorn utvecklas kontinuerligt i takt med skördningsspecifikationen för att interoperabilitet i metadatadelning inom EU ska förbättras och fungera mellan medlemsstaterna. Därför är det extra viktigt att du har kravställt att din lösning för metadatakatalog ska följa denna rörliga specifikation. Detta gäller oavsett om det är en katalog som byggts inom verksamheten, av en extern konsult, eller av en extern leverantör. Därför kan du testa kolla en annan katalog från en annan organisation och se om samma fel uppstår - troligtvis inte. Du kan välja bland olika kataloger [här](https://admin.dataportal.se/status/reports) och kopiera deras katalog-länk som finns under rubriken "**Skördningskälla**" - till exempel den som finns [här](https://admin.dataportal.se/organization/83/information). 

För den verksamhet i offentlig sektor som enkelt vill komma igång med en fungerande katalog rekommenderas den lösning som Digg erbjuder gratis som heter [Delad katalog](https://docs.dataportal.se/catalog/). Annars rekommenderas ni att använda en lösning som har garanterad framtidssäkrad funktionalitet att fungera med skördningsspecifikationen nu och framöver. Om en lösning byggs av anställda eller av externa konsulter behöver ni då planera in att uppdatera och underhålla lösningen kontinuerligt. Om ni tar in extern leverantör behöver ni ha ska-krav på att lösningen till 100% ska följa skördningsspecifikation som uppdateras kontinuerligt under avtalstiden.

## "DCAT-AP-SE-Processor fungerar inte"

 [DCAT-AP-SE processorn](https://github.com/DIGGSweden/DCAT-AP-SE-Processor) är ett verktyg för att generera metadata enligt DCAT-AP-SE från ett befintligt API. Verktyget är i dagsläget inte uppdaterad till den senaste versionen av skördningsspecifikationen till Sveriges dataportal, varför Digg för tillfället rekommenderar att istället använda den [delade metadatakatalog](https://docs.dataportal.se/catalog/) som Digg erbjuder (om det inte finns en annan egen lösning). Läs mer om att lämna metadata till Sveriges dataportal här: [Lämna metadata till Sveriges dataportal | Digg](https://www.digg.se/kunskap-och-stod/oppna-och-delade-data/vagledning-om-oppna-datalagen/lamna-metadata-till-sveriges-dataportal).

Ett förtydligande om status för DCAT-AP-SE processorn finns [här](https://github.com/DIGGSweden/DCAT-AP-SE-Processor?tab=readme-ov-file#status-v09). 

Använd gärna istället den lösning från Digg som heter [Delad katalog](https://docs.dataportal.se/catalog/).

## "Varför är inte skördningen uppdaterad från en natt till en annan?"

Problem med skördning kan ibland (sällan) förekomma nattligen. Då uppdateras ingen metadata på [Dataportal.se](https://www.dataportal.se/). Kolla då fler kataloger via funktionen på admin.dataportal.se som heter [Rapporter](https://admin.dataportal.se/status/reports) och se om skördningen har misslyckats för fler kataloger än endast din egen verksamhets. Vanligtvis är skördningen igång nästkommande natt igen.

## "Länk i beskrivningsfältet i utgivare fungerar ej"

Skördningsspecifikationen anger inte att hyperlänkar med automatik ska fungera blandat med annan fritext i fältet "Beskrivning" eller andra metadata-fält med fritext. Dataportal.se konverterar alltså inte URLer i fritxextfält till länkar i presentationsvyn. Därför ska länkar användas i andra lämpligare fält. Det finns i skrivande stund inga planer att frångå specifikationen för detta.

## "Det är fel i vår metadata som visas på dataportal.se"

I de allra flesta fall är det fel i metadata i verksamhetens egna lösning för metadatakatalogen. Då är det verksamheten som själva behöver göra ändringarna hemma i sin katalog.

Innan du kontaktar Digg om möjligt fel bör du testa att förhandsvisa hur verksamhetens publiceringar av metadata kan komma att se ut. Därför uppmuntras verksamheter använda testmiljön på [https://sandbox.admin.dataportal.se/](https://sandbox.admin.dataportal.se/) och presentationsvyn kopplad till denna som finns på [https://www-sandbox.dataportal.se/](https://www-sandbox.dataportal.se/).

