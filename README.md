# Einleitung
Es wird in zwei Schritten heruntergeladen:
1. Informationen über die Flüge (flights.sh)
2. IGC Dateien zu den Flügen (download-igc.sh)
Das erste Script legt eine flights.csv an in der die Informationen über die Flüge enthalten sind.  Das zweite Script nutzt diese CSV Datei um die Flüge herunterzuladen. 
# Verwendung
1. Repository Klonen
2. Mit einer Shell (Terminal, PowerShell) in den Ordner Navieren
3. Aus dem Browser den Cookie Kopieren
3.1. Browser öffnen und in OLC anmelden
3.2. Entwicklerwerkzeuge öffnen und aus dem "Netzwerk" Verkehr einen Request aufrufen
3.3. "Cookie" Kopieren - Fängt an mit JSESSION....
4. mit `export COOKIE='<hier cookie einfügen>'` in der Shell setzen
5. flights.sh ausführen
6. flights.csv mit Text-Edtior prüfen. Ungewünschte Flüge ggf. entfernen - immer ganze Zeile
7. download-igc.sh ausführen.

