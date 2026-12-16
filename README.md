# ЛАДНО — Costing & Pricing

Installable offline app for recipe costing, packaging, pricing and sales.

**Open the app:** https://meendavan.github.io/ladno/

- On Android (Chrome): open the link and tap **Install app** (or menu → Install app).
- On iPhone/iPad (Safari): open the link, tap **Share → Add to Home Screen**.

The public link opens on a sign-in screen. The owner signs in to manage her own data, which is
stored only on her own phone or tablet (browser on-device storage) and never sent to a server.
Visitors can tap **Explore the demo** to see the app with made-up sample data (`demo.json`,
20 Western recipes); the demo is view-only.
Use **Settings & backup → Download backup** regularly, and **Export to Excel** to print.

Files: `index.html` (the whole app, with its calculation engine and self-tests),
`sw.js` (offline cache), `manifest.webmanifest` and icons, `xlsx.full.min.js`
(SheetJS 0.18.5, Apache-2.0, used only to write Excel files).
