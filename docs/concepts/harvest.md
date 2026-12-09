# Skörda terminologier

För att en terminologi, med dess begrepp, ska skördas och därmed bli sökbar och tillgänglig på dataportalen pekar man ut den från en [interoperabel specifikation](../specs/inspec.md). Terminologin hämtas sedan in när specifikationen [skördas](../specs/skordning.md).

Själva terminologin kan uttryckas i [SKOS](skos.md) i ett eget system, eller hanteras på editera.dataportal.se, se [Komma igång med begrepp](start.md). I båda fallen behöver den pekas ut från en interoperabel specifikation för att skördas.

## Peka ut terminologin från en specifikation

Terminologin läggs till som en av specifikationens resurser. Resursen markeras som en terminologi genom att den med `dcterms:conformsTo` anger att den uppfyller `inspec:SKOS`. I resursen behöver man dessutom ange:

1. **Var terminologin ska hämtas ifrån**, med `prof:hasArtifact`. Det är adressen till själva filen.
2. **Vilket format källan har**, med `dcterms:format`, till exempel Turtle eller RDF/XML.
3. **Terminologins officiella URI**, med `dcterms:subject`. Det är URI:n för terminologins `skos:ConceptScheme`, den som alla begrepp pekar på med `skos:inScheme`, se [Uttrycka begrepp i SKOS](skos.md#terminologi-och-begrepp).

```turtle
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix prof:    <http://www.w3.org/ns/dx/prof/> .
@prefix inspec:  <https://w3id.org/inspec/datavoc/> .

<https://exempel.se/spec/fordon> a prof:Profile ;
    prof:hasResource <https://exempel.se/spec/fordon/skos> .

<https://exempel.se/spec/fordon/skos> a prof:ResourceDescriptor ;
    dcterms:title      "Terminologi för fordonstyper"@sv ;
    dcterms:conformsTo inspec:SKOS ;
    prof:hasArtifact   <https://exempel.se/begrepp/fordon.ttl> ;
    dcterms:format     <http://publications.europa.eu/resource/authority/file-type/RDF_TURTLE> ;
    dcterms:subject    <https://exempel.se/begrepp/fordon> .
```

Hur en terminologi introduceras i en specifikation och återanvänds i andra beskrivs under [Specifikationer som byggstenar](../specs/relationer.md#introducera-och-ateranvanda).
