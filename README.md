# Unnikannan Motors – deployable starter application

Responsive React/Vite web application with Supabase authentication and permanent PostgreSQL storage.

## Included
- Owner-only username/password login (username is configured; Supabase validates the associated owner email/password).
- Bus management: three starter buses, add/edit/archive/restore. Buses with financial history cannot be permanently deleted.
- One daily closing per bus/date: diesel, conductor salary, driver salary, bata, petty cash, other expenses, total collection, remarks.
- Automatic total expense and daily balance.
- Daily records, monthly bus-wise reports and CSV exports.
- Supabase Row Level Security policies.

## A. Supabase setup
1. Create a project at https://supabase.com/.
2. Open SQL Editor and run all contents of `supabase/schema.sql`.
3. In Authentication > Users, create the owner's user using the owner's email and a strong password.
4. Copy Project URL and anon/publishable key from Project Settings > API.
5. Disable public sign-ups if available. Do not create accounts for other users.

## B. Configure locally
1. Install Node.js LTS: https://nodejs.org/
2. Copy `.env.example` to `.env`.
3. Fill `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`, `VITE_OWNER_USERNAME`, and `VITE_OWNER_EMAIL`.
4. Run `npm install`, then `npm run dev`.
5. Open the local Vite URL and sign in with the configured username and the password for the owner email.
6. In Bus Management, add the three starter buses if they are not already present. (The starter-bus button appears on the dashboard when there are no buses.)

## C. Deploy free with Vercel
1. Create a PRIVATE GitHub repository and upload this project. Do not upload `.env`.
2. Create a Vercel account at https://vercel.com/ and import the private repository.
3. Choose Vite. Build command `npm run build`; output directory `dist`.
4. In Vercel Project Settings > Environment Variables, add the four variables from `.env`.
5. Deploy. Vercel provides a free `*.vercel.app` URL.
6. After changing environment variables, redeploy.

## D. Security and backups
- Never put the Supabase `service_role` key in this app. Use only the anon/publishable key.
- The schema applies RLS so authenticated users can access only their own records.
- The app login checks the configured username and signs into Supabase with its mapped owner email.
- CSV export is available for daily records and monthly reports. Export regularly and keep copies in a separate secure location.
- CSV export is not a full database backup. Check the current Supabase plan for automated backup/restore features; free-tier backup availability and retention can change. Consider scheduled external database backups for stronger recovery.
- Test sign-in, RLS, add/edit/archive, daily calculations, monthly totals and CSV export with sample data before entering real accounts.

## Accounting
Total expenses = diesel + conductor salary + driver salary + bata + petty cash + other expenses.
Daily balance = total collection - total expenses.
A unique bus/date pair is enforced; saving that date again updates the same daily closing.
