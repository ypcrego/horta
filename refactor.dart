import 'dart:io';

void main() {
  final file = File('lib/features/volunteer/screens/garden_map_screen.dart');
  var content = file.readAsStringSync();

  content = content.replaceAll(
    "import '../../../core/theme/app_colors.dart';",
    "import '../../../core/theme/app_theme.dart';",
  );

  content = content.replaceAll(
    '''                    const Icon(
                      Icons.warning,
                      color: theme.colorScheme.error,''',
    '''                    Icon(
                      Icons.warning,
                      color: theme.colorScheme.error,''',
  );

  content = content.replaceAll(
    '''                      const Icon(
                        Icons.warning,
                        size: 16,
                        color: theme.colorScheme.error,''',
    '''                      Icon(
                        Icons.warning,
                        size: 16,
                        color: theme.colorScheme.error,''',
  );

  file.writeAsStringSync(content);
}
