import 'package:flutter/material.dart';

enum SpaceGroup {
  productivity,
  education,
  wellness,
  entertainment,
  personal,
  lifestyle,
}

extension SpaceGroupLabel on SpaceGroup {
  String get label => switch (this) {
    SpaceGroup.productivity => 'Productivity',
    SpaceGroup.education => 'Education & Career',
    SpaceGroup.wellness => 'Health & Wellness',
    SpaceGroup.entertainment => 'Entertainment',
    SpaceGroup.personal => 'Personal Life',
    SpaceGroup.lifestyle => 'Lifestyle',
  };
}

class SpaceDefinition {
  const SpaceDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.group,
    required this.stage,
    this.available = false,
  });

  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final SpaceGroup group;
  final int stage;

  /// Availability is independent of the user's enabled preference.
  final bool available;
}

abstract final class ModuleRegistry {
  static const spaces = <SpaceDefinition>[
    SpaceDefinition(
      id: 'planner',
      name: 'Planner',
      description: 'Tasks, schedules and personal planning.',
      icon: Icons.task_alt_rounded,
      color: Color(0xFF818CF8),
      group: SpaceGroup.productivity,
      stage: 4,
      available: true,
    ),
    SpaceDefinition(
      id: 'calendar',
      name: 'Calendar',
      description: 'Events, appointments and schedules.',
      icon: Icons.calendar_month_rounded,
      color: Color(0xFF60A5FA),
      group: SpaceGroup.productivity,
      stage: 4,
      available: true,
    ),
    SpaceDefinition(
      id: 'habits',
      name: 'Habits',
      description: 'Habits, routines and consistency.',
      icon: Icons.repeat_rounded,
      color: Color(0xFF34D399),
      group: SpaceGroup.productivity,
      stage: 5,
      available: true,
    ),
    SpaceDefinition(
      id: 'goals',
      name: 'Goals',
      description: 'Milestones and lifetime ambitions.',
      icon: Icons.flag_rounded,
      color: Color(0xFFFBBF24),
      group: SpaceGroup.productivity,
      stage: 5,
      available: true,
    ),
    SpaceDefinition(
      id: 'focus',
      name: 'Focus',
      description: 'Timers and focused work sessions.',
      icon: Icons.timer_rounded,
      color: Color(0xFF2DD4BF),
      group: SpaceGroup.productivity,
      stage: 5,
      available: true,
    ),
    SpaceDefinition(
      id: 'academics',
      name: 'Academics',
      description: 'Subjects, attendance, exams and grades.',
      icon: Icons.school_rounded,
      color: Color(0xFF60A5FA),
      group: SpaceGroup.education,
      stage: 6,
      available: true,
    ),
    SpaceDefinition(
      id: 'career',
      name: 'Career',
      description: 'DSA, applications and interview preparation.',
      icon: Icons.work_outline_rounded,
      color: Color(0xFF22D3EE),
      group: SpaceGroup.education,
      stage: 7,
      available: true,
    ),
    SpaceDefinition(
      id: 'projects',
      name: 'Projects',
      description: 'Development projects and milestones.',
      icon: Icons.code_rounded,
      color: Color(0xFFA78BFA),
      group: SpaceGroup.education,
      stage: 7,
      available: true,
    ),
    SpaceDefinition(
      id: 'research',
      name: 'Research',
      description: 'Papers, experiments and publications.',
      icon: Icons.science_rounded,
      color: Color(0xFFC084FC),
      group: SpaceGroup.education,
      stage: 7,
      available: true,
    ),
    SpaceDefinition(
      id: 'fitness',
      name: 'Fitness',
      description: 'Workouts, routines and strength progression.',
      icon: Icons.fitness_center_rounded,
      color: Color(0xFF34D399),
      group: SpaceGroup.wellness,
      stage: 8,
    ),
    SpaceDefinition(
      id: 'health',
      name: 'Health',
      description: 'Sleep, measurements and wellness.',
      icon: Icons.favorite_outline_rounded,
      color: Color(0xFFFB7185),
      group: SpaceGroup.wellness,
      stage: 9,
    ),
    SpaceDefinition(
      id: 'nutrition',
      name: 'Nutrition',
      description: 'Food, protein and hydration.',
      icon: Icons.restaurant_rounded,
      color: Color(0xFF84CC16),
      group: SpaceGroup.wellness,
      stage: 9,
    ),
    SpaceDefinition(
      id: 'gaming',
      name: 'Gaming',
      description: 'Game libraries, backlog and playthroughs.',
      icon: Icons.sports_esports_rounded,
      color: Color(0xFFA78BFA),
      group: SpaceGroup.entertainment,
      stage: 10,
    ),
    SpaceDefinition(
      id: 'movies_tv',
      name: 'Movies & TV',
      description: 'Movies, series and viewing history.',
      icon: Icons.movie_outlined,
      color: Color(0xFFFB923C),
      group: SpaceGroup.entertainment,
      stage: 11,
    ),
    SpaceDefinition(
      id: 'anime_manga',
      name: 'Anime & Manga',
      description: 'Anime, manga and collection progress.',
      icon: Icons.auto_stories_rounded,
      color: Color(0xFFF472B6),
      group: SpaceGroup.entertainment,
      stage: 11,
    ),
    SpaceDefinition(
      id: 'books',
      name: 'Books',
      description: 'Reading progress and book collections.',
      icon: Icons.menu_book_rounded,
      color: Color(0xFFFBBF24),
      group: SpaceGroup.entertainment,
      stage: 12,
    ),
    SpaceDefinition(
      id: 'knowledge',
      name: 'Knowledge',
      description: 'Notes, ideas and personal knowledge.',
      icon: Icons.lightbulb_outline_rounded,
      color: Color(0xFF38BDF8),
      group: SpaceGroup.education,
      stage: 12,
    ),
    SpaceDefinition(
      id: 'journal',
      name: 'Journal',
      description: 'Reflections and lifetime memories.',
      icon: Icons.edit_note_rounded,
      color: Color(0xFFC084FC),
      group: SpaceGroup.personal,
      stage: 12,
    ),
    SpaceDefinition(
      id: 'finance',
      name: 'Finance',
      description: 'Accounts, budgets and intelligent imports.',
      icon: Icons.account_balance_wallet_rounded,
      color: Color(0xFF2DD4BF),
      group: SpaceGroup.personal,
      stage: 13,
    ),
    SpaceDefinition(
      id: 'shopping',
      name: 'Shopping',
      description: 'Shopping lists and purchase planning.',
      icon: Icons.shopping_bag_outlined,
      color: Color(0xFFFBBF24),
      group: SpaceGroup.lifestyle,
      stage: 14,
    ),
    SpaceDefinition(
      id: 'assets',
      name: 'Personal Assets',
      description: 'Inventory, warranties and maintenance.',
      icon: Icons.inventory_2_outlined,
      color: Color(0xFF94A3B8),
      group: SpaceGroup.personal,
      stage: 14,
    ),
    SpaceDefinition(
      id: 'family',
      name: 'Family',
      description: 'Family occasions, reminders and memories.',
      icon: Icons.family_restroom_rounded,
      color: Color(0xFFFB7185),
      group: SpaceGroup.personal,
      stage: 15,
    ),
    SpaceDefinition(
      id: 'friends',
      name: 'Friends',
      description: 'Friendships and important occasions.',
      icon: Icons.people_outline_rounded,
      color: Color(0xFFA78BFA),
      group: SpaceGroup.personal,
      stage: 15,
    ),
    SpaceDefinition(
      id: 'travel',
      name: 'Travel',
      description: 'Trips, itineraries and destinations.',
      icon: Icons.flight_takeoff_rounded,
      color: Color(0xFF38BDF8),
      group: SpaceGroup.lifestyle,
      stage: 16,
    ),
    SpaceDefinition(
      id: 'adventures',
      name: 'Adventures',
      description: 'Bike rides, routes and experiences.',
      icon: Icons.two_wheeler_rounded,
      color: Color(0xFFFB923C),
      group: SpaceGroup.lifestyle,
      stage: 16,
    ),
    SpaceDefinition(
      id: 'custom_spaces',
      name: 'Custom Spaces',
      description: 'Build your own personalized tools.',
      icon: Icons.dashboard_customize_outlined,
      color: Color(0xFFF472B6),
      group: SpaceGroup.lifestyle,
      stage: 17,
    ),
    SpaceDefinition(
      id: 'analytics',
      name: 'Analytics',
      description: 'Unified statistics and lifetime reports.',
      icon: Icons.bar_chart_rounded,
      color: Color(0xFF818CF8),
      group: SpaceGroup.productivity,
      stage: 18,
    ),
  ];

  static SpaceDefinition? find(String id) {
    for (final space in spaces) {
      if (space.id == id) return space;
    }
    return null;
  }

  static List<SpaceDefinition> search(String query) {
    final normalized = query.trim().toLowerCase();

    return spaces.where((space) {
      final searchable =
          '${space.name} ${space.description} ${space.group.label}'
              .toLowerCase();

      return searchable.contains(normalized);
    }).toList();
  }
}
