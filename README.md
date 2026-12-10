# Tadaa

A small todo app for iOS, built with SwiftUI, Swift 6 strict concurrency and SQLite.

<!-- Add a screenshot: run the app, add a few tasks, press ⌘S in the Simulator,
     save it as docs/screenshot.png and uncomment the line below.
<img src="docs/screenshot.png" width="300" alt="Tadaa task list">
-->

## Features

- Add, edit, complete and delete tasks, with optional notes
- The list updates live from the database, with no manual refresh
- Open tasks first, newest first
- Data is stored locally in SQLite and survives relaunches

## Stack

| | |
|---|---|
| UI | SwiftUI (`@Observable` view models, `NavigationStack`, sheets, swipe actions) |
| Language | Swift 6 language mode, default `MainActor` isolation |
| Storage | [GRDB](https://github.com/groue/GRDB.swift) 7 on SQLite, with versioned migrations |
| Architecture | MVVM, with a `TaskRepository` protocol injected into the view model |
| Tests | Swift Testing |
| Target | iOS 27.2, Xcode 27 |

## Architecture

```
TadaaApp            composition root: builds the chain below
  └─ TaskListView         SwiftUI, shows state and forwards taps
       └─ TaskListViewModel   @Observable, @MainActor: state, validation, actions
            └─ TaskRepository     protocol: observe, add, update, delete
                 └─ GRDBTaskRepository   GRDB implementation
                      └─ AppDatabase         connection + migrations
```

- **Views hold no logic.** Trimming input, rejecting empty titles and turning
  errors into messages all happen in the view model.
- **The view model only knows the protocol**, so it can be tested against a fake
  repository without a database.
- **The list is a live query.** The repository returns an `AsyncSequence` backed
  by GRDB's `ValueObservation`, which emits a new list whenever the `task` table
  changes. The view starts it with `.task { }`, so it's cancelled automatically
  when the screen goes away.
- **Records are plain value types.** `TaskItem` is a `Sendable` struct with no
  change tracking, so it can move freely between the main actor and GRDB's
  database queue.

## Decisions worth explaining

**Lossless date storage.** The first round-trip test (insert a task, fetch it,
compare) failed: GRDB's default date format is text with millisecond precision,
so a `Date` with microseconds came back slightly different, and `==` failed.
Rather than loosening the test, `TaskItem` stores dates as their native `Double`
(seconds since 1 January 2001, the same representation Core Data uses), so they
round-trip exactly. A second bug showed up along the way: encoding as text while
decoding as a number silently turned every date into early 2001. The test caught
that too.

**Migrations are append-only.** Each schema version is a registered migration
(`v1`, then `v2`, ...). Once a migration is committed it is never edited, so
existing users' databases always upgrade the same way.

**Swift 6 from the start.** Strict concurrency checking was turned on while the
project was empty, so data-race safety is checked by the compiler from the first
line. The database types are `nonisolated` to opt out of the default main-actor
isolation, because GRDB does its work off the main thread.

## Running it

1. Open `Tadaa.xcodeproj` in Xcode 27
2. Pick an iOS simulator and press ⌘R

Tests: ⌘U in Xcode, or

```sh
xcodebuild test -scheme Tadaa -destination 'platform=iOS Simulator,name=iPhone 18 Pro'
```

## Roadmap

- [ ] `v2` migration: task priority
- [ ] View model tests against a fake repository
- [ ] Settings screen in UIKit, then migrated to SwiftUI
- [ ] `ImportService` actor for importing tasks
- [ ] Accessibility pass (VoiceOver, Dynamic Type, contrast)
