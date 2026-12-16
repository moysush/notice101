# AI Usage Log

## Overview

I used two AI coding tools during this project:

- **Claude Code:** Analysed the assessment, helped plan the architecture, and generated the initial implementation.
- **OpenCode:** Helped set up Flutter, run the application, fix issues, and prepare the screenshots and demo recording.

I reviewed the generated code and tested the application myself. Below is a summary of the prompts I used and how AI assisted with the development.

## 1. Claude Code

### Prompt 1: Analyse the assessment

**Prompt:**
> (Attached: Assessment Brief.pdf)
>
> Can you analyze this document properly? And give me a short feedback.

**Result:**

Claude Code identified the main requirements, potential ambiguities, edge cases, and implementation priorities. It also pointed out inconsistencies in the brief, such as the loading delay and the number of provided mock notices.

**My decision:**

I used the analysis to understand the requirements and plan the implementation before starting development.

### Prompt 2: Plan the architecture

**Prompt:**
> Yes please.

**Result:**

Claude Code suggested a feature-based structure with `data`, `domain`, and `presentation` layers. It also proposed using a repository, Riverpod providers, and a controller for optimistic updates and rollback.

**My decision:**

I followed the proposed structure and made sure the presentation layer did not directly depend on the data layer.

### Prompt 3: Initial implementation

**Prompt:**
> Yes go.

**Result:**

Claude Code generated the initial project, including the notice UI, mock data, localization, theme, state management, tests, and README.

Flutter was not installed at the time, so the generated code had not been tested on an emulator.

**My decision:**

I moved on to setting up Flutter and running the application before considering the implementation complete.

## 2. OpenCode

### Prompt 4: Run the application

**Prompt:**
> How do I run the app on emulator?

**Result:**

OpenCode helped install Flutter, configure the environment, launch the Android emulator, and build the application.

During this process, it also identified a missing `INTERNET` permission in the Android manifest.

**My decision:**

I added the missing permission and the application label to the manifest.

### Prompt 5: Fix the loading issue

**Prompt:**
> It is not running the app.

**Result:**

While testing on the emulator, I noticed that previously loaded notices remained visible instead of skeleton placeholders.

OpenCode investigated the issue. Its first suggested fix using `invalidateSelf` did not solve the problem. A subsequent fix introduced a `hardReloading` flag to handle full reloads correctly.

**My decision:**

I kept the revised solution and tested it again on the emulator to confirm that the skeleton loading state appeared correctly.

### Prompt 6: Prepare the deliverables

**Prompt:**
> 1 & 2

**Result:**

OpenCode committed the latest changes and prepared nine screenshots in `docs/screenshots/` by running the app in the emulator (later expanded in Prompt 13).

### Prompt 7: Record a demo

**Prompt:**
> Go with the recording.

**Result:**

OpenCode used ADB to record a 34-second demonstration covering the main application features, including notice interactions, filtering, error handling, localization, and dark mode.

The recording was saved as `docs/demo.mp4` (later refreshed in Prompt 13).

**My decision:**

I used the emulator for the recording.

### Prompt 8: Add swipe with undo

**Prompt:**
> Lets build swipe to mark read or unread with undo too.

**Result:**

OpenCode added a `Dismissible` around each notice card. Swiping an unread card
right marks it read, and swiping a read card left marks it unread. The card
snaps back and only its read state changes. A snackbar offers Undo, and a
failed save rolls back with Retry. This added a `markUnread` path through the
repository, use case, mock API route and controller, plus two controller tests.

**My decision:**

While testing on the emulator, I noticed that marking a notice unread survived
the session but not an app restart: the mock server reloads the seed file,
where that notice is read, and local storage only remembered read IDs. I
changed local storage to save explicit read and unread overrides so both
directions persist.

### Prompt 9: Polish the UI

**Prompt:**

> Polish the existing Notice 101 UI without changing its overall design or functionality. Keep the minimal design and deep teal dark theme. Use consistent category-specific icons with softly tinted backgrounds, Hind Siliguri for Bangla and Inter for English, refine notice card spacing and borders, improve filter chip padding, make the snackbar theme-aware with a cyan Retry action in dark mode, and keep unread prominent while read notices stay readable. Check both themes, run analyze and tests.

**Result:**

OpenCode bundled Inter and Hind Siliguri in `assets/fonts/` and set them as the
theme font and Bangla fallback. Replaced the outlined category icons with
filled rounded ones inside the same soft tinted tiles. Refined card spacing,
border width, chip padding and badge alignment. Added snackbar background and
text roles to the theme so snackbars stay dark with a cyan action in both
themes. Raised read-card opacity from 0.6 to 0.85 so read notices still fade
back without losing contrast.

**My decision:**

I checked both themes and both languages on the emulator. I kept the same
colours, card shape and screen layout, and added two small theme tests
(fonts and snackbar roles), bringing the suite to 13 tests.

### Prompt 10: Button heights

**Prompt:**

> Also the buttons aren't using the same heights, is that intended?

**Result:**

OpenCode added one `controlHeight` design token and wired button and chip
themes to it, keeping 48dp padded touch targets. Filled buttons, text buttons
and both chip types now share the same visual height.

**My decision:**

I checked the top bar, filter chips, Retry and attachment chip on the emulator
in light and dark mode.

### Prompt 11: Theme selector

**Prompt:**

> Add a lightweight theme selector to the existing Settings (gear) button. Show a bottom sheet with System (default), Light and Dark. System follows the Android device theme, Light and Dark override it, persist the choice with the existing local storage approach, apply changes immediately, and keep the sheet consistent in both themes.

**Result:**

OpenCode added a gear button in the top bar that opens a Theme bottom sheet
with three radio options. `ThemeModeController` (Riverpod codegen) saves the
choice with `SharedPreferencesAsync`, and `main` loads it before the first
frame so the saved theme does not flash. Bottom sheets use the theme surface
instead of the default grey. Added two tests for storage parsing and immediate
mode changes, bringing the suite to 15 tests.

**My decision:**

I verified System follows Android night mode, Light and Dark override it
immediately, the choice survives a force-stop restart, and the sheet matches
the deep teal dark theme and Bangla layout on the emulator.

### Prompt 12: Snackbar timings and README notes

**Prompt:**

> Successfully marked as read: disappear after 3–4 seconds. Save failed (with Retry): stay for 5–6 seconds so users have time to tap Retry. Other temporary feedback: 3–4 seconds. Also add UI/UX polish, colour, icon and header-spacing wishes to the README's "With more time" section.

**Result:**

OpenCode added snackbar duration roles to the design system (4 s for brief feedback and Undo, 6 s for Retry) and applied them to refresh errors, link copied, swipe/undo and all rollback snackbars. Flutter 3.50 keeps snackbars with an action on screen by default (`persist`), so we set `persist: false` to make the timers work. Bangla theme names changed to সিস্টেম / আলো / অন্ধকার, and the README "With more time" list now mentions UI/UX polish, colour combinations, better icons and tighter header action spacing.

**My decision:**

I kept Retry visible longer because it needs a tap, while success and info messages stay short.

### Prompt 13: Final screenshots and recording

**Prompt:**

> Take the new screenshots and video recording now.

**Result:**

OpenCode rebuilt the app and recaptured all screenshots on the emulator,
including `theme-selector.png`, then recorded a new 36-second demo showing
notice open, swipe + Undo, the theme sheet, offline error + Retry, Bangla and
dark mode. The capture also caught that action snackbars stayed on screen
until tapped; fixed with `persist: false`.

**My decision:**

The screenshots and recording are from the current build on the same emulator,
not a handset.

## 3. Issues Encountered

A few things required additional investigation during development:

- **Loading state:** The first suggested fix did not remove previously loaded data. I kept the revised solution after testing it on the emulator.
- **Error handling:** A failed reload could retain old data. I tested the error screen separately using the emulator's offline mode.
- **Flutter deprecation warning:** A warning appeared during development. I kept a local suppression with an explanatory comment rather than migrating to an unpublished package.

These issues reminded me to verify AI-generated solutions instead of assuming they work.

## 4. Final Verification

I ran the following checks before preparing the project:

- `flutter analyze` — clean.
- `dart format .` — applied.
- Automated tests — 15/15 passing.
- Verified loading, empty, and error states.
- Tested notice expansion and optimistic mark-as-read.
- Tested swipe to mark read and unread, with Undo and Retry.
- Tested unread count and filtering.
- Tested mark all as read and failed-save rollback.
- Tested Retry, English and Bangla, and light and dark themes.
- Verified read/unread and theme persistence after restarting the application.
- Tested the System / Light / Dark theme selector and both bottom sheets.

The project also includes eleven screenshots and a 36-second emulator recording.

## 5. Reflection

AI helped me speed up the initial implementation and resolve several development issues. However, not every suggested solution worked on the first attempt.

Testing on the emulator helped me identify problems that were not obvious from the generated code alone.

The experience reinforced the importance of understanding the code, reviewing AI suggestions, and verifying functionality before considering a task complete.