# Chess Analytics Database

Databáze šachových hráčů a jejich výsledků na mistrovstvích světa. Projekt pro BI-DBS.

## Co to je

Databáze obsahuje:
- Šachové hráče a jejich základní údaje
- Výsledky z mistrovství světa (2008-2021) 
- Popularitu hráčů na sociálních sítích
- Sponzory a jejich odvětví

## Soubory

- `create.sql` - vytvoření tabulek
- `insert.sql` - testovací data
- `main.xml` - dokumentace projektu
- `relational_schema.png` - schéma databáze

## Jak spustit dokumentaci

Prohlížeče neotevřou XML s XSL přímo ze souboru. Je třeba spustit HTTP server:

```bash
# Spuštění serveru v složce projektu
python3 -m http.server 8000
```

Pak otevřete v prohlížeči:
```
http://localhost:8000/main.xml
```

## Databáze

Obsahuje tabulky pro šachové hráče, turnaje, umístění a sponzory. Podrobnosti naleznete v dokumentaci.
