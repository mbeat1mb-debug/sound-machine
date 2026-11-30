# STATE

## Current phase
Phase 0 — SPEC.md v1 DRAFT written; awaiting Matt's approval. No code yet.

## Done
- All app code removed (index.html, js/, sounds/, style.css, icons, manifest).
- RESEARCH.md: baby-sleep niche revenue check.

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
