// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnStarted value)?  onStarted,TResult Function( _OnGetUserById value)?  onGetUserById,TResult Function( _OnEditProfile value)?  onEditProfile,TResult Function( _OnEditPassword value)?  onEditPassword,TResult Function( _OnEditImage value)?  onEditImage,TResult Function( _OnNoteReduction value)?  onNoteReduction,TResult Function( _OnAddPoint value)?  onAddPoint,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnStarted() when onStarted != null:
return onStarted(_that);case _OnGetUserById() when onGetUserById != null:
return onGetUserById(_that);case _OnEditProfile() when onEditProfile != null:
return onEditProfile(_that);case _OnEditPassword() when onEditPassword != null:
return onEditPassword(_that);case _OnEditImage() when onEditImage != null:
return onEditImage(_that);case _OnNoteReduction() when onNoteReduction != null:
return onNoteReduction(_that);case _OnAddPoint() when onAddPoint != null:
return onAddPoint(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnStarted value)  onStarted,required TResult Function( _OnGetUserById value)  onGetUserById,required TResult Function( _OnEditProfile value)  onEditProfile,required TResult Function( _OnEditPassword value)  onEditPassword,required TResult Function( _OnEditImage value)  onEditImage,required TResult Function( _OnNoteReduction value)  onNoteReduction,required TResult Function( _OnAddPoint value)  onAddPoint,}){
final _that = this;
switch (_that) {
case _OnStarted():
return onStarted(_that);case _OnGetUserById():
return onGetUserById(_that);case _OnEditProfile():
return onEditProfile(_that);case _OnEditPassword():
return onEditPassword(_that);case _OnEditImage():
return onEditImage(_that);case _OnNoteReduction():
return onNoteReduction(_that);case _OnAddPoint():
return onAddPoint(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnStarted value)?  onStarted,TResult? Function( _OnGetUserById value)?  onGetUserById,TResult? Function( _OnEditProfile value)?  onEditProfile,TResult? Function( _OnEditPassword value)?  onEditPassword,TResult? Function( _OnEditImage value)?  onEditImage,TResult? Function( _OnNoteReduction value)?  onNoteReduction,TResult? Function( _OnAddPoint value)?  onAddPoint,}){
final _that = this;
switch (_that) {
case _OnStarted() when onStarted != null:
return onStarted(_that);case _OnGetUserById() when onGetUserById != null:
return onGetUserById(_that);case _OnEditProfile() when onEditProfile != null:
return onEditProfile(_that);case _OnEditPassword() when onEditPassword != null:
return onEditPassword(_that);case _OnEditImage() when onEditImage != null:
return onEditImage(_that);case _OnNoteReduction() when onNoteReduction != null:
return onNoteReduction(_that);case _OnAddPoint() when onAddPoint != null:
return onAddPoint(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onStarted,TResult Function( String userId)?  onGetUserById,TResult Function( ProfileModel user)?  onEditProfile,TResult Function( String newPassword)?  onEditPassword,TResult Function( File file)?  onEditImage,TResult Function()?  onNoteReduction,TResult Function()?  onAddPoint,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnStarted() when onStarted != null:
return onStarted();case _OnGetUserById() when onGetUserById != null:
return onGetUserById(_that.userId);case _OnEditProfile() when onEditProfile != null:
return onEditProfile(_that.user);case _OnEditPassword() when onEditPassword != null:
return onEditPassword(_that.newPassword);case _OnEditImage() when onEditImage != null:
return onEditImage(_that.file);case _OnNoteReduction() when onNoteReduction != null:
return onNoteReduction();case _OnAddPoint() when onAddPoint != null:
return onAddPoint();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onStarted,required TResult Function( String userId)  onGetUserById,required TResult Function( ProfileModel user)  onEditProfile,required TResult Function( String newPassword)  onEditPassword,required TResult Function( File file)  onEditImage,required TResult Function()  onNoteReduction,required TResult Function()  onAddPoint,}) {final _that = this;
switch (_that) {
case _OnStarted():
return onStarted();case _OnGetUserById():
return onGetUserById(_that.userId);case _OnEditProfile():
return onEditProfile(_that.user);case _OnEditPassword():
return onEditPassword(_that.newPassword);case _OnEditImage():
return onEditImage(_that.file);case _OnNoteReduction():
return onNoteReduction();case _OnAddPoint():
return onAddPoint();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onStarted,TResult? Function( String userId)?  onGetUserById,TResult? Function( ProfileModel user)?  onEditProfile,TResult? Function( String newPassword)?  onEditPassword,TResult? Function( File file)?  onEditImage,TResult? Function()?  onNoteReduction,TResult? Function()?  onAddPoint,}) {final _that = this;
switch (_that) {
case _OnStarted() when onStarted != null:
return onStarted();case _OnGetUserById() when onGetUserById != null:
return onGetUserById(_that.userId);case _OnEditProfile() when onEditProfile != null:
return onEditProfile(_that.user);case _OnEditPassword() when onEditPassword != null:
return onEditPassword(_that.newPassword);case _OnEditImage() when onEditImage != null:
return onEditImage(_that.file);case _OnNoteReduction() when onNoteReduction != null:
return onNoteReduction();case _OnAddPoint() when onAddPoint != null:
return onAddPoint();case _:
  return null;

}
}

}

/// @nodoc


class _OnStarted implements ProfileEvent {
  const _OnStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.onStarted()';
}


}




/// @nodoc


class _OnGetUserById implements ProfileEvent {
  const _OnGetUserById(this.userId);
  

 final  String userId;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnGetUserByIdCopyWith<_OnGetUserById> get copyWith => __$OnGetUserByIdCopyWithImpl<_OnGetUserById>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnGetUserById&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'ProfileEvent.onGetUserById(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$OnGetUserByIdCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$OnGetUserByIdCopyWith(_OnGetUserById value, $Res Function(_OnGetUserById) _then) = __$OnGetUserByIdCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$OnGetUserByIdCopyWithImpl<$Res>
    implements _$OnGetUserByIdCopyWith<$Res> {
  __$OnGetUserByIdCopyWithImpl(this._self, this._then);

  final _OnGetUserById _self;
  final $Res Function(_OnGetUserById) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_OnGetUserById(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnEditProfile implements ProfileEvent {
  const _OnEditProfile(this.user);
  

 final  ProfileModel user;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnEditProfileCopyWith<_OnEditProfile> get copyWith => __$OnEditProfileCopyWithImpl<_OnEditProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnEditProfile&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'ProfileEvent.onEditProfile(user: $user)';
}


}

/// @nodoc
abstract mixin class _$OnEditProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$OnEditProfileCopyWith(_OnEditProfile value, $Res Function(_OnEditProfile) _then) = __$OnEditProfileCopyWithImpl;
@useResult
$Res call({
 ProfileModel user
});




}
/// @nodoc
class __$OnEditProfileCopyWithImpl<$Res>
    implements _$OnEditProfileCopyWith<$Res> {
  __$OnEditProfileCopyWithImpl(this._self, this._then);

  final _OnEditProfile _self;
  final $Res Function(_OnEditProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_OnEditProfile(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ProfileModel,
  ));
}


}

/// @nodoc


class _OnEditPassword implements ProfileEvent {
  const _OnEditPassword(this.newPassword);
  

 final  String newPassword;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnEditPasswordCopyWith<_OnEditPassword> get copyWith => __$OnEditPasswordCopyWithImpl<_OnEditPassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnEditPassword&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,newPassword);

@override
String toString() {
  return 'ProfileEvent.onEditPassword(newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class _$OnEditPasswordCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$OnEditPasswordCopyWith(_OnEditPassword value, $Res Function(_OnEditPassword) _then) = __$OnEditPasswordCopyWithImpl;
@useResult
$Res call({
 String newPassword
});




}
/// @nodoc
class __$OnEditPasswordCopyWithImpl<$Res>
    implements _$OnEditPasswordCopyWith<$Res> {
  __$OnEditPasswordCopyWithImpl(this._self, this._then);

  final _OnEditPassword _self;
  final $Res Function(_OnEditPassword) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPassword = null,}) {
  return _then(_OnEditPassword(
null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnEditImage implements ProfileEvent {
  const _OnEditImage(this.file);
  

 final  File file;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnEditImageCopyWith<_OnEditImage> get copyWith => __$OnEditImageCopyWithImpl<_OnEditImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnEditImage&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode => Object.hash(runtimeType,file);

@override
String toString() {
  return 'ProfileEvent.onEditImage(file: $file)';
}


}

/// @nodoc
abstract mixin class _$OnEditImageCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$OnEditImageCopyWith(_OnEditImage value, $Res Function(_OnEditImage) _then) = __$OnEditImageCopyWithImpl;
@useResult
$Res call({
 File file
});




}
/// @nodoc
class __$OnEditImageCopyWithImpl<$Res>
    implements _$OnEditImageCopyWith<$Res> {
  __$OnEditImageCopyWithImpl(this._self, this._then);

  final _OnEditImage _self;
  final $Res Function(_OnEditImage) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(_OnEditImage(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as File,
  ));
}


}

/// @nodoc


class _OnNoteReduction implements ProfileEvent {
  const _OnNoteReduction();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnNoteReduction);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.onNoteReduction()';
}


}




/// @nodoc


class _OnAddPoint implements ProfileEvent {
  const _OnAddPoint();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnAddPoint);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.onAddPoint()';
}


}




/// @nodoc
mixin _$ProfileState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState()';
}


}

/// @nodoc
class $ProfileStateCopyWith<$Res>  {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _SuccessPost value)?  successPost,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _SuccessPost() when successPost != null:
return successPost(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _SuccessPost value)  successPost,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _SuccessPost():
return successPost(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _SuccessPost value)?  successPost,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _SuccessPost() when successPost != null:
return successPost(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ProfileModel userProfile)?  success,TResult Function()?  successPost,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.userProfile);case _SuccessPost() when successPost != null:
return successPost();case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ProfileModel userProfile)  success,required TResult Function()  successPost,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Success():
return success(_that.userProfile);case _SuccessPost():
return successPost();case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ProfileModel userProfile)?  success,TResult? Function()?  successPost,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.userProfile);case _SuccessPost() when successPost != null:
return successPost();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProfileState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.initial()';
}


}




/// @nodoc


class _Loading implements ProfileState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.loading()';
}


}




/// @nodoc


class _Success implements ProfileState {
  const _Success(this.userProfile);
  

 final  ProfileModel userProfile;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.userProfile, userProfile) || other.userProfile == userProfile));
}


@override
int get hashCode => Object.hash(runtimeType,userProfile);

@override
String toString() {
  return 'ProfileState.success(userProfile: $userProfile)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 ProfileModel userProfile
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userProfile = null,}) {
  return _then(_Success(
null == userProfile ? _self.userProfile : userProfile // ignore: cast_nullable_to_non_nullable
as ProfileModel,
  ));
}


}

/// @nodoc


class _SuccessPost implements ProfileState {
  const _SuccessPost();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessPost);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.successPost()';
}


}




/// @nodoc


class _Error implements ProfileState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProfileState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
