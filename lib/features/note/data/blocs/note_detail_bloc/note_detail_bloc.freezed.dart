// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteDetailEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDetailEvent()';
}


}

/// @nodoc
class $NoteDetailEventCopyWith<$Res>  {
$NoteDetailEventCopyWith(NoteDetailEvent _, $Res Function(NoteDetailEvent) __);
}


/// Adds pattern-matching-related methods to [NoteDetailEvent].
extension NoteDetailEventPatterns on NoteDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _OnGetNoteDetail value)?  onGetNoteDetail,TResult Function( _OnUpdateStatus value)?  onUpdateStatus,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _OnGetNoteDetail() when onGetNoteDetail != null:
return onGetNoteDetail(_that);case _OnUpdateStatus() when onUpdateStatus != null:
return onUpdateStatus(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _OnGetNoteDetail value)  onGetNoteDetail,required TResult Function( _OnUpdateStatus value)  onUpdateStatus,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _OnGetNoteDetail():
return onGetNoteDetail(_that);case _OnUpdateStatus():
return onUpdateStatus(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _OnGetNoteDetail value)?  onGetNoteDetail,TResult? Function( _OnUpdateStatus value)?  onUpdateStatus,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _OnGetNoteDetail() when onGetNoteDetail != null:
return onGetNoteDetail(_that);case _OnUpdateStatus() when onUpdateStatus != null:
return onUpdateStatus(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String noteId)?  onGetNoteDetail,TResult Function( String noteId)?  onUpdateStatus,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _OnGetNoteDetail() when onGetNoteDetail != null:
return onGetNoteDetail(_that.noteId);case _OnUpdateStatus() when onUpdateStatus != null:
return onUpdateStatus(_that.noteId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String noteId)  onGetNoteDetail,required TResult Function( String noteId)  onUpdateStatus,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _OnGetNoteDetail():
return onGetNoteDetail(_that.noteId);case _OnUpdateStatus():
return onUpdateStatus(_that.noteId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String noteId)?  onGetNoteDetail,TResult? Function( String noteId)?  onUpdateStatus,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _OnGetNoteDetail() when onGetNoteDetail != null:
return onGetNoteDetail(_that.noteId);case _OnUpdateStatus() when onUpdateStatus != null:
return onUpdateStatus(_that.noteId);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements NoteDetailEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDetailEvent.started()';
}


}




/// @nodoc


class _OnGetNoteDetail implements NoteDetailEvent {
  const _OnGetNoteDetail(this.noteId);
  

 final  String noteId;

/// Create a copy of NoteDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnGetNoteDetailCopyWith<_OnGetNoteDetail> get copyWith => __$OnGetNoteDetailCopyWithImpl<_OnGetNoteDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnGetNoteDetail&&(identical(other.noteId, noteId) || other.noteId == noteId));
}


@override
int get hashCode => Object.hash(runtimeType,noteId);

@override
String toString() {
  return 'NoteDetailEvent.onGetNoteDetail(noteId: $noteId)';
}


}

/// @nodoc
abstract mixin class _$OnGetNoteDetailCopyWith<$Res> implements $NoteDetailEventCopyWith<$Res> {
  factory _$OnGetNoteDetailCopyWith(_OnGetNoteDetail value, $Res Function(_OnGetNoteDetail) _then) = __$OnGetNoteDetailCopyWithImpl;
@useResult
$Res call({
 String noteId
});




}
/// @nodoc
class __$OnGetNoteDetailCopyWithImpl<$Res>
    implements _$OnGetNoteDetailCopyWith<$Res> {
  __$OnGetNoteDetailCopyWithImpl(this._self, this._then);

  final _OnGetNoteDetail _self;
  final $Res Function(_OnGetNoteDetail) _then;

/// Create a copy of NoteDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,}) {
  return _then(_OnGetNoteDetail(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnUpdateStatus implements NoteDetailEvent {
  const _OnUpdateStatus(this.noteId);
  

 final  String noteId;

/// Create a copy of NoteDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnUpdateStatusCopyWith<_OnUpdateStatus> get copyWith => __$OnUpdateStatusCopyWithImpl<_OnUpdateStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnUpdateStatus&&(identical(other.noteId, noteId) || other.noteId == noteId));
}


@override
int get hashCode => Object.hash(runtimeType,noteId);

@override
String toString() {
  return 'NoteDetailEvent.onUpdateStatus(noteId: $noteId)';
}


}

/// @nodoc
abstract mixin class _$OnUpdateStatusCopyWith<$Res> implements $NoteDetailEventCopyWith<$Res> {
  factory _$OnUpdateStatusCopyWith(_OnUpdateStatus value, $Res Function(_OnUpdateStatus) _then) = __$OnUpdateStatusCopyWithImpl;
@useResult
$Res call({
 String noteId
});




}
/// @nodoc
class __$OnUpdateStatusCopyWithImpl<$Res>
    implements _$OnUpdateStatusCopyWith<$Res> {
  __$OnUpdateStatusCopyWithImpl(this._self, this._then);

  final _OnUpdateStatus _self;
  final $Res Function(_OnUpdateStatus) _then;

/// Create a copy of NoteDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,}) {
  return _then(_OnUpdateStatus(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$NoteDetailState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDetailState()';
}


}

/// @nodoc
class $NoteDetailStateCopyWith<$Res>  {
$NoteDetailStateCopyWith(NoteDetailState _, $Res Function(NoteDetailState) __);
}


/// Adds pattern-matching-related methods to [NoteDetailState].
extension NoteDetailStatePatterns on NoteDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _SuccessPost value)?  successPost,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _SuccessPost() when successPost != null:
return successPost(_that);case _Success() when success != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _SuccessPost value)  successPost,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _SuccessPost():
return successPost(_that);case _Success():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _SuccessPost value)?  successPost,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _SuccessPost() when successPost != null:
return successPost(_that);case _Success() when success != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  successPost,TResult Function( NoteModel noteDetail)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _SuccessPost() when successPost != null:
return successPost();case _Success() when success != null:
return success(_that.noteDetail);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  successPost,required TResult Function( NoteModel noteDetail)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _SuccessPost():
return successPost();case _Success():
return success(_that.noteDetail);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  successPost,TResult? Function( NoteModel noteDetail)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _SuccessPost() when successPost != null:
return successPost();case _Success() when success != null:
return success(_that.noteDetail);case _Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NoteDetailState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDetailState.initial()';
}


}




/// @nodoc


class _Loading implements NoteDetailState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDetailState.loading()';
}


}




/// @nodoc


class _SuccessPost implements NoteDetailState {
  const _SuccessPost();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessPost);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDetailState.successPost()';
}


}




/// @nodoc


class _Success implements NoteDetailState {
  const _Success(this.noteDetail);
  

 final  NoteModel noteDetail;

/// Create a copy of NoteDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.noteDetail, noteDetail) || other.noteDetail == noteDetail));
}


@override
int get hashCode => Object.hash(runtimeType,noteDetail);

@override
String toString() {
  return 'NoteDetailState.success(noteDetail: $noteDetail)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $NoteDetailStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 NoteModel noteDetail
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of NoteDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteDetail = null,}) {
  return _then(_Success(
null == noteDetail ? _self.noteDetail : noteDetail // ignore: cast_nullable_to_non_nullable
as NoteModel,
  ));
}


}

/// @nodoc


class _Error implements NoteDetailState {
  const _Error(this.error);
  

 final  String error;

/// Create a copy of NoteDetailState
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
  return 'NoteDetailState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $NoteDetailStateCopyWith<$Res> {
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

/// Create a copy of NoteDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_Error(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
