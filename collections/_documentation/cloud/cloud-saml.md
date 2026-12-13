---
title: Single Sign-On (SAML)
description: Sign in to your Kimai Cloud with your company credentials
---

{% alert info %}This feature is **only available** for **annual PRO & NPO** subscriptions, it can't be tested during trial.{% endalert %}

Your Kimai Cloud users can authenticate via any identity provider that supports SAML-based Single Sign-On (SSO).
You'll find the configuration after logging in at: **[My Kimai Cloud]({{ site.cloud.my_cloud }}) > SSO Authentication**.

The following providers are currently supported:

- [Google Workspace](#google-saml) 
- [Microsoft Entra](#microsoft-saml) (formerly Azure AD)
- [Keycloak](#keycloak-saml)
- [Auth0](#auth0)
- [Authentik](#authentik)
- [Okta](#okta) (works, but we have no provider docs)

See below for integration details.

**Important to know**

- Existing cloud users are upgraded to SAML logins after their first SAML login, provided the identifier matches their username or email address ([read more about account linking]({% link _documentation/saml.md %}#linking-existing-accounts-by-username-or-email))
- SAML users cannot log in with a password
- Without role mapping configured, every SAML user will only have the `User` role — even administrators will be downgraded on every login

**Additional settings**

The SSO configuration includes three toggle settings:

- `Activate SSO Login` — shows or hides the SSO login button
- `Activate regular login with username` — enables or disables the username/password form (can be turned off if all users log in via SSO)
- `Reset assigned user roles during login` — if enabled, user roles are reset on every login (see details below); custom role assignments are then temporary and only last until the next login

{% alert danger %}The role reset only works if the `Role mapping` is configured and the fields exist in the SAML response. If it is not active or the configured role attribute is absent, roles will not be reset.{% endalert %}

## Google SAML

### Workspace configuration

- Go to https://admin.google.com/ac/apps/unified
- Choose **Add app** → **Add custom SAML app**
- Enter a name (e.g. "Kimai Cloud Live") and [add this image](https://raw.githubusercontent.com/kimai/images/master/logo-transparent-cloud.png)
- Copy the values from the Google setup guide (page 2) into your Kimai Cloud SAML configuration:
    - `SSO-URL` → `Single Sign-On URL`
    - `Entity-ID` → `Entity ID`
    - `Certificate` → `X.509 Certificate`
- Copy the values from your Kimai Cloud SAML configuration into the Google setup guide (page 3):
    - `ACS-URL` → `ACS-URL`
    - `Entity ID` → `Entity-ID`
    - Set `Name-ID Format` to "X509_SUBJECT"
    - Set `Name-ID` to "Basic Information > Primary Email"
- On page 4 (`Attributes`), define the user attribute mapping as follows (**case is important; configure all attributes, even the ones you don't use**):
    - `Basic Information > Primary email` → `Email`
    - `Basic Information > First name` → `FirstName` (optional)
    - `Basic Information > Last name` → `LastName` (optional)
    - `Employee Details > Employee ID` → `AccountNumber` (optional)
    - `Employee Details > Title` → `Title` (optional)
- Return to the overview page and activate the new application for your users
- The final step is configuring `User role` mapping, which can be done in two ways:
    - **Using Google Groups (recommended):**
        - Create groups for the Kimai roles you want to assign under Directory > Groups
        - Assign those groups to your users
        - Edit your SAML application and configure the optional group membership:
            - Select all groups you configured for Kimai and map them to the App Attribute `Groups`
    - **Using a custom attribute:**
        - Create a [user-defined attribute](https://admin.google.com/ac/customschema) called `SAML Group`
        - Add a field `KimaiRole` as a multi-value text type
        - Edit your users and set values for the new attribute:
            - `Kimai-System` maps to the Kimai role `System-Admin`
            - `Kimai-Admin` maps to the Kimai role `Administrator`
            - `Kimai-Teamlead` maps to the Kimai role `Teamlead`
        - Edit your SAML application and add one more attribute mapping:
            - Google directory attribute `SAML Group > KimaiRole` → App Attribute `Groups`

You can use different names for your groups — the mapping is done in the next step in your Cloud configuration.

The following screenshot shows an example of the attribute mapping including groups:

{% include docs-image.html src="/images/documentation/cloud/saml-google-attributes.webp" title="Google - SAML attribute mapping" %}

### Cloud configuration

{% include docs-image.html src="/images/documentation/cloud/saml-google-cloud.webp" title="Google - Cloud configuration" %}

## Microsoft SAML

### Entra ID (formerly Azure AD) configuration

- Sign in to the [Azure portal](https://portal.azure.com/).
- Select the **Microsoft Entra ID** service from the navigation.
- Go to **Enterprise Applications** and select **New application**.
- Search for **Microsoft Entra SAML Toolkit** in the gallery and select it.
- Set the application name to "Kimai-Cloud", click `Create`, and wait for the app to be added.
- On the **Overview** page, select **Assign users and groups** and add all users who should have access to Kimai.
- Back on the **Overview** page, select **Set up single sign-on** and choose **SAML**.
- Edit the **Basic SAML Configuration** and enter the required URLs (replace `foo.kimai.cloud` with your actual cloud domain):
    - Identifier (Entity ID): `https://foo.kimai.cloud/auth/saml/metadata`
    - Reply URL (Assertion Consumer Service URL): `https://foo.kimai.cloud/auth/saml/acs`
    - Sign on URL: `https://foo.kimai.cloud/`
    - Relay State: skip
    - Logout URL: skip
- Edit **Attributes & Claims** (see screenshot below):
    - Change the `Source attribute` of `Unique User Identifier (Name ID)` to `user.mail`
    - Select `Add a group claim` with `All groups` and Source attribute `Group ID`
    - Optionally add claims from the `http://schemas.xmlsoap.org/ws/2005/05/identity/claims` namespace:
      - Name: `givenname`, Source attribute: `user.givenname` (optional)
      - Name: `surname`, Source attribute: `user.surname` (optional)
      - Name: `displayname`, Source attribute: `user.displayname` (optional)
      - Name: `employeeid`, Source attribute: `user.employeeid` (optional)
- Download **Certificate (Base64)** from the **SAML Signing Certificate** section. Open the `Kimai Cloud.cer` file and paste its content into the Cloud configuration field `X.509 Certificate`.
- Copy the values from the **Set up Kimai-Cloud** section into the Cloud configuration:
    - Login URL → `Login URL`
    - Microsoft Entra Identifier → `Azure AD Identifier (SAML Entity ID)`

**Configure "Attributes & Claims":**
{% include docs-image.html src="/images/documentation/cloud/saml-azure-attributes.webp" title="Azure - Attributes & Claims" %}

The role mapping is expected in the `http://schemas.microsoft.com/ws/2008/06/identity/claims/groups` claim.

**Configure "Groups":**
- In the **Microsoft Entra ID** section, choose **Groups** from the navigation.
- Click **New group** (group type: Security) and create one group for each Kimai role:
    - `Kimai Teamlead`
    - `Kimai Admin`
    - `Kimai System-Admin`
- Add the relevant members to each group.
- Copy the `Object ID` of each group into the Cloud configuration (see screenshot below).
  {% include docs-image.html src="/images/documentation/cloud/saml-azure-groups.webp" title="Azure - Groups" %}

### Cloud configuration

{% include docs-image.html src="/images/documentation/cloud/saml-azure-cloud.webp" title="Azure - Cloud configuration" %}

## Keycloak SAML

Start by setting up Keycloak following the [Keycloak documentation]({% link _documentation/saml-keycloak.md %}).

There is one difference for the Cloud: `authnRequestsSigned` is not enabled, so you need to disable **Client signature required** in Keycloak.

Define the user attribute mapping as follows (**case is important; configure all attributes, even the ones you don't use**):

- `Basic Information > Primary email` → `Email`
- `Basic Information > First name` → `FirstName`: optional, will be used in `Alias`
- `Basic Information > Last name` → `LastName`: optional, will be used in `Alias`
- `Employee Details > Employee ID` → `AccountNumber`: optional, will be used in `Staff number`
- `Employee Details > Title` → `Title`: optional, will be used in `Title`

Edit the SAML capabilities and set the **Name ID format** to `email`.

The role mapping is expected in the `Roles` attribute.

## Auth0

Customers report successful use of `Auth0` as Identity Provider with the following settings:
```json
{
    "mappings": {
        "email": "Email"
    },
    "nameIdentifierProbes": [
        "Email"
    ],
    "nameIdentifierFormat": "urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress“
}
```

The attributes that Kimai expects are:

- `Email`
- `FirstName`: optional, will be used in `Alias`
- `LastName`: optional, will be used in `Alias`
- `AccountNumber`: optional, will be used as `Staff number`
- `Title`: optional, will be used in `Title`

The role mapping is expected in the `http://schemas.xmlsoap.org/claims/groups` attribute.

## Authentik

Customers reported successful use of `Authentik` as Identity Provider.

Our Authentik connector expects these attributes:

- `$http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress`: `Email`
- `$http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name`: `Alias` (optional)

The role mapping is expected in the `http://schemas.xmlsoap.org/claims/Group` attribute.

We look forward to hear back from you, if your company uses it, so we can improve the docs.

## Okta

Customers report successful use of `Okta` as Identity Provider using the following settings:

- Single Sign-On URL: https://bnpnl.oktapreview.com/app/xxxxxxxxxxxxx/xxxxxxxxxxxxxxxxxxx/sso/saml
- Entity ID: http://www.okta.com/xxxxxxxxxxxxxxxxxxx

The role mapping is expected in the `Roles` attribute.
