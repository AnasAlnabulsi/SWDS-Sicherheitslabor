# Live-Demo für die Präsentation (Windows). Nach jedem Schritt Enter drücken.
#   powershell -ExecutionPolicy Bypass -File 05-dokumentation\demo.ps1
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Set-Location (Join-Path $PSScriptRoot "..")
function Schritt($Text) {
    Write-Host ""
    Read-Host "Weiter mit Enter" | Out-Null
    Clear-Host
    Write-Host "=== $Text ===" -ForegroundColor Yellow
    Write-Host ""
}
function Labor {
    Write-Host "> docker compose exec $args" -ForegroundColor DarkGray
    docker compose exec -T @args
}

Write-Host "SWDS-Sicherheitslabor: Live-Demo" -ForegroundColor Yellow
$laufend = @(docker compose ps --status running --services)
if ($laufend.Count -ne 8) {
    Write-Host "Es laufen nur $($laufend.Count) von 8 Containern. Bitte zuerst: docker compose up -d" -ForegroundColor Red
    exit 1
}
Write-Host "Alle 8 Container laufen."

Schritt "1. OHNE SCHUTZ: Der Angreifer im Büro liest den geheimen Plan"
Labor firewall modus offen
Labor angreifer-innen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"

Schritt "2. MIT SCHUTZ: Der gleiche Angriff mit unseren Firewall-Regeln"
Labor firewall modus unternehmen
Labor angreifer-innen timeout 5 smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
if ($LASTEXITCODE -ne 0) { Write-Host "KEINE VERBINDUNG: Die Firewall hat den Angriff blockiert." -ForegroundColor Green }
else { Write-Host "ACHTUNG: Der Angriff hat funktioniert!" -ForegroundColor Red }

Schritt "3. DIE ARBEIT GEHT WEITER: Die Konstruktion öffnet ihre Pläne"
Labor client-konstruktion smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"

Schritt "4. DER ALARM: Suricata hat den Angriff gemeldet"
Labor ids alarme 4
Write-Host ""
Write-Host "Ende der Demo. Die Firewall steht auf: unternehmen" -ForegroundColor Yellow
