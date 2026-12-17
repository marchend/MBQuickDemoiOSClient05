# MBQuickDemoiOSClient05 — bootstrap spec

## What we're building
An iOS demo client ("Acme Bank") for a committee walkthrough: a native SwiftUI
app with a stylised Login screen (resembling a hosted Okta sign-in page, but
rendered entirely in native code) and a Landing screen that shows a signed-in
customer's accounts and transactions. The app talks to a small mock HTTP
backend — `POST /api/login` to authenticate and get an opaque bearer token,
then `GET /api/home` to fetch everything the Landing screen renders. No
third-party identity provider, no SDKs — it's a real HTTP client against our
own mock service.

This spec was authored from the repo's queued stories (MBQDM05-5 through
MBQDM05-11) rather than a live interview, because the user chose "use my
queued stories" at intake and the ask_user channel became unavailable for a
follow-up confirmation round. The stack decisions below are the straightforward
reading of story MBQDM05-5 ("Scaffold the iOS client..."), which already
specifies the toolchain in detail.

## Stack decisions
| Decision | Choice | Why |
|---|---|---|
| Language | Swift 5.9+ | Specified directly in MBQDM05-5 |
| UI framework | SwiftUI | Specified directly in MBQDM05-5 |
| Deployment target | iOS 16, iPhone, portrait only | Specified directly in MBQDM05-5 |
| Project generation | XcodeGen (`project.yml`, no committed `.xcodeproj`) | Specified directly in MBQDM05-5 |
| Test framework | XCTest | Standard Xcode toolchain, no third-party test runner needed |
| Dependencies | None (no SwiftPM/CocoaPods third-party packages) | MBQDM05-8/9 explicitly call for `URLSession` + async/await, "no third-party packages" |
| Base URL config | `.xcconfig` + gitignored local override | MBQDM05-5 requires base URL to come from configuration since the service will later be hosted elsewhere; wiring the mechanism now is foundational plumbing, not a feature |

## In scope for the bootstrap PR
The Hello-World shell only:
- `project.yml` (XcodeGen) generating one app target + one test target.
- A single SwiftUI entry point (`MBQuickDemoApp` → `ContentView`) showing the
  text "MBQuickDemoiOSClient05" on screen — no Login/Landing UI yet.
- Base URL read from an xcconfig-driven `Info.plist` key with a committed
  placeholder default and a gitignored local override file + `setup.sh` to
  materialize it — the *mechanism* only, not the networking that consumes it.
- One trivial XCTest proving the test target compiles/links against the app
  module.
- `CLAUDE.md` / `AGENT.md` / `README.md` with run/test instructions and the
  planned architecture.
- `.gitignore`, `setup.sh`, stub `AppIcon.appiconset`, entitlements file,
  `PrivacyInfo.xcprivacy` per standard iOS bootstrap hardening.

## Deferred to future PRs
- Login screen layout & Okta-style browser-chrome styling (MBQDM05-6)
- Sign-in button enablement / disabled-state hint logic (MBQDM05-7)
- `AuthService` + `POST /api/login` networking, token-in-memory, navigation to
  Landing (MBQDM05-8)
- `HomeService` + `GET /api/home` fetch with loading/retry/401 handling
  (MBQDM05-9)
- Landing screen layout rendering accounts/transactions from fetched data
  (MBQDM05-10)
- Log out + in-memory session lifecycle (MBQDM05-11)
- Design tokens / any dark-mode, tab bar, or navigation stack (explicitly out
  per MBQDM05-5 for this slice too, but noted here since it's spec content)

## Interview record
- Intake offered three starting options; user chose "Use my queued stories".
- `list_project_stories` returned 7 groomed/discovered stories, all already
  assigned to this repo, describing a two-screen SwiftUI demo banking client
  against a mock HTTP service.
- A follow-up confirmation question (stack choices + whether to wire base-URL
  config now vs. defer) was asked three times via `ask_user` but the service
  returned a connection error each time. Per the "skip ahead" fallback in the
  operating instructions, proceeded with the clearly-indicated default from
  story MBQDM05-5 itself: confirm the stack as specified, and scaffold the
  base-URL config *mechanism* now (xcconfig + gitignored override) since
  MBQDM05-5 names it as scaffold work, leaving the actual network calls to
  MBQDM05-8/9.
