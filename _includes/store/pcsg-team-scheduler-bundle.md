{% if page.lang == 'de' %}

**Team Scheduler erweitert Kimai um einen digitalen Dienstplan für die Dienst- und Schichtplanung Ihrer Mitarbeitenden.** Planen Sie Einsätze im Kalender, erstellen Sie Dienstplaneinträge aus hinterlegten Arbeitszeiten und behalten Sie Abwesenheiten sowie den Besetzungsstand Ihrer Teams im Blick.

Das Plugin richtet sich an Teamleitungen, Disponenten und Personalverantwortliche, die ihre Personaleinsatzplanung direkt mit der Zeiterfassung verbinden möchten. Mitarbeitende finden ihre kommenden Dienste im persönlichen Dashboard-Widget.

## Dienstplanung im Kalender

Die Tages-, Wochen- und Monatsansicht zeigt Zeiten, Mitarbeitende, Teams und Tätigkeiten. Filter helfen, die benötigte Abteilung oder einzelne Personen einzublenden. Personenbezogene Dienstplaneinträge lassen sich manuell erstellen und mit den passenden Rechten per Drag-and-drop verschieben oder zeitlich anpassen. Urlaub und Krankheit werden als ganze oder halbe Tage gekennzeichnet.

## Dienstpläne aus Arbeitszeitvorlagen erstellen

Nutzen Sie Standardarbeitswochen und tägliche, wöchentliche oder monatliche Wiederholungen für die automatische Erstellung. So lassen sich beispielsweise wechselnde Früh- und Spätwochen, geteilte Dienste oder monatliche Sondertermine abbilden. Die Generierung berücksichtigt aktive, ausdrücklich einbezogene Mitarbeitende mit entsprechender Konfiguration.

## Teamschichten vorbereiten und besetzen

Legen Sie Schichten zunächst ohne zugeordnete Person an, definieren Sie Mindest- und Höchstbesetzung und weisen Sie anschließend mehrere Mitarbeitende zu. Der Status „Entwurf“ ermöglicht die Vorbereitung durch berechtigte Planer; veröffentlichte Schichten werden für Personen mit Dienstplanansicht sichtbar. Bei der Zuordnung werden zeitliche Überschneidungen mit anderen Diensten geprüft.

## Gleitzeit und Planungshinweise

Für variable Arbeitszeiten lassen sich flexible Start- und Endfenster sowie eine Kernzeit darstellen. Hinweise machen auf fehlende Zeiterfassungen, Abweichungen vom Wochen-Soll, konfigurierte Überstundengrenzen und Besetzungsprobleme aufmerksam. Die Gleitzeitbewertung unterstützt die Kontrolle, ohne Zeiterfassungen außerhalb des Rahmens zu sperren.

## Abwesenheiten und persönliche Übersicht

Mit installiertem WorkContract-Plugin können genehmigte Urlaubs- und Krankheitsabwesenheiten in den Dienstplan übernommen werden. Das Widget „Geplante Schichten“ zeigt Mitarbeitenden ihre eigenen Dienste für die kommenden 30 Tage. Der sichtbare Dienstplan lässt sich außerdem als Text in die Zwischenablage kopieren.

## Voraussetzungen

Version 2.0.2 setzt **Kimai 2.74.0 oder neuer** voraus. Der deklarierte PHP-Bereich ist **8.2 bis 8.5**; zusätzlich gelten die Anforderungen der eingesetzten Kimai-Version. Die Oberfläche unterstützt Deutsch und Englisch. Die WorkContract-Anbindung ist optional. Anzeige, Erstellung, Bearbeitung und Planungshinweise werden über Berechtigungen gesteuert.

**Erweitern Sie Kimai um eine zentrale Dienstplanung mit Schichtvorlagen, Teamübersicht und nachvollziehbaren Planungshinweisen.**

## Support

Wenn Sie Hilfe bei der Nutzung oder Einrichtung benötigen oder einen Fehler melden möchten, kontaktieren Sie [support@pcsg.de](mailto:support@pcsg.de).

{% else %}

# Team Scheduler Bundle
The Team Scheduler Bundle extends Kimai with a central duty roster that makes team availability, absences, and capacity limits transparent while helping you detect conflicts early.

## Feature overview
- **Calendar-based duty roster**
  - Weekly view showing employee, team and activity info per shift plus absence badges and visual patterns for vacation/sickness.
- **Automatic schedule generation**
  - Creates shifts for all active users from their standard working times, skips overlapping entries and reports missing master data.
- **Manual schedule entries**
  - Form for employee, team, activity, date/time, description and absence (half-day fields included) with save/delete actions.
- **Validations & absence rules**
  - Prevents double bookings, enforces proper time ranges and requires consistent half-day absences within the shift.
- **Notifications & monitoring**
  - Planner bar with checks for missing timesheets, outside standard hours, weekly hours over/under target, overtime limits, missing standard schedules and unmet daily/weekly staffing levels.
- **Translations**
  - German and English (based on your Kimai UI language)

## Troubleshooting
- **Plugin does not show up**
  - Check the folder name: must be `TeamSchedulerBundle`
  - Is it located directly under `var/plugins/`?
  - Is there a `var/plugins/TeamSchedulerBundle/.disabled` file?
  - Did you clear the `prod` cache and reload Kimai?
- **Composer errors on manual install**
  - Run `composer install` again inside the plugin directory

## Requirements

* Version 2.0.2 requires Kimai 2.74.0 or higher and PHP 8.2 to 8.5.

## Configuration

1. Configure roles and permissions in Kimai so the intended users can access the scheduler.
2. Go to **System → Settings → Scheduler Configuration** and configure:
   * Minimum staffing
   * Weekdays
   * Excluded activities
   * Planning period
3. Ask staff to maintain their scheduler profiles. These are required for automatic schedule generation and validations.

## Support

If you require support for the usage or setup of this plugin or find any bugs please contact [support@pcsg.de](mailto:support@pcsg.de)!

---

{% endif %}
