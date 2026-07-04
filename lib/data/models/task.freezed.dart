// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedTask {

 String get id; String get gardenId; String get title; String get volunteer; String get plot; String get dueDate; TaskStatus get status; TaskPriority get priority; String get description;
/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedTaskCopyWith<SharedTask> get copyWith => _$SharedTaskCopyWithImpl<SharedTask>(this as SharedTask, _$identity);

  /// Serializes this SharedTask to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedTask&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.volunteer, volunteer) || other.volunteer == volunteer)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,volunteer,plot,dueDate,status,priority,description);

@override
String toString() {
  return 'SharedTask(id: $id, gardenId: $gardenId, title: $title, volunteer: $volunteer, plot: $plot, dueDate: $dueDate, status: $status, priority: $priority, description: $description)';
}


}

/// @nodoc
abstract mixin class $SharedTaskCopyWith<$Res>  {
  factory $SharedTaskCopyWith(SharedTask value, $Res Function(SharedTask) _then) = _$SharedTaskCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String title, String volunteer, String plot, String dueDate, TaskStatus status, TaskPriority priority, String description
});




}
/// @nodoc
class _$SharedTaskCopyWithImpl<$Res>
    implements $SharedTaskCopyWith<$Res> {
  _$SharedTaskCopyWithImpl(this._self, this._then);

  final SharedTask _self;
  final $Res Function(SharedTask) _then;

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? volunteer = null,Object? plot = null,Object? dueDate = null,Object? status = null,Object? priority = null,Object? description = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,volunteer: null == volunteer ? _self.volunteer : volunteer // ignore: cast_nullable_to_non_nullable
as String,plot: null == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedTask].
extension SharedTaskPatterns on SharedTask {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedTask value)  $default,){
final _that = this;
switch (_that) {
case _SharedTask():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedTask value)?  $default,){
final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  String volunteer,  String plot,  String dueDate,  TaskStatus status,  TaskPriority priority,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.volunteer,_that.plot,_that.dueDate,_that.status,_that.priority,_that.description);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  String volunteer,  String plot,  String dueDate,  TaskStatus status,  TaskPriority priority,  String description)  $default,) {final _that = this;
switch (_that) {
case _SharedTask():
return $default(_that.id,_that.gardenId,_that.title,_that.volunteer,_that.plot,_that.dueDate,_that.status,_that.priority,_that.description);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String title,  String volunteer,  String plot,  String dueDate,  TaskStatus status,  TaskPriority priority,  String description)?  $default,) {final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.volunteer,_that.plot,_that.dueDate,_that.status,_that.priority,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedTask implements SharedTask {
  const _SharedTask({required this.id, required this.gardenId, required this.title, required this.volunteer, required this.plot, required this.dueDate, required this.status, required this.priority, required this.description});
  factory _SharedTask.fromJson(Map<String, dynamic> json) => _$SharedTaskFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String title;
@override final  String volunteer;
@override final  String plot;
@override final  String dueDate;
@override final  TaskStatus status;
@override final  TaskPriority priority;
@override final  String description;

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedTaskCopyWith<_SharedTask> get copyWith => __$SharedTaskCopyWithImpl<_SharedTask>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedTaskToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedTask&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.volunteer, volunteer) || other.volunteer == volunteer)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,volunteer,plot,dueDate,status,priority,description);

@override
String toString() {
  return 'SharedTask(id: $id, gardenId: $gardenId, title: $title, volunteer: $volunteer, plot: $plot, dueDate: $dueDate, status: $status, priority: $priority, description: $description)';
}


}

/// @nodoc
abstract mixin class _$SharedTaskCopyWith<$Res> implements $SharedTaskCopyWith<$Res> {
  factory _$SharedTaskCopyWith(_SharedTask value, $Res Function(_SharedTask) _then) = __$SharedTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String title, String volunteer, String plot, String dueDate, TaskStatus status, TaskPriority priority, String description
});




}
/// @nodoc
class __$SharedTaskCopyWithImpl<$Res>
    implements _$SharedTaskCopyWith<$Res> {
  __$SharedTaskCopyWithImpl(this._self, this._then);

  final _SharedTask _self;
  final $Res Function(_SharedTask) _then;

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? volunteer = null,Object? plot = null,Object? dueDate = null,Object? status = null,Object? priority = null,Object? description = null,}) {
  return _then(_SharedTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,volunteer: null == volunteer ? _self.volunteer : volunteer // ignore: cast_nullable_to_non_nullable
as String,plot: null == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
