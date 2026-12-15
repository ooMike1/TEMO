# Mitwirken · Prüfbare Ethik

[English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md) · [Català](CONTRIBUTING.ca.md) · [中文](CONTRIBUTING.zh.md) · [Français](CONTRIBUTING.fr.md) · **Deutsch** · [日本語](CONTRIBUTING.ja.md)

Dieses Repository ist eine offene, maschinell verifizierte philosophische Studie: Jede Prämisse wird offengelegt, und die Schlussfolgerungen werden mit Lean 4 und endlichen Python-Modellen geprüft. Alle sind zur Mitarbeit eingeladen. Dieses Dokument definiert den Prozess, dem Mitarbeitende folgen; der Maintainer ([ooMike1](https://github.com/ooMike1)) prüft jede Änderung, bevor sie `main` erreicht.

## Welche Beiträge willkommen sind

1. **Einwände und Gegenmodelle.** Konkrete Kritik, die die genaue Prämisse benennt, die sie zurückweist, und nach Möglichkeit ein Gegenmodell vorlegt, das die beibehaltenen Prämissen erfüllt und die Schlussfolgerung falsifiziert.
2. **Neue Studien.** Vorschläge für neue Fassungen. Zuerst einen Vorschlag als Issue öffnen; die Prämissen werden besprochen, bevor etwas formalisiert wird.
3. **Korrekturen.** Tippfehler, defekte Links, Zitierfehler, Übersetzungsfehler und Kompilierungsfehler. Diese können direkt per Pull Request eingereicht werden.
4. **Übersetzungen.** Die sieben Sprachen der [README](README.de.md)-, [SYNTHESIS](SYNTHESIS.de.md)- und [STATE](STATE.de.md)-Dateien. Neue Studieninhalte werden zuerst auf Englisch verfasst; Übersetzungen folgen. Die [README](README.md) gibt es auch auf Portugiesisch, Russisch, Hindi, Indonesisch, Arabisch, Swahili, Hausa und Amharisch, die Seite über [Ethik und Religion](RELIGION.de.md) in allen fünfzehn Sprachen; Durchsichten durch Muttersprachler sind besonders willkommen.
5. **Werkzeuge und Verifikation.** Skripte, CI, endliche Modelle und alles, was die Prüfungen erleichtert.

## Grundregeln

Die Methode der Studie ist auch die Methode der Mitarbeit:

- **Jede Aussage klassifizieren** als Definition, beschreibende Annahme, normative Prämisse, Theorem, Gegenmodell, endliche Prüfung oder offene Vermutung. Definitionale von substantiellen Ergebnissen unterscheiden.
- **Behauptungen Tests und Gegenmodellen unterwerfen** statt um jeden Preis Beweise zu erzwingen: herausfinden, unter welchen Bedingungen eine Behauptung gilt und wo sie scheitert.
- **Ein Gegenmodell muss die beibehaltenen Prämissen erfüllen und die Schlussfolgerung falsifizieren.** Angeben, welche Prämissen es beibehält und welche aufgibt.
- **Auf redundante Prämissen achten,** indem man sie weglässt und Gegenmodelle konstruiert. Änderungen der Bedeutung nicht stillschweigend vornehmen.
- **N1–N5 sind explizite normative Vorschläge, keine bewiesenen Wahrheiten.** Substanzielle philosophische Änderungen werden zuerst mit dem Maintainer besprochen; wenn sich zwischen zwei Lesarten nicht entscheiden lässt, bleiben beide als alternative Hypothesen bewahrt.
- **Ideen kritisieren, nicht Personen.** Schlichter akademischer Stil und kurze Sätze.

## Vor Beginn

- [README](README.de.md), [SYNTHESIS](SYNTHESIS.de.md) und den [Versionsverlauf](versiones/README.md) lesen, zusammen mit der neuesten Fassung und ihrem Audit.
- Für jede substantielle Änderung zuerst ein Issue öffnen: einen Einwand, ein Gegenmodell, eine neue Studie. Kleine Korrekturen können direkt per Pull Request eingereicht werden.
- Ein Thema pro Branch und pro Pull Request.

## Umgebung und Verifikation

- **Lean:** 4.19.0 über [elan](https://lean-lang.org/install/manual/), festgelegt in [`lean-toolchain`](lean-toolchain); Mathlib ist in `lake-manifest.json` festgelegt. Nur das Nötige importieren.
- **Python:** nur Standardbibliothek. Exhaustive Aufzählungen sind unabhängige Prüfungen; sie ersetzen den Compiler nicht.
- **Pflichtprüfungen.** Ein Beitrag ist fertig, wenn `lake build` ohne Fehler endet, jede Hauptdatei `lake env lean lean/Estudio_vX.lean` besteht, alle `python3 versiones/pruebas_v*.py` mit dem Exit-Code 0 enden und [`./verificar.sh`](verificar.sh) fehlerfrei durchläuft.
- **Protokolle.** Verifikationsprotokolle notieren die tatsächlich ausgeführten Befehle, die Tool-Versionen und die Exit-Codes. Niemals Zahlen oder Durchläufe erfinden.

## Strikte Regeln für formalen Inhalt

- Verboten: `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe` und Redefinitionen, die eine Schlussfolgerung trivialisieren.
- Die logischen Standardaxiome (`propext`, `Classical.choice`, `Quot.sound`) von den philosophischen Prämissen trennen.
- Jedes neue Theorem trägt `#print axioms` in der Hauptdatei.
- Wörtliche Zitate werden mit der Originalquelle abgeglichen.

## Wie ein Beitrag eingereicht wird

1. **Kleine Korrekturen** (Tippfehler, Links, Übersetzungen bestehender Texte): direkt einen Pull Request öffnen.
2. **Einwände, Gegenmodelle, endliche Prüfungen:** ein Issue mit der Vorlage öffnen; wenn der Einwand angenommen wird, einen Pull Request mit dem Lean-Beweis oder der Python-Prüfung senden.
3. **Neue Studien und Fassungen:** ein Vorschlags-Issue öffnen; die Prämissen und die erwarteten Ergebnisse besprechen; dann die Checkliste der Fassung befolgen.
4. Der Maintainer prüft jede Änderung, bevor sie `main` erreicht.

## Checkliste einer Fassung (v0.59 und später)

Jede Fassung bleibt getrennt und bewahrt die früheren. Eine Fassung enthält:

- [ ] Module in `lean/Estudio_vX/` und die Hauptdatei `lean/Estudio_vX.lean` mit `#print axioms` für jedes neue Theorem; die Bibliothek ist in [`lakefile.toml`](lakefile.toml) registriert (`defaultTargets` und `[[lean_lib]]`).
- [ ] In `versiones/`: die Studie (`study_vX.md`, auf Englisch für neue Fassungen), das Audit (`audit_vX.md`), die Python-Prüfungen (`pruebas_vX.py`) und das Verifikationsprotokoll (`results_vX.txt`).
- [ ] Aktualisiertes [`versiones/README.md`](versiones/README.md), die sieben README und die sieben SYNTHESIS-Dateien; die sieben STATE-Dateien, wenn die Fassung die Antwort zum Staat ändert; [`lean/Estudio.lean`](lean/Estudio.lean), wenn die Fassung Hauptergebnisse hinzufügt.
- [ ] Das Audit inventarisiert die Axiome und enthält die Tabelle „Ergebnis und Klasse · Prämissen oder Darstellungsentscheidungen · was das Weglassen oder Variieren einer Bedingung zeigt“.
- [ ] Fertig erst, wenn alle obigen Pflichtprüfungen bestanden sind.

Bereits veröffentlichte Dateien nicht bearbeiten, außer Korrekturen, die im Audit angekündigt sind.

## Schreibstil

- Schlichter akademischer Stil und kurze Sätze. Jedes Ergebnis ist mit seiner Lean-Datei verlinkt.
- Englisch ist die Basissprache des Repositorys und der neuen Inhalte; die historischen Fassungen v0.4–v0.54 bleiben auf Spanisch bewahrt.
- Den von der Studie etablierten philosophischen Kontext bewahren (Bewusstsein, Wille, das Gute, Gerechtigkeit, N1–N5); siehe [README](README.de.md).

## Lizenz

- Code (Lean, Python, Skripte): [Apache 2.0](LICENSE). Texte: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- Mit der Mitarbeit stimmt man zu, dass der Beitrag unter denselben Bedingungen lizenziert wird.

## Verhalten

Respektvoll sein und guten Glauben unterstellen. Widerspruch ist die Methode dieses Repositorys: Er ist willkommen, wenn er konkret ist — die genaue Prämisse, das genaue Gegenmodell, das genaue Zitat.
