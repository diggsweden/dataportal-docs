# Värdefulla datamängder: så beskriver du dem rätt

Den här sidan beskriver hur du ska uttrycka värdefulla datamängder (eng. *High Value Datasets*, HVD) i DCAT-AP-SE så att de godkänns när EU-kommissionen validerar dem. Instruktionen bygger på de fel som EU:s validering av de svenska datamängderna visade i december 2026. Grunderna beskrivs i [rekommendation 14](https://docs.dataportal.se/dcat/docs/recommendations/#14-vardefulla-datamangder). Den fullständiga specifikationen är [DCAT-AP High Value Datasets](https://semiceu.github.io/DCAT-AP/releases/2.2.0-hvd).

!!! info "Bakgrund"
    EU-kommissionen skördar de värdefulla datamängderna från Sveriges dataportal och kontrollerar varje datamängd. Vid valideringen i december 2026 underkändes samtliga 360 svenska datamängder. Nästan alla underkännanden berodde på två fel: att **distributionerna inte var markerade som värdefulla** och att **bara huvudkategorin i HVD-klassificeringen var angiven**. Båda är enkla att rätta.

## Checklista

| Var | Fält | Krav |
|---|---|---|
| Datamängd | [Tillämplig lagstiftning](https://docs.dataportal.se/dcat/sv/#dcat_Dataset-dcatap_applicableLegislation) | Genomförandeförordningen för värdefulla datamängder |
| Datamängd | [Kategori för värdefulla datamängder](https://docs.dataportal.se/dcat/sv/#dcat_Dataset-dcatap_hvdCategory) | Den **mest specifika** kategorin, inte bara huvudkategorin |
| Datamängd | Titel och beskrivning | På svenska **och** engelska |
| Distribution | [Tillämplig lagstiftning](https://docs.dataportal.se/dcat/sv/#dcat_Distribution-dcatap_applicableLegislation) | Samma som på datamängden, på minst en distribution |
| Distribution | [Nedladdningslänk](https://docs.dataportal.se/dcat/sv/#dcat_Distribution-dcat_downloadURL) eller [åtkomst via datatjänst](https://docs.dataportal.se/dcat/sv/#dcat_Distribution-dcat_accessService) | Det ena eller det andra måste finnas |
| Distribution | [Licens](https://docs.dataportal.se/dcat/sv/#dcat_Distribution-dcterms_license) | En öppen licens, t.ex. CC0 eller CC BY 4.0 |
| Datatjänst | Tillämplig lagstiftning | Genomförandeförordningen för värdefulla datamängder |
| Datatjänst | Kategori för värdefulla datamängder | Den mest specifika kategorin |
| Datatjänst | [Beskrivning åtkomstadress](https://docs.dataportal.se/dcat/sv/#dcat_DataService-dcat_endpointDescription) | Länk till API-beskrivningen, t.ex. OpenAPI |
| Datatjänst | Åtkomstadress, kontaktuppgift, dokumentation och licens | Dokumentationen ska beskriva tjänstens kvalitet (*quality of service*) |
| Datatjänst | [Försörjer datamängd](https://docs.dataportal.se/dcat/sv/#dcat_DataService-dcat_servesDataset) | Pekar ut de värdefulla datamängder som tjänsten ger åtkomst till |

Fälten beskrivs närmare nedan, i ordning efter hur många datamängder som underkänns på dem.

## 1. Markera distributionerna, inte bara datamängden

Det är inte tillräckligt att datamängden är markerad som värdefull. EU letar efter en distribution som själv har fältet tillämplig lagstiftning. Om ingen distribution har det räknas datamängden som att den saknar distribution och underkänns, även om den har flera distributioner.

Markera de distributioner som ger åtkomst till den värdefulla datan. En distribution med en karttjänst för visning eller en webbsida med information behöver inte markeras.

```turtle
<https://exempel.se/datamangd/1> a dcat:Dataset ;
    dcatap:applicableLegislation <http://data.europa.eu/eli/reg_impl/2023/138/oj> ;
    dcat:distribution <https://exempel.se/datamangd/1/csv> .

<https://exempel.se/datamangd/1/csv> a dcat:Distribution ;
    dcatap:applicableLegislation <http://data.europa.eu/eli/reg_impl/2023/138/oj> ;
    dcat:accessURL <https://exempel.se/data/> ;
    dcat:downloadURL <https://exempel.se/data/matningar.csv> ;
    dcterms:license <http://creativecommons.org/publicdomain/zero/1.0/> .
```

## 2. Ange den mest specifika kategorin

[Klassificeringen för värdefulla datamängder](https://docs.dataportal.se/dcat/sv/#5.5) är hierarkisk. Överst finns de sex tematiska områdena i genomförandeförordningen:

- Geospatiala data
- Jordobservation och miljö
- Meteorologiska data
- Statistik
- Företag och företagsägande
- Mobilitet

Under varje område finns underkategorier som motsvarar de datamängder som räknas upp i förordningens bilaga, till exempel olika slag av miljödata eller statistik. EU kräver att datamängden har en **underkategori**. Endast huvudkategorin räcker inte, och det är det vanligaste felet bland de svenska datamängderna.

Välj den mest specifika kategori som datamängden omfattas av. Om den omfattas av flera kan du ange flera. Samma krav gäller för datatjänster.

## 3. Gör det tydligt hur datan hämtas

En värdefull distribution måste antingen gå att ladda ned eller motsvara ett API:

- **Nedladdning:** ange en direktlänk till filen i fältet nedladdningslänk. Åtkomstadressen räcker inte, eftersom den kan peka på en webbsida. Peka på själva datafilen (t.ex. `.csv`, `.zip` eller `.gpkg`), inte på en sida där filen kan hämtas, och inte på en pdf med dokumentation.
- **API:** beskriv API:et som en datatjänst och koppla distributionen till den med fältet åtkomst via datatjänst. Se [rekommendation 6](https://docs.dataportal.se/dcat/docs/recommendations/#6-hur-en-datatjanst-anvands).

Om datan bara finns i en karttjänst eller via ett Atom-flöde behöver du antingen ge en direktlänk till filerna eller beskriva tjänsten som en datatjänst.

## 4. Ange licens på varje distribution och datatjänst

Alla värdefulla distributioner och datatjänster ska ha en licens. Enligt genomförandeförordningen ska den vara CC BY 4.0 eller mindre restriktiv, till exempel CC0. Ange licensen som i [rekommendation 11](https://docs.dataportal.se/dcat/docs/recommendations/#11-licenser).

Du behöver inte använda EU:s egna adresser för licenserna. Dataportalen översätter Creative Commons-adresserna till de adresser som EU använder när datan skördas vidare. Det viktiga är att licensen finns.

## 5. Beskriv datatjänsterna fullständigt

För en värdefull datatjänst kräver EU mer än för en vanlig:

- **Beskrivning åtkomstadress:** en länk till en maskinläsbar beskrivning av API:et, till exempel en OpenAPI-specifikation, eller till capabilities-dokumentet för en OGC-tjänst. Ingen svensk datatjänst hade fältet vid valideringen. Se [rekommendation 13](https://docs.dataportal.se/dcat/docs/recommendations/#13-ange-api-beskrivning).
- **Kategori för värdefulla datamängder,** med underkategori som för datamängder.
- **Kontaktuppgift** och **dokumentation** om tjänstens kvalitet, till exempel tillgänglighet och kapacitet.
- **Licens.**
- **Försörjer datamängd,** som pekar ut de värdefulla datamängderna.
- **Titel på engelska.**

```turtle
<https://exempel.se/api> a dcat:DataService ;
    dcterms:title "Mätdata-API"@sv, "Measurement data API"@en ;
    dcatap:applicableLegislation <http://data.europa.eu/eli/reg_impl/2023/138/oj> ;
    dcatap:hvdCategory <http://data.europa.eu/bna/c_...> ;  # underkategori
    dcat:endpointURL <https://exempel.se/api/v1/> ;
    dcat:endpointDescription <https://exempel.se/api/v1/openapi.json> ;
    dcat:servesDataset <https://exempel.se/datamangd/1> ;
    dcat:contactPoint <https://exempel.se/kontakt> ;
    foaf:page <https://exempel.se/api/driftinformation> ;
    dcterms:license <http://creativecommons.org/publicdomain/zero/1.0/> .
```

## 6. Översätt titel och beskrivning

EU visar och kontrollerar titel och beskrivning på engelska. Ange båda på svenska och engelska med språkangivelse, se [rekommendation 2](https://docs.dataportal.se/dcat/docs/recommendations/#2-oversatt-fritextfalt-till-andra-sprak) och [rekommendation 12](https://docs.dataportal.se/dcat/docs/recommendations/#12-sprakangivelse). Ange bara en beskrivning per språk.

## Vanliga fel i korthet

| Fel | Rättelse |
|---|---|
| Bara datamängden är markerad som värdefull | Markera även distributionerna |
| Bara huvudkategori, t.ex. "Jordobservation och miljö" | Lägg till underkategori |
| Ingen kategori alls | Lägg till kategori, med underkategori |
| Åtkomstadressen pekar på en fil, men nedladdningslänk saknas | Ange filen som nedladdningslänk |
| Datatjänsten saknar beskrivning åtkomstadress | Länka till OpenAPI-beskrivningen eller capabilities-dokumentet |
| Licens saknas på distribution eller datatjänst | Ange en öppen licens |
| Två beskrivningar på svenska, ingen på engelska | En beskrivning per språk |
