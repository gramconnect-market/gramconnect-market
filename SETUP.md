# GramConnect Market – iPhone-first free starter

## What is included
- Mobile-friendly shopping PWA for Android and iPhone.
- Multiple village selector and product search.
- Product categories, sample products, seller product listing.
- Cart, checkout, home delivery or customer pickup.
- Cash on delivery / pay at pickup.
- UPI intent handoff (seller UPI ID is entered by seller; payment is NOT automatically verified).
- Shop directory, English/Hindi UI translations plus language selector placeholders for Bengali, Tamil, Telugu, Marathi and Punjabi.
- Browser-local demo storage and optional Supabase project configuration file.
- Supabase SQL schema starter with Row Level Security policies.

## Important: what works now vs what needs setup
The demo app works immediately after upload. However, without Supabase setup, products and orders are saved only in the current browser/device. They are NOT shared across villages or users.
The language selector has complete English and Hindi starter translations. Other language options currently fall back to English; translations need to be completed and reviewed by fluent speakers.
The UPI button only opens a UPI payment app using a seller UPI ID. It does not verify payment. Do not mark an order paid based on a screenshot; verify it in the merchant bank/UPI app. A production payment gateway may require merchant onboarding and fees.
The supplied SQL is a starter schema, not a fully integrated production backend. Authentication, backend queries, stock locking, refunds, delivery assignment, admin moderation and fraud controls still need implementation before accepting real orders.

## Publish from iPhone using GitHub Pages
1. Download and extract `GramConnect_Market_Starter.zip` in the iPhone Files app.
2. Open https://github.com and sign in.
3. Create a **public** repository named `gramconnect-market`.
4. In the repository choose Add file -> Upload files.
5. Upload these files from the extracted folder: `index.html`, `manifest.json`, `sw.js`, `icon.svg`, `config.js`. You may also upload `supabase_schema.sql` and `SETUP.md` (they are not required for the website to load).
6. Commit changes.
7. Open repository Settings -> Pages.
8. Under Build and deployment select Deploy from a branch.
9. Select branch `main`, folder `/(root)`, then Save.
10. Wait for GitHub Pages to publish. Your link will look like `https://YOUR-USERNAME.github.io/gramconnect-market/`.

GitHub Pages supports publishing from a branch in public repositories on GitHub Free. Instructions: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site

## Add to iPhone Home Screen
1. Open the published site in Safari (not an in-app browser).
2. Tap Share.
3. Tap Add to Home Screen.
4. Tap Add.

## Optional Supabase setup for future shared data
1. Create a free project at https://supabase.com.
2. Open SQL Editor -> New query.
3. Paste all contents of `supabase_schema.sql` and run it.
4. In Project Settings / Connect or API Keys, copy the Project URL and the public publishable key (or legacy anon key).
5. Open `config.js` and place those two values in `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
6. Commit the updated `config.js` to GitHub.

Never put a `service_role` key, secret key, database password, or private credential in `config.js` or any public repository. The SQL schema enables RLS, but the current demo frontend does not yet use the Supabase tables for sign-in, shared product sync, or order sync. That integration must be built before the database is live.

Supabase pricing and limits: https://supabase.com/pricing
Supabase JavaScript client docs: https://supabase.com/docs/reference/javascript/installing

## Before a real multi-village launch
- Complete Supabase Auth and connect all product/shop/order operations to the shared tables.
- Use trusted merchant onboarding and verify seller phone/shop details.
- Add seller and admin order dashboards, cancellation/refund process, stock updates and delivery assignment.
- Add proper local-language translations.
- Publish privacy policy, terms, return/refund policy and seller rules.
- Obtain advice on Indian consumer, e-commerce, tax, food safety and data-protection obligations applicable to the business.
- Test with a few shops and a small group of customers before public launch.
