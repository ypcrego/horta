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

 String get id; String get gardenId; String? get toolId; int get qty; String? get reason; DateTime? get returnDate; DateTime get requestedAt; String? get volunteerId; ReqStatus get status;@JsonKey(includeToJson: false) User? get users;@JsonKey(includeToJson: false) Tool? get tools;
/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedInventoryRequestCopyWith<SharedInventoryRequest> get copyWith => _$SharedInventoryRequestCopyWithImpl<SharedInventoryRequest>(this as SharedInventoryRequest, _$identity);

  /// Serializes this SharedInventoryRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedInventoryRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.toolId, toolId) || other.toolId == toolId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.users, users) || other.users == users)&&(identical(other.tools, tools) || other.tools == tools));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,toolId,qty,reason,returnDate,requestedAt,volunteerId,status,users,tools);

@override
String toString() {
  return 'SharedInventoryRequest(id: $id, gardenId: $gardenId, toolId: $toolId, qty: $qty, reason: $reason, returnDate: $returnDate, requestedAt: $requestedAt, volunteerId: $volunteerId, status: $status, users: $users, tools: $tools)';
}


}

/// @nodoc
abstract mixin class $SharedInventoryRequestCopyWith<$Res>  {
  factory $SharedInventoryRequestCopyWith(SharedInventoryRequest value, $Res Function(SharedInventoryRequest) _then) = _$SharedInventoryRequestCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String? toolId, int qty, String? reason, DateTime? returnDate, DateTime requestedAt, String? volunteerId, ReqStatus status,@JsonKey(includeToJson: false) User? users,@JsonKey(includeToJson: false) Tool? tools
});


$UserCopyWith<$Res>? get users;$ToolCopyWith<$Res>? get tools;

}
/// @nodoc
class _$SharedInventoryRequestCopyWithImpl<$Res>
    implements $SharedInventoryRequestCopyWith<$Res> {
  _$SharedInventoryRequestCopyWithImpl(this._self, this._then);

  final SharedInventoryRequest _self;
  final $Res Function(SharedInventoryRequest) _then;

/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? toolId = freezed,Object? qty = null,Object? reason = freezed,Object? returnDate = freezed,Object? requestedAt = null,Object? volunteerId = freezed,Object? status = null,Object? users = freezed,Object? tools = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,toolId: freezed == toolId ? _self.toolId : toolId // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReqStatus,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,tools: freezed == tools ? _self.tools : tools // ignore: cast_nullable_to_non_nullable
as Tool?,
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
}/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToolCopyWith<$Res>? get tools {
    if (_self.tools == null) {
    return null;
  }

  return $ToolCopyWith<$Res>(_self.tools!, (value) {
    return _then(_self.copyWith(tools: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? toolId,  int qty,  String? reason,  DateTime? returnDate,  DateTime requestedAt,  String? volunteerId,  ReqStatus status, @JsonKey(includeToJson: false)  User? users, @JsonKey(includeToJson: false)  Tool? tools)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedInventoryRequest() when $default != null:
return $default(_that.id,_that.gardenId,_that.toolId,_that.qty,_that.reason,_that.returnDate,_that.requestedAt,_that.volunteerId,_that.status,_that.users,_that.tools);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? toolId,  int qty,  String? reason,  DateTime? returnDate,  DateTime requestedAt,  String? volunteerId,  ReqStatus status, @JsonKey(includeToJson: false)  User? users, @JsonKey(includeToJson: false)  Tool? tools)  $default,) {final _that = this;
switch (_that) {
case _SharedInventoryRequest():
return $default(_that.id,_that.gardenId,_that.toolId,_that.qty,_that.reason,_that.returnDate,_that.requestedAt,_that.volunteerId,_that.status,_that.users,_that.tools);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String? toolId,  int qty,  String? reason,  DateTime? returnDate,  DateTime requestedAt,  String? volunteerId,  ReqStatus status, @JsonKey(includeToJson: false)  User? users, @JsonKey(includeToJson: false)  Tool? tools)?  $default,) {final _that = this;
switch (_that) {
case _SharedInventoryRequest() when $default != null:
return $default(_that.id,_that.gardenId,_that.toolId,_that.qty,_that.reason,_that.returnDate,_that.requestedAt,_that.volunteerId,_that.status,_that.users,_that.tools);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedInventoryRequest extends SharedInventoryRequest {
  const _SharedInventoryRequest({required this.id, required this.gardenId, this.toolId, required this.qty, this.reason, this.returnDate, required this.requestedAt, this.volunteerId, required this.status, @JsonKey(includeToJson: false) this.users, @JsonKey(includeToJson: false) this.tools}): super._();
  factory _SharedInventoryRequest.fromJson(Map<String, dynamic> json) => _$SharedInventoryRequestFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String? toolId;
@override final  int qty;
@override final  String? reason;
@override final  DateTime? returnDate;
@override final  DateTime requestedAt;
@override final  String? volunteerId;
@override final  ReqStatus status;
@override@JsonKey(includeToJson: false) final  User? users;
@override@JsonKey(includeToJson: false) final  Tool? tools;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedInventoryRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.toolId, toolId) || other.toolId == toolId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.users, users) || other.users == users)&&(identical(other.tools, tools) || other.tools == tools));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,toolId,qty,reason,returnDate,requestedAt,volunteerId,status,users,tools);

@override
String toString() {
  return 'SharedInventoryRequest(id: $id, gardenId: $gardenId, toolId: $toolId, qty: $qty, reason: $reason, returnDate: $returnDate, requestedAt: $requestedAt, volunteerId: $volunteerId, status: $status, users: $users, tools: $tools)';
}


}

/// @nodoc
abstract mixin class _$SharedInventoryRequestCopyWith<$Res> implements $SharedInventoryRequestCopyWith<$Res> {
  factory _$SharedInventoryRequestCopyWith(_SharedInventoryRequest value, $Res Function(_SharedInventoryRequest) _then) = __$SharedInventoryRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String? toolId, int qty, String? reason, DateTime? returnDate, DateTime requestedAt, String? volunteerId, ReqStatus status,@JsonKey(includeToJson: false) User? users,@JsonKey(includeToJson: false) Tool? tools
});


@override $UserCopyWith<$Res>? get users;@override $ToolCopyWith<$Res>? get tools;

}
/// @nodoc
class __$SharedInventoryRequestCopyWithImpl<$Res>
    implements _$SharedInventoryRequestCopyWith<$Res> {
  __$SharedInventoryRequestCopyWithImpl(this._self, this._then);

  final _SharedInventoryRequest _self;
  final $Res Function(_SharedInventoryRequest) _then;

/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? toolId = freezed,Object? qty = null,Object? reason = freezed,Object? returnDate = freezed,Object? requestedAt = null,Object? volunteerId = freezed,Object? status = null,Object? users = freezed,Object? tools = freezed,}) {
  return _then(_SharedInventoryRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,toolId: freezed == toolId ? _self.toolId : toolId // ignore: cast_nullable_to_non_nullable
as String?,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReqStatus,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,tools: freezed == tools ? _self.tools : tools // ignore: cast_nullable_to_non_nullable
as Tool?,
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
}/// Create a copy of SharedInventoryRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToolCopyWith<$Res>? get tools {
    if (_self.tools == null) {
    return null;
  }

  return $ToolCopyWith<$Res>(_self.tools!, (value) {
    return _then(_self.copyWith(tools: value));
  });
}
}

// dart format on
