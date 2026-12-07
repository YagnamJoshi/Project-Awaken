# Architecture — Stage 1

Flutter/Dart modular monolith; app shell -> feature public interfaces -> shared core. Each feature owns its domain, repositories and presentation; no feature imports another feature's implementation. Optional cross-feature domain events are typed and idempotent. Introduce directories as real code arrives. Riverpod for dependency injection/state, GoRouter for navigation, Drift/SQLite for domain persistence in Stage 3. SharedPreferences is only for noncritical device preferences. No mandatory account, server or subscription.

## Data contract (planned, not implemented)
Each specialized table has a stable random UUID, created/updated UTC timestamps, revision metadata and deletion tombstones where synchronized. Dates without times are stored as civil dates; historical partial dates have explicit precision (day/month/year/unknown). Money uses integer minor units and currency code. Migrations are sequential, tested from older schema snapshots; related writes and change-journal entries commit atomically. Attachments live outside the database, addressed by SHA-256 with metadata and reference tracking. No copying live SQLite files. Custom Spaces use typed schemas rather than replacing specialized tables.

## UI
Material 3 seeded colors, reusable spacing/radii/type hierarchy, light/dark/system. Desktop rail at 850 logical pixels, extended at 1100; mobile bottom navigation. Stage 2 adds Dashboard/Daily/Spaces modes, tabs, module registry, quick add, search, onboarding and keyboard navigation. Respect text scaling and reduced motion; scroll only when needed. No placeholder controls. Shared chart and media primitives will be added when real modules need them.

## Delivery
Stage 1: runnable foundation. Stage 2: complete shell. Stage 3: database, sync, backup. All subsequent modules follow master roadmap. Gate every stage with tests and real-device checks. GitHub Actions builds both platforms; commit pubspec.lock for reproducibility. Use synthetic fixtures only.
