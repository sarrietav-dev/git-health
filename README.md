# git-health

A single command that gives you a diagnostic picture of any codebase before you open a single file.

```
git health
```

```
=== CHURN HOTSPOTS (most-changed files, last year) ===
     54 app/Http/Controllers/StatementOfWorkController.php
     48 resources/js/pages/statements-of-work/show.tsx
     45 resources/js/pages/contracts/show.tsx
    ...

=== BUS FACTOR (contributors by commit count) ===
   547  Sebastian Arrieta
    24  dependabot[bot]
     2  copilot-swe-agent[bot]

=== ACTIVE CONTRIBUTORS (last 6 months) ===
   547  Sebastian Arrieta
    24  dependabot[bot]

=== BUG CLUSTERS (files in fix/bug commits) ===
     20 app/Http/Controllers/StatementOfWorkController.php
     16 resources/js/pages/statements-of-work/show.tsx
    ...

=== VELOCITY (commits per month) ===
    126 2026-01
    448 2026-02
     93 2026-03

=== CRISIS PATTERNS (reverts/hotfixes, last year) ===
9ab7456 Revert "feat: improve contract document handling and preview"
eb64ab6 Revert "feat: add Railway configuration files for each service"
```

## What it tells you

| Section | What to look for |
|---|---|
| **Churn hotspots** | Files changed most in the last year — the ones people warn you about |
| **Bus factor** | If one person is >60% of commits and they left, that's a crisis |
| **Active contributors** | Cross-reference with all-time to spot departed key authors |
| **Bug clusters** | Files that appear in both this list and churn hotspots are your highest risk |
| **Velocity** | Drops signal departures; spikes signal crunch; flat is healthy |
| **Crisis patterns** | Revert/hotfix frequency reveals trust in the deploy process |

## Install

| Source | Command |
|---|---|
| curl | `curl -fsSL https://raw.githubusercontent.com/sarrietav-dev/git-health/main/installer.sh \| sudo sh` |
| manual | Clone and run `make install` |

## Usage

Run from the root of any git repository:

```sh
git health
```

No arguments, no flags. Takes a few seconds on large repos.

## Credits

Inspired by [The Git Commands I Run Before Reading Any Code](https://piechowski.io/post/git-commands-before-reading-code/) by Ally Piechowski.
