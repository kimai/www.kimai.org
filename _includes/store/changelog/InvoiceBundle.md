**Version 2.14.1**

Compatibility: requires minimum Kimai 2.63.0

- Fix: saving large invoices resulted in an error storing the JSON model

**Version 2.14.0**

Compatibility: requires minimum Kimai 2.63.0

- Store the invoice model as JSON for further usage in the future
- E-Invoice: Required data is validated before an invoice is created. Invalid settings will be rejected with an explanation (e.g. data missing, the tax status `Taxable` without rate)
- E-Invoice: The account holder is optional for credit transfer, the name of the invoice issuer is used as fallback
- E-Invoice: Spaces in the IBAN are removed

**Version 2.13.0**

Compatibility: requires minimum Kimai 2.63.0

- Fixed PDF/A-3b validation of hybrid PDF invoices (mPDF): added the required PDF/A extension schema for the e-invoice XMP properties
- Use the Factur-X / ZUGFeRD 2.x XMP namespace `urn:factur-x:pdfa:CrossIndustryDocument:invoice:1p0#` instead of the outdated ZUGFeRD 1.0 namespace
- UBL based e-invoices (EN16931 UBL, XRechnung UBL, Peppol) are embedded as `invoice.xml` and no longer declare Factur-X / ZUGFeRD conformance in the XMP metadata, as hybrid invoices are only defined for CII
- E-invoice profiles in the invoice template are grouped by `Hybrid (PDF + XML)` and `XML only`
- Removed the e-invoice profile `Extended (UBL)`: the EXTENDED profile only exists for CII, existing invoice templates are switched to `EN16931 (UBL)`

**Version 2.12.0**

Compatibility: requires minimum Kimai 2.63.0

- Prefer the customers `invoice email` over the `contact email` attribute for setting the fields:
    - `DocumentSellerContact`
    - `DocumentSellerCommunication`
    - `DocumentBuyerContact`

**Version 2.11.0**

Compatibility: requires minimum Kimai 2.57.0

- Set the actual delivery date (BT-72) to the end of the service period

**Version 2.10.0**

Compatibility: requires minimum Kimai 2.57.0

- Set `PDFA/3-B` as default version for E-Invoices (see [#349](https://github.com/kimai/Paid-plugins/issues/349))

**Version 2.9.0**

Compatibility: requires minimum Kimai 2.57.0

- Make the "automatic timesheet export" PDF template configurable

**Version 2.8.0**

Compatibility: requires minimum Kimai 2.57.0

- E-Invoice: Added the invoice period to `BillingSpecifiedPeriod` (caused a BR-DE-TMP-32 validation warning)
- E-Invoice: Removed `FormattedIssueDateTime` (causing a CII-DT-207 validation error)

**Version 2.7.0**

Compatibility: requires minimum Kimai 2.48.0

- Use new `Strict` Twig SecurityPolicy when rendering the invoice timesheet PDF
- Use `timesheet` translation key for timesheet download button

**Version 2.6.1**

Compatibility: requires minimum Kimai 2.45.0

- Fix `XRechnung 3.0 (UBL)` generates CII syntax

**Version 2.6.0**

Compatibility: requires minimum Kimai 2.45.0

- Added `Tax status` (Standard, Reverse charge, Exempt) field to Customer
- Added `Tax exemption reason` (free text) field to Customer
- Support for `Reverse Charge` and `Tax exempt` invoices
- Added `Peppol` profile
  - Currently only supports Vat-IDs in `cbc:EndpointID`
  - And only for the countries: Austria, Belgium, Bulgaria, Cyprus, Czech, Germany, Estonia, France, Greece, Croatia, Hungary, Ireland, Lithuania, Luxembourg, Latvia, Malta, Netherlands, Poland, Portugal, Romania, Sweden, Slovenia, Slovakia, Turkey, United Kingdom
  - Beta: this needs testing and feedback!

**Version 2.5.0**

Compatibility: requires minimum Kimai 2.41.0

- Added help labels to explain details
- Added "Extended" profile
- Removed Zugferd / Factur-X profiles (before: always using EN16931 CII, afterwards: when using a PDF template, the selected profile will be used)
- Removed exotic payment methods

**Version 2.4.0**

Compatibility: requires minimum Kimai 2.41.0

- Added support for E-Invoices
- EN16931 (CII + UBL)
- X-Rechnung 3.0 (CII + UBL)
- Zugferd, Factur-X

**Version 2.3.0**

Compatibility: requires minimum Kimai 2.27.0

- Fix compatibility with new export templates in Kimai 2.40

**Version 2.2.0**

Compatibility: requires minimum Kimai 2.27.0

- Required changes for Kimai release 2.27.0
- Code upgrade

**Version 2.1.1**

Compatibility: requires minimum Kimai 2.1.0

- Changed: import Route attribute from correct namespace
- Changed: use bundle identifier to load routes

**Version 2.1.0**

Compatibility: requires minimum Kimai 2.1.0

Use annotation type for routes

**Version 2.0.3**

Compatibility: requires minimum Kimai 2.0.0

Added: use {{invoice}}-timesheet.pdf instead of {{invoice}}.pdf as filename


