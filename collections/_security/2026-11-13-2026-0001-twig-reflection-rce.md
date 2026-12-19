---
title: "Uploaded invoice templates could run commands on the server"
date: "2026-11-13 10:11:42 +0000"
ghsa_id: 
cve_id: 
severity: "medium"
affected_version: "<= 2.74.0"
patched_version: "2.75.0"
author: "mioso"
developer: "mioso"
---

Invoice and export templates run in a protected mode (sandbox), which should only allow them to display data.
A custom template could break out of this protection and run any command on the server, which gave access to the database credentials, the application secret and all stored data.

- Only installations where the server operator allowed the upload of Twig templates (`invoice.upload_twig` in `local.yaml`) are affected through the web interface, this setting is off by default and can't be changed in Kimai
  - If activated, the attacker needs the permission to upload invoice templates, which only the System-Admin has by default
  - People who can put template files into the invoice or export template directories on the server could use the same weakness
- An uploaded template runs every time an invoice is previewed or created with it
- Commands run with the permissions of the web server user
- A second, separate weakness allowed templates to show the password hash of the user who rendered the invoice
- Only OnPremise installations are affected. Kimai Cloud isn't affected, because custom templates are reviewed manually before they are installed

## Solution

Invoice and export templates now run in their own Twig environment, which is always protected and never switched off.
The protection also blocks access to internal PHP and database objects, the password hash weakness was closed, and filters like `map`, `filter` and `sort` only accept functions written directly in the template.
Custom templates that store such functions in a variable or pass them to a macro have to be adjusted.
