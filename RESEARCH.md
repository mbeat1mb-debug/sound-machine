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
