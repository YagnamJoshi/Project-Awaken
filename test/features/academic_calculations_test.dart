import 'package:flutter_test/flutter_test.dart';
import 'package:project_awaken/core/academics/academic_calculations.dart';
import 'package:project_awaken/core/academics/academic_fields.dart';

void main() {
  test('Attendance uses actual class counts', () {
    expect(AcademicCalculations.attendance(7, 10), 70);
    expect(AcademicCalculations.attendance(0, 0), isNull);
  });
  test('Consecutive classes needed', () {
    expect(AcademicCalculations.classesNeeded(7, 10, 75), 2);
    expect(AcademicCalculations.classesNeeded(7, 10, 100), isNull);
  });
  test('Credit weighted grades', () {
    expect(
      AcademicCalculations.weightedGrade([
        (credits: 2.0, points: 8.0),
        (credits: 3.0, points: 9.0),
      ]),
      closeTo(8.6, 0.0001),
    );
  });
  test('Reject impossible attendance', () {
    expect(
      () => validateAcademic('attendance', {
        'subjectId': 's',
        'date': '2026-12-07',
        'held': 1,
        'attended': 2,
      }),
      throwsFormatException,
    );
  });
  test('Reject reverse timetable', () {
    expect(
      () => validateAcademic('timetable', {
        'subjectId': 's',
        'weekday': 1,
        'start': '10:00',
        'end': '09:00',
        'room': '',
      }),
      throwsFormatException,
    );
  });
}
