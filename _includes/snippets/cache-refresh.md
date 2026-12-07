{% note "How to reload Kimai cache" %}

The following commands must be executed from within the Kimai directory.

```plaintext
./kimai.sh cache
```

In case the above command fails, try this:

```plaintext
bin/console kimai:reload --env=prod
```

If you are stuck, the cache is file-system based and can be deleted. This command will not re-built the cache, so execute the first command afterward.

```plaintext
rm -r var/cache/prod/*
```
{% endnote %}
