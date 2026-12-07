import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/productivity/productivity_calculations.dart';
import '../../core/productivity/productivity_repository.dart';
import '../../core/scheduling/date_utils.dart';

class GoalRepository {
  GoalRepository(this.repository);

  final ProductivityRepository repository;

  Future<void> createGoal({
    required String title,
    required String period,
    required double target,
    required String unit,
    String category = 'General',
    String description = '',
    String trackingType = 'numeric',
    DateTime? date,
    DateTime? customEnd,
  }) async {
    final range = ProductivityCalculations.goalPeriod(
      period,
      date ?? DateTime.now(),
    );

    final end = period == 'custom' ? customEnd : range.end;

    await repository.save(
      module: 'goals',
      entity: 'goal',
      data: {
        'title': title,
        'description': description,
        'category': category,
        'period': period,
        'trackingType': trackingType,
        'unit': unit,
        'target': target,
        'startDate': ScheduleDates.encode(range.start),
        'endDate': end == null ? null : ScheduleDates.encode(end),
        'status': 'active',
        'linkedTaskId': null,
        'previousGoalId': null,
      },
    );
  }

  Future<void> logProgress({
    required GoalDefinition goal,
    required double amount,
    required DateTime date,
    String notes = '',
    String entryType = 'progress',
  }) async {
    await repository.save(
      module: 'goals',
      entity: 'progress',
      data: {
        'goalId': goal.id,
        'date': ScheduleDates.encode(date),
        'amount': amount,
        'entryType': entryType,
        'notes': notes,
      },
    );
  }

  Future<void> addMilestone({
    required GoalDefinition goal,
    required String title,
  }) async {
    await repository.save(
      module: 'goals',
      entity: 'milestone',
      data: {
        'goalId': goal.id,
        'title': title,
        'dueDate': null,
        'completed': false,
      },
    );
  }

  Future<void> toggleMilestone(GoalMilestone milestone) {
    return repository.update(
      module: 'goals',
      entity: 'milestone',
      id: milestone.id,
      revisionId: milestone.revisionId,
      changes: {'completed': !milestone.completed},
    );
  }

  Future<void> setStatus(GoalDefinition goal, String status) {
    return repository.update(
      module: 'goals',
      entity: 'goal',
      id: goal.id,
      revisionId: goal.revisionId,
      changes: {'status': status},
    );
  }

  Future<void> renewAnnual(GoalDefinition goal, int year) async {
    if (goal.period != 'annual') {
      throw ArgumentError('Only annual goals can be renewed');
    }

    await repository.save(
      module: 'goals',
      entity: 'goal',
      data: {
        'title': goal.title,
        'description': goal.description,
        'category': goal.category,
        'period': 'annual',
        'trackingType': goal.trackingType,
        'unit': goal.unit,
        'target': goal.target,
        'startDate': '$year-01-01',
        'endDate': '$year-12-31',
        'status': 'active',
        'linkedTaskId': goal.linkedTaskId,
        'previousGoalId': goal.id,
      },
    );
  }

  static double progress(
    GoalDefinition goal,
    List<GoalProgressEntry> entries,
    List<GoalMilestone> milestones,
  ) {
    if (goal.trackingType == 'milestone') {
      return milestones
          .where((m) => m.goalId == goal.id && m.completed)
          .length
          .toDouble();
    }

    return entries
        .where(
          (e) =>
              e.goalId == goal.id &&
              e.entryType == 'progress' &&
              e.date.compareTo(goal.startDate) >= 0 &&
              (goal.endDate == null || e.date.compareTo(goal.endDate!) <= 0),
        )
        .fold<double>(0, (total, item) => total + item.amount);
  }
}

final goalRepositoryProvider = Provider<GoalRepository>((ref) {
  return GoalRepository(ref.watch(productivityRepositoryProvider));
});
