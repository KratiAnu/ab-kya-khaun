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
3. Open **Settings → API Keys** (or the **Connect** button). Copy the **Project URL** and the **publishable key** (starts with `sb_publishable_`) into `config.js`.
   - The publishable key is meant to be public. The rules in the SQL file stop anyone from reading anyone else's data.
   - Never put a **secret** key (`sb_secret_...`) or the `service_role` key in this folder.

## 2. Switch on email sign-in

People sign in with a code sent to their email (no passwords). Free projects can only email your own team, and can't change the email text, until you connect an email sender. So do that first.

1. **Authentication → Emails → SMTP Settings**: turn on custom SMTP and fill in your email service. With Gmail: host `smtp.gmail.com`, port `465`, username = your Gmail address, password = a Google **app password** (needs 2-Step Verification on your Google account; it is not your normal password). Brevo, Resend and Amazon SES also work.
2. **Authentication → Emails → Magic Link** and **Confirm signup** templates: add this line to both, so people can type the code into the installed app:
   `Your sign-in code is {{ .Token }}`
3. **Authentication → URL Configuration**: set **Site URL** to your website address, e.g. `https://kratianu.github.io/ab-kya-khaun/`, and add the same address under **Redirect URLs**.
4. With your own sender, the limit starts at 30 emails an hour. Change it under **Authentication → Rate Limits**.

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

- Free Supabase projects pause after 1 week of inactivity and have no automatic backups. Restore a paused project from the dashboard; a paid plan avoids both.
- Signing out clears that device. The data stays in the person's account.
- Nutrition numbers are rough estimates, and the app says so. It isn't medical advice.
