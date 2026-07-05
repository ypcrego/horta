// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiaryEntry {

 String get id; String get gardenId;@JsonKey(name: 'plot_id') String? get plotNumber; ActivityType get activity; String get observations;@JsonKey(name: 'production_volume') String? get productionVolume;@JsonKey(name: 'author_id') String? get author; String get date;
/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryEntryCopyWith<DiaryEntry> get copyWith => _$DiaryEntryCopyWithImpl<DiaryEntry>(this as DiaryEntry, _$identity);

  /// Serializes this DiaryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plotNumber, plotNumber) || other.plotNumber == plotNumber)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.observations, observations) || other.observations == observations)&&(identical(other.productionVolume, productionVolume) || other.productionVolume == productionVolume)&&(identical(other.author, author) || other.author == author)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plotNumber,activity,observations,productionVolume,author,date);

@override
String toString() {
  return 'DiaryEntry(id: $id, gardenId: $gardenId, plotNumber: $plotNumber, activity: $activity, observations: $observations, productionVolume: $productionVolume, author: $author, date: $date)';
}


}

/// @nodoc
abstract mixin class $DiaryEntryCopyWith<$Res>  {
  factory $DiaryEntryCopyWith(DiaryEntry value, $Res Function(DiaryEntry) _then) = _$DiaryEntryCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId,@JsonKey(name: 'plot_id') String? plotNumber, ActivityType activity, String observations,@JsonKey(name: 'production_volume') String? productionVolume,@JsonKey(name: 'author_id') String? author, String date
});




}
/// @nodoc
class _$DiaryEntryCopyWithImpl<$Res>
    implements $DiaryEntryCopyWith<$Res> {
  _$DiaryEntryCopyWithImpl(this._self, this._then);

  final DiaryEntry _self;
  final $Res Function(DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? plotNumber = freezed,Object? activity = null,Object? observations = null,Object? productionVolume = freezed,Object? author = freezed,Object? date = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plotNumber: freezed == plotNumber ? _self.plotNumber : plotNumber // ignore: cast_nullable_to_non_nullable
as String?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityType,observations: null == observations ? _self.observations : observations // ignore: cast_nullable_to_non_nullable
as String,productionVolume: freezed == productionVolume ? _self.productionVolume : productionVolume // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaryEntry].
extension DiaryEntryPatterns on DiaryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryEntry value)  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId, @JsonKey(name: 'plot_id')  String? plotNumber,  ActivityType activity,  String observations, @JsonKey(name: 'production_volume')  String? productionVolume, @JsonKey(name: 'author_id')  String? author,  String date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.gardenId,_that.plotNumber,_that.activity,_that.observations,_that.productionVolume,_that.author,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId, @JsonKey(name: 'plot_id')  String? plotNumber,  ActivityType activity,  String observations, @JsonKey(name: 'production_volume')  String? productionVolume, @JsonKey(name: 'author_id')  String? author,  String date)  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry():
return $default(_that.id,_that.gardenId,_that.plotNumber,_that.activity,_that.observations,_that.productionVolume,_that.author,_that.date);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId, @JsonKey(name: 'plot_id')  String? plotNumber,  ActivityType activity,  String observations, @JsonKey(name: 'production_volume')  String? productionVolume, @JsonKey(name: 'author_id')  String? author,  String date)?  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.gardenId,_that.plotNumber,_that.activity,_that.observations,_that.productionVolume,_that.author,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiaryEntry implements DiaryEntry {
  const _DiaryEntry({required this.id, required this.gardenId, @JsonKey(name: 'plot_id') this.plotNumber, required this.activity, required this.observations, @JsonKey(name: 'production_volume') this.productionVolume, @JsonKey(name: 'author_id') this.author, required this.date});
  factory _DiaryEntry.fromJson(Map<String, dynamic> json) => _$DiaryEntryFromJson(json);

@override final  String id;
@override final  String gardenId;
@override@JsonKey(name: 'plot_id') final  String? plotNumber;
@override final  ActivityType activity;
@override final  String observations;
@override@JsonKey(name: 'production_volume') final  String? productionVolume;
@override@JsonKey(name: 'author_id') final  String? author;
@override final  String date;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryEntryCopyWith<_DiaryEntry> get copyWith => __$DiaryEntryCopyWithImpl<_DiaryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiaryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plotNumber, plotNumber) || other.plotNumber == plotNumber)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.observations, observations) || other.observations == observations)&&(identical(other.productionVolume, productionVolume) || other.productionVolume == productionVolume)&&(identical(other.author, author) || other.author == author)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plotNumber,activity,observations,productionVolume,author,date);

@override
String toString() {
  return 'DiaryEntry(id: $id, gardenId: $gardenId, plotNumber: $plotNumber, activity: $activity, observations: $observations, productionVolume: $productionVolume, author: $author, date: $date)';
}


}

/// @nodoc
abstract mixin class _$DiaryEntryCopyWith<$Res> implements $DiaryEntryCopyWith<$Res> {
  factory _$DiaryEntryCopyWith(_DiaryEntry value, $Res Function(_DiaryEntry) _then) = __$DiaryEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId,@JsonKey(name: 'plot_id') String? plotNumber, ActivityType activity, String observations,@JsonKey(name: 'production_volume') String? productionVolume,@JsonKey(name: 'author_id') String? author, String date
});




}
/// @nodoc
class __$DiaryEntryCopyWithImpl<$Res>
    implements _$DiaryEntryCopyWith<$Res> {
  __$DiaryEntryCopyWithImpl(this._self, this._then);

  final _DiaryEntry _self;
  final $Res Function(_DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? plotNumber = freezed,Object? activity = null,Object? observations = null,Object? productionVolume = freezed,Object? author = freezed,Object? date = null,}) {
  return _then(_DiaryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plotNumber: freezed == plotNumber ? _self.plotNumber : plotNumber // ignore: cast_nullable_to_non_nullable
as String?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityType,observations: null == observations ? _self.observations : observations // ignore: cast_nullable_to_non_nullable
as String,productionVolume: freezed == productionVolume ? _self.productionVolume : productionVolume // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
