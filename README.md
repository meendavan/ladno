# ЛАДНО — Costing & Pricing

Installable offline app for recipe costing, packaging, pricing and sales.

**Open the app:** https://meendavan.github.io/ladno/

- On Android (Chrome): open the link and tap **Install app** (or menu → Install app).
- On iPhone/iPad (Safari): open the link, tap **Share → Add to Home Screen**.

The app comes with ЛАДНО's 16 original recipes (`seed.json`, from the "Домашняя Еда" sheet,
corrected), loaded automatically the first time it opens on a device. They never overwrite
anything already on the device. Everything you enter or change (ingredients, packaging,
recipes, sales) is stored only on your own phone or tablet, in the browser's on-device
storage. Nothing you enter is sent to a server or the cloud.
Use **Settings & backup → Download backup** regularly, and **Export to Excel** to print.

Files: `index.html` (the whole app, with its calculation engine and self-tests),
`sw.js` (offline cache), `manifest.webmanifest` and icons, `xlsx.full.min.js`
(SheetJS 0.18.5, Apache-2.0, used only to write Excel files).
