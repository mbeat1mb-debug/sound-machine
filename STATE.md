# STATE

## Current phase
Phase 0 (Matt: LLC, D-U-N-S, Apple enrollment, ethics, Mac) + Phase 1 (content) in progress.

## Done
- All app code removed (index.html, js/, sounds/, style.css, icons, manifest).
- RESEARCH.md: baby-sleep niche revenue check.

## Phase 1 status
- content/rules.json (15 rules) + content/tips.json (32 tips): all DRAFT/needs_source, none verified or approved.
- content/sources/: all 16 README items saved (2026-12-02); 3 MOS fact sheets moved to media.defense.gov; mos-ppm = same file as ppm-quick-reference. DP3 claims rules: 2027 edition saved; 2026 edition (in force until 14 May 2027) still needed — business.ustranscom.mil won't load from Matt's Mac. Next: Claude verifies items against sources.
- Cloud env 'sound-machine' created with .mil hosts allowed (sites still block at their end).
- Todoist project 'PCS Move Money App' tracks Matt's tasks.

## Phase 2 status (started early at Matt's direction)
- app/MoveCore: rules/content/deadline/coverage engine — compiles, 10 tests pass (Linux Swift 6.0.3 at /opt/swift).
- app/MoveMoney.swiftpm: SwiftUI onboarding, home/timeline, stage checklist + tips, deadlines, settings. Builds in Xcode 27.2 and runs on the iPhone 18 Pro simulator (iOS 27.2), 2026-12-01; draft tips load with source labels. Not yet run on Matt's iPhone (not connected to Xcode).
- Fix: MoveCore resource folder renamed Resources -> ContentData (iOS codesign rejected a folder named Resources).
- Release builds show only verified+approved tips; debug shows drafts labeled.
- Mac Remote Control: folder 'pscapp' listed but not offered to cloud (reason unknown; try updating Claude app).

## Recoverable
- Old sound machine (Phases 1–3: audio engine verified on iPhone; lock-screen + timer built, not device-tested) at commit c64760c. Worth reusing if the new product includes sounds — the iOS lock-screen audio routing was the hard part.

## Open decisions
- Approve SPEC.md v1.
- AI proxy host (only server piece) — pick at Phase 4.
- Confirm PPM closeout deadlines per service from official handouts.

## Decisions not in SPEC.md
- Platform: native iPhone (SwiftUI, Apple frameworks only, iCloud storage, In-App Purchase). Mac not yet connected to cloud session.
- Product: PCS claim app. Pricing model A: free inventory/valuable-item warning; $19.99 unlock for claim tools.
- App drafts messages; never sends or files on the user's behalf.
- Own repo, zero overlap with Soma app (carried over).
