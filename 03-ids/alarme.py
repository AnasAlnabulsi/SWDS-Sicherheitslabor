#!/usr/bin/env python3
"""Zeigt die letzten Alarme lesbar an.  alarme [Anzahl]"""
import json
import sys

anzahl = int(sys.argv[1]) if len(sys.argv) > 1 else 20
zeilen = []
try:
    with open("/data/eve.json", encoding="utf-8") as datei:
        for zeile in datei:
            try:
                a = json.loads(zeile)
            except ValueError:
                continue  # letzte Zeile wird gerade geschrieben
            if a.get("event_type") == "alert":
                zeilen.append(f"{a['timestamp'][:19].replace('T', ' ')}  {a['src_ip']:>13} -> "
                              f"{a['dest_ip']}:{a.get('dest_port', '-')}  {a['alert']['signature']}")
except FileNotFoundError:
    pass
print("\n".join(zeilen[-anzahl:]) or "Noch keine Alarme.")
