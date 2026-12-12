# Notice 101

A small notice board on one screen. Unread notices stand out, tapping a notice
opens it in place and marks it read straight away, and a failed save rolls back
kindly with a Retry snackbar. English and Bangla, light and dark mode.

## How to run

You need the latest stable Flutter (Dart 3.8 or newer).

```bash
# 1. Add the platform folders (android/, ios/). Existing files are kept.
flutter create . --project-name notice101 --platforms android,ios

# 2. Packages and generated code (*.g.dart, *.freezed.dart)
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# 3. Check and run
dart format .
flutter analyze
flutter test
flutter run
```

> Android release builds: add
> `<uses-permission android:name="android.permission.INTERNET"/>` to
> `android/app/src/main/AndroidManifest.xml`. Debug builds already have it.
> The app needs it for the "turn off the internet" check below.

## Seeing every state

The first load always takes **5 seconds**, so the skeleton is easy to see.
In debug builds, a **bug icon** in the top bar opens the debug switches.

| State | How to see it |
|---|---|
| Loading (skeleton) | Start the app, or tap the bug icon → **Reload now**. |
| Empty ("No notices yet") | Bug icon → **Return no notices** → **Reload now**. Or comment out the `'notices'` line in `mock_notice_adapter.dart` as the comment there explains. |
| Error + Retry | Turn on airplane mode → bug icon → **Reload now**. Turn it off again and tap **Retry**. Or use **Fail the next load**. |
| Notice opened in place | Tap any card. The unread badge counts down at once. |
| Save failed (rollback) | Bug icon → **Fail the next save**, then open an unread notice. It becomes unread again and a snackbar offers **Retry**. |
| "You're all caught up" | Tap **Mark all read**, then the **Unread** chip. |
| Read state survives restart | Open a notice, fully close the app, start it again. |

Fail switches work once and then turn themselves off. There are no random errors.

## Project structure

```
lib/
├─ main.dart                  # setup; connects data layer to the domain interface
├─ app/                       # MaterialApp, go_router, theme (palette + spacing)
├─ core/
│  ├─ debug/debug_flags.dart  # fail-once switches
│  └─ network/internet_checker.dart
└─ features/notices/
   ├─ domain/                 # Notice entities, NoticeRepository interface
   ├─ data/                   # mock Dio adapter, DTOs, remote + local sources
   └─ presentation/           # controller, view providers, screen, widgets
```

Screens import only `domain` and `presentation`. `main.dart` is the only file
that touches `data`, through a provider override.

## Key decisions

- **The mock API is a Dio adapter** (`MockNoticeAdapter`). The app calls Dio
  as it would call a real server, so swapping in a real API only means removing
  the adapter. It answers the four calls from the brief and keeps read flags in
  memory, so the next GET returns the new state.
- **5 second load delay.** The brief says both 5 s and 0.5 s; the states
  section asks for 5 s. It is one constant, `MockNoticeAdapter.loadDelay`.
  Saves take 0.6 s.
- **Optimistic updates with a precise rollback.** `NoticesController` changes
  the list first, then saves. On failure it reverts only the notices *that call*
  changed, so a notice opened during a failed "Mark all read" stays read.
- **Double taps are blocked** by a set of notices whose save is running, and by
  the optimistic update itself (a read notice is never saved twice). "Mark all
  read" disables itself as soon as the count reaches 0.
- **Derived state.** The unread count and the visible list are computed from
  the notice list (`unreadCountProvider`, `visibleNoticesProvider`), so they can
  never disagree with it.
- **The opened card stays in the Unread filter** until it is closed. Otherwise
  it would vanish while the student is reading it.
- **After a failed save the card stays open**, with the "New" label back. Closing
  it would hide what the student was reading.
- **Read state on the device:** read IDs are saved with `shared_preferences`
  after a successful save. On load, a notice is read if the server *or* the
  device says so. Writes are queued so two quick saves can't overwrite each other.
- **Fixed server time.** The brief's `published_at` has no date, but the
  wireframes show "Yesterday" and "Mon". The mock data uses full ISO dates and a
  `server_time`, and relative times are counted from `server_time`. Screenshots
  always look the same.
- **A real internet check.** The mock is local, so turning off Wi-Fi would
  change nothing. The adapter does a quick DNS lookup before answering, so the
  brief's airplane-mode test works.
- **Riverpod's automatic retry is off** (`ProviderScope(retry: ...)`), so a
  failed load shows the error state and the user decides when to retry.
- **Unread without colour alone:** a "New" text label, a bold title, a stronger
  border, and read cards fade to 60% opacity. Screen readers hear "Unread notice".
- **Language:** a button in the top bar switches between English and Bangla. The
  choice is remembered. Numbers and dates follow the language (৩, সোম).

## What I cut

- Swipe to mark read or unread with undo (bonus).
- Opening attachment links in a browser: the attachment chip copies the link,
  to avoid adding `url_launcher` for a mock URL.
- An in-app light/dark switch: the app follows the phone setting.
- Widget tests for the full screen (there are unit tests for the controller and
  one widget test for the skeleton).

## With more time

- Swipe actions with undo, and opening links.
- Golden tests for the light and dark themes in both languages.
- A tablet layout with a wider list.
- Check the brand cyan's contrast for small text, and use a darker shade for
  text if needed.
- Real pagination and a real API behind the same repository interface.

## AI usage

All prompts, one by one: [AI_PROMPTS.md](AI_PROMPTS.md).

## Deliverables checklist

- [ ] At least 3 meaningful commits
- [ ] `flutter analyze` clean, `dart format .` applied
- [ ] Screenshots of every screen on one phone (`docs/screenshots/`)
- [ ] 30-second screen recording
