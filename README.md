# Azal Soft

A responsive English website for Azal Soft digital solutions, presenting the company's services and projects. The site lives in the `web` directory and runs as static pages with no Flutter build or backend required.

## Run locally

```sh
python3 -m http.server 8000 --directory web
```

Then open `http://localhost:8000`. The contents of `web` can be deployed to any static hosting provider.

The contact form only copies the message details; it does not send them automatically. The site also displays phone numbers for direct contact. To enable automatic email delivery, connect the form to a message-receiving service.

## Wathba Accelerator application

`web/apply.html` embeds the Wathba Business Accelerator (Cohort 3) application form provided through KoboToolbox:

- Original form: <https://ee.kobotoolbox.org/x/BDS6feIf>
- Embedded version used by the page: `https://ee.kobotoolbox.org/i/BDS6feIf`

The page is linked from the accelerator section on the home page, the main navigation, and the projects card. Form data is sent to the official KoboToolbox servers; the Azal Soft website does not store application data.

If embedding is blocked or the frame cannot load, the page shows a clear fallback link to open the form in a separate window. To preserve drafts while filling an embedded form, use the separate-window option.

The original Flutter project remains in the repository separately from the static website.

## Deploy to Firebase Hosting

The site is ready to publish directly from `web`; no `flutter build web` step is required. `firebase.json` sets this directory as the hosting source. Confirm that you are using a Firebase project dedicated to the site before deploying, because deploying to an existing site replaces its current content.

After installing the Firebase CLI and signing in, run:

```sh
firebase deploy --only hosting --project PROJECT_ID
```

Replace `PROJECT_ID` with the intended Firebase project ID. If the project contains multiple hosting sites, configure a hosting target for the intended site instead of deploying to the default site.
