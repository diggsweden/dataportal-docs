# Interoperable Specifications – INSPEC

INSPEC (Interoperable Specifications) beskriver hur specifikationer ska paketeras så att dataportalen kan känna igen deras delar och koppla samman dem med andra specifikationer. Den här sidan ger en introduktion. De fullständiga reglerna finns i den [formella specifikationen](https://w3id.org/inspec/specification).

## Syfte

Syftet med interoperabla specifikationer är att uppmuntra återanvändning på olika sätt. Den som återanvänder en hel specifikation gör det ofta för att anpassa eller begränsa den inom ett visst område. Vanligare är att man återanvänder enskilda delar i nya sammanhang, som [klasser](../ordlista.md#klass), [egenskaper](../ordlista.md#egenskap), [datavokabulärer](../ordlista.md#datavokabular), [begrepp](../ordlista.md#begrepp) och [terminologier](../ordlista.md#terminologi). Läs mer om delarna under [Datastrukturer](../structs/index.md).

## Två slag av specifikationer

Interoperabla specifikationer delas in i två slag:

- **Interoperabla basspecifikationer** fokuserar på att tillhandahålla grundläggande delar.
- **Interoperabla profilspecifikationer** kombinerar delarna i olika konstellationer.

## Resurser som känns igen

I en interoperabel specifikation känner dataportalen igen fyra särskilda slags resurser. Var och en uttrycks med en egen etablerad standard:

1. **Datavokabulärer** introducerar klasser och egenskaper, uttryckta i [RDFS](../vocabularies/rdfs.md).
2. **Terminologier** introducerar begrepp och samlingar av begrepp, uttryckta i [SKOS](../concepts/skos.md).
3. **Informationsmodellen** beskriver hur klasser och egenskaper hänger ihop och kallas också för en applikationsprofil. Den uttrycks i [SHACL](https://www.w3.org/TR/shacl/).
4. **Diagram** ger en översiktlig bild av informationsmodellen, som en bild i [SVG](https://www.w3.org/TR/SVG2/).

![En interoperabel specifikation med URI och metadata enligt PROF-INSPEC. Paketet innehåller fyra resurser som dataportalen känner igen, var och en uttryckt med en egen standard: datavokabulären i RDFS med rdfs:Class och rdf:Property, terminologin i SKOS med skos:ConceptScheme och skos:Concept, informationsmodellen eller applikationsprofilen i SHACL med sh:NodeShape och sh:PropertyShape, och diagrammet som en bild i SVG. En övrig resurs i valfritt format förstår dataportalen inte.](img/inspec-resurser.svg)

Övriga resurser, till exempel ett specifikationsdokument eller exempel, kan ha vilket format som helst. Dataportalen visar upp dem som länkar.

## Andra format

Grundformatet för interoperabla specifikationer bygger på RDF, men en specifikation kan också levereras i [andra format](skordning.md#konvertering-fran-andra-format).
