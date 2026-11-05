# Plattformsval för docs.dataportal.se

*Underlag, november 2026*

## Bakgrund

Siten byggs i dag med MkDocs 1.x och en egen, anpassad kopia av temat Material for MkDocs. Både MkDocs och Material håller på att avvecklas eller splittras. Det här dokumentet sammanfattar läget, jämför alternativen och föreslår en väg framåt.

## Nuläge i det här repot

- **Bygge:** `serve.sh` och `build.sh` kör den färdiga Docker-imagen `metasolutions/mkdocs`. Ingen `pip install mkdocs` sker vid bygget, så versionerna är i praktiken frysta.
- **Tema:** `material/` är en egen kopia av Material **8.5.10** från 2022, inkopplad via `theme.name: null` och `custom_dir`. Temat får redan i dag inga uppdateringar.
- **Markdown-tillägg:** `admonition` (används i 5 filer), `attr_list` (används inte) och `toc`.
- **Länkar:** cirka 60 relativa länkar till `.md`-filer, till exempel `[metadata](dcat/index.md)`.
- **Meny:** `nav` i `mkdocs.yml` har navigationsflikar för fem huvudområden. Menyn innehåller också externa länkar (`/dcat/sv`, `/prof/sv` m.fl.).
- **DCAT-AP-SE:** `docs/dcat/` är en kopia av repot DCAT-AP-SE, som i sig är byggt för Jekyll (`_config.yml`, `_layouts`, `_sass`). Dess `docs/*.md` ingår i menyn under "Metadata".
- **Innehåll:** skrivs på svenska av skribenter, inte främst av utvecklare.

## Läget för MkDocs-ekosystemet

- **MkDocs 1.x är ounderhållet.** Senaste release är 1.6.1 från augusti 2024. Sedan 2 oktober 2026 tar repot bara emot issues och PR:er från teammedlemmar. I mars 2026 bytte en tidigare maintainer ägarskap på paketet på PyPI; åtkomsten återställdes dagen efter.
- **MkDocs 2.0 är en inkompatibel omskrivning.** Den finns som pre-release på PyPI sedan 30 augusti 2026. Den saknar pluginsystem, har ett omskrivet temasystem och använder TOML-konfiguration i stället för `mkdocs.yml`. Det finns ingen migreringsväg, och den fungerar inte med Material. Enligt Material-teamet blir navigationsflikar tekniskt omöjliga.
- **Material for MkDocs avvecklas.** Det får bara kritiska rättningar och har end-of-life 5 maj 2027. Efterföljaren heter Zensical.
- **ProperDocs** är en community-fork av MkDocs 1.x som går att byta in direkt. Den startades i mars 2026 av den senaste aktiva MkDocs-maintainern. Den lever, men utvecklas bara när någon rapporterar fel.
- **Zensical** är byggd av Material-teamet och läser befintlig `mkdocs.yml`. Den är fortfarande ung: listan över plugin-ersättningar växer, och mallöverskrivningar kan behöva justeras.

**Bedömning:** Inget är akut, eftersom bygget är fryst i Docker-imagen. Den långsiktiga risken gäller säkerhetsrättningar, nya Python-versioner och att kunskapen om Material 8.x och MkDocs 1.x blir allt ovanligare.

## MkDocs jämfört med Astro

Astro är en allmän plattform. Den rättvisa jämförelsen är därför **Astro + Starlight**, Astro-teamets ramverk för dokumentationssiter. Med Starlight får Astro i stort sett samma dokumentationsfunktioner som MkDocs; skillnaden ligger i angreppssätt och verktygskedja.

| | MkDocs (+ Material) | Astro + Starlight |
|---|---|---|
| Modell | Byggs utifrån konfiguration (YAML + Markdown) | Byggs av komponenter (Markdown/MDX + JS/TS) |
| Verktygskedja | Python, Jinja-mallar | Node/npm, Astro-komponenter |
| Målgrupp | Skribenter | Utvecklare |
| Mognad | Stabil, men 1.x utvecklas inte längre | Aktivt utvecklad. Starlight är fortfarande 0.x och hade brytande ändringar i sidomenyn i 0.39 (våren 2026) |

Det MkDocs gör bra för den här siten:

1. **Relativa `.md`-länkar** översätts till URL:er och kontrolleras vid bygget. Starlight använder URL-sökvägar och kräver ett plugin, till exempel `starlight-links-validator`, för att kontrollera länkar.
2. **Menyn är en YAML-lista** som skribenter kan redigera. I Starlight ligger menyn i JavaScript i `astro.config.mjs`, eller genereras från mappstrukturen.
3. **`!!! note`** motsvaras av `:::note`. Det är en liten ändring.
4. **Inget beroendeträd i JavaScript att förvalta.** Detta är den största löpande skillnaden i underhåll.

Där Starlight är starkare: sökning med Pagefind som skalar bättre, inbyggt stöd för flera språk, uttalat fokus på tillgänglighet, renare temaanpassning med komponenter och möjlighet till interaktiva delar, till exempel inbäddade EntryScape Blocks.

## Mer minimala alternativ

| | Beroenden | `.md`-länkar | Sökning | Anpassa tema | Flikar/menyer |
|---|---|---|---|---|---|
| **VitePress** | Node, 1 paket | Fungerar direkt | Inbyggd | Lätt (Vue) | Ja |
| **mdBook** | 1 binärfil (Rust) | Fungerar direkt | Inbyggd (svag på svenska) | Begränsat | Nej |
| **Hugo** | 1 binärfil (Go) | Via konfiguration | Lägg till Pagefind | Svårare (Go-mallar) | Ja, via tema |
| Astro/Starlight | Node, många paket | Kräver omskrivning | Pagefind | Lätt | Ja |
| Zensical | Python | Fungerar direkt | Inbyggd | Material-mallar | Ja |
| ProperDocs | Python | Fungerar direkt | Inbyggd (lunr) | Som i dag | Ja |

- **VitePress:** Markdown plus en konfigurationsfil, `.vitepress/config.ts`. Underhålls av Vue-teamet. Ligger närmast nuvarande arbetssätt, med minst migrering och litet underhåll. Om man anpassar temat mycket binder man sig till Vue.
- **mdBook:** menyn är en Markdown-fil, `SUMMARY.md`, och det finns inga beroenden. Utseendet är bokaktigt och navigationsflikar saknas. Troligen för begränsat för en myndighetssajt med egen grafisk profil.
- **Hugo:** mycket stabilt och snabbt, med starkt stöd för flera språk och inga beroenden att uppdatera. Go-mallarna gör det mer arbete att bygga ett eget tema, och sökning måste läggas till.

## Krav: flera språk och flera versioner

Dokumentationen ska kunna finnas på flera språk och i flera versioner. Versioner kan hanteras på två principiellt olika sätt:

- **A. Ett bygge per version.** Varje version är en git-gren eller tagg som byggs för sig och läggs under en egen sökväg, till exempel `/2025/` och `/latest/`. En gemensam versionsväljare läser en `versions.json`. Detta fungerar med alla generatorer, och gamla versioner byggs inte om. Exempel: `mike` för MkDocs. Samma mönster går att återskapa för VitePress, Hugo och Starlight.
- **B. Ögonblicksbilder i samma bygge.** Äldre versioner kopieras in i mappar i samma repo och byggs samtidigt. Det är enkelt att se alla versioner på ett ställe, men rättelser måste göras i flera kopior och bygget växer. Exempel: Docusaurus, `starlight-versions`.

Med A behöver generatorn bara ha bra stöd för flera språk. Versionshanteringen läggs då i bygg- och publiceringskedjan.

| | Flera språk | Flera versioner |
|---|---|---|
| **MkDocs / ProperDocs** | Plugin (`mkdocs-static-i18n`) eller ett bygge per språk + Materials språkväljare | `mike` (A) + Materials versionsväljare |
| **Zensical** | Ett bygge per språk + språkväljare; ingen inbyggd hantering av översatt innehåll | Inget inbyggt stöd; `mike` som lösning (A) |
| **VitePress** | Inbyggt (`locales`, en mapp per språk, språkväljare) | Plugin (`@viteplus/versions`, B) eller A |
| **Astro + Starlight** | Inbyggt, med ersättningssida när en översättning saknas | Plugin `starlight-versions` (B, pre-1.0, oklar aktivitet) eller A |
| **Hugo** | Inbyggt och mycket moget (översättningar och UI-texter) | A; teman som Docsy har versionsmeny |
| **Docusaurus** | Inbyggt | Inbyggt (B) |
| **mdBook** | Saknas (separata böcker per språk) | Saknas (A) |

**Konsekvens:**

- Kravet gynnar Hugo, VitePress och Starlight framför MkDocs-spåret.
- MkDocs-spåret (inklusive Zensical och ProperDocs) klarar båda kraven, men bara med plugins och externa verktyg, samtidigt som plattformen är på väg ut.
- Docusaurus, som annars valts bort som för tungt (React), blir intressant om versioner som ögonblicksbilder i samma bygge (B) föredras. Det är det enda alternativet med både språk och versioner inbyggt.
- Valet mellan A och B påverkar arbetssättet mer än valet av ramverk.

`docs/dcat/` har redan versioner som mappar (`2.0.0`, `2.2.0`, `3.0.0`, `3.0.1`). Behövs versioner av själva specifikationerna, av användardokumentationen eller av båda?

## Rekommendation

1. **Kort sikt (nu):** Lås versionerna av MkDocs och Python i imagen `metasolutions/mkdocs`, så att en ombyggnad inte råkar dra in MkDocs 2.0. Inget annat brådskar.
2. **Medellång sikt (före maj 2027):** Välj målplattform utifrån vem som förvaltar siten:
   - **Främst skribenter, med minimal förändring:** Zensical, när det har mognat, eller ProperDocs som en tillfällig lösning.
   - **Lätt och underhållet, med Node i bygget:** **VitePress** (förstahandsval). Inbyggt stöd för flera språk; versioner som ett bygge per version (A).
   - **Ingen pakethantering alls:** **Hugo**. Det mest mogna stödet för flera språk, men räkna med mer temaarbete. Med kravet på flera språk är Hugo ett likvärdigt förstahandsval.
   - **Versioner som ögonblicksbilder i samma bygge (B), med både språk och versioner inbyggda:** Docusaurus.
   - **Utvecklare i förvaltningen och behov av flera språk eller rikare innehåll:** Astro + Starlight.
3. **Ta hänsyn till DCAT-AP-SE**, som i dag är byggt för Jekyll, om båda på sikt ska samlas under samma generator.

## Migreringssteg (för VitePress, Starlight eller Hugo)

1. Sätt upp en prototyp i en separat gren med 2–3 representativa sidor, till exempel `index.md`, `catalog/start.md` och en DCAT-sida.
2. Flytta över menyn från `nav` i `mkdocs.yml`, inklusive de externa länkarna.
3. Konvertera admonitions: `!!! note` blir `::: tip` eller `:::note` (5 filer).
4. Kontrollera och skriv vid behov om de cirka 60 `.md`-länkarna (endast för Starlight och Hugo). Slå på kontroll av döda länkar i bygget.
5. Bygg om DIGG-profilen (header, footer, logotyp, färger, copyright) som tema eller komponenter. Detta är den största delen av arbetet.
6. Konfigurera sökning för svenska.
7. Lös hur DCAT-AP-SE kopplas in, i dag via `docs/syncDCAT.sh`.
8. Behåll samma URL:er eller sätt upp omdirigeringar. MkDocs använder `/sida/`.
9. Gör en tillgänglighetsgranskning (WCAG) mot tillgänglighetsredogörelsen.
10. Ersätt `serve.sh` och `build.sh` och uppdatera `README.md` och `CLAUDE.md`.

## Öppna frågor

- Vem förvaltar siten framöver: skribenter, utvecklare eller båda?
- Är Node acceptabelt i byggkedjan, eller är "ingen pakethantering" ett krav?
- Vilka språk ska stödjas (sv + en?), och ska en sida som saknar översättning visa den svenska versionen?
- Vad ska versioneras: användardokumentationen, specifikationerna eller båda? Hur många versioner ska hållas publicerade?
- Ska versionerna byggas var för sig (A) eller samtidigt i samma bygge (B)?
- Ska DCAT-AP-SE-dokumentationen byggas med samma generator?
- Vilka krav ställer DIGG på grafisk profil och tillgänglighet?

## Källor

- [What MkDocs 2.0 means for your documentation projects – Material for MkDocs](https://squidfunk.github.io/mkdocs-material/blog/2026/02/18/mkdocs-2.0/)
- [Material for MkDocs (EOL 5 maj 2027)](https://squidfunk.github.io/mkdocs-material/)
- [Zensical – A modern static site generator](https://squidfunk.github.io/mkdocs-material/blog/2025/11/05/zensical/)
- [Zensical – MkDocs-kompatibilitet](https://zensical.org/docs/compatibility/mkdocs/)
- [ProperDocs: Our continuation of MkDocs and a warning regarding "MkDocs 2.0"](https://github.com/orgs/ProperDocs/discussions/33)
- [Astro – What's new, March 2026](https://astro.build/blog/whats-new-march-2026/)
- [@astrojs/starlight CHANGELOG (0.39.3)](https://unpkg.com/@astrojs/starlight@0.39.3/CHANGELOG.md)
- [starlight-versions – About Versioning](https://starlight-versions.vercel.app/guides/about-versioning)
- [Starlight – Support for Versioned Docs #957](https://github.com/withastro/starlight/discussions/957)
- [@viteplus/versions – guide](https://viteplus.github.io/versions/guide)
- [Zensical – versionering med mike (blogg)](https://ba-calderonmorales.github.io/my-life-as-a-dev/latest/docs-as-code/workflow/versioning)
- [Zensical – internationalisering (blogg)](https://ba-calderonmorales.github.io/my-life-as-a-dev/latest/docs-as-code/zensical/internationalization/)
