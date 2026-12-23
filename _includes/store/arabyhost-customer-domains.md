{% if page.lang == 'de' %}
Für alle, die auch die Websites ihrer Kunden betreuen. Das Plugin liest, wann die Domain und das SSL-Zertifikat jedes Kunden ablaufen, zeigt die Daten in Kimai und schreibt rechtzeitig eine E-Mail.

Es braucht kein Konto und keinen Schlüssel.

## Funktionen

- Nimmt die **Homepage**, die beim Kunden schon eingetragen ist. Weitere Domains kommen in ein eigenes Feld beim Kunden.
- Eine Seite mit allen Kunden, das nächste Datum zuerst, und ein Kasten auf der Seite jedes Kunden
- **E-Mail vor dem Ablauf**: 30, 14, 7 und 1 Tag vor dem Ablauf der Domain, 7 Tage und 1 Tag vor dem des Zertifikats. Die Tage sind einstellbar.
- Jede Person sieht nur die Kunden, die Kimai ihr zeigt
- Eigene Berechtigung `view_customer_domains`
- Deutsch, Englisch, Französisch, Spanisch und Arabisch

## Woher die Daten kommen

Das Datum der Domain kommt von ihrer Registry über RDAP, den öffentlichen Nachfolger von WHOIS. Das Datum des Zertifikats kommt von der Website selbst. Die Registry erhält nur den Namen der Domain, nie den des Kunden.

Einige Registries veröffentlichen das Ablaufdatum nicht, darunter die von `.de`, `.eu` und `.ch`. Das Plugin sagt das und überwacht dort nur das Zertifikat.

## Einrichtung

Tragen Sie unter „System > Einstellungen“ ein, wer die E-Mails erhält, und legen Sie einen täglichen Cronjob an:

```bash
0 7 * * * /path/to/kimai/bin/console kimai:customer-domains:check --env=prod
```

Alles Weitere steht im [README](https://github.com/arabyhost/CustomerDomainsBundle#readme). Fragen beantworten wir unter [support@arabyhost.com](mailto:support@arabyhost.com) oder als [Issue](https://github.com/arabyhost/CustomerDomainsBundle/issues).
{% else %}
For everyone who also looks after the websites of their customers. The plugin reads when the domain and the SSL certificate of each customer expire, shows the dates in Kimai, and writes an email before they arrive.

You don't need to register anywhere or enter a key.

## Features

- Uses the **homepage** that is already in the customer's details. More domains go into a field of their own in the same form.
- One page with all customers, the closest date first, and a box on each customer's page
- **An email before the date**: 30, 14, 7 and 1 days before a domain expires, 7 and 1 days before a certificate does. The days can be changed.
- Everyone sees only the customers that Kimai shows them
- Its own permission, `view_customer_domains`
- English, German, French, Spanish and Arabic

## Where the dates come from

The date of a domain comes from its registry, over RDAP, the public service that replaced WHOIS. The date of a certificate comes from the website itself. A registry gets the name of the domain, never the name of the customer.

Some registries don't publish the date, those of `.de`, `.eu` and `.ch` among them. The plugin says so, and watches only the certificate there.

## Setup

Write in "System > Settings" who gets the emails, and add a daily cronjob:

```bash
0 7 * * * /path/to/kimai/bin/console kimai:customer-domains:check --env=prod
```

The [README](https://github.com/arabyhost/CustomerDomainsBundle#readme) has everything else, and this guide explains [what happens to a domain after its date](https://arabyhost.com/en/guides/domain-expired-what-happens/). For questions, write to [support@arabyhost.com](mailto:support@arabyhost.com) or open an [issue](https://github.com/arabyhost/CustomerDomainsBundle/issues).
{% endif %}
