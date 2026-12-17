# MBQuickDemoiOSClient05

A SwiftUI iOS demo client ("Acme Bank") built for a committee walkthrough: a
native Login screen styled like a hosted sign-in page, and a Landing screen
showing a signed-in customer's accounts and transactions, both driven by a
small mock HTTP backend. See `docs/bootstrap.md` for the full spec and
`CLAUDE.md`/`AGENT.md` for architecture and conventions.

This PR ships the Hello-World shell only — one screen, one test, no
networking yet. See `bootstrap_plan.md` for exactly what's in/out of scope.

## Setup

```
./setup.sh
```

This installs XcodeGen if missing, generates `MBQuickDemo.xcodeproj` from
`project.yml`, and opens it in Xcode.

Manual fallback if you can't run shell scripts:

```
brew install xcodegen
xcodegen generate
open MBQuickDemo.xcodeproj
```

## Run

Build & run the `MBQuickDemo` scheme on an iOS 16+ simulator. You'll see one
screen with the text "MBQuickDemo05".

## Test

```
xcodebuild test -scheme MBQuickDemo -destination 'platform=iOS Simulator,name=iPhone 15'
```

or use Xcode's Test navigator (⌘U).

## Configuration

The API base URL is read from `Info.plist` (key `API_BASE_URL`), sourced from
`Config/Base.xcconfig`. To point at a different host locally, either export
`API_BASE_URL` before running `./setup.sh`, or copy
`Config/Secrets.local.xcconfig.example` to `Config/Secrets.local.xcconfig`
(gitignored) and edit it directly.
