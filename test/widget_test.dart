import 'package:project_awaken/core/productivity/productivity_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:project_awaken/app/awaken_app.dart';
import 'package:project_awaken/core/preferences.dart';
import 'package:project_awaken/core/shell_preferences.dart';
import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/features/calendar/calendar_repository.dart';
import 'package:project_awaken/features/planner/planner_repository.dart';

class FakeTheme extends ThemeController {
  @override
  Future<ThemeMode> build() async => ThemeMode.system;

  @override
  Future<void> select(ThemeMode mode) async {
    state = AsyncData(mode);
  }
}

class FakeShell extends ShellController {
  @override
  Future<ShellPreferences> build() async {
    return ShellPreferences(onboarded: true, name: 'Tester');
  }

  @override
  Future<void> persist(ShellPreferences preferences) async {}
}

class FirstLaunchShell extends FakeShell {
  @override
  Future<ShellPreferences> build() async {
    return ShellPreferences();
  }
}

Widget testApplication({bool firstLaunch = false}) {
  return ProviderScope(
    overrides: [
      themeProvider.overrideWith(FakeTheme.new),

      shellPreferencesProvider.overrideWith(
        firstLaunch ? FirstLaunchShell.new : FakeShell.new,
      ),

      habitsProvider.overrideWith((ref) => Stream.value([])),
      habitLogsProvider.overrideWith((ref) => Stream.value([])),
      goalsProvider.overrideWith((ref) => Stream.value([])),
      focusSessionsProvider.overrideWith((ref) => Stream.value([])),
      goalMilestonesProvider.overrideWith((ref) => Stream.value([])),
      goalProgressProvider.overrideWith((ref) => Stream.value([])),
      focusTargetsProvider.overrideWith((ref) => Stream.value([])),

      // Isolate shell tests from SQLite and native storage.
      personalCalendarsProvider.overrideWith(
        (ref) =>
            Stream<List<PersonalCalendar>>.value(const <PersonalCalendar>[]),
      ),

      calendarEventsProvider.overrideWith(
        (ref) => Stream<List<CalendarEvent>>.value(const <CalendarEvent>[]),
      ),

      plannerTasksProvider.overrideWith(
        (ref) => Stream<List<PlannerTask>>.value(const <PlannerTask>[]),
      ),
    ],
    child: const AwakenApp(),
  );
}

void configureScreen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;

  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('Desktop shell and navigation', (tester) async {
    configureScreen(tester, const Size(1280, 800));

    await tester.pumpWidget(testApplication());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);

    expect(find.text('Your favourites'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Appearance'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Android bottom navigation', (tester) async {
    configureScreen(tester, const Size(390, 844));

    await tester.pumpWidget(testApplication());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Spaces'),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Your Spaces'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('First launch onboarding', (tester) async {
    configureScreen(tester, const Size(390, 844));

    await tester.pumpWidget(testApplication(firstLaunch: true));

    await tester.pumpAndSettle();

    expect(find.text('Welcome to AWAKEN.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Alex');

    await tester.ensureVisible(find.text('Enter AWAKEN'));

    await tester.tap(find.text('Enter AWAKEN'));

    await tester.pumpAndSettle();

    expect(find.text('Your favourites'), findsOneWidget);

    expect(find.textContaining('Alex'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Search opens a Space', (tester) async {
    configureScreen(tester, const Size(390, 844));

    await tester.pumpWidget(testApplication());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Search AWAKEN'));

    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Finance');

    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ListTile, 'Finance'));

    await tester.pumpAndSettle();

    expect(find.text('Scheduled for Stage 13'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Theme selection works', (tester) async {
    configureScreen(tester, const Size(1280, 800));

    await tester.pumpWidget(testApplication());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));

    await tester.pumpAndSettle();

    await tester.tap(find.text('Dark'));

    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    expect(app.themeMode, ThemeMode.dark);
    expect(tester.takeException(), isNull);
  });
}
