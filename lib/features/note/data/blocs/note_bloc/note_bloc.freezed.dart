// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteEvent()';
}


}

/// @nodoc
class $NoteEventCopyWith<$Res>  {
$NoteEventCopyWith(NoteEvent _, $Res Function(NoteEvent) __);
}


/// Adds pattern-matching-related methods to [NoteEvent].
extension NoteEventPatterns on NoteEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnFetch value)?  onFetch,TResult Function( _OnFetchStream value)?  onFetchStream,TResult Function( _OnGetNoteByDate value)?  onGetNoteByDate,TResult Function( _OnCreateNote value)?  onCreateNote,TResult Function( _OnEditNote value)?  onEditNote,TResult Function( _OnCompleteNote value)?  onCompleteNote,TResult Function( _OnDeleteMember value)?  onDeleteMember,TResult Function( _OnDeleteNote value)?  onDeleteNote,TResult Function( _OnAddMemberData value)?  onAddMemberData,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch(_that);case _OnFetchStream() when onFetchStream != null:
return onFetchStream(_that);case _OnGetNoteByDate() when onGetNoteByDate != null:
return onGetNoteByDate(_that);case _OnCreateNote() when onCreateNote != null:
return onCreateNote(_that);case _OnEditNote() when onEditNote != null:
return onEditNote(_that);case _OnCompleteNote() when onCompleteNote != null:
return onCompleteNote(_that);case _OnDeleteMember() when onDeleteMember != null:
return onDeleteMember(_that);case _OnDeleteNote() when onDeleteNote != null:
return onDeleteNote(_that);case _OnAddMemberData() when onAddMemberData != null:
return onAddMemberData(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnFetch value)  onFetch,required TResult Function( _OnFetchStream value)  onFetchStream,required TResult Function( _OnGetNoteByDate value)  onGetNoteByDate,required TResult Function( _OnCreateNote value)  onCreateNote,required TResult Function( _OnEditNote value)  onEditNote,required TResult Function( _OnCompleteNote value)  onCompleteNote,required TResult Function( _OnDeleteMember value)  onDeleteMember,required TResult Function( _OnDeleteNote value)  onDeleteNote,required TResult Function( _OnAddMemberData value)  onAddMemberData,}){
final _that = this;
switch (_that) {
case _OnFetch():
return onFetch(_that);case _OnFetchStream():
return onFetchStream(_that);case _OnGetNoteByDate():
return onGetNoteByDate(_that);case _OnCreateNote():
return onCreateNote(_that);case _OnEditNote():
return onEditNote(_that);case _OnCompleteNote():
return onCompleteNote(_that);case _OnDeleteMember():
return onDeleteMember(_that);case _OnDeleteNote():
return onDeleteNote(_that);case _OnAddMemberData():
return onAddMemberData(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnFetch value)?  onFetch,TResult? Function( _OnFetchStream value)?  onFetchStream,TResult? Function( _OnGetNoteByDate value)?  onGetNoteByDate,TResult? Function( _OnCreateNote value)?  onCreateNote,TResult? Function( _OnEditNote value)?  onEditNote,TResult? Function( _OnCompleteNote value)?  onCompleteNote,TResult? Function( _OnDeleteMember value)?  onDeleteMember,TResult? Function( _OnDeleteNote value)?  onDeleteNote,TResult? Function( _OnAddMemberData value)?  onAddMemberData,}){
final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch(_that);case _OnFetchStream() when onFetchStream != null:
return onFetchStream(_that);case _OnGetNoteByDate() when onGetNoteByDate != null:
return onGetNoteByDate(_that);case _OnCreateNote() when onCreateNote != null:
return onCreateNote(_that);case _OnEditNote() when onEditNote != null:
return onEditNote(_that);case _OnCompleteNote() when onCompleteNote != null:
return onCompleteNote(_that);case _OnDeleteMember() when onDeleteMember != null:
return onDeleteMember(_that);case _OnDeleteNote() when onDeleteNote != null:
return onDeleteNote(_that);case _OnAddMemberData() when onAddMemberData != null:
return onAddMemberData(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onFetch,TResult Function()?  onFetchStream,TResult Function()?  onGetNoteByDate,TResult Function( NoteModel requestNote,  List<String> emails)?  onCreateNote,TResult Function( NoteModel requestNote,  String id,  List<String> emails)?  onEditNote,TResult Function( String id)?  onCompleteNote,TResult Function( String noteId,  String memberId)?  onDeleteMember,TResult Function( String idNote,  String message)?  onDeleteNote,TResult Function( String noteId,  UserFieldModel memberData)?  onAddMemberData,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch();case _OnFetchStream() when onFetchStream != null:
return onFetchStream();case _OnGetNoteByDate() when onGetNoteByDate != null:
return onGetNoteByDate();case _OnCreateNote() when onCreateNote != null:
return onCreateNote(_that.requestNote,_that.emails);case _OnEditNote() when onEditNote != null:
return onEditNote(_that.requestNote,_that.id,_that.emails);case _OnCompleteNote() when onCompleteNote != null:
return onCompleteNote(_that.id);case _OnDeleteMember() when onDeleteMember != null:
return onDeleteMember(_that.noteId,_that.memberId);case _OnDeleteNote() when onDeleteNote != null:
return onDeleteNote(_that.idNote,_that.message);case _OnAddMemberData() when onAddMemberData != null:
return onAddMemberData(_that.noteId,_that.memberData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onFetch,required TResult Function()  onFetchStream,required TResult Function()  onGetNoteByDate,required TResult Function( NoteModel requestNote,  List<String> emails)  onCreateNote,required TResult Function( NoteModel requestNote,  String id,  List<String> emails)  onEditNote,required TResult Function( String id)  onCompleteNote,required TResult Function( String noteId,  String memberId)  onDeleteMember,required TResult Function( String idNote,  String message)  onDeleteNote,required TResult Function( String noteId,  UserFieldModel memberData)  onAddMemberData,}) {final _that = this;
switch (_that) {
case _OnFetch():
return onFetch();case _OnFetchStream():
return onFetchStream();case _OnGetNoteByDate():
return onGetNoteByDate();case _OnCreateNote():
return onCreateNote(_that.requestNote,_that.emails);case _OnEditNote():
return onEditNote(_that.requestNote,_that.id,_that.emails);case _OnCompleteNote():
return onCompleteNote(_that.id);case _OnDeleteMember():
return onDeleteMember(_that.noteId,_that.memberId);case _OnDeleteNote():
return onDeleteNote(_that.idNote,_that.message);case _OnAddMemberData():
return onAddMemberData(_that.noteId,_that.memberData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onFetch,TResult? Function()?  onFetchStream,TResult? Function()?  onGetNoteByDate,TResult? Function( NoteModel requestNote,  List<String> emails)?  onCreateNote,TResult? Function( NoteModel requestNote,  String id,  List<String> emails)?  onEditNote,TResult? Function( String id)?  onCompleteNote,TResult? Function( String noteId,  String memberId)?  onDeleteMember,TResult? Function( String idNote,  String message)?  onDeleteNote,TResult? Function( String noteId,  UserFieldModel memberData)?  onAddMemberData,}) {final _that = this;
switch (_that) {
case _OnFetch() when onFetch != null:
return onFetch();case _OnFetchStream() when onFetchStream != null:
return onFetchStream();case _OnGetNoteByDate() when onGetNoteByDate != null:
return onGetNoteByDate();case _OnCreateNote() when onCreateNote != null:
return onCreateNote(_that.requestNote,_that.emails);case _OnEditNote() when onEditNote != null:
return onEditNote(_that.requestNote,_that.id,_that.emails);case _OnCompleteNote() when onCompleteNote != null:
return onCompleteNote(_that.id);case _OnDeleteMember() when onDeleteMember != null:
return onDeleteMember(_that.noteId,_that.memberId);case _OnDeleteNote() when onDeleteNote != null:
return onDeleteNote(_that.idNote,_that.message);case _OnAddMemberData() when onAddMemberData != null:
return onAddMemberData(_that.noteId,_that.memberData);case _:
  return null;

}
}

}

/// @nodoc


class _OnFetch implements NoteEvent {
  const _OnFetch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnFetch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteEvent.onFetch()';
}


}




/// @nodoc


class _OnFetchStream implements NoteEvent {
  const _OnFetchStream();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnFetchStream);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteEvent.onFetchStream()';
}


}




/// @nodoc


class _OnGetNoteByDate implements NoteEvent {
  const _OnGetNoteByDate();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnGetNoteByDate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteEvent.onGetNoteByDate()';
}


}




/// @nodoc


class _OnCreateNote implements NoteEvent {
  const _OnCreateNote(this.requestNote, final  List<String> emails): _emails = emails;
  

 final  NoteModel requestNote;
 final  List<String> _emails;
 List<String> get emails {
  if (_emails is EqualUnmodifiableListView) return _emails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_emails);
}


/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnCreateNoteCopyWith<_OnCreateNote> get copyWith => __$OnCreateNoteCopyWithImpl<_OnCreateNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnCreateNote&&(identical(other.requestNote, requestNote) || other.requestNote == requestNote)&&const DeepCollectionEquality().equals(other._emails, _emails));
}


@override
int get hashCode => Object.hash(runtimeType,requestNote,const DeepCollectionEquality().hash(_emails));

@override
String toString() {
  return 'NoteEvent.onCreateNote(requestNote: $requestNote, emails: $emails)';
}


}

/// @nodoc
abstract mixin class _$OnCreateNoteCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$OnCreateNoteCopyWith(_OnCreateNote value, $Res Function(_OnCreateNote) _then) = __$OnCreateNoteCopyWithImpl;
@useResult
$Res call({
 NoteModel requestNote, List<String> emails
});




}
/// @nodoc
class __$OnCreateNoteCopyWithImpl<$Res>
    implements _$OnCreateNoteCopyWith<$Res> {
  __$OnCreateNoteCopyWithImpl(this._self, this._then);

  final _OnCreateNote _self;
  final $Res Function(_OnCreateNote) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requestNote = null,Object? emails = null,}) {
  return _then(_OnCreateNote(
null == requestNote ? _self.requestNote : requestNote // ignore: cast_nullable_to_non_nullable
as NoteModel,null == emails ? _self._emails : emails // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _OnEditNote implements NoteEvent {
  const _OnEditNote(this.requestNote, this.id, final  List<String> emails): _emails = emails;
  

 final  NoteModel requestNote;
 final  String id;
 final  List<String> _emails;
 List<String> get emails {
  if (_emails is EqualUnmodifiableListView) return _emails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_emails);
}


/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnEditNoteCopyWith<_OnEditNote> get copyWith => __$OnEditNoteCopyWithImpl<_OnEditNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnEditNote&&(identical(other.requestNote, requestNote) || other.requestNote == requestNote)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._emails, _emails));
}


@override
int get hashCode => Object.hash(runtimeType,requestNote,id,const DeepCollectionEquality().hash(_emails));

@override
String toString() {
  return 'NoteEvent.onEditNote(requestNote: $requestNote, id: $id, emails: $emails)';
}


}

/// @nodoc
abstract mixin class _$OnEditNoteCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$OnEditNoteCopyWith(_OnEditNote value, $Res Function(_OnEditNote) _then) = __$OnEditNoteCopyWithImpl;
@useResult
$Res call({
 NoteModel requestNote, String id, List<String> emails
});




}
/// @nodoc
class __$OnEditNoteCopyWithImpl<$Res>
    implements _$OnEditNoteCopyWith<$Res> {
  __$OnEditNoteCopyWithImpl(this._self, this._then);

  final _OnEditNote _self;
  final $Res Function(_OnEditNote) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requestNote = null,Object? id = null,Object? emails = null,}) {
  return _then(_OnEditNote(
null == requestNote ? _self.requestNote : requestNote // ignore: cast_nullable_to_non_nullable
as NoteModel,null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,null == emails ? _self._emails : emails // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _OnCompleteNote implements NoteEvent {
  const _OnCompleteNote(this.id);
  

 final  String id;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnCompleteNoteCopyWith<_OnCompleteNote> get copyWith => __$OnCompleteNoteCopyWithImpl<_OnCompleteNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnCompleteNote&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'NoteEvent.onCompleteNote(id: $id)';
}


}

/// @nodoc
abstract mixin class _$OnCompleteNoteCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$OnCompleteNoteCopyWith(_OnCompleteNote value, $Res Function(_OnCompleteNote) _then) = __$OnCompleteNoteCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$OnCompleteNoteCopyWithImpl<$Res>
    implements _$OnCompleteNoteCopyWith<$Res> {
  __$OnCompleteNoteCopyWithImpl(this._self, this._then);

  final _OnCompleteNote _self;
  final $Res Function(_OnCompleteNote) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_OnCompleteNote(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnDeleteMember implements NoteEvent {
  const _OnDeleteMember(this.noteId, this.memberId);
  

 final  String noteId;
 final  String memberId;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnDeleteMemberCopyWith<_OnDeleteMember> get copyWith => __$OnDeleteMemberCopyWithImpl<_OnDeleteMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnDeleteMember&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.memberId, memberId) || other.memberId == memberId));
}


@override
int get hashCode => Object.hash(runtimeType,noteId,memberId);

@override
String toString() {
  return 'NoteEvent.onDeleteMember(noteId: $noteId, memberId: $memberId)';
}


}

/// @nodoc
abstract mixin class _$OnDeleteMemberCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$OnDeleteMemberCopyWith(_OnDeleteMember value, $Res Function(_OnDeleteMember) _then) = __$OnDeleteMemberCopyWithImpl;
@useResult
$Res call({
 String noteId, String memberId
});




}
/// @nodoc
class __$OnDeleteMemberCopyWithImpl<$Res>
    implements _$OnDeleteMemberCopyWith<$Res> {
  __$OnDeleteMemberCopyWithImpl(this._self, this._then);

  final _OnDeleteMember _self;
  final $Res Function(_OnDeleteMember) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? memberId = null,}) {
  return _then(_OnDeleteMember(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnDeleteNote implements NoteEvent {
  const _OnDeleteNote(this.idNote, this.message);
  

 final  String idNote;
 final  String message;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnDeleteNoteCopyWith<_OnDeleteNote> get copyWith => __$OnDeleteNoteCopyWithImpl<_OnDeleteNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnDeleteNote&&(identical(other.idNote, idNote) || other.idNote == idNote)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,idNote,message);

@override
String toString() {
  return 'NoteEvent.onDeleteNote(idNote: $idNote, message: $message)';
}


}

/// @nodoc
abstract mixin class _$OnDeleteNoteCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$OnDeleteNoteCopyWith(_OnDeleteNote value, $Res Function(_OnDeleteNote) _then) = __$OnDeleteNoteCopyWithImpl;
@useResult
$Res call({
 String idNote, String message
});




}
/// @nodoc
class __$OnDeleteNoteCopyWithImpl<$Res>
    implements _$OnDeleteNoteCopyWith<$Res> {
  __$OnDeleteNoteCopyWithImpl(this._self, this._then);

  final _OnDeleteNote _self;
  final $Res Function(_OnDeleteNote) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? idNote = null,Object? message = null,}) {
  return _then(_OnDeleteNote(
null == idNote ? _self.idNote : idNote // ignore: cast_nullable_to_non_nullable
as String,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnAddMemberData implements NoteEvent {
  const _OnAddMemberData(this.noteId, this.memberData);
  

 final  String noteId;
 final  UserFieldModel memberData;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnAddMemberDataCopyWith<_OnAddMemberData> get copyWith => __$OnAddMemberDataCopyWithImpl<_OnAddMemberData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnAddMemberData&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.memberData, memberData) || other.memberData == memberData));
}


@override
int get hashCode => Object.hash(runtimeType,noteId,memberData);

@override
String toString() {
  return 'NoteEvent.onAddMemberData(noteId: $noteId, memberData: $memberData)';
}


}

/// @nodoc
abstract mixin class _$OnAddMemberDataCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$OnAddMemberDataCopyWith(_OnAddMemberData value, $Res Function(_OnAddMemberData) _then) = __$OnAddMemberDataCopyWithImpl;
@useResult
$Res call({
 String noteId, UserFieldModel memberData
});




}
/// @nodoc
class __$OnAddMemberDataCopyWithImpl<$Res>
    implements _$OnAddMemberDataCopyWith<$Res> {
  __$OnAddMemberDataCopyWithImpl(this._self, this._then);

  final _OnAddMemberData _self;
  final $Res Function(_OnAddMemberData) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? memberData = null,}) {
  return _then(_OnAddMemberData(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,null == memberData ? _self.memberData : memberData // ignore: cast_nullable_to_non_nullable
as UserFieldModel,
  ));
}


}

/// @nodoc
mixin _$NoteState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState()';
}


}

/// @nodoc
class $NoteStateCopyWith<$Res>  {
$NoteStateCopyWith(NoteState _, $Res Function(NoteState) __);
}


/// Adds pattern-matching-related methods to [NoteState].
extension NoteStatePatterns on NoteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _SuccessPost value)?  successPost,TResult Function( _Success value)?  success,TResult Function( _UpcomingNote value)?  upcomingNote,TResult Function( _PassedNote value)?  passedNote,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _SuccessPost() when successPost != null:
return successPost(_that);case _Success() when success != null:
return success(_that);case _UpcomingNote() when upcomingNote != null:
return upcomingNote(_that);case _PassedNote() when passedNote != null:
return passedNote(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _SuccessPost value)  successPost,required TResult Function( _Success value)  success,required TResult Function( _UpcomingNote value)  upcomingNote,required TResult Function( _PassedNote value)  passedNote,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _SuccessPost():
return successPost(_that);case _Success():
return success(_that);case _UpcomingNote():
return upcomingNote(_that);case _PassedNote():
return passedNote(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _SuccessPost value)?  successPost,TResult? Function( _Success value)?  success,TResult? Function( _UpcomingNote value)?  upcomingNote,TResult? Function( _PassedNote value)?  passedNote,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _SuccessPost() when successPost != null:
return successPost(_that);case _Success() when success != null:
return success(_that);case _UpcomingNote() when upcomingNote != null:
return upcomingNote(_that);case _PassedNote() when passedNote != null:
return passedNote(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  successPost,TResult Function( List<NoteModel> noteModel,  ProfileModel userData)?  success,TResult Function( List<NoteModel> upcomingNote)?  upcomingNote,TResult Function( List<NoteModel> passedNote)?  passedNote,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _SuccessPost() when successPost != null:
return successPost();case _Success() when success != null:
return success(_that.noteModel,_that.userData);case _UpcomingNote() when upcomingNote != null:
return upcomingNote(_that.upcomingNote);case _PassedNote() when passedNote != null:
return passedNote(_that.passedNote);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  successPost,required TResult Function( List<NoteModel> noteModel,  ProfileModel userData)  success,required TResult Function( List<NoteModel> upcomingNote)  upcomingNote,required TResult Function( List<NoteModel> passedNote)  passedNote,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _SuccessPost():
return successPost();case _Success():
return success(_that.noteModel,_that.userData);case _UpcomingNote():
return upcomingNote(_that.upcomingNote);case _PassedNote():
return passedNote(_that.passedNote);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  successPost,TResult? Function( List<NoteModel> noteModel,  ProfileModel userData)?  success,TResult? Function( List<NoteModel> upcomingNote)?  upcomingNote,TResult? Function( List<NoteModel> passedNote)?  passedNote,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _SuccessPost() when successPost != null:
return successPost();case _Success() when success != null:
return success(_that.noteModel,_that.userData);case _UpcomingNote() when upcomingNote != null:
return upcomingNote(_that.upcomingNote);case _PassedNote() when passedNote != null:
return passedNote(_that.passedNote);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NoteState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.initial()';
}


}




/// @nodoc


class _Loading implements NoteState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.loading()';
}


}




/// @nodoc


class _SuccessPost implements NoteState {
  const _SuccessPost();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessPost);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.successPost()';
}


}




/// @nodoc


class _Success implements NoteState {
  const _Success(final  List<NoteModel> noteModel, this.userData): _noteModel = noteModel;
  

 final  List<NoteModel> _noteModel;
 List<NoteModel> get noteModel {
  if (_noteModel is EqualUnmodifiableListView) return _noteModel;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_noteModel);
}

 final  ProfileModel userData;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&const DeepCollectionEquality().equals(other._noteModel, _noteModel)&&(identical(other.userData, userData) || other.userData == userData));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_noteModel),userData);

@override
String toString() {
  return 'NoteState.success(noteModel: $noteModel, userData: $userData)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 List<NoteModel> noteModel, ProfileModel userData
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteModel = null,Object? userData = null,}) {
  return _then(_Success(
null == noteModel ? _self._noteModel : noteModel // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,null == userData ? _self.userData : userData // ignore: cast_nullable_to_non_nullable
as ProfileModel,
  ));
}


}

/// @nodoc


class _UpcomingNote implements NoteState {
  const _UpcomingNote(final  List<NoteModel> upcomingNote): _upcomingNote = upcomingNote;
  

 final  List<NoteModel> _upcomingNote;
 List<NoteModel> get upcomingNote {
  if (_upcomingNote is EqualUnmodifiableListView) return _upcomingNote;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcomingNote);
}


/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingNoteCopyWith<_UpcomingNote> get copyWith => __$UpcomingNoteCopyWithImpl<_UpcomingNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingNote&&const DeepCollectionEquality().equals(other._upcomingNote, _upcomingNote));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_upcomingNote));

@override
String toString() {
  return 'NoteState.upcomingNote(upcomingNote: $upcomingNote)';
}


}

/// @nodoc
abstract mixin class _$UpcomingNoteCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$UpcomingNoteCopyWith(_UpcomingNote value, $Res Function(_UpcomingNote) _then) = __$UpcomingNoteCopyWithImpl;
@useResult
$Res call({
 List<NoteModel> upcomingNote
});




}
/// @nodoc
class __$UpcomingNoteCopyWithImpl<$Res>
    implements _$UpcomingNoteCopyWith<$Res> {
  __$UpcomingNoteCopyWithImpl(this._self, this._then);

  final _UpcomingNote _self;
  final $Res Function(_UpcomingNote) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? upcomingNote = null,}) {
  return _then(_UpcomingNote(
null == upcomingNote ? _self._upcomingNote : upcomingNote // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,
  ));
}


}

/// @nodoc


class _PassedNote implements NoteState {
  const _PassedNote(final  List<NoteModel> passedNote): _passedNote = passedNote;
  

 final  List<NoteModel> _passedNote;
 List<NoteModel> get passedNote {
  if (_passedNote is EqualUnmodifiableListView) return _passedNote;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_passedNote);
}


/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassedNoteCopyWith<_PassedNote> get copyWith => __$PassedNoteCopyWithImpl<_PassedNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassedNote&&const DeepCollectionEquality().equals(other._passedNote, _passedNote));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_passedNote));

@override
String toString() {
  return 'NoteState.passedNote(passedNote: $passedNote)';
}


}

/// @nodoc
abstract mixin class _$PassedNoteCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$PassedNoteCopyWith(_PassedNote value, $Res Function(_PassedNote) _then) = __$PassedNoteCopyWithImpl;
@useResult
$Res call({
 List<NoteModel> passedNote
});




}
/// @nodoc
class __$PassedNoteCopyWithImpl<$Res>
    implements _$PassedNoteCopyWith<$Res> {
  __$PassedNoteCopyWithImpl(this._self, this._then);

  final _PassedNote _self;
  final $Res Function(_PassedNote) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? passedNote = null,}) {
  return _then(_PassedNote(
null == passedNote ? _self._passedNote : passedNote // ignore: cast_nullable_to_non_nullable
as List<NoteModel>,
  ));
}


}

/// @nodoc


class _Error implements NoteState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of NoteState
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
  return 'NoteState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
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

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
