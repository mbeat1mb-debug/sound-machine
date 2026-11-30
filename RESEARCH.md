# Baby-Sleep Niche — Research (2026-11-30)

All revenue figures are third-party **estimates** (app-tracking tools, press) unless noted. None are audited.

## Claim being tested
X post (@HmzBlackwell, Peekly cofounder): sleep-timing baby app makes $750K/mo (Nov 28), then $1.4M/mo (Nov 29).

## Findings
| App | What it does | Revenue evidence | Source |
|---|---|---|---|
| Huckleberry | Tracker + "SweetSpot" nap-time prediction | $400K–$800K/mo (tool estimates); $18M/yr ≈ $1.5M/mo (Trends.vc) | Adapty, Screensdesign, AppSprint, Apprank, Trends.vc |
| Napper | AI nap-time prediction | SEK 15.5M (2023) → ~SEK 61M (2024), target SEK 80M (2025) — company-reported via press. Tool estimates $300K–$750K/mo | Mainsights, Trends.vc, Adapty, Screensdesign |
| Plain baby white-noise apps | Sound machine only | Category avg ~$92K/mo (skewed by top apps); individual apps often <$10K–$10K+/mo | Screensdesign, AppGoblin |

Math:
- Huckleberry: $18M ÷ 12 = **$1.5M/mo**
- Napper 2024: SEK 61M × ~0.095 USD/SEK (approx. 2024 avg — rate not verified) ≈ $5.8M/yr ÷ 12 ≈ **$480K/mo**. Matches Trends.vc $5.7M/yr.

## Read on the post (inference — not confirmed)
- $750K/mo exactly matches Screensdesign's label for **Napper**; $1.4M/mo is close to Trends.vc's figure for **Huckleberry**. The "jump" is likely two different apps / two estimate sources, not growth.
- Underlying point holds: parents do pay for baby sleep — but the money is in **sleep timing / tracking**, not sound alone.

## Implications for this repo
- A sound machine alone = crowded, mostly free, low revenue.
- Paying products = nap-time prediction ("wake windows") + tracking, sold as a subscription.
- Distribution/payments: winners are App Store apps. A web app (PWA) can't use App Store subscriptions or search; it would need web checkout (e.g., Stripe) and its own marketing.
- Medical/safety: sleep-timing advice for infants should stay on published wake-window ranges and avoid health claims.

## Sources
- https://trends.vc/opportunities/baby-sleep-apps
- https://trends.vc/opportunities/companies/huckleberry
- https://trends.vc/opportunities/companies/napper
- https://www.mainsights.io/ma-news/company-to-watch-ai-sleep-app-napper-experiences-strong-growth-quadrupling-revenue-in-2024-and-targeting-sek-80m-in-2025
- https://adapty.io/paywall-library/huckleberry/
- https://adapty.io/paywall-library/napper-baby-sleep-tracker/
- https://screensdesign.com/discover/apps/huckleberry-baby-child/
- https://screensdesign.com/apps/napper-baby-sleep-tracker/
- https://appsprint.app/apps/1169136078
- https://apprank.io/huckleberry-baby-child-6078
- https://screensdesign.com/categories/white-noise-for-babies-apps/
- https://appgoblin.info/apps/com.dreamstudio.babysleepsounds

---
# Round 2 — Beyond baby sleep (2026-11-30)
Filter: (1) audience already pays, (2) Matt has an edge, (3) cheap web app, (4) urgency/money at stake.

## A. PCS Claim Guard — military families' household-goods claims (RANK 1)
- ~300,000 DoD household-goods shipments/yr; DoD IG: 21% of domestic shipments had a damage claim (FY2018).
- 300,000 × 0.21 ≈ 63,000 claims/yr (one investigative estimate says ~30,000 — use 30K–63K).
- Hard deadline: 75 days from delivery for full replacement value (sources conflict on later windows — must verify against current DPS rules).
- Product: pre-move timestamped room/item photo inventory → delivery-day checklist → 75-day countdown → claim-ready itemized export.
- Pricing idea: one-time per move. 1% of shipments × $25 = 3,000 × $25 = $75K/yr; 5% = $375K/yr.
- Edge: DoD insider. Ethics risk: low unless Matt's office touches household-goods contracts.
- Competitors not yet checked (generic home-inventory apps exist).

## B. Tinnitus relief sounds — reuses old audio engine (RANK 2)
- 21.4M US adults (JAMA Oto 2016) to ~26M (ATA) had tinnitus in the past year.
- ReSound Relief premium: $6.99/mo or $69.99/yr — proof people pay. Free tier competitors exist.
- Product: in-browser pitch-match test → noise with a notch at that pitch + lock-screen playback (engine from c64760c).
- Risk: notched-sound evidence NOT confirmed in my search; market as relief sounds, no treatment claims.

## C. SAM Watchdog — honest SAM.gov renewal monitor for small contractors (RANK 3)
- SAM registration is free, yet firms charge $399–$1,500+ using renewal-fear emails (GSA, NBC, Truth in Advertising, JD Supra).
- Paid anchor: HigherGov Starter $500/yr; GovWin median ~$20.6K/yr.
- Product: free expiration alerts from public SAM data + plain-English renewal steps; paid tier for reps/certs/size-status tracking.
- Edge: strongest (1102). Ethics risk: HIGH — outside work serving contractors needs agency ethics approval; possible 18 USC 208/205 issues.

## Considered and dropped
- Dog separation anxiety: crowded ($6–$20/mo apps: Separation Buddy, Calm My Dog, Lopaw).
- Elder daily check-in: crowded (Snug $19.99/mo + many clones).
- Focus/ADHD sound: Endel est. $50–100M/yr, Brain.fm entrenched.

## Round 2 sources
- https://media.defense.gov/2020/Jan/08/2002231399/-1/-1/1/DODIG-2020-046.PDF
- https://www.militarytimes.com/pay-benefits/2020/01/09/1-in-5-domestic-dod-household-goods-shipments-had-damages-in-2018-auditors-find/
- https://valoannetwork.com/how-to-file-a-pcs-damage-claim-in-dps/
- https://pubmed.ncbi.nlm.nih.gov/27441392/
- https://apps.apple.com/us/app/resound-tinnitus-relief/id928432517
- https://content.govdelivery.com/accounts/USGSA/bulletins/358af1f
- https://www.nbcnews.com/business/corporations/google-ads-entice-small-companies-to-pay-for-help-feds-provide-free-rcna65122
- https://truthinadvertising.org/articles/sam-renewal-support/
- https://www.jdsupra.com/legalnews/sam-gov-is-free-beware-of-costly-4895938/
- https://govscout.pro/blog/govcon-software-pricing-comparison-2026
- https://fed-spend.com/blog/govwin-govspend-govtribe-bloomberg-pricing-compared-2026
- https://www.owler.com/company/endel/competitors
- https://www.snugsafe.com/all-posts

---
# Round 3 — "Money with a deadline" (2026-11-30)
Sound-based ideas are permanently excluded (user direction).
Thesis: people pay fastest to recover money they're about to lose on a deadline.

## 1. MoveBack — get your money back after a move (PCS claims + rental deposits)
- PCS: see Round 2 (30K–63K damage claims/yr, 75-day full-replacement window).
- Deposits: Zillow 2024 — 42% full refund, 20% most, 20% some, 10% none → 50% lose part or all.
- Avg deposit ~$600–$795 (sources vary). Documentation: 50% full refund vs 41% without (secondary data).
- Product: move-in photo log → move-out report → state deadline countdown → auto demand letter citing state law → small-claims packet. Same flow serves PCS families (most rent off-base).
- Price: $19–$29 per move.

## 2. FSA Burn-Down
- EBRI (2024 data): ~4 in 10 FSA holders forfeit; avg $404. Money est. $4–5B/yr total.
- Product: plan-year deadline countdown, balance, eligible-item matching, receipt capture.
- Weakness: willingness to pay unproven; FSA Store is free. Likely affiliate revenue, not subscription.

## Dropped
- Property tax appeal: Ownwell (25–35% of savings, $50M raised) + $49–$99 flat DIY competitors.
- FERS retirement planner: FedCompass, MyFedPath, PARCO are free.
- Gift-card tracker: $21–23B unspent, but cards aren't "lost" on a deadline; weak urgency.

## Round 3 sources
- https://www.zillow.com/ (via rapideyeinspections.com/research/security-deposit-statistics/)
- https://www.joinroost.com/post/security-deposit-statistics-research-roost
- https://money.yahoo.com/2013-01-29-security-deposit-refund.html
- https://www.ebri.org/content/about-four-in-10-fsa-accountholders-forfeited-unused-funds-to-employers--ebri-finds
- https://money.com/unspent-fsa-money-forfeit/
- https://taxfightback.com/articles/competitor-comparisons/ownwell-review
- https://www.housingwire.com/articles/ownwell-property-tax-appeal-funding/
- https://getfedcompass.com/
- https://www.cnbc.com/2023/02/23/business/gift-cards-unused/index.html

---
# Round 4 — Competitor check (2026-11-30)
## CORRECTION: PCS deadlines (official, ppa.mil + Feb 2026 DoD factsheet)
- Notice of loss/damage in DPS: 180 days from delivery (preserves full replacement value). NOT 75 days — earlier figure was outdated.
- Itemized claim: 9 months (older shipments) or 12 months (May 15, 2026+; sources split on pickup vs delivery date).
- Transfer disputed claim to military claims office: 2 years.

## Results
| Idea | Competitors found | Verdict |
|---|---|---|
| Rental deposit recovery | TenantCircle ($19.99 bundle), Vorby, SteadyFile (free); letter generators LeaseLenses ($29), TenantShield ($39), several free | DEAD — crowded |
| FSA Burn-Down | FSA Store free deadline tool; administrator apps; free templates | DEAD |
| PCS photo inventory | NextStation Pro ($9.99/move, includes HHG photo inventory), Sortly, Itemtopia, free Plan My Move | Crowded |
| PCS claim builder (notice → itemized FRV claim → MCO transfer) | None found specific to military claims; generic insurance-claim inventory apps (Rivets, Claimfrog $7/mo, Wardkeep) | Narrow gap; price anchor ~$10/move |
| PPM/DITY tracker (new) | Many free calculators; HonestMOS tracker | DEAD |
| Car lease-return damage dispute (new) | carphotochecklist.com, LeaseEnd guides | Crowded-ish |

PCS claim builder math: 1% of 300K shipments × $10 = $30K/yr; 5% = $150K/yr. Small.

## Round 4 sources
- https://www.ppa.mil/Your-Move/The-Claims-Process/
- https://media.defense.gov/2026/Mar/30/2003904392/-1/-1/1/PERSONALPROPERTYCLAIMS_FACTSHEET_FEB2026.PDF
- https://tenantcircle.com/ ; https://vorby.com/protect-security-deposit ; https://steadyfile.com/blog/security-deposit-move-in-move-out-records
- https://www.leaselenses.com/tools/security-deposit-demand-letter ; https://gettenantshield.com/
- https://www.prweb.com/releases/fsa-store-launches-new-flexible-spending-account-fsa-deadline-tool-and-tips-to-help-consumers-avoid-forfeiting-unused-funds-to-december-31-deadline-302319689.html
- https://nextstationapp.com/ ; https://blog.ahrn.com/4-apps-to-use-during-your-pcs/
- https://rivetsinventory.com/ ; https://www.claimfrog.com/pricing
- https://www.honestmos.com/tools/ppm-dity-tracker
- https://carphotochecklist.com/use-cases/lease-return/

---
# Round 5 — PCS claim app feature check (2026-11-30)
- Photo valuation: feasible. Exists for home insurance (SaveOr, Homvi, ClaimReady, Scanlily, Snap Inventory) — none military-specific.
- PCS rules that shape features (2026 claims guide / DP3 rules):
  - Mover liability cap: greater of $10,000 or $6/lb × shipment weight, max $75,000 (older shipments: $5K or $4/lb, max $50K).
  - Items worth >$100/lb are capped at $100/lb unless listed on the high-value inventory sheet AT PICKUP.
  - Over-cap or disputed amounts → military claims office, which pays depreciated value or repair cost only.
  - Member may reject a settlement and transfer the disputed part to the claims office.
- AI cost estimate (Opus 5.5 $4/$20 per M tokens; ~1,600 input + ~300 output tokens per photo, token count approximate): ≈ $0.012/photo.
- Sending messages on the user's behalf: not recommended — claims go through the government system under the member's own login; app drafts, member sends.
Sources: https://media.defense.gov/2026/May/18/2003933197/-1/-1/0/2022%20CLAIMS%20LIABILITY%20BUSINESS%20RULES%20-%20V1.3%20(25%20JULY%2022).PDF ; https://www.ppa.mil/Your-Move/The-Claims-Process/ ; https://www.scanlily.com/en/features/ai-inventory-valuation ; https://www.saveor.com/

---
# Round 6 — Partial PPM (DITY) + calculators (2026-11-30)
- Partial PPM: still exists (official PPA 2026 PPM quick reference + fact sheet). Paid on the weight you move yourself.
- Incentive: 100% of Government Constructed Cost (GCC). Temporary 130% rate (May 15–Sep 30, 2025) expired.
- Payment limited to actual weight on certified weight tickets, capped at weight allowance. No weight tickets → no incentive, actual-cost reimbursement only (af.mil guidance).
- Profit (payment − expenses) is taxable (ppa.mil). Advance up to 60% (secondary source).
- Settlement due 45 days after move (secondary sources only — UNVERIFIED).
- GCC is computed by the government; third-party calculators only approximate it.
- Calculator competitors (all free): MilPayTools, MyBaseGuide, VetCalc, HonestMOS (PPM tracker too), PCS Pay It Forward, many PPM-only calculators. Their rates disagree (MALT $0.205/$0.21/$0.22 per mile; TLE 14 vs 21 days).
Sources: https://media.defense.gov/2026/Mar/30/2003904395/-1/-1/0/PersonallyProcuredMoves_QuickReferenceGuide.PDF ; https://media.defense.gov/2026/Mar/30/2003904395/-1/-1/1/PERSONALLYPROCUREDMOVES_FACTSHEET_FEB2026.PDF ; https://www.ppa.mil/Your-Move/Personally-Procured-Moves/ ; https://www.military.com/still-pcsing-dont-forget-these-tips-to-protect-your-money-and-your-move ; https://www.milpaytools.com/calculators/pcs ; https://mybaseguide.com/tools/pcs-entitlements-estimator ; https://vetcalc.org/calculators/pcs/ ; https://www.honestmos.com/tools/ppm-dity-tracker
