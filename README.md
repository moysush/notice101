# Notice 101

A small notice board on one screen. Unread notices stand out, tapping a notice
opens it in place and marks it read straight away, and a failed save rolls back
kindly with a Retry snackbar. English and Bangla, light and dark mode.

## How to run

You need Flutter 3.44 or newer (Dart 3.12 or newer). Built and tested
with Flutter 3.50.3 / Dart 3.14.3.

```bash
# 1. Packages and generated code (*.g.dart, *.freezed.dart)
#    The platform folders (android/, ios/) are already committed.
flutter pub get
dart run build_runner build

# 2. Check and run
dart format .
flutter analyze
flutter test
flutter run
```

> The INTERNET permission is already in `android/app/src/main/AndroidManifest.xml`
> (release builds need it; debug builds add it themselves). The app needs it for
> the "turn off the internet" check below.

## Seeing every state

The first load always takes **5 seconds**, so the skeleton is easy to see.
In debug builds, a **bug icon** in the top bar opens the debug switches.

| State | How to see it |
|---|---|
| Loading (skeleton) | Start the app, or tap the bug icon → **Reload now**. |
| Empty ("No notices yet") | Bug icon → **Return no notices** → **Reload now**. Or comment out the `'notices'` line in `mock_notice_adapter.dart` as the comment there explains. |
| Error + Retry | Turn on airplane mode, fully close the app and start it again. Turn the network back on and tap **Retry**. |
| Notice opened in place | Tap any card. The unread badge counts down at once. |
| Save failed (rollback) | Bug icon → **Fail the next save**, then open an unread notice. It becomes unread again and a snackbar offers **Retry**. |
| Swipe read / unread + Undo | Swipe an unread card right to mark it read, or a read card left to mark it unread. The snackbar offers **Undo**; a failed save rolls back with **Retry**. |
| Theme selector | Gear icon in the top bar → System / Light / Dark. Applies at once and is remembered after a restart. |
| "You're all caught up" | Tap **Mark all read**, then the **Unread** chip. |
| Read state survives restart | Open a notice, fully close the app, start it again. |

Fail switches work once and then turn themselves off. There are no random errors.

## Project structure

```
lib/
├─ main.dart                      # composition root: plugs data into presentation
├─ app/                           # MaterialApp, go_router
├─ core/
│  ├─ design_system/              # token-based design system (see below)
│  ├─ debug/debug_flags.dart      # fail-once switches
│  ├─ network/internet_checker.dart
│  └─ theme/                      # theme mode controller + settings sheet
└─ features/notices/
   ├─ domain/                     # plain Dart: no Flutter, Riverpod or Dio
   │  ├─ entities/                # Notice, NoticeFeed, LocalizedText
   │  ├─ failures/                # NoticeFailure
   │  ├─ repositories/            # NoticeRepository (interface)
   │  └─ usecases/                # GetNotices, MarkNoticeRead, MarkNoticeUnread, MarkAllNoticesRead
   ├─ data/
   │  ├─ datasources/             # remote (Dio), local (shared_preferences), mock/
   │  ├─ models/                  # JSON DTOs + mapping to entities
   │  ├─ repositories/            # NoticeRepositoryImpl
   │  └─ notice_data_providers.dart
   └─ presentation/
      ├─ providers/               # repository port + use-case providers
      ├─ controllers/             # NoticesController, filters, unread count
      ├─ screens/                 # NoticesScreen
      ├─ widgets/                 # card, chips, skeleton, state views, debug sheet
      └─ utils/                   # time and number formatting
```

### Clean architecture rules

Dependencies point inwards: `presentation → domain ← data`.

- **Domain** knows nothing else. It defines entities, the repository
  interface and one use case per action.
- **Data** implements the interface and turns every Dio error into a
  `NoticeFailure`.
- **Presentation** calls use cases only. `noticeRepositoryProvider` is a *port*
  that throws until `main.dart` (the composition root) overrides it with the
  data implementation. Tests override it with a fake.
- No screen or widget imports `data/`.

### Design system (token-based, 3 tiers)

| Tier | Where | Example | Who may use it |
|---|---|---|---|
| 1. Primitive tokens | `core/design_system/tokens/` | `ColorTokens.cyan600`, `SpaceTokens.space16` | Only the theme layer |
| 2. Semantic roles | `core/design_system/theme/` | `colors.brandSubtle`, `textStyles.cardTitleUnread`, `sizes.iconTile`, `motion.fast` | Widgets |
| 3. Components | `features/*/presentation/widgets/` | `NoticeCard` | — |

- Widgets import only `design_system.dart`, which does not export the tokens.
  They read `context.colors`, `context.textStyles`, `context.spacing`,
  `context.radius`, `context.sizes`, `context.motion` and `context.opacity`.
- Widgets contain no hex colours, `Colors.*`, `ColorScheme` lookups, font
  weights, durations or magic numbers.
- Material's `ColorScheme` is filled from the same semantic roles, so built-in
  widgets (chips, buttons, snackbars, switches) match ours.
- **Fonts:** Inter for English with Hind Siliguri as the Bangla fallback. Both
  are bundled in `assets/fonts/` with their OFL licences, so the app works
  offline and needs no font package.
- **To retheme:** change a primitive token (affects every role that uses it), or
  point a role at a different token in `app_colors.dart` (affects one meaning).

## Key decisions

- **The mock API is a Dio adapter** (`MockNoticeAdapter`). The app calls Dio
  as it would call a real server, so swapping in a real API only means removing
  the adapter. It answers the four calls from the brief plus
  `POST /notices/{id}/unread` for swipe-to-unread, and keeps read flags in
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
- **Swipe to mark read or unread.** The card is wrapped in a `Dismissible` that
  always snaps back; the swipe only triggers the save, the card stays and its
  read state flips. Right swipes only work on unread cards, left swipes only on
  read cards. Success shows Undo (which is the opposite save), failure rolls
  back with Retry — the same controller path as tap and "Mark all read".
- **Read state on the device:** the device stores an explicit override per
  notice it changed (`shared_preferences`), read *or* unread, after a
  successful save. An unread override is needed because the mock server starts
  every launch from the seed file, where some notices are read. On load, the
  device override wins over the server. Writes are queued so two quick saves
  can't overwrite each other.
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
  border, and read cards fade to 85% opacity. Screen readers hear "Unread notice".
- **Theme choice:** a gear button opens a bottom sheet with System / Light /
  Dark. The choice is saved in `shared_preferences` and loaded before the first
  frame, so there is no startup flash; System follows the Android theme and
  Light / Dark override it immediately. See `core/theme/`.
- **Shared control height:** `sizes.controlHeight` is the visible height for
  buttons and chips, with Material padding keeping 48dp touch targets.
- **Language:** a button in the top bar switches between English and Bangla. The
  choice is remembered. Numbers and dates follow the language (৩, সোম).

## Bonus

- Category filter chips: All / Unread / Exams / Classes / General.
- Swipe to mark read or unread with Undo (and Retry on failure).
- Attachment chip when a notice has a link. Tapping copies the link.

## What I cut

- Opening attachment links in a browser: the attachment chip copies the link,
  to avoid adding `url_launcher` for a mock URL.
- Widget tests for the full screen (there are unit tests for the controller
  and the design system, and one widget test for the skeleton).

## With more time

- Work more on UI/UX polish and colour combinations.
- Use better, more distinctive icons.
- Reduce the gap between the header actions (language selector, settings, debug and Mark all read).
- Opening links in a browser.
- Golden tests for the light and dark themes in both languages.
- A tablet layout with a wider list.
- Check the brand cyan's contrast for small text, and use a darker shade for
  text if needed.
- Real pagination and a real API behind the same repository interface.

## AI usage

How AI was used, prompt by prompt, including what it got wrong:
[AI_PROMPTS.md](AI_PROMPTS.md).

## Deliverables checklist

- [x] At least 3 meaningful commits
- [x] `flutter analyze` clean, `dart format .` applied
- [x] Screenshots of every screen (`docs/screenshots/`) — taken on a Pixel-class
      Android emulator (API 37), not a handset
- [x] Screen recording (`docs/demo.mp4`) — 36 s on the same emulator: list,
      open in place, swipe + Undo, theme sheet (Dark / System), offline error +
      Retry, Bangla, dark
- [x] Screenshots cover every screen and state plus swipe, debug switches and
      the theme selector (`docs/screenshots/theme-selector.png`)
