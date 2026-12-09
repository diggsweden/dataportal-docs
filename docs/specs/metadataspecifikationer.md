# Metadataspecifikationer för specifikationer

Hur en specifikation ska beskrivas för att kunna skördas och visas på dataportalen regleras av två metadataspecifikationer, en för varje [nivå](index.md#tva-nivaer-av-specifikationer). Övriga sidor i den här dokumentationen ger en introduktion och vägledning. De fullständiga reglerna finns i metadataspecifikationerna nedan.

## PROF-SE – nivå 1

PROF-SE är dataportalens svenska tillämpning av [Profiles Vocabulary](https://www.w3.org/TR/dx-prof/) (PROF) från W3C. Den anger hur en specifikation beskrivs med metadata: vad den heter, vem som ger ut den, vilken version den har och vilka resurser som ingår i paketet. Det räcker för att specifikationen ska bli sökbar och gå att hänvisa till från de datamängder som följer den.

- [Metadataspecifikation för specifikationer – svenska](https://docs.dataportal.se/prof/sv/)
- [Metadataspecification for specifications – English](https://docs.dataportal.se/prof/en/)

Läs mer om vad metadatan innehåller under [Identifierare och metadata](metadata.md).

## INSPEC – nivå 2

INSPEC (Interoperable Specifications) bygger vidare på PROF-SE och anger vad som dessutom krävs av en interoperabel specifikation. Det handlar om hur specifikationens resurser ska vara uttryckta och märkta, så att dataportalen kan känna igen datavokabulärer, terminologier, informationsmodell och diagram och koppla samman dem med andra specifikationer.

- [Interoperable Specifications – INSPEC](https://w3id.org/inspec/specification)

Läs mer under [Interoperabla specifikationer](inspec.md).

## Hur de hänger ihop

En specifikation som följer INSPEC följer också PROF-SE. Därför kan man börja med att beskriva en specifikation enligt PROF-SE och senare, när man vill att delarna ska gå att återanvända, göra den interoperabel genom att också uppfylla kraven i INSPEC.
