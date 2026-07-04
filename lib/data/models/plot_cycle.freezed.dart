// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plot_cycle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlotCycle {

 String get id; String get gardenId; String get plot; String get plant; PlotStage get stage; String get plantedDate; String get estimatedHarvest; int get progress; String get volunteer; String get notes;
/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlotCycleCopyWith<PlotCycle> get copyWith => _$PlotCycleCopyWithImpl<PlotCycle>(this as PlotCycle, _$identity);

  /// Serializes this PlotCycle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlotCycle&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.plant, plant) || other.plant == plant)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.plantedDate, plantedDate) || other.plantedDate == plantedDate)&&(identical(other.estimatedHarvest, estimatedHarvest) || other.estimatedHarvest == estimatedHarvest)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.volunteer, volunteer) || other.volunteer == volunteer)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plot,plant,stage,plantedDate,estimatedHarvest,progress,volunteer,notes);

@override
String toString() {
  return 'PlotCycle(id: $id, gardenId: $gardenId, plot: $plot, plant: $plant, stage: $stage, plantedDate: $plantedDate, estimatedHarvest: $estimatedHarvest, progress: $progress, volunteer: $volunteer, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $PlotCycleCopyWith<$Res>  {
  factory $PlotCycleCopyWith(PlotCycle value, $Res Function(PlotCycle) _then) = _$PlotCycleCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String plot, String plant, PlotStage stage, String plantedDate, String estimatedHarvest, int progress, String volunteer, String notes
});




}
/// @nodoc
class _$PlotCycleCopyWithImpl<$Res>
    implements $PlotCycleCopyWith<$Res> {
  _$PlotCycleCopyWithImpl(this._self, this._then);

  final PlotCycle _self;
  final $Res Function(PlotCycle) _then;

/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? plot = null,Object? plant = null,Object? stage = null,Object? plantedDate = null,Object? estimatedHarvest = null,Object? progress = null,Object? volunteer = null,Object? notes = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plot: null == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String,plant: null == plant ? _self.plant : plant // ignore: cast_nullable_to_non_nullable
as String,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PlotStage,plantedDate: null == plantedDate ? _self.plantedDate : plantedDate // ignore: cast_nullable_to_non_nullable
as String,estimatedHarvest: null == estimatedHarvest ? _self.estimatedHarvest : estimatedHarvest // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,volunteer: null == volunteer ? _self.volunteer : volunteer // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlotCycle].
extension PlotCyclePatterns on PlotCycle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlotCycle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlotCycle value)  $default,){
final _that = this;
switch (_that) {
case _PlotCycle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlotCycle value)?  $default,){
final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String plot,  String plant,  PlotStage stage,  String plantedDate,  String estimatedHarvest,  int progress,  String volunteer,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
return $default(_that.id,_that.gardenId,_that.plot,_that.plant,_that.stage,_that.plantedDate,_that.estimatedHarvest,_that.progress,_that.volunteer,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String plot,  String plant,  PlotStage stage,  String plantedDate,  String estimatedHarvest,  int progress,  String volunteer,  String notes)  $default,) {final _that = this;
switch (_that) {
case _PlotCycle():
return $default(_that.id,_that.gardenId,_that.plot,_that.plant,_that.stage,_that.plantedDate,_that.estimatedHarvest,_that.progress,_that.volunteer,_that.notes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String plot,  String plant,  PlotStage stage,  String plantedDate,  String estimatedHarvest,  int progress,  String volunteer,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
return $default(_that.id,_that.gardenId,_that.plot,_that.plant,_that.stage,_that.plantedDate,_that.estimatedHarvest,_that.progress,_that.volunteer,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlotCycle implements PlotCycle {
  const _PlotCycle({required this.id, required this.gardenId, required this.plot, required this.plant, required this.stage, required this.plantedDate, required this.estimatedHarvest, required this.progress, required this.volunteer, required this.notes});
  factory _PlotCycle.fromJson(Map<String, dynamic> json) => _$PlotCycleFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String plot;
@override final  String plant;
@override final  PlotStage stage;
@override final  String plantedDate;
@override final  String estimatedHarvest;
@override final  int progress;
@override final  String volunteer;
@override final  String notes;

/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlotCycleCopyWith<_PlotCycle> get copyWith => __$PlotCycleCopyWithImpl<_PlotCycle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlotCycleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlotCycle&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.plant, plant) || other.plant == plant)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.plantedDate, plantedDate) || other.plantedDate == plantedDate)&&(identical(other.estimatedHarvest, estimatedHarvest) || other.estimatedHarvest == estimatedHarvest)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.volunteer, volunteer) || other.volunteer == volunteer)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plot,plant,stage,plantedDate,estimatedHarvest,progress,volunteer,notes);

@override
String toString() {
  return 'PlotCycle(id: $id, gardenId: $gardenId, plot: $plot, plant: $plant, stage: $stage, plantedDate: $plantedDate, estimatedHarvest: $estimatedHarvest, progress: $progress, volunteer: $volunteer, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$PlotCycleCopyWith<$Res> implements $PlotCycleCopyWith<$Res> {
  factory _$PlotCycleCopyWith(_PlotCycle value, $Res Function(_PlotCycle) _then) = __$PlotCycleCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String plot, String plant, PlotStage stage, String plantedDate, String estimatedHarvest, int progress, String volunteer, String notes
});




}
/// @nodoc
class __$PlotCycleCopyWithImpl<$Res>
    implements _$PlotCycleCopyWith<$Res> {
  __$PlotCycleCopyWithImpl(this._self, this._then);

  final _PlotCycle _self;
  final $Res Function(_PlotCycle) _then;

/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? plot = null,Object? plant = null,Object? stage = null,Object? plantedDate = null,Object? estimatedHarvest = null,Object? progress = null,Object? volunteer = null,Object? notes = null,}) {
  return _then(_PlotCycle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plot: null == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as String,plant: null == plant ? _self.plant : plant // ignore: cast_nullable_to_non_nullable
as String,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PlotStage,plantedDate: null == plantedDate ? _self.plantedDate : plantedDate // ignore: cast_nullable_to_non_nullable
as String,estimatedHarvest: null == estimatedHarvest ? _self.estimatedHarvest : estimatedHarvest // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,volunteer: null == volunteer ? _self.volunteer : volunteer // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
