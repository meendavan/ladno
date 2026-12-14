# ЛАДНО — Costing & Pricing

Installable offline app for recipe costing, packaging, pricing and sales.

**Open the app:** https://meendavan.github.io/ladno/

- On Android (Chrome): open the link and tap **Install app** (or menu → Install app).
- On iPhone/iPad (Safari): open the link, tap **Share → Add to Home Screen**.

This repository holds only the blank app code: no business data. Everything you enter
(ingredients, packaging, recipes, sales) is stored only on your own phone or tablet,
in the browser's on-device storage. Nothing is sent to a server or the cloud.
Use **Settings & backup → Download backup** regularly, and **Export to Excel** to print.

Files: `index.html` (the whole app, with its calculation engine and self-tests),
`sw.js` (offline cache), `manifest.webmanifest` and icons, `xlsx.full.min.js`
(SheetJS 0.18.5, Apache-2.0, used only to write Excel files).
