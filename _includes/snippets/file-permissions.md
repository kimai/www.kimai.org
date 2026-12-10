{% note "Adjust file permission" %}
You have to allow the PHP process (usually your webserver user) to write to `var/` and it's subdirectories.  

The following commands must be executed from within the Kimai directory.

```plaintext
./kimai.sh permission
````

A manual version that works across most Linux systems is:

```bash
chown -R :www-data .
chmod -R g+r .
chmod -R g+rw var/
```

You might not need these commands in a shared-hosting environment.
And you probably need to prefix them with `sudo` and/or the group might be called different from `www-data`.
{% endnote %}
