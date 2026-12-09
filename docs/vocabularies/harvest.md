# Skörda datavokabulärer

För att en datavokabulär, med dess klasser och egenskaper, ska skördas och därmed bli sökbar och tillgänglig på dataportalen pekar man ut den från en [interoperabel specifikation](../specs/inspec.md). Datavokabulären hämtas sedan in när specifikationen [skördas](../specs/skordning.md).

## Peka ut datavokabulären från en specifikation

Datavokabulären läggs till som en av specifikationens resurser. Resursen markeras som en datavokabulär genom att den med `dcterms:conformsTo` anger att den uppfyller `inspec:RDFS`. I resursen behöver man dessutom ange:

1. **Var datavokabulären ska hämtas ifrån**, med `prof:hasArtifact`. Det är adressen till själva filen.
2. **Vilket format källan har**, med `dcterms:format`, till exempel Turtle eller RDF/XML.
3. **Datavokabulärens officiella URI**, med `dcterms:subject`. Det är den URI som alla datavokabulärens klasser och egenskaper pekar på med `rdfs:isDefinedBy`, se [Uttrycka klasser och egenskaper i RDFS](rdfs.md#klasser-och-egenskaper).

```turtle
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix prof:    <http://www.w3.org/ns/dx/prof/> .
@prefix inspec:  <https://w3id.org/inspec/datavoc/> .

<https://exempel.se/spec/vok> a prof:Profile ;
    prof:hasResource <https://exempel.se/spec/vok/rdfs> .

<https://exempel.se/spec/vok/rdfs> a prof:ResourceDescriptor ;
    dcterms:title      "Datavokabulär för laddstationer"@sv ;
    dcterms:conformsTo inspec:RDFS ;
    prof:hasArtifact   <https://exempel.se/vok/laddstationer.ttl> ;
    dcterms:format     <http://publications.europa.eu/resource/authority/file-type/RDF_TURTLE> ;
    dcterms:subject    <https://exempel.se/vok/> .
```

Hur en datavokabulär introduceras i en specifikation och återanvänds i andra beskrivs under [Specifikationer som byggstenar](../specs/relationer.md#introducera-och-ateranvanda).
