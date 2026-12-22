---
title: Reporting
description: Reporting feature of Kimai
canonical: /documentation/reporting.html
---

Reports summarize the recorded times of users, projects and customers.
You find them in the `Reporting` menu, which is available for every user with the `view_reporting` permission.
The overview only lists the reports that you're allowed to open.

Reports show the rounded data, which is used throughout Kimai (e.g. in invoices and exports as well).

## Available reports

| Report                                                                        | Excel export | Available by default for             |
|-------------------------------------------------------------------------------|--------------|--------------------------------------|
| [Weekly, monthly and yearly view for one user](#single-user)                  | Yes          | All users                            |
| [Weekly, monthly and yearly view for all users](#list-of-users)               | Yes          | Teamlead, Administrator, System-Admin |
| [Project overview](#project-overview)                                         | Yes          | Teamlead, Administrator, System-Admin |
| [Project details](#project-details)                                           | No           | Teamlead, Administrator, System-Admin |
| [Monthly report](#monthly-report)                                             | Yes          | Teamlead, Administrator, System-Admin |
| [Inactive projects](#inactive-projects)                                       | No           | Teamlead, Administrator, System-Admin |
| [Projects by month, activity and user](#projects-by-month-activity-and-user)  | Yes          | Teamlead, Administrator, System-Admin |
{: .table }

### Excel export

Reports with an Excel export show a download button next to the filters.
The file (XLSX) uses the currently selected filters and follows the same permissions as the report.

## Permissions

These [permissions]({% link _documentation/permissions.md %}) decide which reports you can open:

| Permission                                         | Description                                                                                                   |
|----------------------------------------------------|---------------------------------------------------------------------------------------------------------------|
| `view_reporting`                                   | Required for all reports. Without further permissions, you only see the reports for your own times            |
| `view_other_reporting` and `view_other_timesheet`  | You need both to select another user and to open the reports for all users                                    |
| `project_reporting`                                | Required for all project reports, together with a budget or details permission (see each report)               |
| `customer_reporting`                               | Required for the customer reports                                                                             |
{: .table }

These permissions decide which data you see inside a report:

| Permission                                                                   | Description                                                                                          |
|------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------|
| `view_all_data`                                                              | You see all users, customers, projects and activities. Without it, your access depends on your [teams]({% link _documentation/teams.md %}) |
| `view_rate_other_timesheet`                                                  | You see revenue and costs, otherwise only the duration. In the user reports this also applies to your own times |
| `budget_project`, `budget_teamlead_project` or `budget_team_project`         | You see the money budget of projects                                                                 |
| `time_project`, `time_teamlead_project` or `time_team_project`               | You see the time budget of projects                                                                  |
| `create_export`                                                              | You see which times weren't exported yet                                                             |
| `view_invoice`                                                               | You see which amounts weren't invoiced yet                                                           |
{: .table }

Permissions with `teamlead` or `team` in their name only work for projects with a team, which is assigned to the project itself or to its customer:
you need to be a team lead of this team for `teamlead` permissions, and a member for `team` permissions.

## FAQ

### Why do totals include data that I can't see?

Your teams decide which customers, projects, activities and users you can see. Kimai handles this in two ways, depending on the type of report.

**Project reports always show the real totals of a project.**
You only see projects that you can access. For these projects, the duration, revenue and budget include all records, even if some of them belong to activities or users that you can't see.
If these records were left out, the numbers would be wrong: you would e.g. see more remaining budget than there really is.

The details are still protected: the report [Project details](#project-details) only lists activities and users that you can access.
All other records are combined in one row called `Other`, without any names. This way, the rows always add up to the total of the project.

This means that you can see how much time and revenue was recorded in total by others, but not for which activity or by whom.
If someone shouldn't know the totals of a project, don't give them access to its project reports.

**User and customer reports only include records that you can see.**
This applies to the reports for one user, the reports for all users and the report [Projects by month, activity and user](#projects-by-month-activity-and-user).
Records for customers, projects or activities of other teams are left out, and they aren't part of the totals either.
The working time of a team member can therefore be higher than the total in your report.

Your own records are always included, even if you no longer have access to the project or activity.
Users with the `view_all_data` permission see all records, so there are no differences for them.

### User does not show up in the report

There are a few reasons why a user might not show up in a report:

- You are not allowed to see that user. Without the `view_all_data` permission, you only see yourself and the members of the teams that you lead. Switch to an Admin account to verify.
- The user account is `deactivated`. The user does not show up in the dropdown. In the reports for all users, they are only listed if they recorded times in the selected period.
- The user account is flagged as `System-Account`. Edit the user profile to verify: you can't set these flags for your own user account!

### Why can't I see revenue and costs?

You need the `view_rate_other_timesheet` permission. Without it, the user and customer reports only offer the duration, and the project reports hide the revenue columns.

The [Project overview](#project-overview) and [Inactive projects](#inactive-projects) are different: their amounts depend on the budget permissions.

## Single user

These reports show the working times of one user, grouped by customer, project and activity.

- You can choose whether the report shows the duration, revenue or costs. Revenue and costs require the permission `view_rate_other_timesheet`
- You can switch to another user, if you own the permissions `view_other_reporting` and `view_other_timesheet`
- The totals link to the matching timesheet records
- Excel export: yes, with durations in decimal format
- Records of other users are [limited to the data you can see](#why-do-totals-include-data-that-i-cant-see)

### Weekly view for one user

Displays the working times for one week, with one column per day.

You can change the displayed calendar week.

- Required permission: `view_reporting`

### Monthly view for one user

Displays a full month of working times, with one column per day.

You can change the displayed month.

- Required permission: `view_reporting`

### Yearly view for one user

Displays a full calendar year of working times, with one column per month. Each month links to the monthly view.

You can change the displayed year.

- Required permission: `view_reporting`

## List of users

These reports show the summed up working times for all users that you have access to, with one row per user.

- You can filter by team and project
- You can choose whether the report shows the duration, revenue or costs. Revenue and costs require the permission `view_rate_other_timesheet`
- Excel export: yes, with durations in decimal format and the account number of each user as additional column
- Records of other users are [limited to the data you can see](#why-do-totals-include-data-that-i-cant-see)

### Weekly view for all users

Displays a full week of working times, with one column per day.

You can change the displayed week.

- Required permissions: `view_reporting`, `view_other_reporting`, `view_other_timesheet`

### Monthly view for all users

Displays a full month of working times, with one column per day.

You can change the displayed month.

- Required permissions: `view_reporting`, `view_other_reporting`, `view_other_timesheet`

### Yearly view for all users

Displays a full calendar year of working times, with one column per month.

You can change the displayed year.

- Required permissions: `view_reporting`, `view_other_reporting`, `view_other_timesheet`

## Projects

The project reports only list projects that you have access to. Their totals [include all records of the project](#why-do-totals-include-data-that-i-cant-see).

### Project overview

Displays all active projects grouped by customer, with their recorded times, budgets and the date of the last record.
Projects that already ended or are hidden aren't listed.

You can filter by customer, limit the list to projects with or without a budget, and include projects without recorded times.
Use the column settings to show more columns, for example the duration of today, the current week, or the start and end date of the project.

- Required permissions: `view_reporting`, `project_reporting` and at least one of the [budget permissions](#permissions) for money or time
- Excel export: yes, with additional columns like internal costs and the average hourly rate

Some columns need further permissions:

| Column                       | Permission                                                         |
|------------------------------|--------------------------------------------------------------------|
| Time budget                  | One of the time budget permissions, e.g. `time_project`            |
| Budget and total revenue     | One of the money budget permissions, e.g. `budget_project`         |
| Not exported                 | One of the time budget permissions and `create_export`             |
| Not billed                   | One of the money budget permissions and `view_invoice`             |
{: .table }

The Excel file follows the same rules: time columns require a time budget permission, money columns a money budget permission.

### Project details

Shows the numbers of one project: recorded time, revenue, budget and last record, with charts for each year and month.
The times are also grouped by activity and by user.

You can select every visible project that you have access to, including projects that already ended.

- Required permissions: `view_reporting`, `project_reporting`, `details_project`
- Instead of `details_project` you might also use `details_teamlead_project` or `details_team_project`, but then the appropriate team assignments must exist
- Excel export: no

Some values need further permissions:

| Value                                | Permission                                                    |
|--------------------------------------|---------------------------------------------------------------|
| Revenue and billable amount          | `view_rate_other_timesheet`                                   |
| Times grouped by user                | `view_other_timesheet` or `view_other_reporting`              |
| Time budget                          | One of the time budget permissions, e.g. `time_project`       |
| Money budget                         | One of the money budget permissions, e.g. `budget_project`    |
| Not exported                         | `create_export`                                               |
| Not billed                           | `view_invoice`                                                |
{: .table }

Activities and users that you can't access are combined in the row `Other`, see [Why do totals include data that I can't see?](#why-do-totals-include-data-that-i-cant-see)

### Monthly report

Displays a summary of all visible projects that are active in the selected month.

You can change the month, filter by customer and budget type, and include projects without recorded times.
You can also switch between one row per project and one row per customer.

The displayed values are shown for the selected month:
- projects with a monthly budget show the progress bar for the selected month
- projects with a regular (full-time) budget show the state for the end of the selected month (so you can see the budget history)
- duration, revenue, costs and profit are shown for the selected month. The revenue only includes billable records, the profit is the revenue minus the costs

Permissions:
- Required permissions: `view_reporting`, `project_reporting` and at least one of the [budget permissions](#permissions) for money or time
- The time budget requires one of the time budget permissions, the money budget one of the money budget permissions
- Revenue, costs and profit require `view_rate_other_timesheet`
- Excel export: yes, with one row per project or customer (as selected in the report), but without the budgets

### Inactive projects

Displays all visible projects without any recorded times since the selected date. The layout is the same as in the [Project overview](#project-overview), with fewer columns.

By default, the report lists projects without records in the last year. You can change this date.

- Required permissions: `view_reporting`, `project_reporting` and at least one of the [budget permissions](#permissions) for money or time
- The columns need the same permissions as in the [Project overview](#project-overview)
- Excel export: no

## Customers

### Projects by month, activity and user

Displays all projects with recorded times in the selected month, grouped by customer. For each project, you see the times per activity and user, including totals.

You can change the month and filter by customer.
You can choose whether the report shows the duration, revenue or costs. Revenue and costs require the permission `view_rate_other_timesheet`.

This report has three columns for each activity, so it might not work if you have too much data in one month. In this case, filter by customer.

- Required permissions: `view_reporting`, `customer_reporting`, `view_other_reporting`, `view_other_timesheet`
- Excel export: yes, with durations in decimal format
- Records of other users are [limited to the data you can see](#why-do-totals-include-data-that-i-cant-see)
