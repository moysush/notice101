# Notice 101: progress and handoff

Last updated: 2026-12-12. Read this first when starting a new session.
The full brief is in [Assessment Brief.pdf](Assessment%20Brief.pdf). How to run, key
decisions and cuts are in [README.md](README.md).

## Where things stand

The project builds, analyzes clean and passes all 9 tests.
Verified on the Android emulator (`Small_Phone`, Android 16 KB page size, API 37)
with Flutter 3.50.3 / Dart 3.14.3:

- loading skeleton, list, open-in-place + badge countdown
- Bangla + dark mode
- error state on a real offline start, Retry recovers
- save failure: rollback, card stays open, Retry snackbar; retry succeeds
- mark all read, "You're all caught up", empty state
- read state survives an app restart

One fix was needed after the first run: "Reload now" in the debug sheet
silently did nothing, because `invalidateSelf` kept the previous value and the
screen shows data whenever it has some. `reloadFromScratch` now invalidates
first and then clears the state, so the skeleton is visible again.

### Commits (branch `main`, nothing pushed, no remote)

```
f266b94  refactor: apply clean architecture and token-based design system
0c69413  docs: add the assessment brief
74d9200  test, docs: add controller tests, README and AI prompt log
0f7a0a7  feat(notices): build notice list with optimistic mark-as-read
d4c065c  feat(notices): add domain models, repository and mock API
34a590e  chore: set up project, theme, routing and localization
```

Uncommitted: `android/`, `ios/`, `.metadata`, generated `*.g.dart` /
`*.freezed.dart`, `pubspec.lock`, and the verification edits above.

## Done

**Must have**
- [x] Repository + Dio mock adapter, 5 s load delay
- [x] All / Unread filter chips, unread count badge, pull to refresh
- [x] Tap opens a notice in place and marks it read at once (badge counts down)
- [x] Mark all read
- [x] Failed save rolls back and shows a Retry snackbar, no raw error
- [x] Double taps blocked
- [x] Read state saved on the device (shared_preferences)

**States**
- [x] Loading skeleton, empty, error + Retry, "You're all caught up"

**Stack and rules**
- [x] Riverpod codegen, freezed, go_router, dio
- [x] `features/notices/{data,domain,presentation}`; screens never import data
- [x] English + Bangla (easy_localization), no hard-coded user text
- [x] Theme colours and spacing, light and dark mode
- [x] Clean architecture: pure-Dart domain with use cases; data implements
      the repository; presentation calls use cases; `main.dart` wires them
- [x] Token-based design system: primitive tokens → semantic roles →
      widgets (widgets never use raw values; see README)
- [x] Unread shown without colour alone ("New" label, bold, read fades)

**Data and debug**
- [x] 12 mock notices in EN + BN
- [x] Debug sheet (bug icon, debug builds): fail next load/save once,
      return no notices, Reload now
- [x] Real internet check, so airplane mode shows the error state

**Bonus**
- [x] Category filter chips
- [x] Attachment chip when a notice has a link (tap copies the link)
- [ ] Swipe to mark read/unread with undo (cut on purpose)

**Deliverables**
- [x] README (run, decisions, cuts, more time)
- [x] AI prompt log ([AI_PROMPTS.md](AI_PROMPTS.md)), needs updating (see below)
- [x] At least 3 meaningful commits
- [x] 9 tests written (4 controller, 1 skeleton widget, 4 design system)

## To do

1. ~~Install Flutter, generate, analyze, test~~ — done.
2. ~~INTERNET permission~~ — done in the main manifest.
3. **Screenshots** of every screen on one phone → `docs/screenshots/`.
   Emulator shots exist in `/tmp/opencode/shots/` but the brief asks for a phone.
4. **30-second screen recording.** Use the README's "Seeing every state" table
   as the script.
5. **Commit** generated files (`*.g.dart`, `*.freezed.dart`), `android/`,
   `ios/`, `pubspec.lock` and `.metadata`, so a reviewer can clone and run.
6. **Update [AI_PROMPTS.md](AI_PROMPTS.md):** it lists only prompts 1–3.
7. **Tick the checklist** at the bottom of the README.
8. **Push to GitHub.** Decide public or private first: the brief PDF is in the
   repo and the assessment may not want it public.

## Rules for working on this repo

- **Commits:** author `Sushmoy <is.sushmoy@gmail.com>`, set per command:
  `git -c user.name=Sushmoy -c user.email=is.sushmoy@gmail.com commit ...`
  Never change global git config. **No `Co-Authored-By` line.**
- Commit, push or rewrite history only when asked.
- Keep the brief's rule in mind: finish the core well before any bonus.
- **Architecture:** domain stays plain Dart (only `freezed_annotation`).
  Presentation never imports `data/`. New actions get a use case.
- **Design system:** widgets import only `core/design_system/design_system.dart`
  and use `context.colors / textStyles / spacing / radius / sizes / motion /
  opacity`. No hex colours, `Colors.*`, `ColorScheme`, font weights, durations
  or magic numbers in widgets. A new value goes in as a primitive token
  first, then as a semantic role.

## Where things live

| What | File |
|---|---|
| Mock API (routes, delay, debug failures, empty-state comment) | `lib/features/notices/data/datasources/mock/mock_notice_adapter.dart` |
| Use cases | `lib/features/notices/domain/usecases/` |
| Repository interface / implementation | `domain/repositories/notice_repository.dart` / `data/repositories/notice_repository_impl.dart` |
| Repository port + use-case providers | `lib/features/notices/presentation/providers/notice_providers.dart` |
| Optimistic update, rollback, double-tap guard | `lib/features/notices/presentation/controllers/notices_controller.dart` |
| Filters, open card, unread count, visible list | `lib/features/notices/presentation/controllers/notices_view_providers.dart` |
| Screen, snackbars, refresh | `lib/features/notices/presentation/screens/notices_screen.dart` |
| Notice card ("New" label, expand, attachment chip) | `lib/features/notices/presentation/widgets/notice_card.dart` |
| Debug switches | `lib/core/debug/debug_flags.dart`, `.../widgets/debug_sheet.dart` |
| Primitive tokens (raw palette, sizes, motion) | `lib/core/design_system/tokens/` |
| Semantic roles + ThemeData | `lib/core/design_system/theme/` |
| Composition root (data → presentation wiring) | `lib/main.dart` (provider override) |
| Mock data | `assets/mock/notices.json` (`server_time` fixed at 2026-12-12 12:00) |
| Translations | `assets/translations/en.json`, `bn.json` |

## Prompt to start the next session

> Read PROGRESS.md and README.md in this folder. Flutter 3.50.3 is at
> `~/flutter/bin`. The app builds, analyzes clean and the tests pass. Continue
> with the to-do list: screenshots, recording, commit the generated files.
