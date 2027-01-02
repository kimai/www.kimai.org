---
title: "Stolen API token could be used to change the email address and take over the account"
date: "2026-12-25 12:59:01 +0000"
ghsa_id: "GHSA-3qhr-hhhf-gv6r"
cve_id: "pending"
severity: "low"
affected_version: "<= 2.77.0"
patched_version: "2.78.0"
author: "sahinedu180"
developer: "kevinpapst"
---

Someone who had stolen your API token could use it to change the email address of your account.
With the "Forgot password" function, they could then log in to the web interface and keep this access, even after you deleted the stolen token.

- The attacker must already have a valid API token of the user. Tokens can't be guessed or read through this issue.
- All Kimai installations are affected where the "Forgot password" function can be used. It's enabled by default, but needs activated email support. Since version 2.68.0, OnPremise installations also need to configure `TRUSTED_HOSTS`.
- Users with two-factor authentication are better protected: the attacker also needs the current code to log in.
- Users who log in with LDAP or SAML can't use the "Forgot password" function, so their accounts can't be taken over this way.
- The attacker gets the permissions of the user who owns the token. A stolen token of an administrator is therefore more critical.
- Since version 2.75.0, Kimai sends an email to the old and the new address when the email address of an account changes, so you can notice an unexpected change.
- API tokens stay valid after a password change. This is [documented behavior]({% link _documentation/users.md %}#tokens-and-passwords) and not part of this issue: delete a token in your user profile to revoke its access.

## Solution

You can no longer change the email address of your own account with an API token.

Administrators can still change the email address of other users with the API, because this is needed to synchronize users with external systems.
