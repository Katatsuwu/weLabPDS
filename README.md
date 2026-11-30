# weLabPDS | Lab PDS Manager

Responsive dark-theme lab notebook for Labs 1–7, with fillable shared tables, private image uploads, CSV export, and an interactive 2–4 variable K-map workspace.

## Deploy with GitHub Pages
1. In GitHub, open **Settings → Pages** for this repository.
2. Choose **Deploy from a branch**, branch `main`, folder `/ (root)`, then save.
3. The public site will be at `https://katatsuwu.github.io/weLabPDS/`.

## Connect Supabase
1. Create a Supabase project named `weLabPDS` (Singapore region is closest).
2. In Supabase SQL Editor, run the complete script in `supabase/schema.sql`.
3. In Project Settings → API, copy the project URL and public anon/publishable key.
4. Open the website, choose **Connect**, enter those two public values, and sign in with your group email via the email link.
5. Configure a custom SMTP provider in **Authentication → SMTP Settings** before signing in classmates. Supabase’s built-in mailer only sends to organization team members and is limited to 2 emails per hour.\n6. Groupmates use the same site and sign in with their own email. The database permits shared edits for authenticated users only; image storage stays private to signed-in users.

The browser key is publishable; never put a service-role key in this website. RLS must remain enabled.

## Lab content
Lab 2 is titled from the earlier De Morgan / universal-gates exercise. Lab 4 includes the two photographed tables: eight pressed-key rows with LED 3–0 status, and seven-segment outputs a–g. Other lab cards are intentionally ready for you to name and extend when the source tables are available.
