**Version 2.16.0**

Compatibility: requires minimum Kimai 2.34.0

- Log entries of timesheets now respect the difference between `audit_own_timesheet` and `audit_other_timesheet`
- Drop PHP 8.2 support in CI
- Added functional tests for all controller routes and run them in CI

**Version 2.15.1**

Compatibility: requires minimum Kimai 2.34.0

- Fix deprecations for PHP 8.4

**Version 2.15.0**

Compatibility: requires minimum Kimai 2.34.0

- Support `null` for all Twig filters for potential deleted items

**Version 2.14.1**

Compatibility: requires minimum Kimai 2.34.0

- Fix Plugin if `ExpenseBundle` is not available

**Version 2.14.0**

Compatibility: requires minimum Kimai 2.34.0

- Fetch user on-demand: fix Kiosk shows "unknown user"
- Support for Tasks and Task custom-fields
- Support for Expenses and Expense custom-fields
- Always show customer next to project
- Translate and unify all object names with Kimai core
- Show translated name of system-configuration
- Always save the system-configuration name within the audit log
- Replace deprecated twig filter

**Version 2.13.0**

Compatibility: requires minimum Kimai 2.34.0

- Better search logic, including negated search terms

**Version 2.12.0**

Compatibility: requires minimum Kimai 2.25.0

- Capture user field `supervisor`
- Fix several missing translations

**Version 2.10.0**

Compatibility: requires minimum Kimai 2.21.0

Moved "Filter audit-logs" action to "Filter" submenu for:
- Customer
- Project
- Activity

**Version 2.9.0**

Compatibility: requires minimum Kimai 2.21.0

- Moved users "Audit-logs" action to "Filter" menu

**Version 2.8.0**

Compatibility: requires minimum Kimai 2.21.0

- Moved several translations to core
- Refactoring: New query objects

**Version 2.7.0**

Compatibility: requires minimum Kimai 2.14.0

- Changed: Track user fields (systemAccount, totpEnabled)
- Changed: Track activity field (number)
- Changed: Track project field (number)

**Version 2.6.0**

Compatibility: requires minimum Kimai 2.5.0

Changed: support attribute caching in Voter

**Version 2.5.0**

Compatibility: requires minimum Kimai 2.5.0

- Fixed: use correct base class for migration - removes Doctrine deprecation warning
- Fixed: import route from annotation namespace

**Version 2.4.0**

Compatibility: requires minimum Kimai 2.5.0

- Changed: moved some translations to core, allowing more languages
- Changed: replaced most Gedmo code with own implementation
- Changed: bump PHPStan from level 7 to level 9

**Version 2.3.0**

Compatibility: requires minimum Kimai 2.3.0

- fixed: date formatting failed for timesheets
- fixed: accessing entries without object ids
- fixed: added missing listener calls

**Version 2.2.0**

Compatibility: requires minimum Kimai 2.1.0

- use annotation type for routes (fix deprecation)
- convert to Doctrine listener (fix deprecation)

**Version 2.1.0**

Compatibility: requires minimum Kimai 2.0.33

Fixed: possible pagination issue

