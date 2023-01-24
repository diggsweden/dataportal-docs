# Hantera organisationer och skördningskällor

I EntryScape Registry är varje organisation också en skördningskälla. Det innebär att en organisation behöver skapas först för att kunna skörda datakatalog.

Detta kapitel beskriver hur skördningskällor skapas och hanteras.

## Lägga till en organisation

Klicka på skapningsknappen <input type="button" value="+"> i övre högra hörnet för att skapa en organisation. Endast några få detaljer är nödvändiga: organisationens namn, en kort beskrivning, vilken typ av datakatalog det handlar om (DCAT, CKAN, etc) och skördningskällans webbadress.

![Skärmdump av skapningsdialogen](img/organization_creation.png)

Efter att organisationen har skapats kan det ta lite tid tills webbadressen är kontrollerad och skördad ifrån.

Genom att klicka på kugghjulet <input type="button" value= "⚙"> i organisationens listrad kan du komma åt konfigurationsdialogen för att redigera organisationen och skördningsdetaljerna.

## Kontrollera skördningsstatus

En organisations skördningstatus kan nås genom att klicka på organisationens listrad eller genom att klicka på motsvarande menyalternativ som nås via kugghjulet <input type="button" value="⚙">.

De senaste skördningsförsöken visas med viss grundläggande statistik, t.ex. mängd datamängder som har skördats. Om en skördningskälla hittades är det möjligt att få tillgång till en valideringsrapport per skördningsförsök.

Knappen "Skörda om" lägger till organisationen i skördningskön och ett nytt skördningsförsök kommer att genomföras inom en kort stund.

![Skärmdump av skördningsstatus](img/harvesting_status.png)

## Rensa metadatakatalog

För att rensa er datakatalog ändrar ni skördningskällan från en trasig katalog till en tom datakatalog som inte levererar ny metadata eller valideringsfel. För att göra detta gör du enligt följande:

1. Börja med att logga in som administratör för din organisation och katalog på [admin.dataportal.se](https://admin.dataportal.se/signin).
2. Klicka sedan på Statusrapport.
3. Klicka sedan på din sektor. Är du kommun, region eller statlig myndighet klicka på "Offentlig sektor".
4. Använd sedan sök för att gå till din organisation som har en felaktig katalog. Sök på organisationens formella namn. T.ex. söker DIGG på "Myndigheten för Digital förvaltning".
5. Klicka sedan på din organisation i resultatet.
6. I den popup som kommer upp så klicka på fliken "Information".  
7. Under rubriken "Skördningskälla" ser du länken till din trasiga katalog som du vill ändra.
8. Klicka på Redigera uppe till höger.
9. När du får upp redigeringsrutan - skrolla ned till "Skördningskälla" ("Harvesting source*").
10. Ersätt den felaktiga länken genom att markera den och klistra in följande länk vilket är en tom metadatakatalog som har tagits fram av DIGG: http://admin.dataportal.se/empty.rdf.
11. Klicka sedan på "Spara".
12. Se och bekräfta att du nu har länken http://admin.dataportal.se/empty.rdf under rubriken "Skördningskälla" / Harvesting Source.
13. Nu behöver du skörda den nya katalogen för att rensa bort dina gamla metadata. Därför ska du klicka på fliken "Status" i popup-rutan.
14. Klicka sedan på blå knappen "Skörda om" ("Reharvest").
15. Invänta att skördningen är klar. Efter 5-10 minuter kan du kan klicka på uppdatera-ikonen bredvid blå knappen "Skörda om" och se att jobbet är klart.
16. Grattis! Du har nu bytt till en tom metadatakatalog och rensat gammal metadata från din organisation!