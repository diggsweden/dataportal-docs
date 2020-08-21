# Skörda terminologier

OBS! Den här tjänsten kommer snart - dokumentationen är under bearbetning

Det finns två alternativ för att få terminologier och begrepp synliga på dataportal.se:

1. Genom att de skapas, hanteras och sedemera publiceras på editera.datportal.se.
2. Genom att de skördas in som en datamängd.

Vi har redan beskrivit alternativ 1.


## Skörda in terminologier som datamängder

!!! info I dagsläget är inte denna skördningsprocess fullt implementerad, nedan beskrivs hur det kommer fungera när fullt stöd är på plats.

Terminologier kan skördas in från andra källor om de är beskrivna enligt SKOS. Följande bör vara uppfyllt för att skördningen ska fungera:

1. SKOS filen måste vara publikt tillgänglig över http eller https.
2. Den måste vara uttryckt i RDF/XML.
3. I filen måste det finnas precis en terminologi (ett skos:ConceptScheme).
4. Terminologin måste peka ut en utgivare (dcterms:publisher till en foaf:Agent) som redan finns på registrera.
5. Terminologin måste beskrivas som en datamängd i utgivarens datakatalog.
6. Webbadressen till terminologin måste anges från en distributionen på datamängden (via dcat:downloadURL).
7. Datamängden måste markera att det är en terminologi genom att peka ut SKOS specifikationens webbadress på dataportal.se.
