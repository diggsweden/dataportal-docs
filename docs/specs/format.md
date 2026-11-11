# Andra leveransformat

Grundformatet för en interoperabel specifikation bygger på RDF. Datavokabulärer uttrycks med RDFS, terminologier med SKOS, informationsmodellen med SHACL och diagram med SVG. Läs mer i [Introduktion till INSPEC](inspec.md).

Dataportalen kommer också att kunna ta emot specifikationer i andra format. De översätts då till grundformatet när de skördas, så att delarna går att känna igen och koppla samman på samma sätt. Stödet är under uppbyggnad och omfattar till att börja med följande format.

## UML

UML (Unified Modeling Language) är ett vanligt sätt att rita och beskriva informationsmodeller, ofta i form av klassdiagram i ett modelleringsverktyg.

## CSVW

CSVW (CSV on the Web) är en standard från W3C för att beskriva innehållet i CSV-filer med kompletterande metadata. Formatet passar när informationen redan finns i tabellform.

## LinkML

LinkML (Linked Data Modeling Language) är ett språk för att beskriva datamodeller i YAML, med verktyg för att generera bland annat scheman och dokumentation från modellen.

## Hur översättningen går till

Hur respektive format översätts till grundformatet ligger utanför den här vägledningen och kommer att beskrivas i separat dokumentation.
