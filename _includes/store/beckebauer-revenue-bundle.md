{% if page.lang == 'de' %}
Dieses Plugin erfasst, was Kunden wirklich gezahlt haben, und wertet den Umsatz nach Zahlungsdatum aus.

## Funktionen

- **Teilzahlungen**: beliebig viele Zahlungen je Rechnung mit Datum und Betrag, der Status folgt den Beträgen
- **Ausbuchungen**: Rechnungen abschließen, die nicht vollständig bezahlt werden, ohne Gutschrift
- **Korrekturen und Gutschriften**: negative Rechnungen mit der korrigierten Rechnung verknüpfen, offene Beträge und Status passen sich an
- **Überzahlungen**: zum Beispiel Verzugszinsen, getrennt und ohne USt ausgewiesen
- **Umsatzseite**: Netto, USt und Brutto für jeden Zeitraum, dazu eine Monatstabelle für das ganze Jahr
- **Filter**: nach Status, Beschreibung, Kunde und Ersteller, je Filterzeile mit Kostenabzug
- **Rechnungshistorie**: Spalten für bezahlte, offene und ausgebuchte Beträge, auch im Export

Die Oberfläche ist auf Deutsch und Englisch verfügbar. Ein eigenes Recht steuert, wer die Umsatzseite sieht.

## Voraussetzungen

Kimai ab Version 2.77, selbst betrieben.

## Dokumentation und Support

Installation, Einrichtung und alle Funktionen beschreibt die [Anleitung auf GitHub](https://github.com/BeckeBauer/RevenueBundle/blob/main/README.de.md). Fragen und Fehler bitte als [GitHub-Issue](https://github.com/BeckeBauer/RevenueBundle/issues) oder an [berko@gmx.de](mailto:berko@gmx.de).
{% else %}
This plugin records what customers really paid, and evaluates your revenue by date of payment.

## Features

- **Partial payments**: any number of payments per invoice with date and amount, the status follows the amounts
- **Write-offs**: close invoices that will not be paid in full, without issuing a credit note
- **Corrections and credit notes**: link negative invoices to the invoice they correct, open amounts and status are adjusted
- **Overpayments**: for example default interest, shown separately and without tax
- **Revenue page**: net, tax and gross for any period, plus a table by month for the whole year
- **Filters**: by status, description, customer and creator, with costs deducted per filter row
- **Invoice history**: columns for paid, open and written off amounts, also in the export

The user interface is available in English and German. A separate permission controls who can see the revenue page.

## Requirements

Kimai 2.77 or later, self-hosted.

## Documentation and support

The [documentation on GitHub](https://github.com/BeckeBauer/RevenueBundle/blob/main/README.md) describes the installation, the setup and all features. Please report questions and bugs as [GitHub issue](https://github.com/BeckeBauer/RevenueBundle/issues) or to [berko@gmx.de](mailto:berko@gmx.de).
{% endif %}
