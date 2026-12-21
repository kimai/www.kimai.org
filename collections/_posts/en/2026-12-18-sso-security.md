---
title: "SSO now in every Kimai Cloud plan"
date: "2026-12-18 12:00:00 +0100"
image: /images/blog/sso-security.webp
author: nikita
tags: [cloud]
excerpt: "Single sign-on allows access to multiple apps with one set of credentials. You can now use it with any Kimai Cloud plan!"
cta: cloud
---

Single Sign-On (SSO) lets you log in to multiple platforms with one set of credentials. It also helps protect user accounts and their data.

Many software vendors treat SSO as a premium extra and only offer it on their most expensive plans. This is known as the "SSO tax." For smaller teams, it turns a basic security feature into a pricey add-on, and many end up going without it.

Protecting access to your data is about security, regardless of team size or budget. That's why SSO is now included in every Kimai Cloud subscription.

## What is Single Sign-On?

With Single Sign-On (SSO), users log in once with their company account and can then access multiple apps without entering their credentials again.

SSO is a mature technology. Security Assertion Markup Language (SAML) is the standard behind most enterprise SSO solutions, and it became an OASIS standard in November 2002. The current version, SAML 2.0, was approved by [OASIS](https://www.oasis-open.org/?p=3715) in March 2005 as a secure way to exchange authentication data.

Every SSO setup involves two parties:

- **Identity Provider (IdP):** the system that knows your users and verifies their credentials. Examples include Google Workspace, Microsoft Entra ID, Okta, Keycloak, Auth0 and Authentik.
- **Service Provider:** the application the user wants to open, in this case Kimai. With SAML login, Kimai never sees the password. Instead, it trusts the response from your identity provider.

A SAML login happens in five steps:

1. The user opens the software and clicks the SSO login button
2. The software redirects them to the identity provider
3. The user logs in there, or is already logged in
4. The identity provider sends back a signed SAML assertion confirming who the user is
5. The software verifies the assertion and opens the user's account

## Why SSO is key to security and data protection

SSO is often seen as something only large enterprises need. But the benefits start as soon as a team shares more than a few tools. Even small teams save time and reduce the risk of compromised passwords. Here are a few of the benefits:

- **Offboarding:** Deactivate an account in your identity provider, and that person loses access to every connected app
- **Fewer weak passwords:** With a single login, your team has fewer passwords to remember and is less likely to reuse the same one across services
- **Centralized MFA and policies:** Multi-factor authentication, password rules and re-authentication are enforced in one place instead of app by app
- **Convenience and accountability:** Fewer password reset requests and faster logins

Offboarding is where the difference is most obvious. Picture this: you use 30 tools, and your admin has to remove a departing employee from each one by hand. Even at four minutes per tool, that's more than two hours of work, and missing a single tool leaves a security gap. With SSO, the admin deactivates the user in one central place, and that's it.

## Why SSO is often seen as an enterprise feature

It mostly comes down to price. "SSO tax" is the informal name for it: the customer has to pay significantly more to use Single Sign-On, usually because it's only included in an enterprise plan.

The term was popularized by [sso.tax](https://sso.tax/), a list also known as the "SSO Wall of Shame." The markups charged by the companies on that list range from around a dozen percent to as much as 9,900%. And of the 150 vendors currently listed, almost a third don't even publish their SSO pricing on their website, asking to contact them instead.

The biggest problem with the SSO tax is who ends up paying it. Large companies can absorb the extra cost. Small teams, who usually have the least IT support, either pay a hefty premium or skip SSO altogether. That often leads to security problems like reused passwords, inconsistent MFA settings and incomplete offboarding.

## SSO is now available to all Kimai Cloud customers

We believe security shouldn't depend on the size of your budget. A five-person agency faces the same offboarding challenge as a 500-person company. It only has less time to deal with it. And that agency's timesheets, clients and projects deserve the same level of protection.

That's why SAML Single Sign-On is now included in every Kimai Cloud plan, whichever subscription you choose.

### How to set up SSO in Kimai Cloud

Check out Kimai's official [SAML documentation]({% link _documentation/cloud/cloud-saml.md %}) for setup instructions for your provider. There are currently step-by-step guides for Google Workspace, Microsoft Entra ID, Keycloak, Auth0 and Authentik. Whichever provider you use, the setup always follows the same five steps:

1. **Open the SSO settings:** Log in to your Kimai Cloud portal and select SSO Authentication from the menu.
2. **Create a SAML app in your identity provider:** Copy the ACS URL (Reply URL) and Entity ID from Kimai into your identity provider. Then copy the identity provider's Single Sign-On URL, Entity ID and X.509 certificate back into Kimai. Field names vary slightly between providers.
3. **Map user attributes:** Email is required and is used to identify the user. FirstName, LastName, AccountNumber and Title are optional and fill in the alias, staff number and title fields. Attribute names are case-sensitive.
4. **Map roles:** Assign Kimai roles (Teamlead, Administrator, System-Admin) to user accounts in your identity provider using groups. Do this before your admins log in with SSO. Without role mapping, SSO users get the default "User" role every time they log in.
5. **Enable and test SSO login:** Switch on SSO login and sign in with a test account. Existing Kimai users are moved over to SSO the next time they log in, as long as their email address or username matches. From then on, they can only log in via SSO.

If your team already uses Google Workspace, Microsoft 365 or another identity provider, setting up SSO in Kimai Cloud only takes a few minutes.

Head over to [My Kimai Cloud](https://www.kimai.cloud/my-cloud/) and turn on Single Sign-On today!

New to Kimai? Use it to track working hours and manage project budgets, expenses, invoices and reports. Start your free 30-day trial and switch on Single Sign-On straight away. SSO is included from day one, even during the trial.
