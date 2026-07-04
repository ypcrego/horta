import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_record.freezed.dart';
part 'user_record.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum UserRecordRole { coordinator, volunteer }

@JsonEnum(fieldRename: FieldRename.snake)
enum UserRecordStatus { active, inactive, pending }

@freezed
sealed class UserRecord with _$UserRecord {
  const factory UserRecord({
    required String id,
    required String gardenId,
    required String name,
    required String email,
    required String phone,
    required UserRecordRole role,
    required UserRecordStatus status,
    required String joinDate,
    required String lastAccess,
    required String avatar,
  }) = _UserRecord;

  factory UserRecord.fromJson(Map<String, dynamic> json) =>
      _$UserRecordFromJson(json);
}
