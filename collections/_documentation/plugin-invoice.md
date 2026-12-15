---
title: E-Invoice +
description: Enhanced invoice features
plugin: invoice-bundle
cloud: all
related:
    - invoices
    - invoice-templates
---

This bundle has the following features:

1. Parallel e-invoice creation next to the normal invoice flow
2. Automatic generation of a PDF with all contained timesheets
3. Configuration of a global language, which is used to format all invoices data (money, date, time).

## Summary

Electronic invoicing is limited to commonly used EU formats.

**Important to know**:
- The document type is always `Commercial invoice (380)` and can't be changed. Credit notes and corrections are not supported
- Every invoice has exactly one tax rate, which is used for all line items
- Discounts, surcharges and prepayments are not supported: the amount due is always the invoice total
- The e-invoice is only created if the invoice template has an `E-Invoice` profile and an `Invoice issuer`

The following chapters explain which Kimai fields are written to the e-invoice.
The codes like `BT-27` are the official field numbers (business terms) of the European standard `EN 16931`. 
You will find them in error messages of e-invoice validators.

{% include youtube-video.html id="electronic_invoice" %}
 
## Customer

You need at least two Customer entries in Kimai:
- the one that reflects your company, and which is used as the `Invoice issuer`
- your actual customer, that receives the invoice

### Invoice Issuer

The data for the "invoice sender" is pulled from the `Invoice issuer` company, which is configured in the invoice template.  
That means you need to [create a customer]({% link _documentation/customer.md %}) for your own company and add all the
required attributes like `Company name`, `Vat ID` and the `address fields`.

See [Address and contact fields](#address-and-contact-fields) for the full list of used fields.

### Recipient

Your actual customer (who you worked for and who will receive the invoice) uses the same [address and contact fields](#address-and-contact-fields).

These additional fields are only used from the recipient, they have no effect in the `Invoice issuer`:

| Kimai field            | E-invoice field           | Description                                                                                                                                                                         |
|------------------------|---------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `Buyer reference`      | Buyer reference (BT-10)   | A reference that you receive from your customer. German public authorities call it `Leitweg-ID`. If empty, Kimai uses `customer-` plus the internal customer ID, e.g. `customer-27` |
| `Currency`             | Invoice currency (BT-5)   | Used for all amounts                                                                                                                                                                |
| `Tax status`           | VAT category (BT-118)     | Possible values: `Taxable`, `Reverse charge`, `Exempt`, see [Taxes](#taxes)                                                                                                         |
| `Tax exemption reason` | Exemption reason (BT-120) | Free text, required if `Tax status` is `Exempt`                                                                                                                                     |
{:.table}

The field `Invoice template` is not part of the e-invoice. It defines which template is pre-selected when you create an invoice for this customer.

{% include image.html src="/images/blog/e-invoicing-eu-customer.webp" title="Customer invoice settings" %}

### Address and contact fields

These fields are used from both customers, the `Invoice issuer` (seller) and the recipient (buyer):

| Kimai field      | Seller | Buyer  | Description                                                                                               |
|------------------|--------|--------|-----------------------------------------------------------------------------------------------------------|
| `Company name`   | BT-27  | BT-44  | If empty, the customer `Name` is used                                                                     |
| `Account`        | BT-29  | BT-46  | The customer number                                                                                       |
| `VAT-ID`         | BT-31  | BT-48  | Also used as electronic address for [Peppol](#peppol)                                                     |
| `Address` line 1 | BT-35  | BT-50  | Usually street and house number                                                                           |
| `Address` line 2 | BT-36  | BT-51  |                                                                                                           |
| `Address` line 3 | BT-162 | BT-163 |                                                                                                           |
| `ZIP / Postcode` | BT-38  | BT-53  |                                                                                                           |
| `City`           | BT-37  | BT-52  |                                                                                                           |
| `Country`        | BT-40  | BT-55  |                                                                                                           |
| `Contact`        | BT-41  | BT-56  | Name of the contact person                                                                                |
| `Phone`          | BT-42  | BT-57  |                                                                                                           |
| `Fax`            | Yes    | Yes    | Only included in the profile `Extended` (CII)                                                             |
| `Billing email`  | BT-43  | BT-58  | If empty, the field `E-mail` is used                                                                      |
| `Billing email`  | BT-34  | BT-49  | The electronic address. If empty, the field `E-mail` is used. [Peppol](#peppol) uses the `VAT-ID` instead |
{:.table}

Empty fields are not written to the e-invoice.

The `VAT-ID` of the `Invoice issuer` is required for valid e-invoices. If the `Tax status` of the recipient is `Reverse charge`, the `VAT-ID` of the recipient is required as well.

{% alert info %}
`XRechnung` has more required fields than the other profiles: `Contact`, `Phone`, `Billing email` (or `E-mail`), `ZIP / Postcode` and `City` of the `Invoice issuer`, and `ZIP / Postcode` and `City` of the recipient.
{% endalert %}

Kimai doesn't check if these fields are filled. Before you send your first invoice, test the XML file with an e-invoice validator.

## Invoice template

The following fields of the invoice template are used for the e-invoice:

| Kimai field                 | E-invoice field                              | Description                                                                                        |
|-----------------------------|----------------------------------------------|----------------------------------------------------------------------------------------------------|
| `E-Invoice`                 | Specification identifier (BT-24)             | The profile, see [Profiles](#profiles). No e-invoice is created if this is empty                   |
| `Invoice issuer`            | Seller                                       | See [Invoice Issuer](#invoice-issuer)                                                              |
| `Payment type`              | Payment means type code (BT-81)              | See [Payment type](#payment-type)                                                                  |
| `Account or card holder`    | Depends on the [payment type](#payment-type) | Account name or creditor ID                                                                        |
| `IBAN or card number`       | Depends on the [payment type](#payment-type) | IBAN                                                                                               |
| `Terms of payment`          | Payment terms (BT-20)                        | Free text                                                                                          |
| `Payment term in days`      | Payment due date (BT-9)                      | The invoice date plus the number of days                                                           |
| `Tax rate`                  | VAT rate (BT-119, BT-152)                    | Only used if the `Tax status` of the recipient is `Taxable`, see [Taxes](#taxes)                   |
| `Invoicenumber-Generator`   | Invoice number (BT-1)                        | Creates the invoice number                                                                         |
| `Grouping of invoice lines` | Invoice lines                                | Defines how many line items the e-invoice has and what they contain, see [Line items](#line-items) |
{:.table}

If you select an `E-Invoice` profile, the fields `Payment type`, `Account or card holder` and `IBAN or card number` are required.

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

- `SEPA Credit Transfer` (58) - your customer transfers the money to your bank account
- `SEPA Direct Debit` (59) - you collect the money from the bank account of your customer

The payment type changes the meaning of the two account fields:

| Kimai field              | `SEPA Credit Transfer`                | `SEPA Direct Debit`                                          |
|--------------------------|---------------------------------------|--------------------------------------------------------------|
| `Account or card holder` | The name of your bank account (BT-85) | Your creditor ID (BT-90)                                     |
| `IBAN or card number`    | The IBAN of your bank account (BT-84) | The IBAN of your **customer**, which will be debited (BT-91) |
{:.table}

{% alert warning %}
Limitations of `SEPA Direct Debit`:
- The IBAN of your customer is stored in the invoice template, so you need one invoice template per customer
- The mandate reference (BT-89) is not supported
- `UBL` profiles don't include the IBAN of your customer
{% endalert %}

### Peppol

Peppol is in **BETA** status: this needs testing and feedback!

Peppol identifies the seller and the buyer by their electronic address (`cbc:EndpointID`).
Kimai uses the `VAT-ID` as electronic address, other identifiers (e.g. GLN or the Belgian enterprise number) are not supported.

The identifier type depends on the `Country` of the customer:
Albania (9923), Andorra (9922), Austria (9914), Belgium (9925), Bosnia and Herzegovina (9924), Bulgaria (9926), Croatia (9934), 
Cyprus (9928), Czechia (9929), Denmark (9904), Estonia (9931), Finland (0213), France (9957), Germany (9930), Greece (9933), 
Hungary (9910), Iceland (9917), Ireland (9935), Italy (9906), Latvia (9939), Liechtenstein (9936), Lithuania (9937), 
Luxembourg (9938), Malta (9943), Monaco (9940), Montenegro (9941), Netherlands (9944), North Macedonia (9942), Poland (9945), 
Portugal (9946), Romania (9947), San Marino (9951), Serbia (9948), Slovakia (9950), Slovenia (9949), Spain (9920), Sweden (9955), 
Switzerland (9927), Turkey (9952), United Kingdom (9932), Vatican City (9953)

For all other countries, or if the `VAT-ID` is empty, the email address is used as electronic address.

## Invoice data

These fields are filled when you create the invoice:

| E-invoice field                            | Source in Kimai                                            |
|--------------------------------------------|------------------------------------------------------------|
| Invoice number (BT-1)                      | The generated invoice number                               |
| Invoice date (BT-2)                        | The invoice date that you select when creating the invoice |
| Invoice type (BT-3)                        | Always `380` (commercial invoice)                          |
| Purchase order reference (BT-13)           | The `Order number` of the project, see below               |
| Billing period (BT-73, BT-74)              | Begin of the first and end of the last item in the invoice |
| Delivery date (BT-72)                      | The end of the billing period                              |
| Net total (BT-106, BT-109)                 | The sum of all line items                                  |
| Tax total (BT-110)                         | The calculated tax                                         |
| Invoice total, amount due (BT-112, BT-115) | Net total plus tax                                         |
{:.table}

The `Order number` is only included if all line items belong to the same project. The `Order date` of the project is not included.

If your `Grouping of invoice lines` merges items of several projects into one line, Kimai only knows the first project of this line.
In this case, the e-invoice can contain the order number of the first project. To avoid this, create one invoice per project.

### Line items

Every line of your invoice is one line item in the e-invoice. The lines depend on the `Grouping of invoice lines` in your invoice template.

| E-invoice field                     | Source in Kimai                                                                                              |
|-------------------------------------|--------------------------------------------------------------------------------------------------------------|
| Line number (BT-126)                | Counter, starting at 1                                                                                       |
| Item name (BT-153)                  | The `Description`. If empty, the name of the activity is used, then the name of the project                  |
| Line note (BT-127)                  | The `Description`, not included if empty                                                                     |
| Quantity (BT-129)                   | Hourly rate: the duration as decimal number, e.g. `1.50`<br>Fixed rate: the amount, see below                |
| Unit (BT-130)                       | `HUR` (hour) for timesheets<br>`H87` (piece) for everything else, e.g. expenses or lines that mix both types |
| Net price (BT-146)                  | The fixed rate or the hourly rate                                                                            |
| Line total (BT-131)                 | The total price of the line without tax                                                                      |
| VAT category, rate (BT-151, BT-152) | The same for all lines, see [Taxes](#taxes)                                                                  |
{:.table}

The amount of a timesheet with a fixed rate is always `1`, and its unit is still `HUR`. Expenses use their own `Quantity`.
If lines are grouped, the amounts are added up.
If items with different prices are merged into one line, the quantity is `1` and the net price is the total of the line.

Quantities and prices are written with two decimals. 
Use the [decimal rounding]({% link _documentation/rounding.md %}) to make sure that quantity × price matches the line total, otherwise validators can report errors. 

### Taxes

The `Tax status` of the recipient defines the tax data of the invoice:

| `Tax status`     | VAT category          | VAT rate                               | Exemption reason                                      |
|------------------|-----------------------|----------------------------------------|-------------------------------------------------------|
| `Taxable`        | `S` (standard rate)   | The `Tax rate` of the invoice template | -                                                     |
| `Reverse charge` | `AE` (reverse charge) | 0%                                     | `Reverse charge` with the code `VATEX-EU-AE` (BT-121) |
| `Exempt`         | `E` (exempt from tax) | 0%                                     | The `Tax exemption reason` of the recipient           |
{:.table}

If the recipient has no `Tax status`, `Taxable` is used.

If you don't charge VAT, set the `Tax status` to `Exempt` or `Reverse charge`. 
Don't use `Taxable` with a tax rate of `0`, because the category `S` needs a tax rate above zero and the e-invoice would be invalid.

### Fields that are not used

The following fields can be shown on your PDF, but they are **not** part of the e-invoice:

- **Customer**: `Billing information`, `Mobile`, `Homepage`, `Description`, custom fields and the old multi-line `Address` field (use the separate address lines instead)
- **Invoice template**: `Title`, `Contact`, `Bank account` and `Language`
- **Project**: `Order date`, project number and custom fields

Kimai has no field for the tax number (BT-32, in Germany `Steuernummer`) and the BIC (BT-86), so they are not included either.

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
 