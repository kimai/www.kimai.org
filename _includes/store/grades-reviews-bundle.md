Ask your clients for a review when you bill them. This plugin sends a [Grades.com](https://www.grades.com) review request by email when an invoice is marked as paid, or when it's created if you prefer. Grades.com then emails your client a short request with a link to your review page.

## Features

- Sends one review request per invoice: the invoice ID is used as a reference, so the same invoice never sends a second email
- Email only, sent through Grades.com with your own review request template
- Every client with an email address gets the same request, with no filtering by rating or amount and no incentives
- Off by default: nothing is sent until an admin turns it on
- Grades.com skips clients who opted out, were asked recently or already left a review
- Failures are written to the Kimai log and never stop the invoice from being saved

## Requirements

- Kimai 2.68.0 or newer
- A Grades.com account and an API key with write access, created at [my.grades.com/connect](https://my.grades.com/connect)

## Setup

Open **System > Settings > Grades.com reviews** and fill in:

- **Grades.com API key**: after saving, the key is never shown again. Leave the field empty to keep it, or type `none` to remove it.
- **Grades.com business ID**: the business that asks for the review. Run `bin/console grades-reviews:businesses` to list the businesses your key can read with their IDs.
- **Send the request when**: an invoice is marked as paid (default) or created.
- **Send a Grades.com review request to the customer**: turn this on last.

The request goes to the customer's email address, or the invoice email address if that's empty. It uses the customer's contact name, or the company name when no contact is set.

The plugin has no database tables and needs no install command. Read the full documentation in the [README on GitHub](https://github.com/smart-sites/GradesReviewsBundle#readme).

## Support

Email [support@grades.com](mailto:support@grades.com) or open an issue on [GitHub](https://github.com/smart-sites/GradesReviewsBundle/issues).
