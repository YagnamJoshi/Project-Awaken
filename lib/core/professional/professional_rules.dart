const professionalKinds = <String, List<String>>{
  'career': [
    'DSA problem',
    'Core CS',
    'Aptitude',
    'Interview',
    'Internship',
    'Placement',
    'Job application',
    'Skill',
    'Resume',
    'Portfolio',
  ],
  'projects': ['Project', 'Milestone', 'Project task', 'Release'],
  'research': [
    'Paper',
    'Reading note',
    'Experiment',
    'Research project',
    'Publication',
  ],
};
const professionalStatuses = [
  'Planned',
  'In progress',
  'Completed',
  'On hold',
  'Archived',
];

void validateProfessional(String module, Map<String, dynamic> data) {
  if (!(professionalKinds[module]?.contains(data['kind']) ?? false)) {
    throw const FormatException('Invalid record type');
  }
  if (!professionalStatuses.contains(data['status'])) {
    throw const FormatException('Invalid status');
  }
  for (final key in ['title', 'date', 'category', 'link', 'notes']) {
    if (data[key] is! String) {
      throw FormatException('Invalid $key');
    }
  }
  if ((data['title'] as String).trim().isEmpty) {
    throw const FormatException('Title is required');
  }
  final date = data['date'] as String;
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)) {
    throw const FormatException('Use YYYY-MM-DD');
  }
  final parsed = DateTime.tryParse(date);
  if (parsed == null || parsed.toIso8601String().substring(0, 10) != date) {
    throw const FormatException('Invalid date');
  }
  final minutes = data['minutes'];
  if (minutes is! int || minutes < 0) {
    throw const FormatException('Minutes must be a nonnegative integer');
  }
  final link = data['link'] as String;
  if (link.isNotEmpty) {
    final uri = Uri.tryParse(link);
    if (uri == null ||
        !['https', 'http'].contains(uri.scheme) ||
        uri.host.isEmpty) {
      throw const FormatException('Use an HTTP or HTTPS link');
    }
  }
}
