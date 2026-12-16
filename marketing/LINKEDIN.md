# LinkedIn — wekelijkse post-log

> Onderdeel van de wekelijkse LinkedIn-routine (zie scheduled task
> `weekly-linkedin-monetized-apps`). Deze routine gaat **alleen** over apps met
> een betaal-optie erin: Dicom Viewer (Tip Jar) en Duski (maandelijks
> abonnement). Elke week wordt hier de klaargezette post gelogd, zodat de
> routine kan afwisselen tussen apps en niet twee keer hetzelfde post.

## Log

<!-- Nieuwste bovenaan. Elke entry: datum, welke app, status (klaargezet/
     gepost), de tekst zelf. -->

## 2026-12-16 — Dicom Viewer
**Status:** klaargezet in composer (nog niet verzonden door Ed) — ingebouwde browser van de Claude-app, ingelogd als in/ed-cafferata. Beurt via rotatie: Dicom Viewer laatst op 25 nov (Duski 9 dec, Riskonacci 2 dec).

"Hoe groot is dat eigenlijk?" Dat is vaak de eerste vraag als iemand zijn eigen scan bekijkt. Tot nu toe kon Dicom Viewer daar niets mee.

Sinds 1 december staat versie 2.2 in de App Store, en daarin kun je afstanden in millimeters meten, direct op het beeld. De app gebruikt daarvoor de pixelafstand die in het DICOM-bestand zelf staat. Verder heeft de app een nieuwe, donkere interface, een knop om het contrast om te keren, een split-view op de iPad en ondersteuning voor 12 talen, waaronder Hindi, Japans en Koreaans.

Wat hetzelfde blijft: de DICOM-parser draait volledig op je toestel. Geen account, geen cloud.

De app is gratis. Wie het werk wil steunen, kan dat via de optionele Tip Jar.

👉 iOS: https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527
👉 Android: https://play.google.com/store/apps/details?id=info.cafferata.dicomviewer

#indiedev #iosdev #buildinpublic #DICOM

## 2026-11-25 — Dicom Viewer
**Status:** alleen tekst klaargezet (geen browserverbinding) — Chrome-extensie was verbonden, maar de toestemmingsprompt voor linkedin.com bleef opnieuw 5 minuten onbeantwoord (onbemande run), dus de composer is niet geopend. Beurt via gelijke stand: Dicom Viewer en Riskonacci stonden allebei op 18 nov, en bij gelijke stand gaat Dicom Viewer voor.

Radiologisch laboranten krijgen vaak als eersten de vraag: "Hoe bekijk ik deze scan thuis?" Het antwoord is meestal een cd, terwijl bijna niemand nog een cd-speler heeft.

Dicom Viewer opent röntgen-, CT-, MRI- en echobeelden direct op je telefoon of tablet. De DICOM-parser draait volledig op het toestel, er is een cine-player voor bewegende reeksen en je hebt window/level-presets. Geen account, geen cloud.

De afgelopen week heb ik de app voorgelegd aan beroepsverenigingen van radiographers in het VK, Ierland, Canada, Australië, Nieuw-Zeeland en Zuid-Afrika. Ik ben benieuwd of hij zo bij meer patiënten terechtkomt.

De app is gratis. Wie het werk wil steunen, kan dat via de optionele Tip Jar.

👉 iOS: https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527
👉 Android: https://play.google.com/store/apps/details?id=info.cafferata.dicomviewer

#indiedev #buildinpublic #radiography #DICOM

## 2026-11-18 — Dicom Viewer
**Status:** alleen tekst klaargezet (geen browserverbinding) — Chrome-extensie was verbonden, maar de toestemmingsprompt voor linkedin.com bleef 5 minuten onbeantwoord (onbemande run), dus de composer is niet geopend. NB: de wekelijkse runs van 29 okt t/m 11 nov zijn gemist (geen log-entries).

Wie een scan krijgt, krijgt vaak nog steeds een cd of USB-stick mee. En dan? Veel mensen hebben geen computer met cd-speler meer, en de meegeleverde viewer werkt niet op een Mac.

Daarvoor bouwde ik Dicom Viewer: een gratis app die röntgen-, CT-, MRI- en echobeelden rechtstreeks op je telefoon of tablet opent. Met een eigen on-device DICOM-parser, een cine-player voor bewegende beelden en window/level-presets. Geen account, geen cloud: alles blijft op je eigen toestel.

De afgelopen weken heb ik de app voorgesteld aan echografie-verenigingen in het VK, Australië/Nieuw-Zeeland en Canada, en staat The IT Crowd nu ook op Bluesky.

Wie het werk wil steunen, kan dat via de optionele Tip Jar.

👉 iOS: https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527
👉 Android: https://play.google.com/store/apps/details?id=info.cafferata.dicomviewer

#indiedev #iosdev #androiddev #buildinpublic #DICOM

## 2026-09-24 — Dicom Viewer
**Status:** alleen tekst klaargezet (geen browserverbinding) — Duski is nog steeds niet live in de App Store (App Store-lookup op `info.cafferata.duski` levert nog altijd 0 resultaten op), dus de beurt ging automatisch weer naar Dicom Viewer. NB: de wekelijkse runs van 9 en 16 september zijn gemist (geen log-entries).

Een app bouwen is één ding. Hem blijven onderhouden is iets anders, en juist dat onzichtbare werk bepaalt of hij over een jaar nog werkt.

Deze maand ging er een onderhoudsupdate (1.0.2) van Dicom Viewer naar Google Play: een bijgewerkte Android-bibliotheek, zodat de app blijft voldoen aan de eisen van Google Play. Geen nieuwe knoppen, wel een app die gewoon blijft werken. Ook heb ik de app voor het eerst bij Belgische medisch beeldvormers onder de aandacht gebracht.

Dicom Viewer is een gratis app die röntgen-, CT-, MRI- en echobeelden rechtstreeks op je telefoon of tablet opent. Hij heeft een eigen on-device DICOM-parser, een cine-player en window/level-presets. Geen account, geen cloud: alles blijft op je eigen toestel.

Wie het werk wil steunen, kan dat via de optionele Tip Jar.

👉 iOS: https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527
👉 Android: https://play.google.com/store/apps/details?id=info.cafferata.dicomviewer

#indiedev #iosdev #androiddev #buildinpublic #DICOM

## 2026-09-02 — Dicom Viewer
**Status:** gepost door Ed — Duski is nog steeds niet live in de App Store (App Store-lookup op de bundle-id levert nog altijd 0 resultaten op), dus de beurt ging automatisch weer naar Dicom Viewer.

Vorige week deelde ik hier de Nederlandse patiëntflyer voor Dicom Viewer — een simpel A4'tje dat scancentra kunnen ophangen, met uitleg hoe je de scan die je op cd of USB meekrijgt, meteen op je eigen telefoon bekijkt. Deze week is daar de Engelse versie bijgekomen, met QR-codes naar zowel de App Store (VS) als Google Play — zodat ook scancentra buiten Nederland 'm kunnen ophangen.

Dicom Viewer is een gratis app die röntgen-, CT-, MRI- en echobeelden rechtstreeks op je telefoon of tablet opent — met een eigen on-device DICOM-parser, cine-player en window/level-presets. Geen account, geen cloud: alles blijft op je eigen toestel. Beschikbaar voor iOS én Android.

Live sinds 1 juli, met een optionele Tip Jar voor wie het werk wil steunen.

👉 iOS: https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527
👉 Android: https://play.google.com/store/apps/details?id=info.cafferata.dicomviewer

#indiedev #iosdev #androiddev #buildinpublic #DICOM

## 2026-08-19 — Dicom Viewer
**Status:** gepost door Ed — Duski is nog steeds niet live in de App Store (App Store-indiening voorbereid, wacht op afronding Apple Developer-accountverificatie), dus de beurt ging automatisch weer naar Dicom Viewer.

Deze week verschoof de focus bij Dicom Viewer even van artsen en radiologen naar de patiënt zelf. Ik maakte een simpele A4-flyer die scancentra kunnen ophangen of meegeven: in gewone taal uitgelegd hoe je de scan die je op cd of USB meekrijgt, meteen op je eigen iPhone of Android-telefoon bekijkt.

Dicom Viewer is een gratis app die röntgen-, CT-, MRI- en echobeelden rechtstreeks op je telefoon of tablet opent — met een eigen on-device DICOM-parser, cine-player en window/level-presets. Geen account, geen cloud, alles blijft op je eigen toestel. Inmiddels ook live op Android naast iOS.

Live sinds 1 juli, met een optionele Tip Jar voor wie het werk wil steunen.

👉 iOS: https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527
👉 Android: https://play.google.com/store/apps/details?id=info.cafferata.dicomviewer

#indiedev #iosdev #androiddev #buildinpublic #DICOM

## 2026-08-12 — Dicom Viewer
**Status:** gepost door Ed — Duski is nog steeds niet live in de App Store (App Store-indiening voorbereid, wacht op afronding Apple Developer-accountverificatie), dus de beurt ging automatisch weer naar Dicom Viewer.

Deze week ontdekte ik weer een nieuwe hoek van de medische beeldenwereld: SIIM, de Society for Imaging Informatics in Medicine, en AHRA, de Amerikaanse vereniging voor imaging management — professionals die niet zelf scannen, maar wel verantwoordelijk zijn voor hoe ziekenhuizen met hun beeldarchieven omgaan. Elke week blijkt de DICOM-wereld weer een paar lagen dieper te zitten dan ik dacht.

Dicom Viewer is een gratis iOS-app die röntgen-, CT-, MRI- en echobeelden rechtstreeks op je iPhone of iPad opent — met een eigen on-device DICOM-parser, cine-player en window/level-presets. Geen account, geen cloud, alles blijft op je toestel.

Live sinds 1 juli, met een optionele Tip Jar voor wie het werk wil steunen.

👉 https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527

#indiedev #iosdev #buildinpublic #DICOM

## 2026-08-05 — Dicom Viewer
**Status:** klaargezet in composer (nog niet verzonden door Ed) — Duski is nog steeds niet live in de App Store (App Store-indiening voorbereid, wacht op afronding Apple Developer-accountverificatie), dus de beurt ging automatisch weer naar Dicom Viewer.

Elke week ontdek ik weer een nieuwe hoek van de medische wereld die met DICOM-bestanden werkt. Deze week waren dat onder meer neurologen (NVNG), nucleaire geneeskunde in India (SNMI) en kaakchirurgie-radiologen in de VS (AAOMR) — en 's avonds vond ik nog drie nieuwe kandidaten: echoscopisten in Nederland, de Amerikaanse vereniging voor nucleaire geneeskunde (SNMMI) en radiografen in India.

Dicom Viewer is een gratis iOS-app die röntgen-, CT-, MRI- en echobeelden rechtstreeks op je iPhone of iPad opent — met een eigen on-device DICOM-parser, cine-player en window/level-presets. Geen account, geen cloud, alles blijft op je toestel.

Live sinds 1 juli, met een optionele Tip Jar voor wie het werk wil steunen.

👉 https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527

#indiedev #iosdev #buildinpublic #DICOM

## 2026-07-29 — Dicom Viewer
**Status:** klaargezet in composer (nog niet verzonden door Ed) — Duski is nog steeds niet live in de App Store (Apple Developer-accountverificatie nog geblokkeerd), dus de beurt ging automatisch weer naar Dicom Viewer.

Wist je dat DICOM — het bestandsformaat van medische scans — niet alleen bij mensen wordt gebruikt, maar ook in de diergeneeskunde? Deze week ontdekte ik dat dierenartsen en veterinaire radiologen precies hetzelfde probleem hebben als menselijke patiënten: een CD of USB met scanbestanden die nergens fatsoenlijk op open gaan.

Daarom bouwde ik Dicom Viewer: een iOS-app die DICOM-bestanden — röntgen, CT, MRI, echo — rechtstreeks op je iPhone of iPad opent. Geen account, geen cloud, alles blijft op je eigen toestel.

Deze week heb ik naast de gebruikelijke radiologieverenigingen ook de veterinaire hoek verkend (ACVR) en universiteiten in de VS en India benaderd (ACR-regio's, AIIMS) — steeds op zoek naar mensen die de app echt kunnen gebruiken en testen.

De app is gratis, met een eigen on-device DICOM-parser en een optionele Tip Jar voor wie het werk wil steunen.

👉 https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527

#indiedev #iosdev #buildinpublic #DICOM

## 2026-07-22 — Dicom Viewer
**Status:** klaargezet in composer (nog niet verzonden door Ed) — Duski is nog steeds niet live in de App Store (Apple Developer-accountverificatie nog geblokkeerd), dus de beurt ging automatisch weer naar Dicom Viewer.

Een tijdje geleden bouwde ik iets kleins maar nuttigs: Dicom Viewer, een iOS-app die de DICOM-scanbestanden opent die je in het ziekenhuis meekrijgt op cd of USB — röntgen, CT, MRI, echo — rechtstreeks op je iPhone of iPad. Geen account, geen cloud, alles blijft op je eigen toestel.

Sinds 1 juli staat versie 2.1 live in de App Store, en deze week heb ik vooral de wereld in gebeld en gemaild: radiologieverenigingen en vaktijdschriften in onder meer de VS, India en Nederland benaderd (denk aan AIUM, ISRT, ASRT en Medical Dialogues), en de X- en Instagram-kanalen van de app beginnen te lopen.

De app is gratis, met een eigen on-device DICOM-parser, een cine-player voor series en window/level-presets voor radiologen — en een optionele Tip Jar voor wie het werk wil steunen.

👉 https://apps.apple.com/nl/app/dicom-viewer-by-the-it-crowd/id1483496527

#indiedev #iosdev #buildinpublic #DICOM

## 2026-07-15 — Dicom Viewer (extra, geen onderdeel van de wekelijkse afwisseling)
**Status:** beide gepost door Ed — twee losse tester-oproepen gericht op specifieke netwerken (VS + India) i.p.v. de gebruikelijke ene wekelijkse post.

### VS (Engels)

A few weeks ago I built something small but useful: Dicom Viewer, an iOS app that opens the DICOM scan files hospitals hand you on a CD or USB — X-ray, CT, MRI, ultrasound — directly on your iPhone or iPad. No account, no cloud, everything stays on your own device.

It's been live on the App Store (including the US) since July 1, and this week I've been reaching out to radiology communities and developer directories to get it in front of people who'd actually use it.

Now I could use some help from my US network specifically: if you (or someone you know) has real DICOM files lying around — from a hospital visit, clinic, or imaging center — I'd love for you to try opening them in the app and tell me what breaks, what's confusing, or leave a quick review. It's free, with an optional Tip Jar if you want to support the work.

👉 https://apps.apple.com/us/app/dicom-viewer-by-the-it-crowd/id1483496527

#indiedev #iosdev #buildinpublic #DICOM

### India (Hindi)

कुछ हफ्ते पहले मैंने एक ऐप बनाया — Dicom Viewer — जो अस्पताल से मिली CD या USB पर मौजूद स्कैन (X-ray, CT, MRI, अल्ट्रासाउंड) को सीधे iPhone या iPad पर खोलने देता है। कोई अकाउंट नहीं, कोई क्लाउड नहीं — सब कुछ आपके अपने डिवाइस पर रहता है।

1 जुलाई से यह ऐप App Store पर लाइव है (भारत सहित), और इस हफ्ते मैंने रेडियोलॉजी समुदायों और डेवलपर डायरेक्टरीज़ तक पहुंचने का काम किया, ताकि यह ज़्यादा सही लोगों तक पहुंच सके।

अब मुझे भारत में अपने नेटवर्क से थोड़ी मदद चाहिए: अगर आपके पास (या आपके किसी परिचित के पास) असली DICOM फाइलें हैं — किसी अस्पताल, क्लिनिक या स्कैन सेंटर से — तो कृपया ऐप में खोलकर आज़माएं और बताएं क्या ठीक से काम नहीं करता, क्या समझने में मुश्किल है, या बस एक छोटा रिव्यू दें। ऐप मुफ़्त है, साथ में एक वैकल्पिक Tip Jar भी है अगर आप काम को सपोर्ट करना चाहें।

👉 https://apps.apple.com/in/app/dicom-viewer-by-the-it-crowd/id1483496527

#indiedev #iosdev #buildinpublic #DICOM

## 2026-07-12 — Dicom Viewer
**Status:** gepost door Ed (tekst iets aangepast t.o.v. het concept — zie hieronder de definitieve, gepubliceerde versie)

Sinds 1 juli staat Dicom Viewer live in de App Store (NL + VS), en deze week ging ik vooral de boer op met de app: DICOM-vergelijkingssites benaderd, een featurelijst naar MEDevel gestuurd (zij schreven eerder al over DICOM-apps voor artsen en radiologen) en de listing op AlternativeTo staat inmiddels live.

Het idee erachter is simpel: je krijgt in het ziekenhuis vaak een cd of USB-stick met scans mee, maar geen makkelijke manier om ze te bekijken zonder een ziekenhuiscomputer. Dicom Viewer opent röntgen-, CT-, MRI- en echobeelden direct op je iPhone of iPad — volledig on-device, geen account, geen cloud.

Binnenkort volgt ook een launch op Product Hunt. De app is gratis, met een optionele Tip Jar voor wie het werk wil steunen.

Ik zoek nog steeds wat testers die met bestanden de viewer kunnen testen?
Wie-o-Wie kan me helpen met testen?

👉 https://lnkd.in/ewtGSwvv

#indiedev #iosdev #buildinpublic #DICOM
