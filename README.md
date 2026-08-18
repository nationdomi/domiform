# day to day

A short internal survey for the Amplified talent managers, about how they actually use the roster today.

One HTML file, no build step, no framework. Answers go to a Supabase table. Nothing here touches the main Amplified site or its database.

## Setup

1. Run `supabase/setup.sql` in the Supabase SQL editor. It creates the `responses` table and its row level security policies.
2. Create one user under Authentication > Users. That is the account that reads the answers.
3. Open `index.html` and paste two values into the variables at the top of the script block. The project URL is under Settings > Data API, and the key is the publishable key under Settings > API Keys.
4. Push, and serve it from GitHub Pages.

## How it works

Anyone with the link can submit. The `anon` role holds insert permission and nothing else, so a visitor cannot read a single row back, their own included.

Reading requires signing in. Hit **Inbox** in the footer, sign in with the user from step 2, and the page pulls the rows straight from the database. Counts per question at the top, every written answer below, CSV export, and delete for junk entries.

The publishable key in this file is meant to be public. It grants nothing beyond insert. A secret key, the `sb_secret_` kind, must never appear here.

One protocol detail worth keeping: a publishable key is only ever sent as the `apikey` header. Supabase rejects it in `Authorization: Bearer`, so that header is set only once a user has signed in and there is a real session token to put in it.

## Editing the questions

The three choice lists live twice: as static markup in the form, and as the `Q2`, `Q3` and `Q4` arrays in the script. Change both. Answers are stored as label text rather than numbers, so reordering options will not corrupt anything already collected, but old and new wording will show as separate lines in the counts.
