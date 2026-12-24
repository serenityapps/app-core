# Working on this repo (humans and AI agents)

This is serenity_core, shared by every app in the serenityapps org: free, open source (Apache 2.0), ad-free,
tracking-free, account-free utility apps.

## Non-negotiable rules
- No analytics, ads, crash reporting, or any SDK that collects data. No network calls.
- No Material or Cupertino imports. UI comes from serenity_ui only.
- The support notice must stay one-time, non-blocking, with three equal choices. No reminders, no nagging.
- Components take user-facing text as parameters. Never hard-code strings.
- Every interactive widget has a semantic label; a11y guideline tests must pass.
- Every change ships with tests. Logic coverage stays at 90% or more.
- Every component: semantic label, 48 px minimum target, contrast test for any new color role, 200% text test.
- Breaking API changes bump the minor version (0.x) and get a CHANGELOG entry.
- `flutter analyze` with zero warnings and `dart format` clean before a PR.
- Conventional Commits. Small PRs. One plan item per PR.

## How work is organized
- `docs/plans/`: one file per release with a checklist. Pick the next unchecked item.
- `docs/STATUS.md`: where the last session stopped and what is next. Update it at the end of every session.
- `docs/decisions/`: ADRs for any non-obvious choice.

## When you need the maintainer
Open an issue labeled `needs-vitor` and move on to an item that does not depend on it.
