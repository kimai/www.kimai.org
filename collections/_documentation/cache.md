---
title: Reloading cache
description: How to reload the Kimai cache system
related:
  - local-yaml
---

When running in the `prod` environment (which is always true unless you want to develop with Kimai) and you executed one 
of the following tasks within Kimai you need to reload its cache:

- [installed Kimai]({% link _documentation/installation.md %})
- [updated Kimai]({% link _documentation/updates.md %})
- [updated a configuration]({% link _documentation/local-yaml.md %})
- [installed a bundle]({% link _documentation/developer/plugins.md %})
- [updated a bundle]({% link _documentation/developer/plugins.md %})
 
Kimai not only caches configuration files, but also the list of installed bundles and other information which are 
time-consuming to calculate and which should not be evaluated on every request.

{% include snippets/cache-refresh.md %} 

It might be necessary to execute these commands as webserver user, 
read the [Installation docs]({% link _documentation/installation.md %}) for more details.

Depending on your setup and the way you call the cache command, you have to fix directory permissions afterwards. 

{% include snippets/file-permissions.md %} 
  
## Troubleshooting

### Cache could not be rebuilt

Sometimes the cache cannot be rebuilt, because of technical dependencies that changed between versions. 
That is more likely to happen if you miss single updates steps, e.g. going from 2.1 to 2.5 directly.


The solution is usually to manually delete the cache files before executing the reload command:

```bash
rm -r var/cache/prod/*
```

### 500: Something went wrong

This is very often caused by rebuilding the cache without fixing the file permissions.

Please check your logs at `var/log/prod.log` - if you can't find that file it is even more likely that you have a permission problem!  

