---
title: E-Invoice +
description: Enhanced invoice features
plugin: invoice-bundle
cloud: all
---

This bundle has the following features:

1. Parallel e-invoice creation next to the normal invoice flow
2. Automatic generation of a PDF with all contained timesheets
3. Configuration of a global language, which is used to format all invoices data (money, date, time).

## Summary

Electronic invoicing is limited to commonly used EU formats.

**Important to know**:
- The document type is `Commercial invoice (380)` and can currently not be changed
- Every item that is a timesheet will be added with the unit code `HUR` for "hour"
- Every item that is a NOT timesheet will be added with the unit code `H87` for "piece"
- The line amount is the decimal duration for everything that is not fixed priced
- Fixed price line items will use the reported amount, which varies between grouping and item type

{% include youtube-video.html id="electronic_invoice" %}
 
## Customer

You need at least two Customer entries in Kimai:
- the one that reflects your company, and which is used as the `Invoice issuer`
- your actual customer, that receives the invoice

### Invoice Issuer

The data for the "invoice sender" is pulled from the `Invoice issuer` company, which is configured in the invoice template.  
That means you need to [create a customer]({% link _documentation/customer.md %}) for your own company and add all the
required attributes like `Company name`, `Vat ID` and the `address fields`.

### Recipient

Your actual customer (who you worked for and who will receive the invoice) also has these fields, which influence the invoice:
- `Buyer reference` - free text info that identifies the customer as sender or receiver
- `Invoice template` - which template will be used when creating an invoice for the customer
- `Tax status` - possible values: `Taxable`, `Reverse charge`, `Exempt`
- `Tax exemption reason` - required free text field in case `Tax status` is `Exempt`

{% include image.html src="/images/blog/e-invoicing-eu-customer.webp" title="Customer invoice settings" %}

## Invoice template

You can configure the following fields for every invoice template:
- `E-Invoice` profile type (see below)
- `Payment type` (see below)
- `Account or card-holder`
- `IBAN or card number`

{% include image.html src="/images/blog/e-invoicing-eu-setting.webp" title="E-Invoice Settings" %}

### Profiles

Support for EU e-invoices with the following profiles is added:
- `EN16931` (CII)
- `EN16931` (UBL)
- `Extended` (CII)
- `Peppol` (UBL) **beta**
- `XRechnung 3.0` (CII)
- `XRechnung 3.0` (UBL)

Kimai also supports the hybrid formats `ZUGFeRD` and `Factur-X` (PDF/A-3 with embedded XML), see [Hybrid PDF](#hybrid-pdf-zugferd--factur-x) below.

{% include image.html src="/images/blog/e-invoicing-eu-profiles.webp" title="Supported E-Invoice Profiles" %}

The e-invoice XML is always generated side by side to the original invoice document, no matter if that is PDF or e.g. Word, and the XML can be downloaded.

### CII or UBL?

`CII` and `UBL` are two different XML formats (syntaxes) for the same European e-invoice standard `EN 16931`.
Both contain the same invoice data, only the XML structure is different.
In most cases, your customer decides which format they can receive.

|                                     | CII                              | UBL                                               |
|-------------------------------------|----------------------------------|---------------------------------------------------|
| Full name                           | UN/CEFACT Cross Industry Invoice | OASIS Universal Business Language                 |
| Often used in                       | Germany, France                  | Peppol network, Belgium, Netherlands, Scandinavia |
| Hybrid PDF (`ZUGFeRD` / `Factur-X`) | Yes                              | No                                                |
| Peppol                              | No                               | Yes                                               |
| XRechnung (German public sector)    | Yes                              | Yes                                               |
{:.table}

Our recommendation:
- Your customer asks for a specific format: use that format
- You send invoices through the Peppol network: use `Peppol (UBL)`
- Your customer has no preference, or you want to send a PDF that also contains the e-invoice: use a `CII` profile
- `EN16931` covers all required data of the European standard. Only use `Extended` (CII only) if your customer asks for it
- German public authorities usually require `XRechnung`, read their requirements to choose between `CII` and `UBL`

### Hybrid PDF (ZUGFeRD / Factur-X)

A hybrid invoice is a PDF that people can read, with the e-invoice XML embedded as a file attachment, so that software can process it.
`ZUGFeRD` (Germany) and `Factur-X` (France) are the same standard with different names: `ZUGFeRD 2.x` is identical to `Factur-X 1.0`.

Kimai creates a hybrid invoice when:
- the invoice template uses a PDF document (file extension `.pdf.twig`) and
- an `E-Invoice` profile is selected in the invoice template

Kimai then creates the invoice as `PDF/A-3B` and embeds the XML. Other document types (e.g. Word or Spreadsheet) don't contain the XML, you can download the XML separately.

The result depends on the profile:

| Profile               | Embedded file   | Result                                                                 |
|-----------------------|-----------------|------------------------------------------------------------------------|
| `EN16931` (CII)       | `factur-x.xml`  | `ZUGFeRD` / `Factur-X` invoice with profile `EN 16931`                 |
| `Extended` (CII)      | `factur-x.xml`  | `ZUGFeRD` / `Factur-X` invoice with profile `EXTENDED`                 |
| `XRechnung 3.0` (CII) | `xrechnung.xml` | `ZUGFeRD` invoice with profile `XRECHNUNG`                             |
| All `UBL` profiles    | `invoice.xml`   | `PDF/A-3B` with embedded XML, **not** a `ZUGFeRD` / `Factur-X` invoice |
{:.table}

For `CII` profiles, Kimai writes the ZUGFeRD / Factur-X metadata (XMP) into the PDF.
This metadata tells the receiving software that the PDF contains an e-invoice, and which profile it uses, so the invoice can be imported automatically.

The `ZUGFeRD` and `Factur-X` standards only allow `CII`.
That's why Kimai doesn't add this metadata for `UBL` profiles, and the receiving software will usually not find the XML automatically.
If you want to send a hybrid PDF, use a `CII` profile.
If your customer needs `UBL`, send the XML file instead, either alone or together with the PDF.

The receiving software reads the data from the XML, not from the PDF.
Make sure that your PDF template shows the same data as the XML (e.g. amounts, tax rates, dates and invoice number).

### Payment type

Kimai supports the following payment types (numbers are the official IDs):

- `SEPA Credit Transfer` (58)
- `SEPA Direct Debit` (59)

### Peppol

Peppol is in **BETA** status: this needs testing and feedback!

- Currently only supports Vat-IDs in `cbc:EndpointID`
- Limited to these countries: Austria, Belgium, Bulgaria, Cyprus, Czech, Germany, Estonia, France, Greece, Croatia, Hungary, Ireland, Lithuania, Luxembourg, Latvia, Malta, Netherlands, Poland, Portugal, Romania, Sweden, Slovenia, Slovakia, Turkey, United Kingdom

## Automatic timesheet PDF

When creating a new invoice, another PDF will be created, which contains a summary grouped-by-project (on the first page)
and the list of all contained timesheets (on the following pages).

The file can be downloaded on the invoice archive listing page, from the `Timesheet` action in the dropdown.

You could generate the same PDF using the export function in Kimai, but that requires manual steps:

- changing to the export
- filtering the exact same timesheets
- creating the export
- renaming the file to match the invoice

To activate this features go to `Invoices` at [System → Settings]({% link _documentation/configurations.md %}).

## Data format language

In the core system of Kimai, you configure the language for an invoice via its template. Then this language is used for translations and also for the formatting of data.

This behavior might not be desired if you export invoice data e.g. to JSON and use that as input for further processing.
Or if you translate your invoice to english for cross-country sales but still want to use your countries formats.

Without choosing a language the default behaviour is used.

To activate this feature go to `Invoices` at [System → Settings]({% link _documentation/configurations.md %}) and select a locale.
You can deactivate it by using the empty dropdown field.

## Additional formats

The plugins adds renderer for other invoice template formats, such as:

- JSON: with the file extension `.json.twig`
- XML: with the file extension `.xml.twig`
- PlainText: with the file extension `.txt.twig`

You can find pre-made templates for these renderer at [this GitHub repository](https://github.com/kimai/invoice-templates/tree/main/data-transfer) 
 