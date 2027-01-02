---
title: Security advisories
---

This page lists all published security advisories for Kimai. You can subscribe to them via [Atom RSS Feed]({% link security.xml %}).

To report a vulnerability or learn how we handle reports, read our [Security policy]({% link _documentation/developer/bughunter.md %}).

## Published vulnerabilities

{% assign advisories = site.security | reverse -%}
{% for advisory in advisories -%}
- {{ advisory.date | date: "%Y-%m-%d" }}: {% if advisory.severity == 'high' %}⚠️{% elsif advisory.severity == 'critical' %}🚨{% endif %}  [{{ advisory.title }}]({{ advisory.url }})
{% endfor %}
