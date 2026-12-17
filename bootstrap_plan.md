# Bootstrap plan — MBQuickDemoiOSClient05

## In scope (this PR)

**Project name:** MBQuickDemo (product name "Acme Bank" demo client)

**Tech stack:**
- Swift 5.9+, SwiftUI, iOS 16.0 deployment target, iPhone only, portrait only
- XcodeGen-driven project (`project.yml`), no committed `.xcodeproj`
- XCTest for the one trivial test
- No third-party dependencies (no SwiftPM packages, no CocoaPods)
- Base URL supplied via `.xcconfig` → `Info.plist` key, with a gitignored
  local override materialized by `setup.sh` — mechanism only, no networking
  code consumes it yet

### Directory structure
```
MBQuickDemo05/
├── project.yml
├── setup.sh
├── .gitignore
├── bootstrap_plan.md
├── docs/
│   └── bootstrap.md
├── CLAUDE.md
├── AGENT.md
├── README.md
├── Config/
│   ├── Base.xcconfig
│   └── Secrets.local.xcconfig.example
├── MBQuickDemo/
│   ├── MBQuickDemoApp.swift
│   ├── ContentView.swift
│   ├── MBQuickDemo.entitlements
│   ├── PrivacyInfo.xcprivacy
│   └── Resources/
│       └── Assets.xcassets/
│           ├── Contents.json
│           └── AppIcon.appiconset/
│               └── Contents.json
└── MBQuickDemoTests/
    └── MBQuickDemoTests.swift
```

### Files this PR creates
- `project.yml` — XcodeGen spec: one app target (`MBQuickDemo`), one unit
  test target (`MBQuickDemoTests`), scheme wiring both, CI hardening
  settings (code signing off, sandboxing off), xcconfig base config.
- `Config/Base.xcconfig` — committed, holds `API_BASE_URL` placeholder
  (`http://localhost:8080`) read into `Info.plist` via `INFOPLIST_KEY_*`/
  build setting; included by local override.
- `Config/Secrets.local.xcconfig.example` — committed example of the local
  override file `setup.sh` materializes (actual `Secrets.local.xcconfig` is
  gitignored).
- `MBQuickDemo/MBQuickDemoApp.swift` — SwiftUI `@main` entry point.
- `MBQuickDemo/ContentView.swift` — single screen showing "MBQuickDemo05".
- `MBQuickDemo/MBQuickDemo.entitlements` — keychain-access-groups stub.
- `MBQuickDemo/PrivacyInfo.xcprivacy` — privacy manifest stub.
- `MBQuickDemo/Resources/Assets.xcassets/...` — stub AppIcon catalog.
- `MBQuickDemoTests/MBQuickDemoTests.swift` — one XCTest instantiating
  `ContentView()`.
- `.gitignore` — XcodeGen ignore set + `Config/Secrets.local.xcconfig`.
- `setup.sh` — installs xcodegen if missing, writes
  `Config/Secrets.local.xcconfig` (merge semantics), runs `xcodegen generate`,
  opens the project.
- `CLAUDE.md` / `AGENT.md` — project docs, byte-identical.
- `README.md` — human-facing quickstart.

### How to run locally
1. `./setup.sh` (installs XcodeGen if needed, generates `.xcodeproj`, opens
   Xcode).
2. Build & run the `MBQuickDemo` scheme on an iOS 16+ simulator — shows a
   single screen with the text "MBQuickDemo05".

### How to run tests
`xcodebuild test -scheme MBQuickDemo -destination 'platform=iOS Simulator,name=iPhone 15'`
(or Xcode's Test navigator) — runs `MBQuickDemoTests`, which instantiates
`ContentView()` to prove the test target links against the app module.

### Definition of Hello World
Launching the app on a simulator shows one screen with the text
"MBQuickDemo05" centered on a plain background. One XCTest passes. The base
URL value is readable from `Info.plist` (proving the config plumbing works)
but nothing calls it yet.

## Out of scope — deferred to future work
- Login screen layout & Okta-style browser-chrome styling (MBQDM05-6)
- Sign-in button enablement / disabled-state hint logic (MBQDM05-7)
- `AuthService` + `POST /api/login` networking, in-memory token, navigation
  to Landing (MBQDM05-8)
- `HomeService` + `GET /api/home` fetch with loading/retry/401 handling
  (MBQDM05-9)
- Landing screen layout rendering accounts/transactions from fetched data
  (MBQDM05-10)
- Log out + in-memory session lifecycle (MBQDM05-11)
- Design tokens, dark mode, tab bar, navigation stack — explicitly out of
  scope for the whole slice per MBQDM05-5, not just this bootstrap
