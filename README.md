# Ab Kya Khaun? — setup guide

An installable web app (PWA): people open your website, tap **Install**, and it sits on their phone like an app. It works offline, and signed-in people get their food log, profile and pantry on every device.

The app already works without any setup: each person's data stays on their own device. Steps 1–2 switch on accounts. Steps 3–4 put it online on your own domain.

## What's in this folder

| File | What it is |
|---|---|
| `index.html` | The whole app |
| `config.js` | Where you paste your Supabase details (step 1) and the scan server address |
| `supabase-schema.sql` | Creates the database tables and privacy rules (step 1) |
| `manifest.webmanifest`, `icons/` | Name and icon used when the app is installed |
| `sw.js` | Makes the app open offline and load fast |
| `netlify.toml` | Settings for Netlify hosting |
| `scan-server/` | Optional: the small server for fridge photo scanning. See its own README |

## 1. Create the database (Supabase, free)

1. Sign up at supabase.com and create a **New project**. Pick a region near your users (for India: Mumbai).
2. Open **SQL Editor → New query**, paste everything from `supabase-schema.sql`, and press **Run**.
3. Open **Project Settings → API** (or the **Connect** button). Copy the **Project URL** and the **anon public** key into `config.js`.
   - The anon key is meant to be public. The rules in the SQL file stop anyone from reading anyone else's data.
   - Never put the `service_role` key in this folder.

## 2. Switch on email sign-in

People sign in with a code sent to their email (no passwords).

1. **Authentication → Sign In / Providers → Email**: make sure it's enabled.
2. **Authentication → Emails → Magic Link** template: add the code to the email so people can type it into the installed app. For example, add this line:
   `Your sign-in code is {{ .Token }}`
3. **Authentication → URL Configuration**:
   - **Site URL**: your website address, e.g. `https://abkyakhaun.com`
   - **Redirect URLs**: add your website address, your Netlify address (e.g. `https://ab-kya-khaun.netlify.app`), and `http://localhost:8000` for testing.
4. Before real users join: Supabase's built-in email sender only allows a few emails per hour. Connect your own email service under **Authentication → Emails → SMTP settings** (Resend, Brevo and Amazon SES all work).

## 3. Put it online (Netlify, free)

1. Sign up at netlify.com.
2. Go to **Sites → Add new site → Deploy manually** and drag this whole folder onto the page.
3. You get an address like `https://something.netlify.app`. Open it on your phone to check it works.
4. To update later, drag the folder again. **Each time you change files, change `VERSION` in `sw.js`** (e.g. `akk-v2`) so installed apps pick up the update.

Vercel, Cloudflare Pages and GitHub Pages work just as well: upload the same folder.

## 4. Use your own domain

1. Buy the domain from any registrar (Namecheap, GoDaddy, Cloudflare, Hostinger…).
2. In Netlify: **Domain management → Add a domain**, type it in, and follow the steps to point it at Netlify (either change the domain's nameservers, or add the DNS records it shows you).
3. Netlify sets up HTTPS automatically (needed for installing and offline mode). This can take up to a day.
4. Add the new address to Supabase's **Site URL** and **Redirect URLs** (step 2.3).

## Installing on a phone

- **Android (Chrome):** open the site and tap **Install app** in the header, or ⋮ → **Install app**.
- **iPhone (Safari):** open the site, tap **Share → Add to Home Screen**. The app's **Install app** button shows these steps too.

## Testing on your computer

Service workers need a local web server, not a double-clicked file. In this folder run:

```bash
ruby -run -e httpd . -p 8000
```

Then open http://localhost:8000.

## Good to know

- Free Supabase projects pause after about a week with no activity. Opening the dashboard wakes them up; a paid plan avoids it.
- Signing out clears that device. The data stays in the person's account.
- Nutrition numbers are rough estimates, and the app says so. It isn't medical advice.
