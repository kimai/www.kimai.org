{% if page.lang == 'de' %}

## Beschreibung

Das Plugin „Nutzerbericht“ ergänzt Kimai um weitere Auswertungen und verschickt Berichte als PDF per E-Mail.

Neu im Menü **Berichte**:

- **Detaillierter Benutzerbericht**: Arbeitszeit, Tätigkeiten, Projekte und Kunden eines Benutzers oder Teams in einem frei wählbaren Zeitraum, mit Diagrammen und einer Liste auffälliger Zeiteinträge
- **Externe Stunden Übersicht**: Anteil der externen Stunden (Kundenstunden) pro Benutzer, gruppiert nach Kalenderwoche oder Monat
- **Monatsvergleich**: Gesamt-, Soll-, interne und externe Stunden pro Monat, auch pro Person und Arbeitstag
- **Fehlende Stunden**: Benutzer, die noch Zeiten nachtragen müssen, mit den betroffenen Tagen und Stunden
- **Überstunden-Übersicht**: vergleicht Soll- und Iststunden der Benutzer
- **Krankheitstage (letzte 12 Monate)**: benötigt das Plugin „[Arbeitszeiten, Urlaub, Krankheit, Feiertage]({% link _store/{{ page.lang }}/controlling.md %})“

Der detaillierte Bericht kann außerdem als PDF per E-Mail verschickt werden:

- automatisch jeden Monat per Cronjob
- manuell für einen beliebigen Zeitraum per Konsolenbefehl
- an Teamleiter, Vorgesetzte, ausgewählte Benutzer und weitere E-Mail-Adressen

Empfänger und Versand werden in Kimai unter **System > Einstellungen** festgelegt, der Zugriff auf die Berichte über die Rollenberechtigungen.

Das Plugin „[Arbeitszeiten, Urlaub, Krankheit, Feiertage]({% link _store/{{ page.lang }}/controlling.md %})“ ist optional. Ist es installiert, werden Abwesenheiten und Feiertage bei Soll- und Überstunden berücksichtigt, und der Bericht zu den Krankheitstagen steht zur Verfügung.

## Zusätzliche Einrichtung

Die Diagramme in den PDF-Berichten werden mit [JpGraph](https://github.com/HuasoFoundries/jpgraph) erstellt. Führen Sie vor der Installation des Plugins diesen Befehl im Kimai-Verzeichnis aus:

```bash
composer require amenadiel/jpgraph {{ site.kimai_composer_require_flags }}
```

{% include snippets/composer-update-warning.md %}

Die Diagramme in der Kimai-Oberfläche verwenden das mitgelieferte Chart.js.

Vor dem ersten Versand muss in den Systemeinstellungen im Bereich **Nutzerbericht** die **Kimai Basis-URL** eingetragen und der [E-Mail-Versand]({% link _documentation/emails.md %}) in Kimai eingerichtet sein.

Damit die monatlichen PDF-Berichte automatisch verschickt werden, führen Sie diesen Befehl einmalig aus. Er legt einen Cronjob für den aktuellen Benutzer des Betriebssystems an:

```bash
bin/console kimai:bundle:userreporting:monthlyreminder
```

## Support

Wenn Sie Hilfe bei der Einrichtung brauchen oder sich eine neue Funktion wünschen, erreichen Sie unseren kostenpflichtigen Support unter [kunden@helsinki-systems.de](mailto:kunden@helsinki-systems.de).

{% else %}

## Description

The User Report plugin adds additional reports to Kimai and sends PDF reports by email.

The following reports are added to the **Reporting** menu:

- **Detailed user report**: working time, activities, projects and customers of a user or team for a date range, including charts and a list of conspicuous time entries
- **External hours overview**: share of external (customer) hours per user, grouped by calendar week or month
- **Monthly comparison**: total, target, internal and external hours per month, also per person and working day
- **Missing hours**: shows who forgot to enter their times, with the days and hours that are still missing
- **Overtime overview**: compares target and actual hours of the users
- **Sickness days (last 12 months)**: requires the plugin "[Working hours, vacation, sickness, public holidays]({% link _store/{{ page.lang }}/controlling.md %})"

The detailed report can also be sent as PDF by email:

- automatically every month via cronjob
- manually for any date range via console command
- to team leads, supervisors, selected users and additional email addresses

Recipients and delivery options are configured in the **System > Settings** screen of Kimai. Access to the reports is managed via the role permissions.

The plugin "[Working hours, vacation, sickness, public holidays]({% link _store/{{ page.lang }}/controlling.md %})" is optional. With it, absences and public holidays are taken into account in target hours and overtime, and the sickness report is available.

## Additional setup

The charts in the PDF reports are rendered with [JpGraph](https://github.com/HuasoFoundries/jpgraph). Before installing the plugin, run this command from your Kimai directory:

```bash
composer require amenadiel/jpgraph {{ site.kimai_composer_require_flags }}
```

{% include snippets/composer-update-warning.md %}

The charts in Kimai itself use Chart.js, which ships with Kimai.

Before sending reports, enter the **Kimai base URL** in the **User Report** section of the system settings and make sure that [emails]({% link _documentation/emails.md %}) are configured in Kimai.

To send the monthly PDF reports automatically, run this command once (it adds a cronjob for the current operating system user):

```bash
bin/console kimai:bundle:userreporting:monthlyreminder
```

## Support

If you need help setting this plugin up or have any feature requests our commercial support is available at [kunden@helsinki-systems.de](mailto:kunden@helsinki-systems.de)

{% endif %}
