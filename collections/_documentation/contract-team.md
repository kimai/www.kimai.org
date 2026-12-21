---
title: Annual overview
description: Working time accounts, approvals and absences of all employees in one table
related:
- contract
- absence
plugin: controlling
cloud: pro
---

The `Team annual overview` gives team leads and supervisors a quick overview of the working time accounts of their employees.
It can be found in the `Employment contract` menu and requires the `approve_times_contract` permission (see `Permissions` below).

## Filter

The upper row contains the filter for the report:

- **Year**: the year to display, the current year is pre-selected
- **Team**: limits the list to the members of the selected team
- **Search**: limits the list further, e.g. by name, username, title, staff number or email

The list contains all users you are allowed to see (see [team permissions]({% link _documentation/teams.md %})), which
- have an employment contract (expected working hours are configured)
- were employed in the selected year (based on the first and last working day in their contract settings)

Users who already left the company are marked with a lock icon behind their name.

All matching users are shown in one table, without pagination.
To keep the page fast, the report can show at most 200 users at once.
If your filter returns more users, only the first 200 users (sorted by name) are shown and a warning is displayed above the table.
In this case the statistics and the export only contain these 200 users, so select a team or narrow down the search to see complete numbers.
In large organizations, smaller teams (e.g. per department) are recommended for this report.

## Statistics

The boxes above the table show the totals of all users in the table:

- **Users**: the number of users in the table
- **Utilization**: the worked hours in percent of the expected hours
- **Account working times**: the sum of all working time balances
- **Remaining holidays**: the sum of all remaining vacation days
- **Sickness**: the sum of all sick days

The last two boxes require the `view_other_absence` permission.

## Working times

The working time columns show the same values as the [Working times]({% link _documentation/contract.md %}) screen of each user:

- **Expected hours**: the expected working time according to the employment contract
- **Hours worked**: the actual working time, including manual bookings (if you have the `view_booking_contract` permission)
- **Account working times**: the difference between hours worked and expected hours

For the current year, all values are calculated **until today**, just like on the `Working times` screen.
For past years, the entire year is used.
The first and last working day of an employee are taken into account.

### Month approvals

Shows how many months were approved (locked), compared to the number of months which have to be approved in the selected year.
All months in which the employee was employed are counted, including the months which are not over yet:

- No first and last working day: January until December (12 months)
- Only a first working day: from the month of the first working day until December
- Only a last working day: from January until the month of the last working day
- First and last working day: all months between both, including the months of the first and last working day

For example: an employee who started on 15th of April has `9` months to approve. In October, the badge shows `6 / 9`, if April until September are approved.

A month can only be approved once it is over, so the badge of the current year stays open until the year ended and all months are approved.
If you own the `approve_times_contract` permission, you can click the badge to open the approval of the latest finished month, which is not approved yet.
This can be a month of the current or of a past year, months of future years cannot be approved.

## Absences and vacation

These columns are only visible, if you have the `view_other_absence` permission.

**Absences (days)**

- **Sickness**: days with an absence of the category `Sickness`
- **Other**: days with an absence of the category `Other`
- **Pending**: days with absences of any category, which are waiting for approval

If you have the `approve_other_absence` permission, the number of pending days links to the users `Absence` screen.

**Holiday (days)**

- **Total**: all vacation days the user has for this year: the holidays per year from the users contract settings plus all manual holiday bookings (e.g. taken over from the last year), the same value as on the users `Absence` screen
- **Taken**: days with an absence of the category `Holiday`
- **Remaining holidays**: total minus taken

Absences of the category `Time off` are not shown, as they are already included in the working time account.

### How absence days are counted

All absences are counted as **days on which an absence occurred**, grouped by category:

- A full day counts as 1 day
- A half day counts as 0.5 days
- Several absences of the same category on the same day count as one day

**Attention:** absences of the categories `Sickness` and `Other` can be booked with a duration instead of a full or half day (e.g. 2 hours for a doctor's appointment).
Such an absence counts as **1 day**, no matter how long it was.
The numbers therefore tell you on how many days an absence occurred, but these days are not necessarily full days.
To see the exact durations, open the users `Absence` screen.

All absences are counted, except the rejected ones.
This includes absences which are still waiting for approval and absences which are planned in the future.

## Export

The `Export` button downloads an Excel file with all users of the table, including the totals.

## Permissions

The permission `view_report_contract` is required to open the `Annual overview` screen.

{% include documentation/permissions.md id="work_contract" howto=true %}
