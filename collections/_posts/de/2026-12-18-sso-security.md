---
title: "Warum SSO eine unverzichtbare Sicherheitsfunktion ist"
date: "2026-12-18 12:00:00 +0100"
image: /images/blog/de/sso-security.webp
author: nikita
tags: [cloud]
excerpt: "Mit Single Sign-On nutzen Sie viele Apps mit nur einem Login. Jetzt ist es in jedem Tarif der Kimai Cloud verfügbar!"
cta: cloud
---

Single Sign-On (SSO) ist eine der wirksamsten Methoden, um die Konten Ihres Teams und die darin enthaltenen personenbezogenen Daten zu schützen. Deshalb ist SSO jetzt in jedem Tarif der Kimai Cloud enthalten, ohne Enterprise-Stufe und ohne Aufpreis.

Viele Softwareanbieter behandeln SSO als zusätzliche Premium-Funktion und bieten sie nur in ihren teuersten Tarifen an. Dieses Vorgehen ist als „SSO-Steuer“ bekannt. Für kleine und mittelgroße Teams wird eine grundlegende Sicherheitsmaßnahme so zum Luxus, und viele entscheiden, dass SSO „nichts für Unternehmen unserer Größe“ ist.

Wir sehen das anders. Die Zeiterfassungsdaten jedes Teams sind sensibel. Den Zugriff auf diese Daten zu schützen, ist eine Frage der Sicherheit und des Datenschutzes, unabhängig von Teamgröße und Budget.

In diesem Beitrag erfahren Sie, was SSO ist, warum es für die Sicherheit und den Datenschutz in jedem Team wichtig ist, warum es so oft Enterprise-Tarifen vorbehalten ist und wie Sie es in der Kimai Cloud mit jedem Abo einrichten.

## Was Single Sign-On ist

Mit Single Sign-On (SSO) melden sich Nutzer einmal mit einem Firmenkonto an und verwenden danach mehrere Anwendungen, ohne ihre Zugangsdaten erneut einzugeben.

SSO ist eine ausgereifte Technologie. Die sogenannte Security Assertion Markup Language, kurz SAML, ist der Standard hinter den meisten SSO-Lösungen für Unternehmen und wurde im November 2002 zum OASIS-Standard. Die aktuelle Version SAML 2.0 wurde im März 2005 von [OASIS](https://www.oasis-open.org/?p=3715) als sicheres Verfahren für den Austausch von Authentifizierungsdaten verabschiedet.

An jeder SSO-Einrichtung sind zwei Seiten beteiligt:

- Identity Provider (IdP): das System, das Ihre Nutzer kennt und ihre Zugangsdaten prüft, zum Beispiel Google Workspace, Microsoft Entra ID, Okta, Keycloak, Auth0 oder Authentik.
- Service Provider: die Anwendung, die der Nutzer öffnen möchte, zum Beispiel Kimai. Sie speichert kein Passwort, sondern vertraut dem Identity Provider.

Eine Anmeldung mit SAML läuft in fünf Schritten ab:

1. Der Nutzer öffnet die Software und klickt auf den Button für die SSO-Anmeldung.
2. Die Software leitet ihn zum Identity Provider weiter.
3. Der Nutzer meldet sich dort an oder ist bereits angemeldet.
4. Der Identity Provider sendet eine signierte SAML-Assertion zurück, die bestätigt, wer der Nutzer ist.
5. Die Software prüft die Assertion und öffnet das Konto des Nutzers.

## Warum SSO für Sicherheit und Datenschutz unverzichtbar ist

SSO gilt oft als Funktion für Großunternehmen. Die Vorteile beginnen aber, sobald ein Team mehrere Tools gemeinsam nutzt. Ab etwa fünf Nutzern sparen Sie spürbar Zeit und senken Ihr Risiko.

- Offboarding: Wenn Sie ein Konto im Identity Provider deaktivieren, endet damit der Zugriff auf alle verbundenen Apps.
- Weniger schwache Passwörter: Mit nur einem Login müssen sich Ihre Mitarbeitenden weniger Passwörter merken und verwenden seltener dasselbe Passwort für mehrere Dienste.
- Zentrale MFA und Richtlinien: Multi-Faktor-Authentifizierung, Passwortregeln und erneute Anmeldungen werden an einer Stelle durchgesetzt statt in jeder App einzeln. Bei den meisten SaaS-Apps ist die Anmeldung über einen Identity Provider außerdem der einzige praktikable Weg, phishing-resistente Verfahren wie Passkeys vorzuschreiben.
- Komfort und Nachvollziehbarkeit: Es gibt weniger Anfragen zum Zurücksetzen von Passwörtern und die Anmeldung geht schneller. Anmeldungen werden an einer Stelle protokolliert.

Am deutlichsten zeigt sich der Unterschied beim Offboarding. Ohne SSO kann ein Admin 2 Stunden damit verbringen, eine ausscheidende Person von Hand aus 30 Tools zu entfernen:

30 Tools x 4 Minuten pro Tool = 120 Minuten Offboarding
{: .bg-body-tertiary .rounded .p-3 }

## Warum SSO oft als Enterprise-Funktion gilt

Der Hauptgrund ist der Preis. SSO-Steuer ist der inoffizielle Name dafür, dass Kunden deutlich mehr zahlen müssen, um Single Sign-On zu nutzen, meist weil die Funktion nur in einem Enterprise-Tarif enthalten ist.

Meist zeigt sie sich auf eine von drei Arten:

- SSO nur für Enterprise: SSO fehlt in allen Tarifen außer dem teuersten.
- Bündelung: Der Tarif mit SSO enthält Funktionen, die ein kleines Team nicht braucht, sodass das Team für alle mitbezahlt.
- Kein öffentlicher Preis: Beim Tarif mit SSO steht statt eines Preises ein Button „Vertrieb kontaktieren“, und Sie müssen verhandeln.

Bekannt wurde der Begriff durch [sso.tax](https://sso.tax/), eine Liste aus der Community, die auch „SSO Wall of Shame“ genannt wird. Die Aufschläge der Unternehmen auf dieser Liste reichen von rund einem Dutzend Prozent bis etwa 9.900 %. Und von den 150 derzeit gelisteten Anbietern nennt fast ein Drittel den Preis für SSO nur auf Anfrage.

Das größte Problem an der SSO-Steuer ist, wen sie trifft. Große Unternehmen verkraften den Aufpreis. Kleine Teams, die meist am wenigsten IT-Unterstützung haben, zahlen entweder einen hohen Aufschlag oder verzichten auf SSO. Daraus ergeben sich weitere Probleme:

- Sicherheit wird optional: Ein Team, das aus Kostengründen auf SSO verzichtet, behält gemeinsam genutzte Passwörter, verstreute MFA-Einstellungen und ein langsames Offboarding.
- Das Risiko trifft alle: Ein einziges kompromittiertes Konto bei einem kleinen Zulieferer kann auch die Daten seiner Kunden gefährden.
- Vertrauen geht verloren: Kunden empfinden einen Aufpreis für eine Sicherheitsfunktion als Strafe dafür, dass sie sicher arbeiten möchten.

## SSO steht jetzt allen Kunden der Kimai Cloud zur Verfügung

Wir finden, dass Sicherheit nicht von der Höhe Ihres Budgets abhängen sollte. Eine Agentur mit fünf Personen hat beim Offboarding dasselbe Problem wie ein Unternehmen mit 500 Personen, nur weniger Zeit, sich darum zu kümmern. Und die Zeiteinträge, Kunden und Projekte der Agentur verdienen denselben Schutz.

Deshalb ist SAML Single Sign-On jetzt in beiden Tarifen der Kimai Cloud enthalten, Standard und Professional, unabhängig davon, für welches Abo Sie sich entscheiden.

### So richten Sie SSO in der Kimai Cloud ein

Jeder Identity Provider, der SAML unterstützt, funktioniert mit der Kimai Cloud. Unsere [SAML-Dokumentation (Englisch)]({% link _documentation/cloud/cloud-saml.md %}) enthält Schritt-für-Schritt-Anleitungen für Google Workspace, Microsoft Entra ID, Keycloak, Auth0 und Authentik. Auch Okta funktioniert.

1. **SSO-Einstellungen öffnen:** Melden Sie sich in der Kimai Cloud an und öffnen Sie My Kimai Cloud > SSO Authentication.
2. **SAML-App in Ihrem Identity Provider anlegen:** Übertragen Sie die ACS-URL (Reply-URL) und die Entity ID aus Kimai in Ihren Identity Provider. Kopieren Sie dann die Single-Sign-On-URL, die Entity ID und das X.509-Zertifikat des Identity Providers zurück in Kimai. Die Feldnamen unterscheiden sich je nach Anbieter leicht.
3. **Benutzerattribute zuordnen:** Email ist ein Pflichtfeld und dient zur Identifikation des Nutzers. FirstName, LastName, AccountNumber und Title sind optional und füllen die Felder für Alias, Personalnummer und Titel. Bei den Attributnamen wird zwischen Groß- und Kleinschreibung unterschieden.
4. **Rollen zuordnen:** Weisen Sie die Kimai-Rollen (Teamlead, Administrator, System-Admin) über Gruppen in Ihrem Identity Provider zu. Erledigen Sie das, bevor sich Ihre Admins mit SSO anmelden: Ohne Rollenzuordnung erhält jeder SSO-Nutzer bei jeder Anmeldung nur die einfache Rolle User.
5. **SSO-Anmeldung aktivieren und testen:** Schalten Sie Activate SSO Login ein und melden Sie sich mit einem Testkonto an. Bestehende Kimai-Nutzer werden bei ihrer ersten SSO-Anmeldung auf SSO umgestellt, wenn ihre E-Mail-Adresse oder ihr Benutzername übereinstimmt. Ab dann melden sie sich nur noch über SSO an.

Die Einrichtung von SSO in der Kimai Cloud dauert nur wenige Minuten, wenn Ihr Team bereits Google Workspace, Microsoft 365 oder einen anderen Identity Provider nutzt.

Wenn Sie die Kimai Cloud bereits verwenden, öffnen Sie [My Kimai Cloud](https://www.kimai.cloud/my-cloud/) > SSO Authentication und verbinden Sie Ihren Identity Provider.

Wenn Sie Kimai noch nicht kennen, starten Sie Ihre kostenlose 30-tägige Testphase. SSO ist vom ersten Tag an dabei, auch während der Testphase.
