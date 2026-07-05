// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedInventoryRequest {

 String get id; String get gardenId; String? get toolId; String get toolName; int get qty; String? get reason; String? get returnDate; String get requestedAt; String? get volunteerId; ReqStatus get status;@JsonKey(includeToJson: false) User? get users;
/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedInventoryRequestCopyWith<SharedInventoryRequest> get copyWith => _$SharedInventoryRequestCopyWithImpl<SharedInventoryRequest>(this as SharedInventoryRequest, _$identity);

  /// Serializes this SharedInventoryRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedInventoryRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.toolId, toolId) || other.toolId == toolId)&&(identical(other.toolName, toolName) || other.toolName == toolName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,toolId,toolName,qty,reason,returnDate,requestedAt,volunteerId,status,users);

@override
String toString() {
  return 'SharedInventoryRequest(id: $id, gardenId: $gardenId, toolId: $toolId, toolName: $toolName, qty: $qty, reason: $reason, returnDate: $returnDate, requestedAt: $requestedAt, volunteerId: $volunteerId, status: $status, users: $users)';
}


}

/// @nodoc
abstract mixin class $SharedInventoryRequestCopyWith<$Res>  {
  factory $SharedInventoryRequestCopyWith(SharedInventoryRequest value, $Res Function(SharedInventoryRequest) _then) = _$SharedInventoryRequestCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String? toolId, String toolName, int qty, String? reason, String? returnDate, String requestedAt, String? volunteerId, ReqStatus status,@JsonKey(includeToJson: false) User? users
});


$UserCopyWith<$Res>? get users;

}
/// @nodoc
class _$SharedInventoryRequestCopyWithImpl<$Res>
    implements $SharedInventoryRequestCopyWith<$Res> {
  _$SharedInventoryRequestCopyWithImpl(this._self, this._then);

  final SharedInventoryRequest _self;
  final $Res Function(SharedInventoryRequest) _then;

/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? toolId = freezed,Object? toolName = null,Object? qty = null,Object? reason = freezed,Object? returnDate = freezed,Object? requestedAt = null,Object? volunteerId = freezed,Object? status = null,Object? users = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,toolId: freezed == toolId ? _self.toolId : toolId // ignore: cast_nullable_to_non_nullable
as String?,toolName: null == toolName ? _self.toolName : toolName // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as String,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReqStatus,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}
/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get users {
    if (_self.users == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.users!, (value) {
    return _then(_self.copyWith(users: value));
  });
}
}


/// Adds pattern-matching-related methods to [SharedInventoryRequest].
extension SharedInventoryRequestPatterns on SharedInventoryRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedInventoryRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedInventoryRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedInventoryRequest value)  $default,){
final _that = this;
switch (_that) {
case _SharedInventoryRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedInventoryRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SharedInventoryRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? toolId,  String toolName,  int qty,  String? reason,  String? returnDate,  String requestedAt,  String? volunteerId,  ReqStatus status, @JsonKey(includeToJson: false)  User? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedInventoryRequest() when $default != null:
return $default(_that.id,_that.gardenId,_that.toolId,_that.toolName,_that.qty,_that.reason,_that.returnDate,_that.requestedAt,_that.volunteerId,_that.status,_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? toolId,  String toolName,  int qty,  String? reason,  String? returnDate,  String requestedAt,  String? volunteerId,  ReqStatus status, @JsonKey(includeToJson: false)  User? users)  $default,) {final _that = this;
switch (_that) {
case _SharedInventoryRequest():
return $default(_that.id,_that.gardenId,_that.toolId,_that.toolName,_that.qty,_that.reason,_that.returnDate,_that.requestedAt,_that.volunteerId,_that.status,_that.users);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String? toolId,  String toolName,  int qty,  String? reason,  String? returnDate,  String requestedAt,  String? volunteerId,  ReqStatus status, @JsonKey(includeToJson: false)  User? users)?  $default,) {final _that = this;
switch (_that) {
case _SharedInventoryRequest() when $default != null:
return $default(_that.id,_that.gardenId,_that.toolId,_that.toolName,_that.qty,_that.reason,_that.returnDate,_that.requestedAt,_that.volunteerId,_that.status,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedInventoryRequest extends SharedInventoryRequest {
  const _SharedInventoryRequest({required this.id, required this.gardenId, this.toolId, this.toolName = '', required this.qty, this.reason, this.returnDate, required this.requestedAt, this.volunteerId, required this.status, @JsonKey(includeToJson: false) this.users}): super._();
  factory _SharedInventoryRequest.fromJson(Map<String, dynamic> json) => _$SharedInventoryRequestFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String? toolId;
@override@JsonKey() final  String toolName;
@override final  int qty;
@override final  String? reason;
@override final  String? returnDate;
@override final  String requestedAt;
@override final  String? volunteerId;
@override final  ReqStatus status;
@override@JsonKey(includeToJson: false) final  User? users;

/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedInventoryRequestCopyWith<_SharedInventoryRequest> get copyWith => __$SharedInventoryRequestCopyWithImpl<_SharedInventoryRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedInventoryRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedInventoryRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.toolId, toolId) || other.toolId == toolId)&&(identical(other.toolName, toolName) || other.toolName == toolName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,toolId,toolName,qty,reason,returnDate,requestedAt,volunteerId,status,users);

@override
String toString() {
  return 'SharedInventoryRequest(id: $id, gardenId: $gardenId, toolId: $toolId, toolName: $toolName, qty: $qty, reason: $reason, returnDate: $returnDate, requestedAt: $requestedAt, volunteerId: $volunteerId, status: $status, users: $users)';
}


}

/// @nodoc
abstract mixin class _$SharedInventoryRequestCopyWith<$Res> implements $SharedInventoryRequestCopyWith<$Res> {
  factory _$SharedInventoryRequestCopyWith(_SharedInventoryRequest value, $Res Function(_SharedInventoryRequest) _then) = __$SharedInventoryRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String? toolId, String toolName, int qty, String? reason, String? returnDate, String requestedAt, String? volunteerId, ReqStatus status,@JsonKey(includeToJson: false) User? users
});


@override $UserCopyWith<$Res>? get users;

}
/// @nodoc
class __$SharedInventoryRequestCopyWithImpl<$Res>
    implements _$SharedInventoryRequestCopyWith<$Res> {
  __$SharedInventoryRequestCopyWithImpl(this._self, this._then);

  final _SharedInventoryRequest _self;
  final $Res Function(_SharedInventoryRequest) _then;

/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? toolId = freezed,Object? toolName = null,Object? qty = null,Object? reason = freezed,Object? returnDate = freezed,Object? requestedAt = null,Object? volunteerId = freezed,Object? status = null,Object? users = freezed,}) {
  return _then(_SharedInventoryRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,toolId: freezed == toolId ? _self.toolId : toolId // ignore: cast_nullable_to_non_nullable
as String?,toolName: null == toolName ? _self.toolName : toolName // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as String,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReqStatus,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get users {
    if (_self.users == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.users!, (value) {
    return _then(_self.copyWith(users: value));
  });
}
}

// dart format on
