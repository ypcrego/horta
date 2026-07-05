// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'occurrence.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedOccurrence {

 String get id; String get gardenId; OccurrenceType get type;@JsonKey(name: 'plot_id') String? get plot; Severity get severity; String get description; String get action;@JsonKey(name: 'author_id') String? get author; String get date; bool get resolved;
/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedOccurrenceCopyWith<SharedOccurrence> get copyWith => _$SharedOccurrenceCopyWithImpl<SharedOccurrence>(this as SharedOccurrence, _$identity);

  /// Serializes this SharedOccurrence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedOccurrence&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.type, type) || other.type == type)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.description, description) || other.description == description)&&(identical(other.action, action) || other.action == action)&&(identical(other.author, author) || other.author == author)&&(identical(other.date, date) || other.date == date)&&(identical(other.resolved, resolved) || other.resolved == resolved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,type,plot,severity,description,action,author,date,resolved);

@override
String toString() {
  return 'SharedOccurrence(id: $id, gardenId: $gardenId, type: $type, plot: $plot, severity: $severity, description: $description, action: $action, author: $author, date: $date, resolved: $resolved)';
}


}

/// @nodoc
abstract mixin class $SharedOccurrenceCopyWith<$Res>  {
  factory $SharedOccurrenceCopyWith(SharedOccurrence value, $Res Function(SharedOccurrence) _then) = _$SharedOccurrenceCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, OccurrenceType type,@JsonKey(name: 'plot_id') String? plot, Severity severity, String description, String action,@JsonKey(name: 'author_id') String? author, String date, bool resolved
});




}
/// @nodoc
class _$SharedOccurrenceCopyWithImpl<$Res>
    implements $SharedOccurrenceCopyWith<$Res> {
  _$SharedOccurrenceCopyWithImpl(this._self, this._then);

  final SharedOccurrence _self;
  final $Res Function(SharedOccurrence) _then;

/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? type = null,Object? plot = freezed,Object? severity = null,Object? description = null,Object? action = null,Object? author = freezed,Object? date = null,Object? resolved = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OccurrenceType,plot: freezed == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as Severity,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedOccurrence].
extension SharedOccurrencePatterns on SharedOccurrence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedOccurrence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedOccurrence value)  $default,){
final _that = this;
switch (_that) {
case _SharedOccurrence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedOccurrence value)?  $default,){
final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  OccurrenceType type, @JsonKey(name: 'plot_id')  String? plot,  Severity severity,  String description,  String action, @JsonKey(name: 'author_id')  String? author,  String date,  bool resolved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
return $default(_that.id,_that.gardenId,_that.type,_that.plot,_that.severity,_that.description,_that.action,_that.author,_that.date,_that.resolved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  OccurrenceType type, @JsonKey(name: 'plot_id')  String? plot,  Severity severity,  String description,  String action, @JsonKey(name: 'author_id')  String? author,  String date,  bool resolved)  $default,) {final _that = this;
switch (_that) {
case _SharedOccurrence():
return $default(_that.id,_that.gardenId,_that.type,_that.plot,_that.severity,_that.description,_that.action,_that.author,_that.date,_that.resolved);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  OccurrenceType type, @JsonKey(name: 'plot_id')  String? plot,  Severity severity,  String description,  String action, @JsonKey(name: 'author_id')  String? author,  String date,  bool resolved)?  $default,) {final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
return $default(_that.id,_that.gardenId,_that.type,_that.plot,_that.severity,_that.description,_that.action,_that.author,_that.date,_that.resolved);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedOccurrence implements SharedOccurrence {
  const _SharedOccurrence({required this.id, required this.gardenId, required this.type, @JsonKey(name: 'plot_id') this.plot, required this.severity, required this.description, required this.action, @JsonKey(name: 'author_id') this.author, required this.date, required this.resolved});
  factory _SharedOccurrence.fromJson(Map<String, dynamic> json) => _$SharedOccurrenceFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  OccurrenceType type;
@override@JsonKey(name: 'plot_id') final  String? plot;
@override final  Severity severity;
@override final  String description;
@override final  String action;
@override@JsonKey(name: 'author_id') final  String? author;
@override final  String date;
@override final  bool resolved;

/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedOccurrenceCopyWith<_SharedOccurrence> get copyWith => __$SharedOccurrenceCopyWithImpl<_SharedOccurrence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedOccurrenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedOccurrence&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.type, type) || other.type == type)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.description, description) || other.description == description)&&(identical(other.action, action) || other.action == action)&&(identical(other.author, author) || other.author == author)&&(identical(other.date, date) || other.date == date)&&(identical(other.resolved, resolved) || other.resolved == resolved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,type,plot,severity,description,action,author,date,resolved);

@override
String toString() {
  return 'SharedOccurrence(id: $id, gardenId: $gardenId, type: $type, plot: $plot, severity: $severity, description: $description, action: $action, author: $author, date: $date, resolved: $resolved)';
}


}

/// @nodoc
abstract mixin class _$SharedOccurrenceCopyWith<$Res> implements $SharedOccurrenceCopyWith<$Res> {
  factory _$SharedOccurrenceCopyWith(_SharedOccurrence value, $Res Function(_SharedOccurrence) _then) = __$SharedOccurrenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, OccurrenceType type,@JsonKey(name: 'plot_id') String? plot, Severity severity, String description, String action,@JsonKey(name: 'author_id') String? author, String date, bool resolved
});




}
/// @nodoc
class __$SharedOccurrenceCopyWithImpl<$Res>
    implements _$SharedOccurrenceCopyWith<$Res> {
  __$SharedOccurrenceCopyWithImpl(this._self, this._then);

  final _SharedOccurrence _self;
  final $Res Function(_SharedOccurrence) _then;

/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? type = null,Object? plot = freezed,Object? severity = null,Object? description = null,Object? action = null,Object? author = freezed,Object? date = null,Object? resolved = null,}) {
  return _then(_SharedOccurrence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OccurrenceType,plot: freezed == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as Severity,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
