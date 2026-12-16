---
title: Working contract
description: Better contract management and working times
plugin: controlling
cloud: pro
---

The "Working hours, vacation, sickness (controlling)" plugin bundles the following features:

- [Working times]({% link _documentation/contract.md %})
- [Absence management]({% link _documentation/absence.md %})
- [Public holidays]({% link _documentation/public-holiday.md %})

## Working times

See [Working times]({% link _documentation/contract.md %}) documentation. 

{% include youtube-video.html id="workcontract" %}

## Absences (vacation, sickness)

See [Absence management]({% link _documentation/absence.md %}) documentation. 

{% include youtube-video.html id="absence_approval_workflow" %}

## Public holidays

See [Public holidays]({% link _documentation/public-holiday.md %}) documentation. 

{% include youtube-video.html id="public_holiday" %}

## Import data

{% note "Import from MR Plugins" collapsed %}

{% alert info %}
Before 2023 there was a set of plugins from a third-party developer, covering the above features. 
That company shut down, and we created our `Working Contract` feature set to replace these old plugins.
Our plugin ships with an import to migrate data from this old plugin.
{% endalert %}

The importer supports the following plugins:

- Controlling
- Sickday
- Vacation

It will skip most of the data, do NOT expect the same settings or results as previously in MR reported.
This plugin has no feature parity with the MR plugins, it was never meant to replace it but to provide a new solution.
There are some major differences in the way the both plugins work and calculate working-time.

That being said, what is imported?

- Public-holiday groups
- Public-holidays
- User settings for working-times Monday to Sunday
- User settings for vacation days per year
- User settings for public holiday group
- Timesheets for vacations will be converted to approved vacations
- Timesheets for sickness will be converted to approved sickness

And what is not imported?

- Timesheets for public-holidays (the new system does not need them)
- All vacations which were not approved (rejected, canceled or only planned)
- All sickness day which were not approved (canceled or only planned)
- Controlling data (PDFs, monthly summaries, holiday settings of previous years)

Now how do you import the data?

- Run `bin/console kimai:bundle:workcontract:import-mr` from the bash after installing this plugin
- Follow the questions, you can skip cancel the process with `c` in the beginning, afterward each step can be skipped with `s`
    - YOU NEED TO CREATE A BACKUP FIRST
    - Recommended approach is to step through the entire process with `Enter` several times and let the importer migrate what is possible and let it delete the rest
      - You have your original data still in your backup!
      
{% endnote %}
