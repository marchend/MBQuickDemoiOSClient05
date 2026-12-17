# MBQuickDemoiOSClient05 — agent notes

## Overview
A native iOS SwiftUI demo client ("Acme Bank") for a committee walkthrough.
It will have two screens — a styled Login (resembling a hosted Okta sign-in
page, but rendered entirely in native SwiftUI) and a Landing screen showing a
signed-in customer's accounts and transactions — both backed by a small mock
HTTP service (`POST /api/login`, `GET /api/home`). This PR ships only the
Hello-World shell; see `docs/bootstrap.md` for the full spec this project was
scaffolded from.

## Tech stack
- Swift 5.9+, SwiftUI
- iOS 16.0 deployment target, iPhone only, portrait only
- XcodeGen (`project.yml`) generates the `.xcodeproj` — never hand-edit or
  commit `.xcodeproj`/`project.pbxproj`
- XCTest for unit tests
- No third-party dependencies (no SwiftPM packages, no CocoaPods)
- Base URL supplied via `Config/*.xcconfig` → `Info.plist` key `API_BASE_URL`

## Run locally
```
./setup.sh
```
Installs XcodeGen if missing, runs `xcodegen generate`, opens the project in
Xcode. Build & run the `MBQuickDemo` scheme on an iOS 16+ simulator.

## Run tests
```
xcodebuild test -scheme MBQuickDemo -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Directory structure
```
project.yml                  — XcodeGen spec (source of truth for the project)
setup.sh                      — one-shot generate + open
Config/
  Base.xcconfig               — committed API_BASE_URL placeholder
  Secrets.local.xcconfig.example — template for the gitignored local override
MBQuickDemo/
  MBQuickDemoApp.swift        — @main SwiftUI entry point (implemented)
  ContentView.swift           — current Hello-World screen (implemented);
                                 replaced by Login/Landing navigation (future)
  MBQuickDemo.entitlements    — keychain-access-groups stub
  PrivacyInfo.xcprivacy        — privacy manifest stub
  Resources/Assets.xcassets/  — stub asset catalog + AppIcon slot
MBQuickDemoTests/
  MBQuickDemoTests.swift      — one smoke test (implemented)
```

## Planned architecture (from docs/bootstrap.md)
- `ContentView` as Hello-World placeholder (implemented in this PR) — will
  be replaced by a root view that switches between Login and Landing.
- Login screen: native SwiftUI view styled to resemble a hosted Okta sign-in
  page — browser-chrome strip, Acme hexagon logo, username/password fields
  (deferred — future PR, story MBQDM05-6).
- Sign-in button enablement + disabled-state hint logic (deferred — future
  PR, story MBQDM05-7).
- `AuthService` behind a protocol, `URLSession`-based, `POST /api/login`,
  holds opaque bearer token in memory, navigates to Landing on success
  (deferred — future PR, story MBQDM05-8).
- `HomeService` behind a protocol, `GET /api/home` with `Authorization:
  Bearer <token>`, loading/retry/401 handling (deferred — future PR, story
  MBQDM05-9).
- Landing screen: brand bar, greeting, signed-in card with avatar initials,
  accounts and transactions list, all rendered from the fetched payload —
  nothing hard-coded (deferred — future PR, story MBQDM05-10).
- Logout: client-side only, discards in-memory token, returns to Login with
  empty fields; no `/api/logout` endpoint exists or is needed (deferred —
  future PR, story MBQDM05-11).
- Base URL configuration mechanism via xcconfig (implemented in this PR) —
  consumed by `AuthService`/`HomeService` once they exist.

## Deferred work
- Login screen layout & styling (MBQDM05-6)
- Sign-in button enablement / disabled-state hint (MBQDM05-7)
- Auth networking + navigation to Landing (MBQDM05-8)
- Home-data networking with loading/retry/401 handling (MBQDM05-9)
- Landing screen layout from fetched data (MBQDM05-10)
- Logout + in-memory session lifecycle (MBQDM05-11)
- Design tokens, dark mode, tab bar, navigation stack — out of scope for the
  whole slice, not just this bootstrap

## Git Workflow

> **Default PR target branch: `develop`.** Every feature/refactor/docs PR
> opens against `develop`. PRs are only opened against `qa`, `uat`, or
> `main` for explicit promotion PRs.

**Branch model (`develop` → `qa` → `uat` → `main`):**

| Branch  | Role                                 | Receives PRs from              | Promotes to |
|---------|--------------------------------------|---------------------------------|-------------|
| develop | Default integration branch           | feature branches                | qa          |
| qa      | First quality gate                   | develop (promotion PR)          | uat         |
| uat     | Pre-prod acceptance                  | qa (promotion PR)               | main        |
| main    | Production / release tags            | uat (promotion PR)              | tagged only |

All feature PRs MUST target `develop`. Never open a feature PR against
`qa`, `uat`, or `main`. Promotions happen via dedicated promotion PRs.
