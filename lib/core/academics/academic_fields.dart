import '../scheduling/date_utils.dart';

class AcademicField {
  const AcademicField(
    this.key,
    this.type,
    this.label,
    this.initial, [
    this.choices = const [],
  ]);
  final String key, type, label;
  final Object initial;
  final List<String> choices;
}

const academicFields = <String, List<AcademicField>>{
  'profile': [
    AcademicField("title", "s", "Institution", "", []),
    AcademicField("program", "s", "Programme", "", []),
    AcademicField("notes", "s", "Notes", "", []),
  ],
  'semester': [
    AcademicField("title", "s", "Semester", "", []),
    AcademicField("profileId", "r", "Academic profile", "profile", []),
    AcademicField("startDate", "d", "Start date", "", []),
    AcademicField("endDate", "d", "End date", "", []),
    AcademicField("status", "s", "Status", "active", [
      "active",
      "completed",
      "planned",
    ]),
  ],
  'subject': [
    AcademicField("title", "s", "Subject", "", []),
    AcademicField("semesterId", "r", "Semester", "semester", []),
    AcademicField("code", "s", "Subject code", "", []),
    AcademicField("credits", "n", "Credits", 0, []),
    AcademicField("target", "n", "Attendance target (%)", 75, []),
  ],
  'attendance': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("date", "d", "Class date", "", []),
    AcademicField("held", "i", "Classes held", 1, []),
    AcademicField("attended", "i", "Classes attended", 1, []),
  ],
  'baseline': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("date", "d", "Through date (inclusive)", "", []),
    AcademicField("held", "i", "Classes held", 0, []),
    AcademicField("attended", "i", "Classes attended", 0, []),
  ],
  'timetable': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("weekday", "i", "Weekday (1=Mon, 7=Sun)", 1, []),
    AcademicField("start", "t", "Start (HH:mm)", "09:00", []),
    AcademicField("end", "t", "End (HH:mm)", "10:00", []),
    AcademicField("room", "s", "Room", "", []),
  ],
  'assignment': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("title", "s", "Assignment", "", []),
    AcademicField("date", "d", "Due date", "", []),
    AcademicField("status", "s", "Status", "pending", [
      "pending",
      "in_progress",
      "submitted",
    ]),
    AcademicField("notes", "s", "Notes", "", []),
  ],
  'exam': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("title", "s", "Exam", "", []),
    AcademicField("date", "d", "Exam date", "", []),
    AcademicField("start", "t", "Start (HH:mm)", "09:00", []),
    AcademicField("room", "s", "Room", "", []),
    AcademicField("notes", "s", "Notes", "", []),
  ],
  'topic': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("title", "s", "Topic", "", []),
    AcademicField("status", "s", "Status", "pending", [
      "pending",
      "studying",
      "completed",
    ]),
    AcademicField("notes", "s", "Notes", "", []),
  ],
  'grade': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("title", "s", "Assessment", "", []),
    AcademicField("earned", "n", "Marks earned", 0, []),
    AcademicField("maximum", "n", "Maximum marks", 100, []),
    AcademicField("gradePoint", "n", "Final grade point (optional)", 0, []),
    AcademicField("kind", "s", "Type", "assessment", ["assessment", "final"]),
  ],
  'study': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("date", "d", "Study date", "", []),
    AcademicField("minutes", "i", "Minutes", 30, []),
    AcademicField("notes", "s", "Notes", "", []),
  ],
  'resource': [
    AcademicField("subjectId", "r", "Subject", "subject", []),
    AcademicField("title", "s", "Resource title", "", []),
    AcademicField("link", "s", "URL or local reference", "", []),
    AcademicField("notes", "s", "Notes", "", []),
  ],
};

void validateAcademic(String kind, Map<String, dynamic> data) {
  final fields = academicFields[kind];
  if (fields == null) {
    throw const FormatException('Unknown academic entity');
  }
  for (final field in fields) {
    final v = data[field.key];
    switch (field.type) {
      case 'i':
        if (v is! int || v < 0 || v > 1000000) {
          throw FormatException('Invalid ${field.label}');
        }
      case 'n':
        if (v is! num || !v.isFinite || v < 0 || v > 1000000) {
          throw FormatException('Invalid ${field.label}');
        }
      case 'd':
        ScheduleDates.decode(v as String);
      case 't':
        if (v is! String ||
            !RegExp(r'^([01][0-9]|2[0-3]):[0-5][0-9]$').hasMatch(v)) {
          throw FormatException('Invalid ${field.label}');
        }
      default:
        if (v is! String ||
            v.length > 10000 ||
            ((field.key == 'title' || field.type == 'r') && v.trim().isEmpty) ||
            (field.choices.isNotEmpty && !field.choices.contains(v))) {
          throw FormatException('Invalid ${field.label}');
        }
    }
  }
  if (kind == 'semester' &&
      (data['startDate'] as String).compareTo(data['endDate'] as String) > 0) {
    throw const FormatException('End precedes start');
  }
  if (kind == 'subject' &&
      ((data['target'] as num) > 100 || (data['target'] as num) <= 0)) {
    throw const FormatException('Target must be above 0 and at most 100');
  }
  if (['attendance', 'baseline'].contains(kind) &&
      ((data['attended'] as int) > (data['held'] as int) ||
          (kind == 'attendance' && data['held'] == 0))) {
    throw const FormatException('Invalid class counts');
  }
  if (kind == 'timetable' &&
      ((data['weekday'] as int) < 1 ||
          (data['weekday'] as int) > 7 ||
          (data['start'] as String).compareTo(data['end'] as String) >= 0)) {
    throw const FormatException('Invalid timetable slot');
  }
  if (kind == 'grade' &&
      ((data['maximum'] as num) <= 0 ||
          (data['earned'] as num) > (data['maximum'] as num))) {
    throw const FormatException('Invalid marks');
  }
  if (kind == 'study' && data['minutes'] == 0) {
    throw const FormatException('Minutes must be positive');
  }
}
