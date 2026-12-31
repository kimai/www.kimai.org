---
title: SAML
description: How to use SAML identity provider with Kimai
canonical: /documentation/saml.html
related:
  - saml-authentik
  - saml-azure
  - saml-google
  - saml-keycloak
---

Kimai supports authentication via a SAML provider of your choice (for now it was tested with G Suite and MS Azure accounts).
SAML users will be imported during the first login with their attributes and groups.

## Installation

In order to use the SAML authentication, you have to add the following configuration to your
[local.yaml]({% link _documentation/local-yaml.md %})
and [reload the cache]({% link _documentation/cache.md %}) afterwards:

```yaml
kimai:
    saml:
        provider: google
        activate: true
        title: Login with SAML
        mapping:
            - { saml: $Email, kimai: email }
            - { saml: $FirstName $LastName, kimai: alias }
        roles:
            resetOnLogin: true
            attribute: Groups
            mapping:
                # Insert your role-mapping here (ROLE_USER is added automatically)
                - { saml: Admin, kimai: ROLE_SUPER_ADMIN }
                - { saml: Manager, kimai: ROLE_ADMIN }
                - { saml: Teamlead, kimai: ROLE_TEAMLEAD }
        connection:
            idp:
                entityId: 'https://accounts.google.com/o/saml2?idpid=your-google-id'
                singleSignOnService:
                    url: 'https://accounts.google.com/o/saml2/idp?idpid=your-google-id'
                    binding: 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect'
                #singleLogoutService:
                #    url: 'https://www.example.com/logout'
                #    binding: 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect'
                x509cert: 'ADD YOUR MULTI-LINE CERTIFICATE CONTENT HERE
                           ADD YOUR MULTI-LINE CERTIFICATE CONTENT HERE
                           ADD YOUR MULTI-LINE CERTIFICATE CONTENT HERE
                           ADD YOUR MULTI-LINE CERTIFICATE CONTENT HERE
                           ADD YOUR MULTI-LINE CERTIFICATE CONTENT HERE'
            # Your Kimai: replace https://www.example.com with your base URL
            sp:
                entityId: 'https://www.example.com/auth/saml/metadata'
                assertionConsumerService:
                    url: 'https://www.example.com/auth/saml/acs'
                    binding: 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-POST'
                singleLogoutService:
                    url: 'https://www.example.com/auth/saml/logout'
                    binding: 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect'
                #privateKey: ''
            # only set baseurl, if auto-detection doesn't work
            #baseurl: ''
            strict: true
            debug: false
            security:
                nameIdEncrypted: false
                authnRequestsSigned: false
                logoutRequestSigned: false
                logoutResponseSigned: false
                wantMessagesSigned: false
                wantAssertionsSigned: false
                wantNameIdEncrypted: false
                requestedAuthnContext: false
                signMetadata: false
                wantXMLValidation: true
                signatureAlgorithm: 'http://www.w3.org/2001/04/xmldsig-more#rsa-sha256'
                digestAlgorithm: 'http://www.w3.org/2001/04/xmlenc#sha256'
            contactPerson:
                technical:
                    givenName: 'Kimai Admin'
                    emailAddress: 'admin@example.com'
                support:
                    givenName: 'Kimai Support'
                    emailAddress: 'support@example.com'
            organization:
                en:
                    name: 'Kimai'
                    displayname: 'Kimai'
                    url: 'https://www.example.com'
```  

More information about the connection configs can be used in the [onelogin/php-saml](https://github.com/onelogin/php-saml#how-it-works) library, which is used internally for the SAML connections.

## Configuration details

```yaml
kimai:
    saml:
        provider: google
        activate: true
        title: Login with SAML
        # usernameAttribute: NameID
        mapping:
            - { saml: $Email, kimai: email }
            - { saml: $FirstName $LastName, kimai: alias }
            - { saml: SAML User, kimai: title }
        roles:
            resetOnLogin: true
            attribute: Roles
            mapping:
                - { saml: Admin, kimai: ROLE_ADMIN }
                - { saml: Manager, kimai: ROLE_TEAMLEAD }
        connection:
            cleanupLongRelayState: false
```

A brief description of the available fields:
- `activate` (bool) activates the SAML authentication flow
- `provider` (string) this is a free string, whose ONLY use-case is to show an icon: you have to define a name from the [fontawesome brand icons](https://fontawesome.com/v5/search?o=r&m=free&f=brands), e.g. `microsoft`, `google`, `aws`)
- `title` (string) the name of the Login button in the authentication screen
- `mapping` (array) an array of attributes that will be synced with Kimai:
  - The `kimai` value can be one of the following: `email`, `alias`, `title`, `avatar`, `accountnumber`, `timezone` 
  - The `saml` key (`$Email` and `$FirstName $LastName`) are the attributes from the SAML response 
  - You can assign static values to every user (like `title` = `SAML User`) 
  - You can fetch one value from the SAML message: `$Email` refers to the SAML attribute `Email` 
  - You can use multiple SAML values `$FirstName $LastName` and assign them to one Kimai field
  - If any of those attributes are missing, an authentication exception will be thrown (most common source of problems)
  - You can make the SAML attributes optional by using two `$$`, for example the optional field `title` could be fetched from the SAML attribute `Title` with `$$Title` 
    - If the optional SAML attribute `Title` is missing, it will be ignored
    - If you manually configured the title, it will not be overwritten if the SAML attribute `Title` is missing
- `roles` (array) settings related to the user roles syncing
    - `attribute` (string) the SAML attribute whose values are used for syncing the groups
    - `mapping` (array) an array of role name mappings. The `saml` key is your SAML role name (here `Admin` and `Manager`) and the key `kimai` (here `ROLE_ADMIN` and `ROLE_TEAMLEAD`) is the role name in Kimai. Unmapped roles from the SAML message will be IGNORED even if they are existing in Kimai.
    - `resetOnLogin` (bool) if `true` all user roles will be reset upon login and synced with the SAML roles. Otherwise (`false`) you configure user roles in Kimai and only the mapped ones will be forced upon login.  
- `cleanupLongRelayState` - the protocol defines max 80 byte for RelayState, even if most IdP support more (if activated, cuts the URL to be 80 character, but only after the `?`)
- `usernameAttribute` - Kimai uses the SAML `NameID` be default to identify the user, which can lead to problems if `transient` mode is active, this allows you to configure a different SAML attribute for the login

{% alert danger %}The role reset via `kimai.saml.roles.resetOnLogin` only works if a `kimai.saml.roles.attribute` is configured and exists in the SAML response. If it is missing from the config or the configured role attribute is absent, roles will not be reset.{% endalert %}
{% alert %}User data and roles are synchronized during each login.{% endalert %}
{% alert %}Every user automatically owns the **ROLE_USER** role, you don't have to create a mapping for it.{% endalert %}
{% alert warning %}Every user needs a username and email address, you cannot activate SAML without a mapping for the email. The username cannot be set from SAML attributes, but will always be taken from the SAML request.{% endalert %}

### Multiline Certificate - x509cert
 
The certificate looks like this:

```
-----BEGIN CERTIFICATE-----
MIIDdDCCAlygAwIBAgIGAW/OIR0dMA0GCSqGSIb3DQEBCwUAMHsxFDASBgNVBAoTC0dvb2dsZSBJ
... multiple lines here ... 
ys6QpDx0SFtUTm65ZmgT0zspicoRhsfWHsJsXWh/KR0C
-----END CERTIFICATE-----
```

This certificate can be converted into one line by removing the first line (`BEGIN CERTIFICATE`) and 
the last line (`END CERTIFICATE`) and then removing all line-breaks.
Using multi and single line has proven to work, but using a multi-line certificate in yaml has caused issues in the past.

## Identity provider

### Google Workspace

For Google, please check the [Google SAML documentation]({% link _documentation/saml-google.md %})

### Azure

For Azure AD, please check the [Azure SAML documentation]({% link _documentation/saml-azure.md %})

### Keycloak

For Keycloak, please check the [Keycloak SAML documentation]({% link _documentation/saml-keycloak.md %})

### Authentik

For Authentik, please check the [Authentik SAML documentation]({% link _documentation/saml-authentik.md %})

### Zitadel

We don't have documentation about it yet, but [Vasili wrote a blog article about his journey](https://blog.vasi.li/setting-up-saml-for-kimai-time-tracker-using-zitadel-idp/). 

## Change existing accounts

### Migrate internal accounts to SAML

A manually registered user can log in via SAML, but their account is then migrated to **SAML only**,
so they can't log in via password any longer.
Additionally, all configured SAML attributes will be applied.

This is an intended feature and not a security issue, [read why]({% link _documentation/developer/bughunter.md %}#saml-linking-of-existing-local-accounts).

### Linking existing accounts by username or email

During the first SAML login of a person, Kimai searches for an existing account whose **username or email address** 
matches the SAML identifier (the `NameID` or the configured `usernameAttribute`).
If Kimai finds such an account, it links this account to the SAML user:

- the username is changed to the SAML identifier
- the authentication is switched to SAML, the local password can't be used anymore
- the configured SAML attributes and the role mapping are applied
- all data of the account (timesheets, expenses, invoices and so on) is kept
- existing [API tokens]({% link _documentation/user-api.md %}) of the account stay valid

{% alert warning %}**API tokens are not deleted when an account is linked to SAML.** 
This is intended, so that existing integrations keep working after you switch to SAML. 
Everyone who knows such a token can still access the account through the API, with the roles that were assigned by the SAML role mapping. 
Review the [API tokens]({% link _documentation/users.md %}#api-tokens) of existing accounts before you link them, and delete the ones you don't know or trust.{% endalert %}

The match by email address is intended. 
Many identity providers use the email address as identifier, while existing local accounts often have a different username.
Without this match, these users would get a new and empty account on their first SAML login.

The SAML identifier must match the username or email address exactly, only differences in upper- and lowercase of ASCII characters are accepted.
Lookalike identifiers are rejected and the login fails, even if the database treats them as equal (e.g. `admín@example.com` or `ａdmin@example.com` for the account `admin@example.com`).
Your identity provider still has to make sure that the identifiers are unique and can't be chosen by end users.

{% alert warning %}**Identifiers must be unique regardless of upper- and lowercase.** 
Kimai treats `admin@example.com` and `ADMIN@example.com` as the same person, because the same user is often written differently in Kimai and the identity provider. 
If your identity provider allows both as separate users, they get access to the same Kimai account.{% endalert %}

The email address of an account is managed inside Kimai: users with the permission `edit_own_profile` 
(granted to every user by default, see [Roles and permissions]({% link _documentation/permissions.md %})) can change their own email address.
Since Kimai 2.75, users are informed by email when the email address of their account changes,
so an email address can't be added to another account without anyone noticing.

Moving users to SAML is an organizational process, which you as administrator are responsible for. 
We recommend the following steps:

- Before you activate SAML, check the user list and make sure that every email address belongs to the correct person 
- Do the same check, before a new SAML user logs in to Kimai for the first time (for example when a new employee joins)
- Remove API tokens of local accounts that you don't trust, before these accounts are linked to SAML
- After the first SAML login, check the username, roles and API tokens of linked accounts
- If your users don't need to edit their profile, remove the permission `edit_own_profile` from the role `User`

{% alert warning %}A SAML user is linked to the account that owns the matching email address. 
If this email address was stored in the wrong account, the SAML user receives that account, including its data and API tokens.{% endalert %}

### Migrate SAML accounts to internal

To change a `SAML` account to "password login" follow these steps:

- Activate the toggle in [System → Settings]({% link _documentation/configurations.md %}) in `Authentication` called `Change authentication of users with external login` 
- Edit the user profile, there is now a new dropdown below the `Request new password` checkbox
- Update the `Authentication` dropdown and select `Internal`
- Set a password for the user account or better activate `Request new password`

Be aware that this will switch back to `SAML` if the user logs-in again using it. 

## Using SAML only

If SAML is activated, you can hide the login form entirely by unchecking the `Login form` configuration under `Authentication` at [System → Settings]({% link _documentation/configurations.md %}).

## Troubleshooting

### API access does not work after changing to SAML

If you previously used local accounts and then switched to SAML. 
Your user account might be migrated to a new username, which is used during the API authentication.

Please check the username in your user profile and use it for API authentication.

### Proxy and URL mismatch

The error messages can vary, depending on your setup. Both protocol and port are important to consider!

**Errors**

- The response was received at `http://kimai-test.example.com/auth/saml/acs` instead of `https://kimai-test.example.com/auth/saml/acs`
- The response was received at `https://kimai-test.example.com:8001/auth/saml/acs` instead of `https://kimai-test.example.com/auth/saml/acs`

**Solutions**

As there are multiple possible causes, we need to look at multiple configurations:

1. You've configured the `baseurl` incorrectly. It should be `https://kimai-test.example.com/auth/saml/` (flush the cache after changing it)
2. You've misconfigured the `TRUSTED_PROXIES` property. Make sure it's configured correctly, e.g. include Dockers internal network IPs!
3. Your proxy is not setting the `X-Forwarded-*` headers. Make sure your proxy is setting all the headers `X-Forwarded-Proto`, `X-Forwarded-Host`, `X-Forwarded-For` and `X-Forwarded-Port`. E.g. the proxy Caddy does not set the `X-Forwarded-Port` header by default ([see here](https://github.com/kimai/kimai/discussions/5658#discussioncomment-14749244))

To make Caddy set the `X-Forwarded-Port` header add it with the `header_up` config in your Caddyfile as follows:
```
<our-domain> {
  reverse_proxy kimai:8001 {
    header_up X-Forwarded-Port {http.request.local.port}
  }
}
```
