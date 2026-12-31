---
title: Teams
description: Configure teams to limit access to projects and customers 
---

Teams allow you to organize your users in groups and limit access to customers and projects.

A team consists of teamleads and regular team members. 
The teamleads have access to all contents and timesheets of the team. 
Every content object can be linked to an arbitrary amount of teams.

{% include youtube-video.html id="create_users" chapter="teams" %}
 
## Limit access with teams

If you want to limit the access to Kimai functionality instead of content, 
please read the [permissions documentation]({% link _documentation/permissions.md %}).

{% alert warning %} Once a team is assigned to a customer or project, access to this object and its children is limited.{% endalert %}

Some examples how team assignments work:

- A customer without a team is visible to all users
- A project without a team, whose customer has no team is visible to all users
- A project without a team, whose customer is linked to Team B is only visible to all members of Team B

Please review the permission docs for customer, project and activity.

## Permission details

First, we will have a look at the available user roles and how their permission work when using teams (this only applies when you use the default [permission configuration]({% link _documentation/permissions.md %})):

- `System-Admin` - can see and manage all content and use all administrative functions.
- `Administrator` - can see and manage all content, but access to system specific settings and contents (like users) are limited. 
- `Teamlead` - can see all contents that are not restricted by a team and all contents assigned to their teams. This includes [timesheets of regular users without a team](#timesheets-of-users-without-a-team). Team specific contents can be managed for all teams where this user is the `Teamlead`. 
- `User` - can see all contents that are not restricted by a team and all contents assigned to their teams. Timesheets of other users are not included.

Next step is to understand the difference between the user role `Teamlead` and the `teamlead` of a user team:

- The `Teamlead` role limits access to features like `edit`, `delete`, `budget`
- The leader of a team (`teamlead`) is allowed to see team related contents like `projects` and `timesheet` 

Contents:

- `Customers` - access can be limited by assigning one or more teams. Customers without any team assignment can be seen by every user. Projects for this customer will be limited as well, if a team is assigned 
- `Projects` - access can be limited by assigning at least one team. Projects without any team assignment can be seen by every user, which has access to the related customer
- `Timesheets` - access to the timesheets of other users is limited by the teams of the timesheet owner and by the teams of the customer, project and activity

### Timesheets of users without a team

You can use Kimai without any team. If a regular user is not a member of any team, their timesheets are not restricted: 
everyone with the matching permission for timesheets of other users (e.g. `view_other_timesheet`, `edit_other_timesheet` or `delete_other_timesheet`) can access these records. 
By default, these are the roles `Teamlead`, `Administrator` and `System-Admin`. This is intended.

The timesheets of privileged users are protected, even if they are not a member of any team. 
This applies to users with the role `Teamlead`, `Administrator` or `System-Admin` and to system accounts. 
Their timesheets can only be accessed by the owner and by users who can see all data (by default `Administrator` and `System-Admin`).

Good to know:

- Timesheets of users without a team do not show up in the timesheet listing of a `Teamlead`, but the ones of regular users can be opened directly and via the API
- Users with a custom role are treated like regular users, unless they also have one of the privileged roles
- If the customer, project or activity is assigned to a team, the `Teamlead` must be a member of that team as well
- If the owner is a member of a team, the team leads of that team can access their timesheets, no matter which role the owner has

{% alert info %}
Do you want to protect the timesheets of a regular user? Add them to a team: then only the team leads of that team, and users who can see all data, have access to their timesheets.
{% endalert %}

## Create a team

Team creation is by default limited to the user roles `System-Admin` and `Administrator`.

Open `System → Teams` and click {% include demo-action-button.html icon="create" title="Create" %}. Give your team a name and select the users you want to include. Each team must contain at least one user.

After adding your team members, select who will act as team lead by ticking the box next to their name. You can assign multiple team leads by selecting multiple boxes.

{% include docs-image.html src="/images/documentation/team-create.webp" title="Create team and assign team lead" %}

{% alert info %}
Users without the `Teamlead` role can be chosen as well, those are different.
In this context, **team lead** refers to a user's position within the team hierarchy. 
This is not the same as the Kimai `Teamlead` user role, which carries feature permissions.
{% endalert %}
 
## Deactivated users

Deactivating a user does not change their team memberships:

- The user can no longer log in, neither in the web interface nor via API, so they lose access to all team contents
- The user stays a member of their teams, existing timesheets remain visible to the teamleads
- When editing a team, deactivated members stay in the member list and are not silently removed on save
- Deactivated users can not be added as new team members, they are not offered in the user selection
- Everyone who can edit the team can remove deactivated members, e.g. to clean up after an employee left
- Re-activating the user restores the access through all teams they are still a member of

## Filter and search 

You can query for a free search term, which will be searched in the fields:
- `name`

## Permissions

{% include documentation/permissions.md id="teams" howto=true %}
