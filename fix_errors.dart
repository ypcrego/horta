import 'dart:io';

void main() {
  final files = [
    'lib/features/coordinator/screens/recurring_screen.dart',
    'lib/features/coordinator/screens/tasks_screen.dart',
    'lib/features/coordinator/screens/events_screen.dart',
    'lib/features/coordinator/screens/overview_screen.dart',
    'lib/features/coordinator/screens/notifications_screen.dart',
    'lib/features/volunteer/screens/calendar_screen.dart',
    'lib/features/volunteer/screens/dashboard_screen.dart',
    'lib/features/volunteer/screens/diary_screen.dart',
    'lib/features/volunteer/screens/garden_map_screen.dart',
    'lib/features/volunteer/screens/inventory_screen.dart',
    'lib/features/volunteer/screens/profile_screen.dart',
    'lib/features/volunteer/screens/task_management_screen.dart',
    'test/providers/occurrences_provider_test.dart',
    'test/providers/recurring_provider_test.dart',
    'test/providers/tasks_provider_test.dart',
    'test/providers/events_provider_test.dart',
    'lib/data/seed/seed_data.dart',
    'bin/generate_seed.dart',
  ];

  for (final path in files) {
    final file = File(path);
    if (!file.existsSync()) continue;
    
    var content = file.readAsStringSync();
    
    // Fix plot to plotId
    content = content.replaceAll(RegExp(r'\.plot(?=[^\w])'), '.plotId');
    content = content.replaceAll('plot: ', 'plotId: ');
    
    // Fix author to authorId
    content = content.replaceAll(RegExp(r'\.author(?=[^\w])'), '.authorId');
    content = content.replaceAll('author: ', 'authorId: ');
    
    // Fix plotNumber to plotId
    content = content.replaceAll(RegExp(r'\.plotNumber(?=[^\w])'), '.plotId');
    content = content.replaceAll('plotNumber: ', 'plotId: ');
    
    // Fix volunteer to volunteerId
    content = content.replaceAll(RegExp(r'\.volunteer(?=[^\w])'), '.volunteerId');
    content = content.replaceAll('volunteer: ', 'volunteerId: ');

    // Nullability for properties (t.dueDate -> (t.dueDate ?? ''))
    content = content.replaceAll('.description.isNotEmpty', '.description?.isNotEmpty == true');
    content = content.replaceAll('.dueDate.isNotEmpty', '.dueDate?.isNotEmpty == true');
    content = content.replaceAll('.notes.isNotEmpty', '.notes?.isNotEmpty == true');
    content = content.replaceAll('.reason.isNotEmpty', '.reason?.isNotEmpty == true');
    
    // Fix assignment issues by simple replacement where they are known
    content = content.replaceAll('dueDate: activity.nextOccurrence,', 'dueDate: activity.nextOccurrence ?? "",');
    content = content.replaceAll('dueDate: activity.lastDone,', 'dueDate: activity.lastDone ?? "",');
    content = content.replaceAll('notes: activity.notes,', 'notes: activity.notes ?? "",');
    content = content.replaceAll('dueDate: t.dueDate,', 'dueDate: t.dueDate ?? "",');
    content = content.replaceAll('description: t.description,', 'description: t.description ?? "",');
    content = content.replaceAll('reason: item.reason,', 'reason: item.reason ?? "",');
    content = content.replaceAll('returnDate: item.returnDate,', 'returnDate: item.returnDate ?? "",');
    content = content.replaceAll('description: event.description,', 'description: event.description ?? "",');
    
    file.writeAsStringSync(content);
  }
}
