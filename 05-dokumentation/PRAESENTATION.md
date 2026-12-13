# Vorbereitung auf die Präsentation

Folien: [PowerPoint](Praesentation_Projektaufgabe1.pptx) und [PDF](Praesentation_Projektaufgabe1.pdf).
Unter jeder Folie stehen Notizen. Dauer: etwa 10 bis 12 Minuten.

## Wer macht was?

| Zeit | Folie | Wer | Inhalt |
|---|---|---|---|
| 0:00 | 1–2 | **Anas** | Begrüßung, Auftrag, unsere Frage |
| 1:30 | 3–4 | **Marx** | Docker statt Raspberry Pi, Aufbau |
| 3:30 | 5–6 | **Mazen** | Firewall-Skripte und Regeln |
| 5:30 | 7 | **Leho** | Suricata |
| 6:30 | 8 | **Anas** | Live-Demo |
| 8:30 | 9 | **Marx** | Ergebnis der 6 Pentests |
| 9:30 | 10 | **Mazen** | Schwächen und Lösungen |
| 10:30 | 11 | **Leho** | Fazit |

## Das müssen alle können

Jeder kann zu jedem Teil gefragt werden. Diese fünf Sätze sollte jeder auswendig erklären können:

1. Unsere **Frage**: Kann eine Firewall verhindern, dass ein Angreifer die Produktion erreicht?
2. Die **Firewall** blockiert. Das **IDS** meldet.
3. **Offen** = alles erlaubt. **Geschlossen** = alles verboten. **Unternehmen** = nur das Nötige erlaubt.
4. **6 Pentests** = 3 Skripte × 2 Richtungen (außen und innen).
5. Ergebnis: Nur bei „Unternehmen“ ist die Produktion geschützt **und** die Konstruktion kann arbeiten.

## Sprechtext

Bitte nicht ablesen. Lest den Text ein paar Mal und sagt ihn dann mit eigenen Worten.

### Anas: Folie 1 und 2

> Hallo, wir sind Anas, Marx, Mazen und Leho. In unserer Belegarbeit ging es um Ransomware bei der Werft SWDS.
> Ein Klick im Büro konnte die ganze Produktion stoppen. Heute zeigen wir, ob man das technisch verhindern kann.
>
> Die Aufgabe hatte fünf Teile: Access Point, Firewall, IDS, Pentests und Dokumentation. Den Access Point haben wir in
> Docker nachgebildet, weil wir keinen Raspberry Pi haben. Unsere Frage ist: Kann eine Firewall verhindern, dass ein
> Angreifer die Produktion erreicht? Marx zeigt euch jetzt den Aufbau.

### Marx: Folie 3 und 4

> Ein Docker-Container spielt bei uns den Raspberry Pi. Er gibt jedem Gerät automatisch eine Adresse, das heißt DHCP.
> Er übersetzt Namen in Adressen, das ist DNS. Und er verbindet alle mit dem Internet, das ist NAT.
> Wir benutzen die gleichen Programme wie auf dem Pi. Nur den echten Funk haben wir nicht getestet.
>
> Wir haben drei Netze: Internet, Büro und Produktion. In der Mitte steht die Firewall. Wer von einem Netz in ein anderes
> will, muss da durch. Wir haben zwei Angreifer: einen im Internet und einen, der schon im Büro ist.
> Mazen erklärt jetzt die Firewall.

### Mazen: Folie 5 und 6

> Wir haben drei Skripte geschrieben. Das erste erlaubt alles. Das zweite verbietet alles. Beides ist für eine Firma
> keine Lösung. Das dritte verbietet zuerst alles und erlaubt dann nur, was die Werft wirklich braucht.
>
> Ein Port ist wie eine Tür für einen Dienst. Das Büro darf ins Internet und E-Mails lesen. In die Produktion darf nur
> ein einziger PC, der von der Konstruktion, und nur auf die Dateifreigabe. Vom Internet kommt niemand herein.
> TeamViewer ist gesperrt, weil die Werft eine alte Version benutzt. Leho zeigt jetzt, wie wir Angriffe erkennen.

### Leho: Folie 7

> Die Firewall ist das Türschloss. Unser IDS, Suricata, ist die Alarmanlage. Es blockiert nichts, aber es meldet.
> Wir haben fünf eigene Regeln. Zum Beispiel: Wenn jemand viele Ports schnell ausprobiert, ist das ein Portscan.
> Wichtig ist auch Regel 3: Wenn ein normaler Büro-PC in die Produktion will, ist er vielleicht infiziert.
> Anas zeigt euch das jetzt live.

### Anas: Folie 8, Live-Demo

Demo starten (siehe unten) und vor jedem Enter einen Satz sagen:

> **Schritt 1:** Der Angreifer sitzt im Büro. Die Firewall ist offen. Er liest einfach den geheimen Plan.
>
> **Schritt 2:** Jetzt aktivieren wir unsere Regeln. Gleicher Angriff, aber keine Verbindung.
>
> **Schritt 3:** Die Konstruktion kommt weiter an die Pläne. Die Arbeit läuft also.
>
> **Schritt 4:** Und Suricata hat den Angriff gemeldet. Marx zeigt euch jetzt alle Ergebnisse.

### Marx: Folie 9

> Wir haben jedes Skript von außen und von innen getestet, also sechs Pentests. Bei „Offen“ konnten beide Angreifer den
> Plan kopieren. Bei „Geschlossen“ und „Unternehmen“ nicht. Aber bei „Geschlossen“ kann auch niemand arbeiten.
> Nur „Unternehmen“ schafft beides. Suricata hat alle sechs Angriffe gemeldet. Mazen sagt jetzt, was noch fehlt.

### Mazen: Folie 10

> Unsere Lösung ist nicht perfekt. Der Server im Büro ist für den Angreifer im selben Netz immer erreichbar, denn dieser
> Verkehr geht nicht über die Firewall. Er braucht ein eigenes Netz. Außerdem erkennen wir den Konstruktions-PC nur an
> seiner IP-Adresse, und die kann man fälschen. Und wenn genau dieser PC infiziert ist, hilft die Firewall nicht.

### Leho: Folie 11

> Die Antwort auf unsere Frage ist: Ja, in unserem Test hat die Firewall beide Angreifer von der Produktion ferngehalten.
> Getrennte Netze allein reichen aber nicht, man braucht die richtigen Regeln. Gegen Ransomware bleiben auch Backups,
> Updates und Schulungen nötig. Danke! Habt ihr Fragen?

## Live-Demo starten

Im Projektordner ein Terminal öffnen.

Windows: `powershell -ExecutionPolicy Bypass -File 05-dokumentation\demo.ps1`

Mac und Linux: `bash 05-dokumentation/demo.sh`

Das Skript prüft zuerst, ob alle 8 Container laufen. Danach geht es mit Enter Schritt für Schritt weiter.

**Wenn etwas nicht klappt:** ruhig bleiben, sagen „Wir zeigen euch das gespeicherte Ergebnis“ und zu Folie 9 gehen.

## Mögliche Fragen

### Marx: Access Point, Aufbau, Pentests

**Warum habt ihr keinen Raspberry Pi benutzt?**
Wir hatten keinen. DHCP, DNS, NAT, Firewall und IDS laufen mit den gleichen Programmen. Es fehlt nur der Funk.

**Was müsste man für einen echten Pi ändern?**
`hostapd` für das WLAN dazunehmen und die Netzwerknamen und Adressen anpassen. Eine Vorlage für `hostapd` liegt im Projekt,
wir haben sie aber nicht getestet.

**Was macht nmap?**
Es klopft an vielen Ports und schaut, welche antworten. „Filtered“ heißt: keine Antwort, meist wegen einer Firewall.

**Ist der Test von außen realistisch?**
Er ist strenger als die Wirklichkeit. Unser Angreifer kennt den Weg ins interne Netz. Im echten Internet werden private
Adressen nicht weitergeleitet.

### Mazen: Firewall

**Was ist der Unterschied zwischen INPUT und FORWARD?**
INPUT ist Verkehr zur Firewall selbst. FORWARD ist Verkehr durch die Firewall in ein anderes Netz.

**Warum DROP und nicht REJECT?**
Bei DROP bekommt der Angreifer keine Antwort. Das macht Scans langsamer. REJECT wäre bei der Fehlersuche bequemer.

**Was bedeutet ESTABLISHED?**
Antworten auf Verbindungen, die schon erlaubt wurden, dürfen zurück. Sonst könnte man keine Webseite laden.

**Welche Ports würden in echt noch fehlen?**
Zum Beispiel die für das Active Directory, mit dem sich Windows-PCs anmelden. Das haben wir nicht nachgebaut.

**Warum ist der Server im Büro immer offen?**
Angreifer und Server sind im selben Netz und sprechen direkt miteinander. Der Verkehr geht nicht über die Firewall.

### Leho: Suricata

**Was ist der Unterschied zwischen IDS und IPS?**
Ein IDS meldet nur. Ein IPS blockiert auch. Suricata kann beides, wir nutzen es als IDS.

**Warum meldet Suricata auch blockierte Angriffe?**
Suricata liest direkt an der Netzwerkkarte mit, bevor die Firewall entscheidet.

**Wie erkennt ihr einen Portscan?**
Ab 15 neuen Verbindungsversuchen von einer Adresse in 10 Sekunden gibt es einen Alarm.

**Gibt es Fehlalarme?**
Ja, das ist möglich, zum Beispiel wenn ein Programm viele Verbindungen schnell öffnet. Dann passt man die Grenze an.

### Anas: Gesamtbild und Docker

**Stoppt das Ransomware?**
Es stoppt im Test den Weg vom Büro in die Produktion. Die Phishing-Mail und der erste PC sind damit nicht geschützt.

**Eure Belegarbeit nimmt ein gemeinsames Netz an. Der Netzplan zeigt aber zwei Firewalls?**
Stimmt, das haben wir im Projekt korrigiert. Eine Trennung ohne gute Regeln hilft aber nicht. Das zeigt „Offen“.

**War das Scannen erlaubt?**
Ja, wir haben nur unsere eigenen Container in einem abgeschotteten Labor angegriffen.

**Habt ihr KI benutzt?**
Ehrlich antworten: wofür ihr sie genutzt habt, und was ihr selbst geprüft und verstanden habt.

**Wenn ihr etwas nicht wisst:** „Das haben wir nicht getestet, wir würden es so prüfen: …“ ist eine gute Antwort.

## Checkliste

**Am Tag davor**
- [ ] Jeder hat das Projekt gestartet und die Demo einmal selbst gemacht
- [ ] Jeder liest die Anleitung zu seinem Teil: Marx [01](../01-access-point/README.md) und [04](../04-pentests/README.md),
      Mazen [02](../02-firewall/README.md), Leho [03](../03-ids/README.md), Anas [00](../00-vorbereitung/README.md) und alles andere im Überblick
- [ ] Zweimal zusammen üben und die Zeit messen
- [ ] Gegenseitig die Fragen oben stellen
- [ ] Ein zweiter Laptop im Team kann die Demo auch zeigen

**30 Minuten vorher**
- [ ] Laptop am Strom, VPN aus, Docker Desktop läuft
- [ ] `docker compose up -d`, danach die Demo einmal komplett testen
- [ ] Schrift im Terminal groß stellen (Strg und Plus)
- [ ] Folien und PDF offen, Benachrichtigungen aus
