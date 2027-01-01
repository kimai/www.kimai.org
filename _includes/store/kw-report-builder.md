Build your own time reports in Kimai, save them and share them with your team.

A report is a saved definition: which time entries it covers, how they are grouped and what is shown.
The data is calculated every time the report is opened, so a saved "This month" report is always up to date.

## Features

- **Filters**: period (today, this/last week, month, quarter, year, last 7/30 days or fixed dates), customers, projects, activities, users, teams, tags, billable, exported and the custom fields of time entries
- **Grouping**: up to four nested levels in any order - customer, project, activity, user, tag, day, week, month, year, billable, exported
- **Sorting**: groups by name or date, duration or revenue, ascending or descending
- **Display**: duration, optionally revenue, internal costs and profit, the individual time entries with descriptions, rounding per entry and a bar or pie chart
- **Stepping**: arrows move the report one period back or forth (month by month for a monthly report) without changing the saved report
- **Exports**: XLSX, CSV and PDF, always for the period that is shown
- **Sharing**: private, with selected teams or with all users
- English and German

## Who sees what

Sharing a report shares its definition only. The data always follows the permissions of the person who opens it:
time entries are read through Kimai's own timesheet query, so team restrictions apply as in the timesheet lists.
Users without the permission to see other users' times only get their own entries, teamleads additionally those of their teams.
Revenue, costs and profit are left out for users who may not see rates.

## Permissions

- `view_custom_report` - open own reports and reports shared with you (all roles)
- `create_custom_report` - create, edit, duplicate and delete own reports (all roles)
- `manage_custom_report` - see, edit and delete the reports of every user (super admin)

## Installation

Download the [latest release](https://github.com/kitzler-walli/KimaiReportBuilder/releases) or clone the repository into `var/plugins/ReportBuilderBundle/`, then run:

```bash
bin/console kimai:reload --env=prod
bin/console kimai:bundle:report-builder:install
```

The reports are found under *Reporting > Custom reports*. More details are in the [README](https://github.com/kitzler-walli/KimaiReportBuilder#readme).

## Support

Please report bugs and ideas in the [issue tracker](https://github.com/kitzler-walli/KimaiReportBuilder/issues)
or contact Stephan Kitzler-Walli, KW software solutions GmbH: [stephan.kitzler-walli@kw.at](mailto:stephan.kitzler-walli@kw.at)
