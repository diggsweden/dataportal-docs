# Uttrycka klasser och egenskaper i RDFS

Klasser och egenskaper på dataportalen uttrycks med [RDFS](https://www.w3.org/TR/rdf-schema/) (RDF Schema), en standard från W3C för att beskriva datavokabulärer i RDF. Den här sidan beskriver de viktigaste delarna av RDFS och hur de används. Varför egenskaper är självständiga och bör hållas generella beskrivs i [översikten](index.md).

## Klasser och egenskaper

En [klass](../ordlista.md#klass) uttrycks som en `rdfs:Class` och en [egenskap](../ordlista.md#egenskap) som en `rdf:Property`. Båda identifieras med en URI. Det är URI:n som används när klassen eller egenskapen återanvänds, till exempel i en applikationsprofil eller i data. URI:erna bör vara beständiga och gå att slå upp, se [Identifierare och uppslag](../uppslag.md).

Varje klass och egenskap pekar ut den datavokabulär den tillhör med `rdfs:isDefinedBy`. Datavokabulären har alltså också en egen URI, och det är den som dataportalen använder för att veta vilka klasser och egenskaper som hör till vilken datavokabulär. Se [Skörda datavokabulärer](harvest.md).

## Beskrivningar

För att människor ska förstå vad en klass eller egenskap betyder behöver den beskrivas i text, gärna på flera språk:

* **Benämning** (`rdfs:label`) – ett kort namn, till exempel *Laddstation*.
* **Förklaring** (`rdfs:comment`) – en text som förklarar hur klassen eller egenskapen ska förstås.

## Relationer till andra klasser och egenskaper

* **Subklass** (`rdfs:subClassOf`) – klassen är en specialisering av en annan klass. Allt som är en laddstation är till exempel också en plats.
* **Subegenskap** (`rdfs:subPropertyOf`) – egenskapen är en specialisering av en annan egenskap.

## Domän och värdemängd

En egenskap kan förses med en förväntad domän och värdemängd:

* **Domän** (`rdfs:domain`) – vilken klass egenskapen är tänkt att användas på.
* **Värdemängd** (`rdfs:range`) – vilka värden egenskapen förväntas ta.

Värdemängden kan vara av två slag:

* **Datatyper** som heltal, decimaltal, sanningsvärden och datum. Datatyperna hämtas från [XSD](https://www.w3.org/TR/xmlschema11-2/), till exempel `xsd:integer`, `xsd:decimal`, `xsd:boolean` och `xsd:date`.
* **Instanser av andra klasser**, till exempel att en laddstation drivs av en organisation.

Egenskaper i RDFS omfattar alltså både det som i UML-klassdiagram kallas attribut och det som kallas relationer:

| UML-klassdiagram | RDFS |
| --- | --- |
| Klass | Klass (`rdfs:Class`) med egen URI |
| Attribut, tillhör en klass | Egenskap (`rdf:Property`) med egen URI och en datatyp som `rdfs:range` |
| Relation mellan klasser | Egenskap (`rdf:Property`) med egen URI och en klass som `rdfs:range` |
| Arv | `rdfs:subClassOf` för klasser och `rdfs:subPropertyOf` för egenskaper |

Var försiktig med att ange domän och värdemängd snävare än nödvändigt, se [Håll klasser och egenskaper generella](index.md#hall-klasser-och-egenskaper-generella).

## Exempel

Så här kan en klass och två egenskaper uttryckas i RDFS, skrivet i formatet Turtle:

```turtle
@prefix rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .
@prefix ex:   <https://exempel.se/vok/> .

ex:Laddstation a rdfs:Class ;
    rdfs:isDefinedBy <https://exempel.se/vok/> ;
    rdfs:label       "Laddstation"@sv , "Charging station"@en ;
    rdfs:comment     "En plats med en eller flera laddpunkter för elfordon."@sv ;
    rdfs:subClassOf  ex:Plats .

ex:antalLaddpunkter a rdf:Property ;
    rdfs:isDefinedBy <https://exempel.se/vok/> ;
    rdfs:label       "antal laddpunkter"@sv , "number of charging points"@en ;
    rdfs:comment     "Hur många fordon som kan laddas samtidigt."@sv ;
    rdfs:domain      ex:Laddstation ;
    rdfs:range       xsd:integer .

ex:operator a rdf:Property ;
    rdfs:isDefinedBy <https://exempel.se/vok/> ;
    rdfs:label       "operatör"@sv , "operator"@en ;
    rdfs:comment     "Den organisation som driver något."@sv ;
    rdfs:range       ex:Organisation .
```

Samma exempel kan ritas som en graf. Klasser, egenskaper och datatyper är noder, och relationerna mellan dem är pilar. Den streckade ramen visar datavokabulären som klasserna och egenskaperna pekar ut med `rdfs:isDefinedBy`:

![Exemplet ritat som en graf. Klasserna ex:Plats, ex:Laddstation och ex:Organisation samt egenskaperna ex:antalLaddpunkter och ex:operator ligger i datavokabulären https://exempel.se/vok/. Laddstation pekar på Plats med rdfs:subClassOf. Egenskapen antalLaddpunkter pekar på Laddstation med rdfs:domain och på xsd:integer med rdfs:range. Egenskapen operator pekar på Organisation med rdfs:range men har ingen rdfs:domain.](img/rdfs-exempel.svg)

Egenskapen `ex:operator` har ingen `rdfs:domain`. Den kan därför användas för att ange vem som driver vilken sorts sak som helst, inte bara laddstationer.
