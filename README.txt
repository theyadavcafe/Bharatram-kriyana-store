BHARATRAM KIRYANA STORE - DIGITAL KHATA STARTER

Files:
- index.html: mobile-friendly starter app
- setup.sql: database tables and basic RLS policies
- manifest.webmanifest + sw.js: basic PWA shell

NEXT SETUP:
1. Supabase SQL Editor: run setup.sql (you have already run equivalent SQL).
2. Supabase Authentication: create a private user. Disable public signups.
3. In index.html, replace:
   PASTE_PROJECT_URL_HERE
   PASTE_PUBLISHABLE_KEY_HERE
   with your Project URL and Publishable key.
4. Host the files on HTTPS static hosting (for example, GitHub Pages or another static host).
5. Test with non-sensitive sample customers before real use.

SECURITY:
- Only use the Supabase Publishable key in the browser. Never use a Secret or service_role key.
- These starter policies allow every authenticated user full access to this shop's rows.
  Keep public signups disabled and keep the login private.
- Do not share your database password or login password.
- Do not put real customer records in until security and deployment are tested.

LIMITATIONS:
- This is a starter, not a production-audited accounting system.
- It currently needs an internet connection to save entries.
- It does not yet include offline write queue, realtime push sync, scheduled backups,
  audit/correction history, PDF statements, WhatsApp reminders, or detailed reports.
- Make regular exports and test restore procedures. Free hosting/database limits and policies can change.
