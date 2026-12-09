# Organisationer

Varje [organisation](../ordlista.md#organisation) som publicerar information på Sveriges dataportal har en egen sida där. På organisationens sida samlas allt som organisationen ansvarar för att publicera. Alla organisationer finns samlade på [dataportal.se/organisations](https://www.dataportal.se/organisations).

![Ovanför organisationen en datakatalog, en datamängd, en datamängdsserie och en datatjänst, under den en specifikation, en terminologi och en datavokabulär. Alla pekar ut samma organisation med egenskapen dcterms:publisher. Organisationen är en foaf:Agent med identifieraren http://dataportal.se/organisation/SE2021006883, Myndigheten för digital förvaltning.](img/utgivare.svg)

En och samma organisation kan ansvara för att publicera:

- [datakataloger](../ordlista.md#datakatalog),
- [datamängder](../ordlista.md#datamangd),
- [datamängdsserier](../ordlista.md#datamangdsserie),
- [datatjänster](../ordlista.md#datatjanst),
- [specifikationer](../ordlista.md#specifikation),
- [terminologier](../ordlista.md#terminologi),
- [datavokabulärer](../ordlista.md#datavokabular).

## Hur allt hamnar på organisationens sida

Det som visas på organisationens sida kommer från [skördning](../ordlista.md#skordning), antingen från organisationens egna [skördningskällor](../registry/organisationer.md) eller från det organisationen har publicerat på [editera.dataportal.se](../editera/index.md). Allt som skördas pekar ut en *utgivare*, och det är utgivaren som avgör vilken organisationssida något hamnar på.

För att allt ska hamna på samma sida behöver organisationen därför ange samma utgivare överallt, med samma identifierare. Det gäller oavsett vad som publiceras och oavsett från vilken källa det skördas.

## Läs mer

- [Identifierare för organisationer](identifierare.md) – hur en organisation identifieras, utifrån organisationsnumret.
- [Ange utgivare](utgivare.md) – hur utgivaren anges och beskrivs, och vad man bör undvika.
