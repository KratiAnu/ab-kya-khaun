// Fill these in from your Supabase project: Settings → API Keys (or "Connect").
// Use the publishable key (starts with sb_publishable_). It is safe to put here: the database rules in supabase-schema.sql
// make sure each person can only read and change their own data.
// Until you fill them in, the app still works, saving on each device only.
window.AKK_CONFIG = {
  supabaseUrl: 'https://YOUR-PROJECT.supabase.co',
  supabaseAnonKey: 'YOUR-PUBLISHABLE-KEY',

  // Fridge photo scanning: paste the address of your scan server here (see scan-server/README.md).
  // Leave it empty to hide the button. Never put an AI key in this file.
  scanUrl: ''
};
