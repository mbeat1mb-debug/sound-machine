# SPEC — PCS Move Money App (working name; v1 DRAFT for approval)

## What this is
An app that keeps military families from losing money on a government move.
It does four things: proves what you owned, warns you before costly mistakes,
tracks every deadline, and builds your claim or PPM paperwork for you.

## Who it's for
Service members and spouses doing a PCS with a government mover, a PPM (DITY),
or both (partial PPM).

## Product principles
1. **One screen, one job.** Each screen has one primary action. No dashboards of noise.
2. **Timeline first.** Home screen = where you are in the move and the one thing to do next.
3. **Plain English.** No acronyms without a one-line explanation on first use.
4. **Calm, Apple-grade design.** Generous white space, large type, one accent color,
   system fonts, no stock illustrations, no emojis, no confetti, no chat bubbles.
5. **Never wrong on rules.** Every rule, deadline, and dollar figure comes from an
   official source with a "verified on" date. If sources conflict, the app says so
   and uses the safer (earlier) deadline.
6. **Drafts, never acts.** The app writes notices and emails; the user sends and files.
   It never holds government logins.
7. **Minimal data.** Never ask for orders, SSN, or DoD ID. Only dates, weights, and photos.

## Content standard (the "no AI slop" rule)
Every tip, hint, and rule must meet ALL of these:
- **Source:** official only for rules and numbers — ppa.mil, Military OneSource
  fact sheets, DoD/PPA fact sheets on media.defense.gov, JTR, DTR, service
  transportation handouts. Blogs/calculator sites may suggest a tip, never confirm it.
- **Specific:** names the form, field, label, deadline, or dollar amount. No generic
  advice ("stay organized", "plan ahead") — cut it.
- **Short:** one headline (≤ 8 words) + up to 2 sentences + "Why it matters" line.
- **Dated:** shows "Verified [date]" and links to the source.
- **Reviewed:** every item re-verified each quarter and whenever PPA issues an advisory.
  Stale items (> 120 days) are flagged internally and fixed before release.
- **Human-approved:** AI may draft; Matt (or a named reviewer) approves every item before it ships.
- Stored in one data file (rules + tips), separate from app code, so updates don't need a rebuild.

## Features

### Free
1. **Move timeline + checklist** — stages: Orders → Book → Survey → Pack → Pickup →
   In transit → Delivery → Claim/PPM closeout. Each stage: what to do, tips, deadline.
2. **Photo inventory** — room by room, timestamped. Optional serial-number photo.
3. **Valuable-item warning** — AI flags items likely worth > $100/lb so they go on the
   mover's high-value inventory at pickup (otherwise capped at $100/lb).
4. **Coverage check** — mover pays the greater of $10,000 or $6/lb × weight, max $75,000
   (older shipments: $5,000 or $4/lb, max $50,000). Warns if inventory value exceeds it.
5. **Weight check** — estimated weight vs allowance (incl. pro-gear credit). Member pays
   excess-weight charges; estimates can't be used to dispute them.
6. **Expert tips** for every stage (see content plan).

### Paid unlock — $19.99 per move (unlocks claim tools AND PPM tools)
7. **Delivery-day mode** — check off inventory numbers as unloaded; mark damage/missing
   on DD Form 1840 before the driver leaves; photo each issue.
8. **Value estimates** — AI replacement-value estimate per damaged item; user confirms/edits.
9. **Claim builder** — itemized claim list (photos, values, receipts) ready to enter in DPS/MilMove.
10. **Deadline engine** — computes dates from user's pickup + delivery dates:
    - Loss/damage notice to mover: 180 days from delivery (keeps full replacement value).
    - Itemized claim: 9 months (pickup ≤ May 14, 2026) / 12 months (pickup ≥ May 15, 2026).
      Sources split on pickup vs delivery date → app uses whichever is earlier.
    - Transfer disputed items to Military Claims Office: 2 years from delivery.
    - Inconvenience claim: same 9/12-month window.
11. **Message drafts + follow-up reminders** — notice, follow-up, counteroffer, MCO transfer.
    Log of every message sent (user marks as sent).
12. **Settlement check** — compares mover's offer to documented values; suggests accept,
    counter, or transfer to MCO.
13. **Inconvenience claim helper** — late pickup/delivery: per diem (no receipts) vs actual
    expenses; 100% M&IE member + 75% per dependent (pickup ≥ May 15, 2026). POV late: $30/day, max $210.
14. **PPM tracker** — certified empty/full weight tickets per vehicle (net = full − empty),
    receipts, advance (up to 60%), profit + taxable estimate, closeout deadline by branch
    (Army ~45 days from completion; Navy 45 days from pickup if advance taken;
    USMC 30 days from advance — TO CONFIRM against official service handouts before shipping).
15. **Export** — claim packet / PPM packet as PDF.
16. **Spouse sharing** and **carry-forward** inventory to the next PCS.

## Expert tips — v1 content plan (each must pass the content standard)
| Stage | Tip topics |
|---|---|
| Orders | Book early in peak season; what to keep out of shipment (documents, meds, valuables) |
| Book | MilMove vs DPS; declaring pro-gear (must be declared in system; > 1,000 lb may be reviewed) |
| Survey | Point out pro-gear and "do not pack" items; call mover if no survey within a week of move |
| Pack / Pickup | Inventory must list make/model/serial for valuables; pro-gear marked M-PRO / S-PRO; high-value sheet initialed at origin; don't sign blank or vague inventory |
| PPM | Certified scale, empty + full ticket per trip; keep every receipt; tax on profit |
| In transit | Required delivery date; what counts as missed pickup/delivery |
| Delivery | Check off every inventory number; record all damage on DD 1840 before driver leaves; residential damage goes to mover, not MCO |
| Claim | 180-day notice; itemized claim window; you can refuse a low settlement; MCO pays depreciated only |
| Inconvenience | When you qualify, per diem vs receipts, mover must acknowledge in 5 business days, pay within 30 days |
Primary sources: PPA "Claims Process", PPA/Military OneSource March 2026 fact sheets
(Personal Property Quick Reference, Inventory Tips, Inconvenience Claims, PPM),
DP3 Claims Liability Business Rules, 2026 Tender of Service Change 3.

## Screens (v1)
1. Welcome (2 questions: move type, pickup date) → 2. Home/timeline →
3. Stage detail (checklist + tips) → 4. Inventory (rooms → items) → 5. Item detail →
6. Delivery-day mode → 7. Claim builder → 8. PPM tracker → 9. Messages → 10. Deadlines → 11. Settings/export.

## Platform — DECIDED: native iPhone app
- Swift + SwiftUI, Apple frameworks only (no third-party packages) — fewer failure points, Apple-native look.
- Minimum iOS version: set at project setup from Apple's current adoption data.
- Storage: on device + the user's own private iCloud (SwiftData/CloudKit). No account, no sign-up.
  Photos survive phone loss/replacement via iCloud. (Verify privacy-label treatment at build time.)
- Payments: Apple In-App Purchase (required for digital unlocks) — consumable "Move Pass" $19.99 per move.
- AI value estimates: small server proxy (holds the AI key). Photos sent only when user taps
  "Estimate value", not stored after processing. Disclosed in privacy label + policy.
- Accessibility: Dynamic Type, VoiceOver, dark mode from day one.

## App Store trust plan
1. **Seller = company, not a person.** Enroll in Apple Developer Program as an LLC
   (needs legal entity + free D-U-N-S number; allow 1–2+ weeks). Company name shows as seller.
2. **No government look.** No seals, insignia, branch logos, or "official" wording.
   Branch names are DoD-protected marks in commerce — use "military families" in name, icon,
   and marketing. Non-endorsement disclaimer in app, App Store page, and website.
3. **Ethics clearance first.** Matt is a DoD civilian: get written guidance from his agency
   ethics counselor (outside activity, no official title, no nonpublic info; movers are DoD contractors).
4. **Privacy as a feature.** No account, no SSN/orders, data in user's iCloud, plain-English policy.
5. **Sources visible.** Every tip shows its official source and verified date.
6. **Real reviews at launch.** TestFlight beta with 20–50 military families before release;
   in-app review prompt only after a success moment (e.g., claim packet exported).
7. **Honest framing.** "Organizes your claim" — never "legal advice" or "guaranteed payout".

## Out of scope (v1)
Filing in DPS/MilMove for the user, holding government logins, success fees,
general entitlement calculators (DLA, MALT, per diem, TLE — free elsewhere),
civilian moves, Android-specific features (decide with platform).

## Build phases (one per session; stop at each gate)
- **Phase 0 — Setup (Matt):** Mac with current Xcode; Apple Developer enrollment (LLC route);
  ethics counselor guidance; connect Mac to Claude. Gate: empty app runs on Matt's iPhone.
- **Phase 1 — Rules + content data** (can run in cloud): rules file + first 30 verified tips.
  Gate: Matt approves every item.
- **Phase 2 — Timeline + checklist + tips UI.** Gate: Matt walks a full move on iPhone, finds it clear.
- **Phase 3 — Photo inventory + iCloud backup.** Gate: 100 photos survive delete/reinstall.
- **Phase 4 — AI valuable-item warning + value estimates (server proxy).** Gate: 50 real items tested.
- **Phase 5 — Delivery mode, claim builder, deadlines, message drafts, export.**
- **Phase 6 — PPM tracker.**
- **Phase 7 — In-App Purchase, TestFlight beta, App Store submission.**

## Acceptance tests (on iPhone)
1. New user reaches "your next step" in under 60 seconds.
2. Every tip shows a source link and verified date.
3. Pickup date May 20, 2026 + delivery June 10, 2026 → notice due Dec 7, 2026; claim due by the earlier 12-month date (May 20, 2027).
4. A 5 lb, $1,500 item triggers the high-value warning ($300/lb > $100/lb).
5. 8,000 lb shipment shows $48,000 coverage cap.
6. Photos still present after deleting and reinstalling the app (restored from iCloud).
7. App never asks for SSN, DoD ID, or orders upload.
