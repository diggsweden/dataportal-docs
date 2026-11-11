# Introduktion till INSPEC

INSPEC (Interoperable Specifications) beskriver hur specifikationer ska paketeras så att dataportalen kan känna igen deras delar och koppla samman dem med andra specifikationer. Den här sidan ger en introduktion. De fullständiga reglerna finns i den [formella specifikationen](https://w3id.org/inspec/specification).

## Syfte

Syftet med interoperabla specifikationer är att uppmuntra återanvändning på olika sätt. Den som återanvänder en hel specifikation gör det ofta för att anpassa eller begränsa den inom ett visst område. Vanligare är att man återanvänder enskilda delar i nya sammanhang, som [klasser](../ordlista.md#klass), [egenskaper](../ordlista.md#egenskap), [datavokabulärer](../ordlista.md#datavokabular), [begrepp](../ordlista.md#begrepp) och [terminologier](../ordlista.md#terminologi). Läs mer om delarna under [Datastrukturer](../structs/index.md).

## Två slag av specifikationer

Interoperabla specifikationer delas in i två slag:

- **Interoperabla basspecifikationer** fokuserar på att tillhandahålla grundläggande delar.
- **Interoperabla profilspecifikationer** kombinerar delarna i olika konstellationer.

## Resurser som känns igen

I en interoperabel specifikation känner dataportalen igen fyra särskilda slags resurser:

1. **Datavokabulärer** introducerar klasser och egenskaper.
2. **Terminologier** introducerar begrepp och samlingar av begrepp.
3. **Informationsmodellen** beskriver hur klasser och egenskaper hänger ihop. Den kallas också för en applikationsprofil.
4. **Diagram** ger en översiktlig bild av informationsmodellen.

## Andra format

Grundformatet för interoperabla specifikationer bygger på RDF, men en specifikation kan också levereras i [andra format](format.md).
