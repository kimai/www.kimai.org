---
title: Hosting Kimai on Weeny Cloud
navigation: Weeny Cloud
description: Self-host Kimai and MariaDB on a Weeny Cloud server using Docker Compose.
canonical: /documentation/hosting-weeny-cloud.html
---

This guide shows you how to self-host Kimai on a Weeny Cloud server. The installer runs Kimai and MariaDB with Docker Compose and creates a private HTTPS address.

{% include documentation/self-hosting-warning.md %}

## Deploy Kimai

1. Open [Deploy Kimai on Weeny Cloud](https://weeny.cloud/deploy/kimai){:target="_blank" .external-link} and select a server.
2. Connect to your server over SSH and retrieve the initial password with `sudo sed -n 's/^ADMIN_PASSWORD=//p' /data/kimai/config.env`.
3. Open the HTTPS address shown after deployment, sign in as `admin` and change the initial password.

Include MariaDB, application files, plugins and configuration under `/data/kimai` in your backups. See the [Weeny Cloud recipe](https://weeny.cloud/recipes/kimai){:target="_blank" .external-link} for installation details.
