---
title: "Single Sign-On nun in jedem Kimai Cloud Abo"
date: "2026-12-18 12:00:00 +0100"
image: /images/blog/de/sso-security.webp
author: nikita
tags: [cloud]
excerpt: "Mit Single Sign-On nutzen Sie mehrere Accounts mit nur einem Login. Jetzt ist SSO auch in jedem Kimai Cloud Tarif verfügbar!"
cta: cloud
---

Single Sign-On (SSO) ermöglicht die einfache Anmeldung auf mehreren Plattformen mit einem einzigen Satz von Anmeldedaten. Es trägt aber auch zum Schutz von User-Accounts und den darin enthaltenen Daten bei.

Viele Softwareanbieter behandeln SSO als zusätzliche Premium-Funktion und bieten sie nur in ihren teuersten Tarifen an. Das ist als „SSO-Steuer“ bekannt. Für kleinere Teams wird eine grundlegende Sicherheitsfunktion so zum teuren Add-on und viele entscheiden sich deswegen dagegen.

Der Schutz des Datenzugriffs ist eine Frage der Sicherheit – unabhängig von Teamgröße und Budget. Daher ist die SSO-Funktion ab sofort in jedem Cloud-Abo enthalten.

## Wofür gibt es Single Sign-On?

Mit Single Sign-On (SSO) melden sich Nutzer einmal mit einem Firmenkonto an und verwenden es danach für mehrere Konten, ohne die Zugangsdaten erneut einzugeben.

SSO ist eine ausgereifte Technologie. Die sogenannte Security Assertion Markup Language, kurz SAML, ist der Standard hinter den meisten SSO-Lösungen für Unternehmen und wurde im November 2002 zum OASIS-Standard. Die aktuelle Version SAML 2.0 wurde im März 2005 von [OASIS](https://www.oasis-open.org/?p=3715) als sicheres Verfahren für den Austausch von Authentifizierungsdaten verabschiedet.

An jeder SSO-Einrichtung sind zwei Seiten beteiligt:

- **Identity Provider (IdP):** das System, das die Nutzer kennt und ihre Zugangsdaten prüft, zum Beispiel Google Workspace, Microsoft Entra ID, Okta, Keycloak, Auth0 oder Authentik
- **Service Provider:** die Anwendung, die der Nutzer öffnen möchte, in unserem Fall Kimai. Bei einem SAML-Login sieht Kimai niemals das Passwort, sondern vertraut der Antwort Ihres Identity Providers

Eine Anmeldung mit SAML läuft in fünf Schritten ab:

1. Der Nutzer öffnet die Software und klickt auf den Button für die SSO-Anmeldung
2. Die Software leitet ihn zum Identity Provider weiter
3. Der Nutzer meldet sich dort an oder ist bereits angemeldet
4. Der Identity Provider sendet eine signierte SAML-Assertion zurück, die bestätigt, wer der Nutzer ist
5. Die Software prüft die Assertion und öffnet das Konto des Nutzers

## Warum SSO für Sicherheit und Datenschutz ein wichtiger Baustein ist

SSO gilt oft als Funktion für Großunternehmen. Die Vorteile beginnen aber, sobald ein Team mehrere Tools gemeinsam nutzt. Selbst kleinere Teams spüren die Zeitersparnis und senken das Risiko von Passwortverlusten. Im Folgenden nur einige Vorteile von SSO:

- **Offboarding:** Wenn Sie ein Konto im Identity Provider deaktivieren, endet damit der Zugriff auf alle verbundenen Apps
- **Weniger schwache Passwörter:** Mit nur einem Login müssen sich Ihre Mitarbeitenden weniger Passwörter merken und verwenden seltener dasselbe Passwort für mehrere Dienste
- **Zentrale MFA und Richtlinien:** Multi-Faktor-Authentifizierung, Passwortregeln und erneute Anmeldungen werden an einer Stelle durchgesetzt statt in jeder App einzeln
- **Komfort und Nachvollziehbarkeit:** Es gibt weniger Anfragen zum Zurücksetzen von Passwörtern und die Anmeldung geht schneller

Am deutlichsten zeigt sich der Unterschied beim Offboarding. Stellen Sie sich vor, Sie nutzen 30 Tools und Ihr Admin muss den Benutzer aus allen Tools manuell entfernen. Selbst bei vier Minuten pro Tool kommt man auf über zwei Stunden Arbeit, und nur ein vergessenes Tool bedeutet ein Sicherheitsrisiko. Anders bei SSO, hier kann der Admin den Benutzer an einer zentralen Stelle deaktivieren.

## Warum SSO oft als Enterprise-Funktion gilt

Der Hauptgrund ist der Preis. SSO-Steuer ist der inoffizielle Name dafür. Der Kunde muss dabei deutlich mehr zahlen, um Single Sign-On zu nutzen, meist weil die Funktion nur in einem Enterprise-Tarif enthalten ist.

Bekannt wurde der Begriff durch [sso.tax](https://sso.tax/), eine Liste, die auch „SSO Wall of Shame“ genannt wird. Die Aufschläge der Unternehmen auf dieser Liste reichen von rund einem Dutzend Prozent bis 9.900 %. Und von den 150 derzeit gelisteten Anbietern nennt fast ein Drittel den Preis für SSO nicht mal direkt auf der Website, sondern nur auf Anfrage.

Das größte Problem an der SSO-Steuer ist, wen sie trifft. Große Unternehmen tolerieren den Aufpreis. Kleine Teams, die meist am wenigsten IT-Unterstützung haben, zahlen entweder einen hohen Aufschlag oder verzichten auf SSO. Daraus ergeben sich oft Sicherheitsprobleme wie mehrfach verwendete Passwörter, verstreute MFA-Einstellungen und ein unvollständiges Offboarding.

## SSO steht jetzt allen Kunden der Kimai Cloud zur Verfügung

Wir finden, dass Sicherheit nicht von der Höhe Ihres Budgets abhängen sollte. Eine Agentur mit fünf Personen hat beim Offboarding dieselbe Herausforderung wie ein Unternehmen mit 500 Personen, nur weniger Zeit, sich darum zu kümmern. Und die Zeiteinträge, Kunden und Projekte der Agentur verdienen denselben Schutz.

Deshalb ist SAML Single Sign-On jetzt in allen Tarifen der Kimai Cloud enthalten, unabhängig davon, für welches Abo Sie sich entscheiden.

### So richten Sie SSO in der Kimai Cloud ein

Lesen Sie die offizielle [SAML-Dokumentation]({% link _documentation/cloud/cloud-saml.md %}) von Kimai, um herauszufinden, wie die jeweilige SSO-Einrichtung durchzuführen ist. Derzeit gibt es Schritt-für-Schritt-Anleitungen für Google Workspace, Microsoft Entra ID, Keycloak, Auth0 und Authentik. Dabei müssen Sie immer dieselben fünf Schritte erledigen:

1. **SSO-Einstellungen öffnen:** Melden Sie sich in Ihrem Kimai Cloud Portal an und wählen Sie SSO Authentifizierung im Menü.
2. **SAML-App in Ihrem Identity Provider anlegen:** Übertragen Sie die ACS-URL (Reply-URL) und die Entity ID aus Kimai in Ihren Identity Provider. Kopieren Sie dann die Single-Sign-On-URL, die Entity ID und das X.509-Zertifikat des Identity Providers zurück in Kimai. Die Feldnamen unterscheiden sich je nach Anbieter leicht.
3. **Benutzerattribute zuordnen:** Email ist ein Pflichtfeld und dient zur Identifikation des Nutzers. FirstName, LastName, AccountNumber und Title sind optional und füllen die Felder für Alias, Personalnummer und Titel. Bei den Attributnamen wird zwischen Groß- und Kleinschreibung unterschieden.
4. **Rollen zuordnen:** Weisen Sie die Kimai-Rollen (Teamlead, Administrator, System-Admin) über Gruppen den Benutzer-Accounts in Ihrem Identity Provider zu. Erledigen Sie das, bevor sich Ihre Admins mit SSO anmelden: Ohne Rollenzuordnung erhalten SSO-Nutzer bei jeder Anmeldung die Standard-Benutzerrolle „User“.
5. **SSO-Anmeldung aktivieren und testen:** Schalten Sie den SSO-Login ein und melden Sie sich mit einem Testkonto an. Bestehende Kimai-Nutzer werden bei ihrer nächsten Anmeldung auf SSO umgestellt, wenn ihre E-Mail-Adresse oder ihr Benutzername übereinstimmt. Ab dann melden sie sich nur noch über SSO an.

Die Einrichtung von SSO in Ihrer Kimai Cloud dauert nur wenige Minuten, wenn Ihr Team bereits Google Workspace, Microsoft 365 oder einen anderen Identity Provider nutzt.

Sie können jetzt [My Kimai Cloud](https://www.kimai.cloud/de/my-cloud/) öffnen und Single Sign-On aktivieren!

Wenn Sie Kimai für Arbeitszeiterfassung, Projektbudgets, Ausgaben, Rechnungen und Berichte noch nicht nutzen, starten Sie Ihre kostenlose 30-tägige Testphase und schalten Sie gleich Single Sign-On ein! SSO ist vom ersten Tag an dabei, auch während der Testphase.
