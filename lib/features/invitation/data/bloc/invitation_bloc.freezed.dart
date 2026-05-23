// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invitation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InvitationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InvitationEvent()';
}


}

/// @nodoc
class $InvitationEventCopyWith<$Res>  {
$InvitationEventCopyWith(InvitationEvent _, $Res Function(InvitationEvent) __);
}


/// Adds pattern-matching-related methods to [InvitationEvent].
extension InvitationEventPatterns on InvitationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnFetch value)?  onFetch,TResult Function( _OnConfirm value)?  onConfirm,TResult Function( _OnSendInvitation value)?  onSendInvitation,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch(_that);case _OnConfirm() when onConfirm != null:
return onConfirm(_that);case _OnSendInvitation() when onSendInvitation != null:
return onSendInvitation(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnFetch value)  onFetch,required TResult Function( _OnConfirm value)  onConfirm,required TResult Function( _OnSendInvitation value)  onSendInvitation,}){
final _that = this;
switch (_that) {
case _OnFetch():
return onFetch(_that);case _OnConfirm():
return onConfirm(_that);case _OnSendInvitation():
return onSendInvitation(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnFetch value)?  onFetch,TResult? Function( _OnConfirm value)?  onConfirm,TResult? Function( _OnSendInvitation value)?  onSendInvitation,}){
final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch(_that);case _OnConfirm() when onConfirm != null:
return onConfirm(_that);case _OnSendInvitation() when onSendInvitation != null:
return onSendInvitation(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onFetch,TResult Function( String invId,  String action)?  onConfirm,TResult Function( String noteId,  String subject,  UserFieldModel senderData,  List<String> memberEmails)?  onSendInvitation,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch();case _OnConfirm() when onConfirm != null:
return onConfirm(_that.invId,_that.action);case _OnSendInvitation() when onSendInvitation != null:
return onSendInvitation(_that.noteId,_that.subject,_that.senderData,_that.memberEmails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onFetch,required TResult Function( String invId,  String action)  onConfirm,required TResult Function( String noteId,  String subject,  UserFieldModel senderData,  List<String> memberEmails)  onSendInvitation,}) {final _that = this;
switch (_that) {
case _OnFetch():
return onFetch();case _OnConfirm():
return onConfirm(_that.invId,_that.action);case _OnSendInvitation():
return onSendInvitation(_that.noteId,_that.subject,_that.senderData,_that.memberEmails);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onFetch,TResult? Function( String invId,  String action)?  onConfirm,TResult? Function( String noteId,  String subject,  UserFieldModel senderData,  List<String> memberEmails)?  onSendInvitation,}) {final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch();case _OnConfirm() when onConfirm != null:
return onConfirm(_that.invId,_that.action);case _OnSendInvitation() when onSendInvitation != null:
return onSendInvitation(_that.noteId,_that.subject,_that.senderData,_that.memberEmails);case _:
  return null;

}
}

}

/// @nodoc


class _OnFetch implements InvitationEvent {
  const _OnFetch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnFetch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InvitationEvent.onFetch()';
}


}




/// @nodoc


class _OnConfirm implements InvitationEvent {
  const _OnConfirm(this.invId, this.action);
  

 final  String invId;
 final  String action;

/// Create a copy of InvitationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnConfirmCopyWith<_OnConfirm> get copyWith => __$OnConfirmCopyWithImpl<_OnConfirm>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnConfirm&&(identical(other.invId, invId) || other.invId == invId)&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode => Object.hash(runtimeType,invId,action);

@override
String toString() {
  return 'InvitationEvent.onConfirm(invId: $invId, action: $action)';
}


}

/// @nodoc
abstract mixin class _$OnConfirmCopyWith<$Res> implements $InvitationEventCopyWith<$Res> {
  factory _$OnConfirmCopyWith(_OnConfirm value, $Res Function(_OnConfirm) _then) = __$OnConfirmCopyWithImpl;
@useResult
$Res call({
 String invId, String action
});




}
/// @nodoc
class __$OnConfirmCopyWithImpl<$Res>
    implements _$OnConfirmCopyWith<$Res> {
  __$OnConfirmCopyWithImpl(this._self, this._then);

  final _OnConfirm _self;
  final $Res Function(_OnConfirm) _then;

/// Create a copy of InvitationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? invId = null,Object? action = null,}) {
  return _then(_OnConfirm(
null == invId ? _self.invId : invId // ignore: cast_nullable_to_non_nullable
as String,null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnSendInvitation implements InvitationEvent {
  const _OnSendInvitation(this.noteId, this.subject, this.senderData, final  List<String> memberEmails): _memberEmails = memberEmails;
  

 final  String noteId;
 final  String subject;
 final  UserFieldModel senderData;
 final  List<String> _memberEmails;
 List<String> get memberEmails {
  if (_memberEmails is EqualUnmodifiableListView) return _memberEmails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberEmails);
}


/// Create a copy of InvitationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnSendInvitationCopyWith<_OnSendInvitation> get copyWith => __$OnSendInvitationCopyWithImpl<_OnSendInvitation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSendInvitation&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.senderData, senderData) || other.senderData == senderData)&&const DeepCollectionEquality().equals(other._memberEmails, _memberEmails));
}


@override
int get hashCode => Object.hash(runtimeType,noteId,subject,senderData,const DeepCollectionEquality().hash(_memberEmails));

@override
String toString() {
  return 'InvitationEvent.onSendInvitation(noteId: $noteId, subject: $subject, senderData: $senderData, memberEmails: $memberEmails)';
}


}

/// @nodoc
abstract mixin class _$OnSendInvitationCopyWith<$Res> implements $InvitationEventCopyWith<$Res> {
  factory _$OnSendInvitationCopyWith(_OnSendInvitation value, $Res Function(_OnSendInvitation) _then) = __$OnSendInvitationCopyWithImpl;
@useResult
$Res call({
 String noteId, String subject, UserFieldModel senderData, List<String> memberEmails
});




}
/// @nodoc
class __$OnSendInvitationCopyWithImpl<$Res>
    implements _$OnSendInvitationCopyWith<$Res> {
  __$OnSendInvitationCopyWithImpl(this._self, this._then);

  final _OnSendInvitation _self;
  final $Res Function(_OnSendInvitation) _then;

/// Create a copy of InvitationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? subject = null,Object? senderData = null,Object? memberEmails = null,}) {
  return _then(_OnSendInvitation(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,null == senderData ? _self.senderData : senderData // ignore: cast_nullable_to_non_nullable
as UserFieldModel,null == memberEmails ? _self._memberEmails : memberEmails // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$InvitationState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InvitationState()';
}


}

/// @nodoc
class $InvitationStateCopyWith<$Res>  {
$InvitationStateCopyWith(InvitationState _, $Res Function(InvitationState) __);
}


/// Adds pattern-matching-related methods to [InvitationState].
extension InvitationStatePatterns on InvitationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<InvitationModel> invitation)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.invitation);case _Error() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<InvitationModel> invitation)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Success():
return success(_that.invitation);case _Error():
return error(_that.error);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<InvitationModel> invitation)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.invitation);case _Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements InvitationState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InvitationState.initial()';
}


}




/// @nodoc


class _Loading implements InvitationState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InvitationState.loading()';
}


}




/// @nodoc


class _Success implements InvitationState {
  const _Success(final  List<InvitationModel> invitation): _invitation = invitation;
  

 final  List<InvitationModel> _invitation;
 List<InvitationModel> get invitation {
  if (_invitation is EqualUnmodifiableListView) return _invitation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_invitation);
}


/// Create a copy of InvitationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&const DeepCollectionEquality().equals(other._invitation, _invitation));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_invitation));

@override
String toString() {
  return 'InvitationState.success(invitation: $invitation)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $InvitationStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 List<InvitationModel> invitation
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of InvitationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? invitation = null,}) {
  return _then(_Success(
null == invitation ? _self._invitation : invitation // ignore: cast_nullable_to_non_nullable
as List<InvitationModel>,
  ));
}


}

/// @nodoc


class _Error implements InvitationState {
  const _Error(this.error);
  

 final  String error;

/// Create a copy of InvitationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'InvitationState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $InvitationStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of InvitationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_Error(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
