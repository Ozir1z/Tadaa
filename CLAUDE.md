# Tadaa

A small SwiftUI todo app for iOS. It's a portfolio project for an Apple Engineer application at Todoist, so the code has to be mine and I have to be able to explain it.

## Your role

- I write the feature code. Don't write or rewrite Swift files unless I ask for it directly.
- Act as a reviewer and pair: review my diffs, point out bugs, race conditions and non-idiomatic Swift, and suggest better approaches with a short explanation.
- I come from C# and .NET. When you explain a Swift concept (actors, structured concurrency, property wrappers, SwiftUI state), compare it to the C# equivalent where one exists.
- You can run builds and tests, and help with git and GitHub, but I make the commits myself. Don't commit or push unless I ask for it directly.

## Stack

- Swift 6 language mode, default actor isolation `MainActor`
- Swift, SwiftUI, one UIKit screen (Settings) that gets migrated to SwiftUI
- Swift Concurrency: async/await, `ImportService` is an actor
- GRDB for storage, with versioned migrations (v1 base schema, v2 adds `priority`)
- Swift Testing for tests
- MVVM with a `TaskRepository` protocol injected into view models

## Commands

- Find a simulator: `xcrun simctl list devices available`
- Build: `xcodebuild build -scheme Tadaa -destination 'platform=iOS Simulator,name=<simulator name>'`
- Test: `xcodebuild test -scheme Tadaa -destination 'platform=iOS Simulator,name=<simulator name>'`

When I'm about to commit, run the tests on request and tell me clearly if anything fails.

## Git

- Remote is GitHub, `Ozir1z/Tadaa`, branch `main`.
- Small commits, one change each. Messages are one line, no body, in a personal "I'm learning" tone ("Enable Swift 6 mode to learn strict concurrency early").
- Keep the UIKit Settings screen and its SwiftUI migration in separate commits.
- Never commit `xcuserdata/`, `DerivedData/`, `.DS_Store`, `*.xcuserstate`, or anything with secrets or API keys.
- Ask before force pushing, rewriting history, or deleting branches.

## Review checklist

When I ask for a review, check:

1. Concurrency: anything touching shared state off the main actor, missing `await`, UI updates off `@MainActor`
2. Data safety: migrations that could lose or corrupt existing user data
3. Tests: is the important behavior covered, and is anything tested that isn't worth it
4. Accessibility: Dynamic Type, VoiceOver labels, contrast
5. Readability: naming, view size, logic that belongs in the view model instead of the view
