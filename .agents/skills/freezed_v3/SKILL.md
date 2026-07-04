---
name: freezed_v3
description: Best practices and migration guidelines for using Freezed 3.0+ with json_serializable.
---
# Freezed V3 Best Practices

When using Freezed v3 and above, you must adhere to the following modern Dart 3 patterns, especially when combining it with `json_serializable`.

## 1. Use `sealed class`
Always use `sealed class` instead of `abstract class` or omitting class modifiers. This leverages Dart 3's exhaustive pattern matching and satisfies the Freezed 3 generator requirements.

## 2. Global JSON Serialization Configuration
Do **NOT** use `@JsonSerializable(fieldRename: FieldRename.snake)` on your models. Doing so either requires placing it on the factory and adding hacky `// ignore: invalid_annotation_target` comments or modifying the global analyzer config to suppress warnings.

Instead, configure `json_serializable` globally for the entire project using a `build.yaml` file at the root of the project:

```yaml
targets:
  $default:
    builders:
      json_serializable:
        options:
          field_rename: snake
```

This ensures all generated JSON keys automatically map Dart `camelCase` to Postgres `snake_case` without any annotations on the model.

### Correct Example:
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'person.freezed.dart';
part 'person.g.dart';

@freezed
sealed class Person with _$Person {
  const factory Person({
    required String id,
    required String name,
  }) = _Person;

  factory Person.fromJson(Map<String, dynamic> json) => _$PersonFromJson(json);
}
```
