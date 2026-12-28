# Fridge photo scanning: setup

This small server lets the app read fridge photos. It holds your AI key, so the key never appears on the public website, and it limits how many photos can be scanned each day.

You need two accounts, both in your own name: **Claude Console** (paid, for reading photos) and **Cloudflare** (free, runs the server).

## 1. Get a Claude key

1. Sign up at [platform.claude.com](https://platform.claude.com). This is separate from a claude.ai account.
2. Under **Billing**, add a small amount of credit, such as $5.
3. Under **Spend limits**, set a monthly limit you are comfortable with.
4. Under **API keys**, create a key called `ab-kya-khaun` and copy it.

Treat the key like a password. Don't put it in `config.js`, on GitHub or in a chat.

## 2. Create the server

1. Open this link and sign in to Cloudflare (or create a free account):
   https://deploy.workers.cloudflare.com/?url=https://github.com/KratiAnu/ab-kya-khaun/tree/main/scan-server
2. Connect GitHub when asked. Cloudflare makes its own copy of this folder there.
3. Paste your key into **ANTHROPIC_API_KEY**. Leave the other settings as they are.
4. Press **Create and deploy**. You get an address like `https://ab-kya-khaun-scan.your-name.workers.dev`.
5. Open that address. It should say `{"ready":true}`. If it says `false`, the key is missing.

## 3. Switch it on in the app

Put the address in `config.js` as `scanUrl`, raise `VERSION` in `sw.js`, and upload both. The address is safe to be public; the key is not.

## Settings

Change these in `wrangler.jsonc` in the copy Cloudflare made.

| Setting | Starts at | What it does |
|---|---|---|
| `DAILY_PER_PERSON` | 5 | Photos one internet connection can scan per day. People on the same Wi-Fi share it |
| `DAILY_TOTAL` | 30 | Photos everyone together can scan per day. Set to 0 to pause scanning |
| `MODEL` | `claude-opus-5-6` | Which Claude model reads the photos. `claude-haiku-5-5` costs far less |
| `ALLOWED_ORIGIN` | your GitHub Pages site | The website allowed to use the server. Change it if you move to your own domain |

## Privacy

- The app shrinks each photo first, which also removes the location hidden in phone photos.
- This server doesn't save or log photos. It keeps a scrambled code per visitor to count scans, replaced when the next day's first photo is scanned.
- Photos are sent to Anthropic, the company behind Claude. The default model requires Anthropic to keep requests for 30 days.
