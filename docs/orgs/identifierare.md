# Identifierare för organisationer

En organisation behöver en och samma identifierare i allt den publicerar. Det är identifieraren som gör att dataportalen kan förstå att datamängder, specifikationer och terminologier kommer från samma organisation, även när de skördas från olika källor.

## Så ser identifieraren ut

Använd följande adress som identifierare för organisationen:

```
http://dataportal.se/organisation/SE<orgnr>[-suffix]
```

- **`<orgnr>`** är organisationens tiosiffriga organisationsnummer, så som det står i SCB:s och Bolagsverkets register. Det skrivs utan mellanslag och bindestreck.
- **`-suffix`** är valfritt och används bara efter överenskommelse, när flera organisationer som publicerar på dataportalen delar samma organisationsnummer.

För Myndigheten för digital förvaltning (Digg) blir identifieraren:

```
http://dataportal.se/organisation/SE2021006883
```

Skriv identifieraren exakt som ovan, med `http` och utan avslutande snedstreck. Identifierare jämförs tecken för tecken, så även en liten avvikelse gör att organisationen räknas som två olika.

## Varför en gemensam identifierare behövs

Det är vanligt att en organisations metadata skördas från mer än ett ställe. En organisation kan till exempel ha en egen datakatalog och samtidigt få en del av sina datamängder skördade från en annan portal, som Geodataportalen. Den kan också publicera specifikationer och terminologier på [editera.dataportal.se](../editera/index.md).

Om alla källor anger samma identifierare för utgivaren kan dataportalen slå ihop dem till en och samma organisation. Om de anger olika identifierare uppstår dubbletter: organisationen visas flera gånger, och det blir svårare att hitta allt den publicerar. Läs mer om hur dataportalen hanterar dubbletter i [Skördningsspecifikationen](../dcat/docs/harvesting.md#hantering-av-duplikat).

En gemensam identifierare hjälper också utanför dataportalen. Metadatan skördas vidare till den europeiska dataportalen, där det inte syns vilken katalog något kommer ifrån. Där är identifieraren det enda som håller ihop organisationen.

## Bakgrund

Adressens uppbyggnad följer samma mönster som Kungliga biblioteket har använt för utgivare inom e-plikten. Adresserna har ändå myntats i dataportalens egen domän, så att varje organisation på sikt kan få en egen landningssida där identifieraren går att [slå upp](../uppslag.md).

Diskussionen som ledde fram till mönstret finns i [ärende 15](https://github.com/DIGGSweden/DCAT-AP-SE/issues/15) för DCAT-AP-SE.
