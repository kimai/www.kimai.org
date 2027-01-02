---
title: "Stolen \"Remember me\" cookie could be used to change the email address and take over the account"
date: "2026-12-24 03:19:25 +0000"
ghsa_id: "GHSA-rx5q-vx36-rwpv"
cve_id: "pending"
severity: "low"
affected_version: "<= 2.77.0"
patched_version: "2.78.0"
author: "kumamanui"
developer: "kevinpapst"
---

Someone who had stolen your "Remember me" cookie could use it to change the email address of your account, without entering your password.
With the "Forgot password" function, they could then set a new password and keep this access, even after the stolen cookie had expired.

- The attacker must already have a valid "Remember me" cookie of the user. Kimai sets it at login and it's valid for seven days. Cookies can't be guessed or read through this issue.
- All Kimai installations are affected where the "Forgot password" function can be used. It's enabled by default, but needs activated email support. Since version 2.68.0, OnPremise installations also need to configure `TRUSTED_HOSTS`.
- Users with two-factor authentication are better protected: the attacker also needs the current code to log in.
- Users who log in with LDAP or SAML can't use the "Forgot password" function.
- The attacker can only change accounts that the owner of the cookie is allowed to edit. By default, this is only their own account, but a super-admin can also edit other users. A stolen cookie of a super-admin is therefore more critical.
- Since version 2.75.0, Kimai sends an email to the old and the new address when the email address of an active account changes, so you can notice an unexpected change.
- If you think that your cookie was stolen, change your password: this invalidates all your existing "Remember me" cookies.

## Solution

Editing a user profile now requires a full login: if you return to Kimai with a "Remember me" cookie, you have to enter your password first.

As an additional protection, the same now applies when you delete customers, projects or activities, delete multiple timesheets or tags at once, or clear the log file.
