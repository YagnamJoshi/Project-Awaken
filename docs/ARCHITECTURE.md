# Architecture â€” Stage 1

Flutter/Dart modular monolith; app shell -> feature public interfaces -> shared core. Each feature owns its domain, repositories and presentation; no feature imports another feature's implementation. Optional cross-feature domain events are typed and idempotent. Introduce directories as real code arrives. Riverpod for dependency injection/state, GoRouter for navigation, Drift/SQLite for domain persistence in Stage 3. SharedPreferences is only for noncritical device preferences. No mandatory account, server or subscription.

## Data contract (planned, not implemented)
Each specialized table has a stable random UUID, created/updated UTC timestamps, revision metadata and deletion tombstones where synchronized. Dates without times are stored as civil dates; historical partial dates have explicit precision (day/month/year/unknown). Money uses integer minor units and currency code. Migrations are sequential, tested from older schema snapshots; related writes and change-journal entries commit atomically. Attachments live outside the database, addressed by SHA-256 with metadata and reference tracking. No copying live SQLite files. Custom Spaces use typed schemas rather than replacing specialized tables.

## UI
Material 3 seeded colors, reusable spacing/radii/type hierarchy, light/dark/system. Desktop rail at 850 logical pixels, extended at 1100; mobile bottom navigation. Stage 2 adds Dashboard/Daily/Spaces modes, tabs, module registry, quick add, search, onboarding and keyboard navigation. Respect text scaling and reduced motion; scroll only when needed. No placeholder controls. Shared chart and media primitives will be added when real modules need them.

## Delivery
Stage 1: runnable foundation. Stage 2: complete shell. Stage 3: database, sync, backup. All subsequent modules follow master roadmap. Gate every stage with tests and real-device checks. GitHub Actions builds both platforms; commit pubspec.lock for reproducibility. Use synthetic fixtures only.

## Application Shell — Stage 2

The application shell provides:

- Responsive Windows and Android navigation.
- First-launch local onboarding.
- Persistent profile and appearance preferences.
- Dashboard, Daily and Spaces homepage modes.
- Central module registry.
- Module visibility and favourite management.
- Searchable Spaces and category filtering.
- Global destination search.
- Keyboard navigation.
- Extensible Quick Add action registry.
- Reduced-motion route transitions.

Preferences are stored locally using SharedPreferencesAsync.

Feature modules remain independent of the application shell.
Disabling a module must never delete its records.

Unavailable modules are explicitly identified as planned.
Quick Add actions are exposed only when implemented.

SQLite persistence, record synchronization and encrypted
backup functionality are scheduled for Stage 3.


## Planner and Calendar — Stage 4

Database schema version: 2

New specialized tables:
- PlannerTasks
- PersonalCalendars
- CalendarEvents

Planner functionality:
- Persistent task creation, editing and deletion
- Priorities, categories, notes and tags
- Due and scheduled dates
- Checklists
- Estimated and actual durations
- Basic recurring tasks
- Today, Inbox, Upcoming and All views
- Status board
- Completed and archived history
- Basic analytics

Calendar functionality:
- Multiple personal calendars
- Calendar colours
- Timed and all-day events
- Basic recurrence
- Day, week and month views
- Optional Planner task overlay

Shared infrastructure:
- Transactional journal projections
- Quick Add actions
- Reactive Daily homepage
- Journal-based record recovery

Outstanding:
- Native notifications and reminders
- Advanced recurrence and occurrence exceptions
- ICS import/export
- Optional Google Calendar integration
- Live device synchronization
- Complete attachment backup
- Migration fixture testing
- Advanced dashboard customization


## Habits, Goals and Focus â€” Stage 5

Database schema version: 3.

New specialized tables:
- HabitDefinitions
- HabitLogs
- GoalDefinitions
- GoalMilestones
- GoalProgressEntries
- FocusSessions
- FocusTargets

All productivity records use the existing revision journal and
transactional projections.

Habits:
- Boolean, numeric, duration and quantity tracking.
- Daily and selected-weekday schedules.
- Historical logging.
- Completion, skipped, missed and excused states.
- Routine grouping.
- Streak calculations and recent heatmaps.
- Archiving without deleting history.

Goals:
- Daily, weekly, monthly, quarterly, annual and lifetime periods.
- Custom date ranges.
- Numerical progress and milestone records.
- Progress history and reviews.
- Explicit annual renewal.
- Historical goal retention.

Focus:
- Pomodoro, short break, long break and stopwatch.
- Persisted timer state.
- Pause, resume, completion and cancellation.
- Timestamp-based session recovery.
- Distraction records.
- Daily, weekly and lifetime statistics.

Outstanding:
- Weekly quota-based habits.
- Advanced habit analytics and editing.
- Automatic annual goal renewal.
- Cross-module progress aggregation and link editors.
- Background notifications.
- Migration fixture tests and physical-device verification.

