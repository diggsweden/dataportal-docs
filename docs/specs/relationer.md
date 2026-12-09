# Specifikationens relationer

## Versioner

En specifikation förändras över tid, och varje ny version är en egen specifikation med en egen URI. Versionerna kan relateras till varandra så att det går att följa hur specifikationen utvecklats.

Vi rekommenderar att en ny version pekar ut den närmast föregående versionen med `adms:prev`. Att peka i andra riktningen, med `adms:next` till nästa version eller `adms:last` till den senaste, är mindre viktigt. De relationerna kan räknas ut utifrån `adms:prev`.

### Versionsnummer

Vi rekommenderar starkt att specifikationer versionshanteras enligt [semantisk versionshantering](https://semver.org/lang/sv/) (semantic versioning). Ett versionsnummer består då av tre delar, till exempel 2.1.3, där varje del signalerar hur stor ändringen är:

- **Major** (**2**.0.0) – ändringar som får bryta bakåtkompatibiliteten. De som använder specifikationen kan behöva anpassa sig.
- **Minor** (2.**1**.0) – ändringar som alltid är bakåtkompatibla. Det som fungerade med en tidigare version fortsätter att fungera med den nya.
- **Patch** (2.1.**3**) – mindre redaktionella ändringar som bara marginellt påverkar dem som använder specifikationen, till exempel rättade stavfel eller förtydligade beskrivningar.

## Profiler

Ibland finns det en mer allmänt hållen specifikation som behöver förfinas inom olika områden, där det finns mer specifika krav. Det kan till exempel handla om att vissa uppgifter ska vara obligatoriska, eller att värden ska hämtas från en viss terminologi. Då kan man ta fram en ny specifikation som är en profil av den allmänna och uttrycka relationen med `prof:isProfileOf`.

Det är också möjligt att låta en och samma specifikation förfina flera andra specifikationer, och då pekar den ut var och en av dem med `prof:isProfileOf`. Det är dock ovanligt.

## Specifikationer som byggstenar

Hittills har specifikationens delar beskrivits som resurser av olika slag: dokument, diagram, scheman, datavokabulärer och så vidare. För de flesta resurser räcker det att peka ut en fil. För datavokabulärer och terminologier vill man däremot ofta säga mer, till exempel med dokument som förklarar dem, exempel eller mappningar till andra vokabulärer. Dessutom vill man ofta återanvända samma datavokabulär eller terminologi i flera olika specifikationer.

Därför är det möjligt att beskriva datavokabulärer och terminologier som egna specifikationer, så kallade [interoperabla basspecifikationer](../ordlista.md#interoperabel-basspecifikation). En basspecifikation är ett eget paket där datavokabulären eller terminologin kan kompletteras med beskrivande dokument, mappningar och andra resurser. Andra specifikationer kan sedan peka ut basspecifikationen som en av sina resurser, på samma sätt som de pekar ut ett schema eller ett dokument.

Det är bara basspecifikationer som får användas som byggstenar på det sättet. En basspecifikation säger inte ensam hur klasser, egenskaper och begrepp ska kombineras för att beskriva ett visst slags data. Det gör i stället en [interoperabel profilspecifikation](../ordlista.md#interoperabel-profilspecifikation), som väljer ut delar från en eller flera basspecifikationer och anger hur de ska användas tillsammans. En datamängd anger därför oftast att den följer en profilspecifikation. Uppdelningen beskrivs närmare i [Interoperabla specifikationer](inspec.md).

![En interoperabel profilspecifikation med fyra resurser: en informationsmodell i SHACL, ett diagram i SVG, en datavokabulär och en terminologi. Datavokabulären och terminologin pekar vidare till var sin interoperabel basspecifikation där de är introducerade, tillsammans med egna resurser som ett beskrivande dokument och mappningar.](img/profil-och-bas.svg)

### Introducera och återanvända

Helst ska det bara finnas en specifikation som *introducerar* en viss datavokabulär eller terminologi, men hur många som helst kan *återanvända* den. Återanvändningen anges med en resurs som pekar på den introducerande specifikationen med `prof:isInheritedFrom`.

Återanvändningen behöver man normalt inte ange själv, och det rekommenderas inte heller. Dataportalen ser vilka klasser, egenskaper och begrepp en specifikations applikationsprofil återanvänder och lägger automatiskt till motsvarande resurser med `prof:isInheritedFrom`.

Om flera specifikationer ändå introducerar samma datavokabulär eller terminologi prövas de i alfabetisk ordning tills en av dem går att ladda.

### Var en datavokabulär eller terminologi introduceras

Vilken sorts interoperabel specifikation som bör introducera en datavokabulär eller terminologi beror på hur självständig den är. Skillnaden mellan de två sorterna beskrivs kort i [Interoperabla specifikationer](inspec.md#tva-slag-av-specifikationer).

* **En egen basspecifikation.** Om datavokabulären eller terminologin är lämplig att återanvända i olika sammanhang bör den introduceras i en egen [interoperabel basspecifikation](../ordlista.md#interoperabel-basspecifikation), med den som enda syfte. Basspecifikationen kan också innehålla andra resurser som handlar om den, till exempel vägledningar, bakgrund eller ett specifikationsdokument i form av en landningssida.
* **En del av en profilspecifikation.** Ibland är datavokabulären eller terminologin inte framtagen lika självständigt, utan är en detalj i en större specifikation och behöver ingen egen specifikation. Då introduceras den i stället i en [interoperabel profilspecifikation](../ordlista.md#interoperabel-profilspecifikation), som en resurs bland andra.

## Samlingsspecifikationer

*Text kommer.*
