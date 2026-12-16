# AI usage log

Two tools, one repo. Claude Code drafted the app from the brief. OpenCode
(no Flutter on the machine at first) installed the SDK, fixed what broke, and
ran the app on a device. I reviewed every change and ran the checks myself.

Each entry lists the prompt as I sent it, what came back, and what I decided.
Prompts 1–3 are the whole Claude Code session. Prompts 4–6 are the later
OpenCode session, where most of the verification happened.

## Claude Code: design and first draft

### 1. Analyse the brief

> (Attached: Assessment Brief.pdf)
> can you analyze this properly? and give me short feedback

Back: what the brief tests, gaps in it (5 s vs 0.5 s delay, 5 of 12 notices
given, time-only `published_at`, "turn off the internet" against a local mock,
no unread badge in the wireframes), edge cases, and a priority order.

My call: took the gaps in writing before coding. The loading delay stays a
single constant so it is easy to change.

### 2. Plan the structure

> yes please

Back: feature folders (`data` / `domain` / `presentation`), the repository
interface, a controller with optimistic update and rollback, and derived
`unreadCount` / `visibleNotices` providers.

My call: accepted, and added one rule to review against: presentation never
imports `data/`, so a real API can replace the mock without touching the UI.

### 3. Build it

> yes go

Back: source, mock data (12 notices, EN + BN), translations, theme, tests and
the README. Flutter was not installed, so the agent wrote code without running
anything.

My call: nothing counted as done until it ran. That is what the next section
is for.

## OpenCode: install, run, fix

### 4. Get it to run

> how do i run the app on emulator?

Back: launched the Android emulator, built the debug APK, and found a real
gap: the app had no `INTERNET` permission, so every request would fail on a
device even though the code was correct.

My call: added the permission and the "Notice 101" label to the manifest.
Debug APK only; no release build for an assessment.

### 5. Fix what the device exposed

> it is not running the app

Back: the screen showed stale data where it should show the skeleton. Cause:
Riverpod keeps the previous value through `AsyncLoading`, so the debug reload
never cleared the list. The agent first "fixed" it with `invalidateSelf`,
which keeps that value, so the bug survived one attempt. The working fix
loads by hand and hides the list behind a `hardReloading` flag.

My call: kept the fix and the reasoning comment in `notices_controller.dart`.
I re-ran the debug sheet on the emulator to confirm the skeleton actually
appears before trusting it.

### 6. Package the deliverables

> 1 & 2

Back: committed the fix, copied 9 screenshots into `docs/screenshots/`.

> go with the record

Back: a scripted 34 s `adb screenrecord` run: list, open in place, filter,
offline error and Retry, Bangla, dark mode. Saved as `docs/demo.mp4`.

My call: emulator only, no phone was attached. The README says so instead of
implying a handset.

## What the AI got wrong

1. **A "fix" that was not one.** `invalidateSelf` kept the old value, so the
   skeleton never showed. Verified on the device, not by reading the diff.
2. **Trusting the mock's fail switch.** A failed reload still showed the old
   list, because `AsyncError` carries the previous value by design (a refresh
   keeps data and explains itself). That is right for pull-to-refresh, but it
   meant the error screen could only be proven with real airplane mode.
3. **Suppressing a warning.** Flutter 3.50 deprecates `flutter/material.dart`
   for an unpublished package. I suppressed `deprecated_member_use` with a
   comment rather than migrate the whole app to something not on pub.dev yet.

## Checks I ran myself

- `flutter analyze` clean, `dart format .` applied, 9/9 tests pass.
- Every state on the emulator: skeleton, list, open in place with the badge
  counting down, filters, Bangla, dark, offline error + Retry, save-failure
  rollback + Retry snackbar, mark all read, caught up, empty, and read state
  after a restart.
- 9 screenshots in `docs/screenshots/` and a 34 s recording in `docs/demo.mp4`.
- Commits authored per command, no `Co-Authored-By`, generated code committed
  so a reviewer can clone and run.
