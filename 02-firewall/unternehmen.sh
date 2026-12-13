#!/bin/bash
# Skript 3: UNTERNEHMEN - nur was die Werft SWDS braucht, ist erlaubt. Alles andere bleibt gesperrt.
. /firewall/gemeinsam.sh

# --- Grundlagen ---
iptables -A INPUT -i lo -j ACCEPT
iptables -P OUTPUT ACCEPT
iptables -A INPUT -m conntrack --ctstate INVALID -j DROP
iptables -A FORWARD -m conntrack --ctstate INVALID -j DROP
# Antworten auf erlaubte Verbindungen durchlassen
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# --- Zugriff auf die Firewall selbst ---
iptables -A INPUT -i "$BETRIEB" -p udp --dport 67 -j ACCEPT                  # DHCP: Adresse holen
for NETZ in "$BETRIEB" "$PRODUKTION"; do
  iptables -A INPUT -i "$NETZ" -p udp --dport 53 -j ACCEPT                   # DNS: Namen auflösen
  iptables -A INPUT -i "$NETZ" -p tcp --dport 53 -j ACCEPT
done
iptables -A INPUT -i "$BETRIEB" -p icmp --icmp-type echo-request -m limit --limit 5/second -j ACCEPT   # Ping

# --- Betrieb -> Internet ---
# 80/443 Webseiten, 587 E-Mail senden, 993 E-Mail lesen
iptables -A FORWARD -i "$BETRIEB" -o "$INTERNET" -p tcp -m multiport --dports 80,443,587,993 -j ACCEPT

# --- Betrieb -> Produktion ---
# Nur der Konstruktions-PC darf Pläne auf der Dateiablage öffnen
iptables -A FORWARD -i "$BETRIEB" -o "$PRODUKTION" -s "$PC_KONSTRUKTION" -d "$SERVER_PRODUKTION" -p tcp --dport 445 -j ACCEPT

# Absichtlich NICHT erlaubt:
#   Internet -> intern      kein Dienst der Werft muss von außen erreichbar sein
#   Produktion -> Internet  dort laufen alte Systeme (Windows 7, Server 2012 R2)
#   Port 5938 (TeamViewer)  alte Version 14, Fernwartung nur nach Freigabe
