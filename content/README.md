# Content — rules + tips

## Files
- `rules.json` — every deadline, limit, and rate the app computes with.
- `tips.json` — expert tips shown per move stage.
- `sources/` — copies of the official documents each item is checked against.

## Status values
- `needs_source` — no official source yet. Cannot ship.
- `draft` — official source identified; wording seen only in excerpts. Cannot ship.
- `verified` — full official document read; item matches it word-for-word on every number. Set `verified` date.
- `approved: true` — Matt approved the final wording. Only verified + approved items ship.

## Standard (no filler)
Headline <= 8 words. Body <= 2 sentences. One "why it matters" line.
Must name a form, label, deadline, or dollar amount. Official sources only
(ppa.mil, Military OneSource, defense.gov, service transportation offices, JTR/DTR).
Blogs may suggest a tip; they never confirm one. Re-verify every quarter and on every PPA advisory.

## Why `sources/` exists
Official .mil sites block requests from cloud servers, so Claude can't read them directly
from the cloud session. Save each document below into `sources/` (PDFs as-is; web pages via
Safari > File > Export as PDF), commit, and Claude verifies every item against the full text.

| Save as | Document |
|---|---|
| ppa-claims-process.pdf | https://www.ppa.mil/Your-Move/The-Claims-Process/ |
| ppa-pcs-101.pdf | https://www.ppa.mil/Your-Move/PCS-Moves-101/ |
| ppa-ppm.pdf | https://www.ppa.mil/Your-Move/Personally-Procured-Moves/ |
| army-claims-factsheet-2026.pdf | https://media.defense.gov/2026/Mar/30/2003904392/-1/-1/1/PERSONALPROPERTYCLAIMS_FACTSHEET_FEB2026.PDF |
| ppm-quick-reference-2026.pdf | https://media.defense.gov/2026/Mar/30/2003904395/-1/-1/0/PersonallyProcuredMoves_QuickReferenceGuide.PDF |
| mos-inventory-tips-2026.pdf | https://media.defense.gov/2026/Mar/30/2003904435/-1/-1/0/InventoryYourProperty_QuickReferenceGuide.PDF (old MOS link 404s; MOS page d1299 now forwards here) |
| mos-inconvenience-2026.pdf | https://media.defense.gov/2026/Mar/30/2003904394/-1/-1/0/InconvenienceClaims_QuickReferenceGuide.PDF (old MOS link 404s; MOS page d1237 now forwards here) |
| mos-ppm-2026.pdf | Same file as ppm-quick-reference-2026.pdf (MOS page d1375 now forwards to that PDF); kept as an identical copy |
| mos-moving-claims.pdf | https://www.militaryonesource.mil/resources/millife-guides/moving-claims/ |
| hhg-claims-package-2026.pdf | https://stjececmsdusgva001.blob.core.usgovcloudapi.net/public/documents/CLAIMS_PKG_HHG_DPS_FINAL_2026.pdf |
| army-abcs-of-claims.pdf | https://home.army.mil/okinawa/3716/1475/0907/ABCs_of_Claims_2021-01.pdf |
| army-moving-hhg.pdf | https://www.army.mil/article/188163/moving_your_household_goods |
| af-ppa.pdf | https://www.af.mil/PPA/ |
| navy-ppm-handout-v11.pdf | https://www.navsup.navy.mil/Portals/65/HHG/Documents/PPM/PPM%20Handout%20V.11.pdf |
| navy-joint-move.pdf | https://www.navsup.navy.mil/Portals/65/HHG/Documents/DPS/Joint_dual_military_Moves.pdf |
| dp3-claims-liability-rules-2027.pdf | https://media.defense.gov/2026/Nov/23/2004037337/-1/-1/0/2027%20CLAIMS%20AND%20LIABILITY%20BUSINESS%20RULES.PDF (posted 23 Nov 2026; takes effect with the 2027 business rules) |
| dp3-claims-liability-rules-2026.pdf | NOT YET SAVED. In force 15 May 2026 – 14 May 2027 (USTC Advisory 26-0029). https://www.business.ustranscom.mil/dp3/docs/otherpdfs/0840+2026_Business_Rules/2026%20Claims%20Liability%20Business%20Rules%20(5%20Dec%2025)%20Final.pdf — site does not load from Matt's Mac. 2023 edition (old row) is superseded. |
Also needed: each service's official PPM closeout guidance (Army, Air Force/Space Force, Marine Corps, Coast Guard).
