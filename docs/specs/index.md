# Översikt specifikationer

*En specifikation beskriver hur data ska uttryckas och förstås. En [datamängd](../ordlista.md#datamangd) som följer en specifikation tydliggör både struktur och hur dess data ska tolkas.*

![En datamängd, Laddstationer i Exempelstad, med distributioner i CSV och JSON. En pil märkt följer pekar från datamängden till en specifikation som identifieras med en URI och består av ett paket av resurser.](img/datamangd-foljer.svg)

En specifikation är sällan bara ett dokument. Dataportalen förutsätter att man samlat ihop allt som hör till specifikationen och beskrivit den som ett paket. Beskrivningen gör specifikationen sökbar och möjlig att visa upp vid sidan av andra specifikationer på ett enhetligt sätt. Läs mer om [vad som räknas som en specifikation](avgransning.md) och [nyttan med specifikationer](nytta.md).

![Till vänster det man ofta tänker: ett omfattande dokument med webbsida, schema, bakgrund, mappningar och exempel utspridda runt omkring. Till höger det dataportalen ser: samma resurser samlade i ett paket med en URI, som ersätter en tidigare version med en egen URI.](img/dokument-till-paket.svg)

Följande gäller för alla specifikationer:

1. **En specifikation har en beständig identifierare.** Identifieraren är en URI som gör det enkelt att peka ut specifikationen, till exempel från de [datamängder](../ordlista.md#datamangd) som följer den.
2. **En specifikation beskrivs med metadata.** Specifikationer beskrivs enligt en [metadataspecifikation](https://docs.dataportal.se/prof/sv) som bygger på applikationsprofilen [PROF](https://www.w3.org/TR/dx-prof/) från W3C.
3. **En specifikation är ett paket av resurser.** Dataportalen behandlar en specifikation som ett paket av flera resurser snarare än ett enskilt dokument. När man säger att man följer en specifikation pekar man ut hela paketet.

## Två nivåer av specifikationer

Sveriges dataportal hanterar [specifikationer](../ordlista.md#specifikation) på två nivåer. Skillnaden mellan nivåerna är hur mycket dataportalen förstår av specifikationens resurser.

Börja gärna med att lägga upp din specifikation på nivå 1. Det är en bra början som gör specifikationen synlig och lätt att hänvisa till. När du vill ta nästa steg – så att din data passar ihop med data från andra källor och kan förstås i ett större sammanhang – kan du göra specifikationen interoperabel.

![Två specifikationer sida vid sida. Till vänster en specifikation på nivå 1 med URI, grundläggande metadata och ett paket av resurser (huvuddokument, schema och övrig resurs) som dataportalen inte förstår. Till höger en interoperabel specifikation på nivå 2 med URI, grundläggande och strukturell metadata enligt PROF-INSPEC och ett paket av resurser där dataportalen känner igen några enligt INSPEC: datavokabulär, terminologi, informationsmodell och diagram. En övrig resurs i paketet förstår dataportalen inte.](img/specifikationsnivaer.svg)

## Nivå 1: Specifikationer

På den första nivån förstår dataportalen inte specifikationens resurser. Det enda som är känt om dem är det som står i metadatan, det vill säga titel, beskrivning, roll och format. Dataportalen visar upp resurserna som länkar, men inget mer.

## Nivå 2: Interoperabla specifikationer (INSPEC)

På den andra nivån består specifikationerna av delar som dataportalen känner igen och kan koppla samman: datavokabulärer, terminologier, informationsmodell och diagram. Syftet är att uppmuntra återanvändning, både av hela specifikationer och av enskilda delar som klasser, egenskaper och terminologier.

Läs mer i [Interoperabla specifikationer](inspec.md). Interoperabla specifikationer kan också levereras i [andra format](skordning.md#konvertering-fran-andra-format) än grundformatet.
