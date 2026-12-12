# AI usage log

Tool: Claude Code (VS Code extension). Every prompt I sent, in order.
Add new prompts at the bottom as you keep working.

## 1. Analyse the brief

> (Attached: Assessment Brief.pdf)
> can you analyze this properly? and give me short feedback

Result: a summary of what the brief tests, a list of gaps in the brief (5 s vs
0.5 s delay, 5 of 12 notices given, time-only `published_at`, "turn off the
internet" against a local mock, missing unread badge in the wireframes), edge
cases, and a priority order.

## 2. Plan the structure

> yes please

Result: folder layout per feature (`data` / `domain` / `presentation`), the
repository interface, the controller with optimistic update and rollback, and
the derived providers (`unreadCount`, `visibleNotices`).

## 3. Build it

> yes go

Flutter was not installed on the PC, so I chose "write code without running".
Result: all source files, mock data (12 notices, EN + BN), translations,
theme, tests and the README. Code generation, `flutter analyze` and the tests
still have to be run once Flutter is installed (see README).
