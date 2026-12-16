
{% if page.lang == 'de' %}

Ein Kimai-Plugin, das aus Ihren Rechnungen E-Rechnungen macht und Ihnen die Handarbeit bei der Rechnungsstellung abnimmt.
Sie erstellen Ihre Rechnung wie gewohnt, und Kimai erzeugt dazu eine maschinenlesbare E-Rechnung nach dem europäischen Standard EN 16931, inklusive XRechnung, ZUGFeRD und Factur-X.

## Funktionen

Versenden Sie Rechnungen, die den EU-Vorgaben zur E-Rechnung entsprechen, fügen Sie Ihren Stundennachweis automatisch bei und halten Sie Zahlen- und Datumsformate einheitlich, ohne Ihre gewohnte Rechnungsstellung zu ändern.

{% include youtube-video.html id="electronic_invoice" %}

#### Bereit für die E-Rechnung in der EU

Immer mehr EU-Länder verlangen, dass Unternehmen E-Rechnungen versenden und empfangen, an Behörden und zunehmend auch zwischen Unternehmen.
Das Plugin erzeugt die E-Rechnung direkt neben Ihrer normalen Rechnung, aus denselben Daten, sodass nichts in ein anderes Programm eingegeben werden muss.
Wählen Sie pro Rechnungsvorlage das Profil, das Ihr Kunde braucht: EN 16931 als CII oder UBL, XRechnung 3.0 für deutsche Behörden, Extended oder Peppol (Beta).

#### Ein PDF für Menschen und Software

Mit einer PDF-Vorlage bettet Kimai die E-Rechnung als ZUGFeRD / Factur-X (PDF/A-3) in das PDF ein.
Ihr Kunde liest eine ganz normale Rechnung, und seine Buchhaltungssoftware übernimmt die Daten automatisch.
Für Word-, Tabellen- oder UBL-Rechnungen laden Sie die XML-Datei einfach separat herunter.

#### Kundendaten, die stimmen

Hinterlegen Sie Steuerstatus (steuerpflichtig, Reverse Charge, steuerbefreit), Käuferreferenz und Rechnungsvorlage einmalig pro Kunde.
Zahlungsart (SEPA-Überweisung oder SEPA-Lastschrift) und Bankverbindung legen Sie in der Rechnungsvorlage fest, sodass jede Rechnung sie enthält.

#### Einheitliche Formate, mehr Ausgabemöglichkeiten

Wählen Sie eine Sprache für die Formatierung von Beträgen, Datum und Uhrzeit auf allen Rechnungen, zum Beispiel für eine englische Rechnung mit Ihren lokalen Zahlenformaten.
Zusätzliche Renderer für JSON-, XML- und Text-Vorlagen geben Ihre Rechnungsdaten an andere Systeme weiter. Fertige Vorlagen finden Sie auf GitHub.

{% else %}

A Kimai plugin that turns your invoices into e-invoices and takes the manual work out of billing.
Create your invoice as usual, and Kimai adds a machine-readable e-invoice following the European standard EN 16931, including XRechnung, ZUGFeRD and Factur-X.

## Features

Send invoices that meet EU e-invoicing rules, attach your timesheet proof automatically and keep number and date formats consistent, without changing the way you invoice today.

{% include youtube-video.html id="electronic_invoice" %}

#### Ready for e-invoicing in the EU

More and more EU countries require businesses to send and receive e-invoices, for public authorities and increasingly between companies too.
The plugin creates the e-invoice right next to your normal invoice, from the same data, so nothing has to be typed into another tool.
Pick the profile your customer needs per invoice template: EN 16931 in CII or UBL, XRechnung 3.0 for German public authorities, Extended, or Peppol (beta).

#### One PDF for people and software

With a PDF template, Kimai embeds the e-invoice inside the PDF as ZUGFeRD / Factur-X (PDF/A-3).
Your customer reads a normal invoice, and their accounting software imports the data automatically.
For Word, spreadsheet or UBL invoices, simply download the XML file separately.

#### Customer details that stay correct

Store tax status (taxable, reverse charge, exempt), buyer reference and invoice template once per customer.
Payment type (SEPA credit transfer or direct debit) and bank details are set in the invoice template, so every invoice includes them.

#### Consistent formats, more output options

Choose one language for formatting amounts, dates and times on all invoices, for example an English invoice with your local number formats.
Additional renderers for JSON, XML and plain-text templates pass your invoice data on to other systems. Ready-made templates are available on GitHub.

{% endif %}

## Roadmap

{% include roadmap-items.html roadmap_category="invoice" %}
