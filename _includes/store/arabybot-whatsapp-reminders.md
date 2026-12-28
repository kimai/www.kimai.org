{% if page.lang == 'de' %}
Zwei Dinge gehen in jeder Zeiterfassung schief: die Zeitmessung, die niemand gestoppt hat, und der Tag, den niemand eingetragen hat. Dieses Plugin erinnert die Person per WhatsApp daran, solange sie es noch weiß.

## Funktionen

- **Vergessene Zeitmessung**: eine Nachricht je Zeitmessung, sobald sie zehn Stunden läuft. Die Dauer ist einstellbar.
- **Arbeitstag ohne Zeiten**: eine Nachricht am nächsten Arbeitstag, zur gewählten Uhrzeit. Der Arbeitsvertrag in Kimai bestimmt die Arbeitstage, samt Feiertagen und Abwesenheiten aus anderen Plugins. Ohne Vertrag gelten die Wochentage in den Einstellungen.
- **Nur auf Wunsch**: Jede Person trägt ihre Nummer selbst in ihren Einstellungen ein und wählt, woran sie erinnert wird.
- Keine Nachricht zwischen 22 und 7 Uhr in der Zeitzone der Person, und keine doppelt
- Deutsch, Englisch, Französisch, Spanisch und Arabisch

## Voraussetzungen

- Eine Nummer auf der WhatsApp Business Platform. Der Versand läuft direkt über die Cloud API von Meta mit Ihrem eigenen Token oder über ein ArabyBot-Konto. Meta berechnet Vorlagen-Nachrichten je nach Land, ArabyBot ist kostenpflichtig.
- Eine von Meta genehmigte Vorlage mit zwei Variablen. Der Text steht im README.
- Ein Cronjob alle 15 Minuten:

```bash
*/15 * * * * /path/to/kimai/bin/console kimai:whatsapp:remind --env=prod
```

## Datenschutz

Ihren Server verlassen die Nummer, der Name in Kimai und der Text der Erinnerung mit Kunde, Projekt und Tätigkeit. Über Personen, die nichts angekreuzt haben, wird nichts gesendet.

Die Einrichtung beschreibt das [README](https://github.com/arabybot/WhatsappRemindersBundle#readme). Fragen beantworten wir unter [support@arabybot.com](mailto:support@arabybot.com) oder als [Issue](https://github.com/arabybot/WhatsappRemindersBundle/issues).
{% else %}
Two things go wrong in every time sheet: the timer that nobody stopped, and the day that nobody filled in. This plugin tells the person on WhatsApp, while they still remember.

## Features

- **A timer that was left running**: one message for each timer, once it has run for ten hours, or as many as you choose
- **A working day without time**: one message on the next working day, at an hour you choose. The contract in Kimai decides what a working day is, with the holidays and absences of other plugins. Without a contract, the weekdays in the settings do.
- **Only for those who want it**: each person writes their own number in their preferences and chooses what to be reminded of
- No message between 22:00 and 7:00 in the person's time zone, and none twice
- English, German, French, Spanish and Arabic

## What you need

- A number on the WhatsApp Business Platform. Messages leave straight through Meta's Cloud API with your own token, or through an ArabyBot account. Meta charges for template messages by country; ArabyBot is a paid service.
- A template with two variables that Meta approved. Its text is in the README.
- A cronjob every 15 minutes:

```bash
*/15 * * * * /path/to/kimai/bin/console kimai:whatsapp:remind --env=prod
```

## Privacy

The number, the name in Kimai and the text of the reminder, with the customer, the project and the activity, leave your server. Nothing is sent about people who didn't ask for it.

The [README](https://github.com/arabybot/WhatsappRemindersBundle#readme) and the [step-by-step page](https://arabybot.com/integrations/kimai?lang=en) explain the setup. For questions, write to [support@arabybot.com](mailto:support@arabybot.com) or open an [issue](https://github.com/arabybot/WhatsappRemindersBundle/issues).
{% endif %}
