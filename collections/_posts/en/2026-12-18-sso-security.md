---
title: "Why SSO is an essential security feature"
date: "2026-12-18 12:00:00 +0100"
image: /images/blog/sso-security.webp
author: nikita
tags: [cloud]
excerpt: "Single sign-on allows access to multiple apps with one set of credentials. You can now use it with any Kimai Cloud plan!"
cta: cloud
---

Single sign-on (SSO) is one of the most effective ways to protect your team’s accounts and the personal data they contain. That’s why it’s now included in every Kimai Cloud plan, with no enterprise tier or additional charge.

Many software vendors treat SSO as an additional premium feature and reserve it for their most expensive plans. This practice is known as the “SSO tax”. For small and mid-sized teams, this turns a basic security measure into a luxury, and many decide that SSO is “not for companies our size”.

We see it differently. The time-tracking data of any team is sensitive. Protecting access to this data is a matter of security and privacy, regardless of team size or budget.

This post covers what SSO is, why it matters for security and privacy in any team, why it is so often locked behind enterprise plans, and how to set it up in Kimai Cloud on any subscription.

## What single sign-on is

Single sign-on (SSO) lets a user log in once with one company account and then use several applications without entering credentials again.

SSO is a mature technology. The so-called Security Assertion Markup Language, or SAML, the standard behind most business SSO, became an OASIS standard in November 2002. Its current version, SAML 2.0, was approved as a secure method for the exchange of authentication data by [OASIS](https://www.oasis-open.org/?p=3715) in March 2005.

Every SSO setup has two parties:

- Identity provider (IdP): the system that knows your users and checks their credentials, such as Google Workspace, Microsoft Entra ID, Okta, Keycloak, Auth0 or Authentik.
- Service provider: the application the user wants to open, such as Kimai. It stores no password and trusts the identity provider instead.

A SAML login takes five steps:

1. The user opens the software and clicks the SSO login button.
2. The software redirects them to the identity provider.
3. The user signs in there, or is already signed in.
4. The identity provider returns a signed SAML assertion that confirms who the user is.
5. The software checks the assertion and opens the user’s account.

## Why SSO is essential for security and privacy

SSO is often seen as an enterprise feature, but its benefits start as soon as a team shares a handful of tools. From around five users, the time and risk savings are noticeable.

- Offboarding: Disabling one account in the identity provider removes access to every connected app at once.
- Fewer weak passwords: One login reduces password fatigue and password reuse across services.
- Central MFA and policy: Multi-Factor Authentication, password rules and re-authentication are enforced in one place instead of app by app. For most SaaS apps, routing sign-in through an identity provider is also the only practical way to require phishing-resistant methods like passkeys.
- Convenience and audit: Teams file fewer password-reset tickets and log in faster. Login activity is tracked in one place.

Offboarding shows the difference most clearly. Without SSO, an admin can spend 2 hours removing a departing employee from 30 tools by hand:

30 tools x 4 minutes per tool = 120 minutes of offboarding
{: .bg-body-tertiary .rounded .p-3 }

## Why SSO is often seen as an enterprise feature

The main reason is pricing. The SSO tax is the unofficial name for charging customers significantly more to use single sign-on, usually by placing it in an enterprise tier.

It usually shows up in one of three ways:

- Enterprise-only SSO: SSO is missing from every plan except the most expensive one.
- Bundling: The SSO plan includes features a small team does not need, so the team pays for all of them.
- No public price: The SSO plan has a “Contact sales” button instead of a price, which forces a negotiation.

The term became widely known through [sso.tax](https://sso.tax/), a community list also called the SSO Wall of Shame. The markups by companies on this list range from a dozen percent to about 9,900%. And out of 150 vendors currently listed, almost a third disclose the SSO price only on request.

The main problem with the SSO tax is who pays for it. Large companies absorb the premium. Small teams, which usually have the least IT support, either pay a large markup or go without SSO. This leads to further concerns:

- Security becomes optional: A team that skips SSO to save money keeps shared passwords, scattered MFA settings and slow offboarding.
- Risk lands on everyone: One compromised account at a small supplier can expose its customers’ data too.
- Pricing loses trust: Customers see a surcharge on a security feature as a penalty for wanting to be safe.

## SSO is now available to every Kimai Cloud customer

We believe security should not depend on the size of your budget. A five-person agency has the same offboarding problem as a 500-person company, only with less time to deal with it. And its time records, customers and projects deserve the same protection.

That’s why SAML single sign-on is now included in both Kimai Cloud plans, Standard and Professional, no matter which subscription you choose.

### How to set up SSO in Kimai Cloud

Any identity provider that supports SAML works with Kimai Cloud. Our [SAML documentation]({% link _documentation/cloud/cloud-saml.md %}) has step-by-step guides for Google Workspace, Microsoft Entra ID, Keycloak, Auth0 and Authentik; Okta is known to work as well.

1. **Open the SSO settings:** Log in to Kimai Cloud and go to My Kimai Cloud > SSO Authentication.
2. **Create a SAML app in your identity provider:** Copy the ACS (reply) URL and Entity ID from Kimai into your identity provider. Then copy the identity provider’s Single Sign-On URL, Entity ID and X.509 certificate back into Kimai. Field names differ a little between providers.
3. **Map the user attributes:** Email is required and is used to identify the user. FirstName, LastName, AccountNumber and Title are optional and fill the alias, staff number and title fields. Attribute names are case-sensitive.
4. **Map roles:** Assign Kimai roles (Teamlead, Administrator, System-Admin) through groups in your identity provider. Do this before your admins log in with SSO: without role mapping, every SSO user is given the plain User role at each login.
5. **Activate SSO login and test it:** Turn on Activate SSO Login and sign in with a test account. Existing Kimai users are switched to SSO on their first SSO login if their email or username matches. From then on, they sign in through SSO only.

Setting up SSO in Kimai Cloud takes a few minutes if your team already uses Google Workspace, Microsoft 365 or another identity provider.

If you already use Kimai Cloud, go to [My Kimai Cloud](https://www.kimai.cloud/my-cloud/) > SSO Authentication and connect your identity provider.

If you are new to Kimai, start your 30-day free trial. SSO is included from day one, even during the free trial.
