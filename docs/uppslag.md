# Identifierare och uppslag

Allt som beskrivs på dataportalen identifieras med en [URI](ordlista.md#uri). Det gäller datamängder och datatjänster, specifikationer, begrepp och terminologier, liksom klasser och egenskaper. Den här sidan beskriver två principer som gäller för alla dessa identifierare: de ska vara beständiga och de ska gå att slå upp. Principerna bygger på Profil för beständiga identifierare, som DIGG har tagit fram, och sidan sammanfattar det viktigaste i den för dataportalen.

!!! info "Profil för beständiga identifierare"
    De fullständiga reglerna för hur beständiga identifierare utformas och slås upp finns i [Profil för beständiga identifierare](https://www.dataportal.se/profil-for-bestandiga-identifierare). Underlaget till profilen finns på [GitHub](https://github.com/diggsweden/persistent-identifiers-investigation). Hänvisningarna inom parentes nedan, till exempel BI-2, avser regler i profilen.

## Beständiga identifierare

En URI används för att peka ut något från andra ställen, till exempel från data, från andra datamängder och specifikationer eller från andra organisationers system. Om URI:n ändras går de pekarna sönder. En URI bör därför vara beständig, alltså inte ändras över tid. Några råd:

* **Använd ett domännamn som organisationen kontrollerar långsiktigt** (BI-2). Undvik domäner och namn som hör till ett enskilt projekt, en viss leverantör eller organisationens nuvarande namn, eftersom de sällan är beständiga.
* **Undvik tekniska detaljer i URI:n**, som filändelser (BI-7), portnummer (BI-3), frågeparametrar (BI-4) och fragment efter `#` (BI-5).
* **Ta inte med versionsnummer** i URI:n så länge det som identifieras behåller sin huvudsakliga karaktär (BI-6).

Att en URI är beständig betyder inte att det den pekar ut aldrig får förändras. Hur förändringar kan hanteras beskrivs till exempel under [Specifikationens relationer](specs/relationer.md#versioner) och [Begreppens livscykel](concepts/livscykel.md). En URI får däremot aldrig återanvändas för något annat. Om det den identifierar tas bort ska uppslagningen svara med `410 Gone`, och om det har ersatts med en omdirigering till den nya URI:n med `308 Permanent Redirect` (UM-10, UM-11).

## Gå att slå upp

En URI bör inte bara identifiera något, den bör också gå att slå upp. Den som går till adressen ska få tillbaka en beskrivning av det som URI:n identifierar.

Samma URI kan ge olika representationer beroende på vem som frågar:

* **För människor**, till exempel i en webbläsare, bör man om inget annat anges få en lättfattlig presentation i HTML.
* **För maskiner** bör det gå att få en representation i RDF, i något av de vanliga formaten som Turtle, RDF/XML eller JSON-LD.

Valet av representation görs genom att den som frågar anger önskat format med HTTP-huvudet `Accept` och önskat språk med `Accept-Language` (UM-4). Det kallas *content negotiation*.

Hur servern svarar beror på vad URI:n identifierar. Om den identifierar ett dokument, en så kallad informationsresurs, kan servern svara direkt med dokumentet (UM-3). Om den identifierar något som inte självt är ett dokument, till exempel en organisation, ett begrepp eller en klass, svarar servern med `303 See Other` och en omdirigering till ett dokument som beskriver det (UM-7).

Så här kan man till exempel be om en representation i Turtle:

```bash
curl -L -H "Accept: text/turtle" https://exempel.se/vok/Laddstation
```

## Vad ett uppslag bör ge

Vad den maskinläsbara representationen bör innehålla beror på vad URI:n identifierar:

| URI:n identifierar | Representationen bör följa | Läs mer |
| --- | --- | --- |
| Datamängder, datatjänster och kataloger | DCAT-AP-SE | [Metadataspecifikationen](https://docs.dataportal.se/dcat/sv/) |
| Specifikationer | PROF, enligt dataportalens metadataspecifikation för specifikationer | [Identifierare och metadata](specs/metadata.md) |
| Begrepp och terminologier | SKOS | [Uttrycka begrepp i SKOS](concepts/skos.md) |
| Klasser och egenskaper | RDFS | [Uttrycka klasser och egenskaper i RDFS](vocabularies/rdfs.md) |
