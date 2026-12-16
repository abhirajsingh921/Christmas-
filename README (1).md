# Christmas Invitation Site (Hindi + English)
1. supabase.com → New project. SQL Editor → paste `schema.sql` → Run.
2. Authentication → Users → "Add user" (your email + password = admin login). Authentication → Providers → Email → turn OFF "Allow new users to sign up" (so only you can be admin).
3. Project Settings → API → copy Project URL and `anon` public key → paste into `CFG` at top of the script in `index.html`. (Anon key is meant to be public; protection comes from the RLS rules. NEVER use the service_role key.)
4. Deploy: push this folder to GitHub → vercel.com → Import → Deploy (no build settings, no env vars needed). Or drag the folder into Vercel.
5. Supabase → Authentication → URL Configuration → set Site URL to your Vercel URL.
6. Open `yoursite.com/admin`, log in, edit everything, upload photos, create invitations, print/download the QR from the QR tab.
Links: `/invite/rahul` works for anyone (custom message/photo if you created one in admin).
