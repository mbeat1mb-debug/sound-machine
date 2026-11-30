# App

- `MoveCore/` — rules, content loading, deadline + coverage math. Pure Swift; builds and tests on Mac or Linux:
  `cd app/MoveCore && swift test`
- `MoveMoney.swiftpm/` — the iPhone app (SwiftUI). **On the Mac: double-click this folder to open it in Xcode**,
  pick your iPhone as the run target, press Run. First run: Xcode → Signing → choose your Apple team.
- Content lives in `/content`. After editing it, run `scripts/sync-content.sh` (a test fails if you forget).

Status: MoveCore compiled + 10 tests passing (Linux, Swift 6.0.3). App screens written but NOT yet
compiled — SwiftUI only builds on a Mac. Expect possible small compile fixes on first open.
Placeholder: app name "MoveMoney", bundle ID com.example.movemoney, moon icon — all to be replaced.
