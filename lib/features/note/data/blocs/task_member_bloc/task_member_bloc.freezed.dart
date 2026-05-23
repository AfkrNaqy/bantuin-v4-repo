// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_member_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskMemberEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskMemberEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskMemberEvent()';
}


}

/// @nodoc
class $TaskMemberEventCopyWith<$Res>  {
$TaskMemberEventCopyWith(TaskMemberEvent _, $Res Function(TaskMemberEvent) __);
}


/// Adds pattern-matching-related methods to [TaskMemberEvent].
extension TaskMemberEventPatterns on TaskMemberEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _OnFetch value)?  onFetch,TResult Function( _OnGetTaskOnly value)?  onGetTaskOnly,TResult Function( _OnAddTask value)?  onAddTask,TResult Function( _OnGetTaskWhenMember value)?  onGetTaskWhenMember,TResult Function( _OnUploadFileTask value)?  onUploadFileTask,TResult Function( _OnDeleteFileTask value)?  onDeleteFileTask,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _OnFetch() when onFetch != null:
return onFetch(_that);case _OnGetTaskOnly() when onGetTaskOnly != null:
return onGetTaskOnly(_that);case _OnAddTask() when onAddTask != null:
return onAddTask(_that);case _OnGetTaskWhenMember() when onGetTaskWhenMember != null:
return onGetTaskWhenMember(_that);case _OnUploadFileTask() when onUploadFileTask != null:
return onUploadFileTask(_that);case _OnDeleteFileTask() when onDeleteFileTask != null:
return onDeleteFileTask(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _OnFetch value)  onFetch,required TResult Function( _OnGetTaskOnly value)  onGetTaskOnly,required TResult Function( _OnAddTask value)  onAddTask,required TResult Function( _OnGetTaskWhenMember value)  onGetTaskWhenMember,required TResult Function( _OnUploadFileTask value)  onUploadFileTask,required TResult Function( _OnDeleteFileTask value)  onDeleteFileTask,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _OnFetch():
return onFetch(_that);case _OnGetTaskOnly():
return onGetTaskOnly(_that);case _OnAddTask():
return onAddTask(_that);case _OnGetTaskWhenMember():
return onGetTaskWhenMember(_that);case _OnUploadFileTask():
return onUploadFileTask(_that);case _OnDeleteFileTask():
return onDeleteFileTask(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _OnFetch value)?  onFetch,TResult? Function( _OnGetTaskOnly value)?  onGetTaskOnly,TResult? Function( _OnAddTask value)?  onAddTask,TResult? Function( _OnGetTaskWhenMember value)?  onGetTaskWhenMember,TResult? Function( _OnUploadFileTask value)?  onUploadFileTask,TResult? Function( _OnDeleteFileTask value)?  onDeleteFileTask,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _OnFetch() when onFetch != null:
return onFetch(_that);case _OnGetTaskOnly() when onGetTaskOnly != null:
return onGetTaskOnly(_that);case _OnAddTask() when onAddTask != null:
return onAddTask(_that);case _OnGetTaskWhenMember() when onGetTaskWhenMember != null:
return onGetTaskWhenMember(_that);case _OnUploadFileTask() when onUploadFileTask != null:
return onUploadFileTask(_that);case _OnDeleteFileTask() when onDeleteFileTask != null:
return onDeleteFileTask(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String memberId,  String noteId)?  onFetch,TResult Function( String noteId)?  onGetTaskOnly,TResult Function( TaskModel request)?  onAddTask,TResult Function( String noteId)?  onGetTaskWhenMember,TResult Function( String taskId,  List<File> file,  List<String> fileName,  String noteId)?  onUploadFileTask,TResult Function( String taskId,  int fileId)?  onDeleteFileTask,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _OnFetch() when onFetch != null:
return onFetch(_that.memberId,_that.noteId);case _OnGetTaskOnly() when onGetTaskOnly != null:
return onGetTaskOnly(_that.noteId);case _OnAddTask() when onAddTask != null:
return onAddTask(_that.request);case _OnGetTaskWhenMember() when onGetTaskWhenMember != null:
return onGetTaskWhenMember(_that.noteId);case _OnUploadFileTask() when onUploadFileTask != null:
return onUploadFileTask(_that.taskId,_that.file,_that.fileName,_that.noteId);case _OnDeleteFileTask() when onDeleteFileTask != null:
return onDeleteFileTask(_that.taskId,_that.fileId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String memberId,  String noteId)  onFetch,required TResult Function( String noteId)  onGetTaskOnly,required TResult Function( TaskModel request)  onAddTask,required TResult Function( String noteId)  onGetTaskWhenMember,required TResult Function( String taskId,  List<File> file,  List<String> fileName,  String noteId)  onUploadFileTask,required TResult Function( String taskId,  int fileId)  onDeleteFileTask,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _OnFetch():
return onFetch(_that.memberId,_that.noteId);case _OnGetTaskOnly():
return onGetTaskOnly(_that.noteId);case _OnAddTask():
return onAddTask(_that.request);case _OnGetTaskWhenMember():
return onGetTaskWhenMember(_that.noteId);case _OnUploadFileTask():
return onUploadFileTask(_that.taskId,_that.file,_that.fileName,_that.noteId);case _OnDeleteFileTask():
return onDeleteFileTask(_that.taskId,_that.fileId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String memberId,  String noteId)?  onFetch,TResult? Function( String noteId)?  onGetTaskOnly,TResult? Function( TaskModel request)?  onAddTask,TResult? Function( String noteId)?  onGetTaskWhenMember,TResult? Function( String taskId,  List<File> file,  List<String> fileName,  String noteId)?  onUploadFileTask,TResult? Function( String taskId,  int fileId)?  onDeleteFileTask,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _OnFetch() when onFetch != null:
return onFetch(_that.memberId,_that.noteId);case _OnGetTaskOnly() when onGetTaskOnly != null:
return onGetTaskOnly(_that.noteId);case _OnAddTask() when onAddTask != null:
return onAddTask(_that.request);case _OnGetTaskWhenMember() when onGetTaskWhenMember != null:
return onGetTaskWhenMember(_that.noteId);case _OnUploadFileTask() when onUploadFileTask != null:
return onUploadFileTask(_that.taskId,_that.file,_that.fileName,_that.noteId);case _OnDeleteFileTask() when onDeleteFileTask != null:
return onDeleteFileTask(_that.taskId,_that.fileId);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements TaskMemberEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskMemberEvent.started()';
}


}




/// @nodoc


class _OnFetch implements TaskMemberEvent {
  const _OnFetch(this.memberId, this.noteId);
  

 final  String memberId;
 final  String noteId;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnFetchCopyWith<_OnFetch> get copyWith => __$OnFetchCopyWithImpl<_OnFetch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnFetch&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.noteId, noteId) || other.noteId == noteId));
}


@override
int get hashCode => Object.hash(runtimeType,memberId,noteId);

@override
String toString() {
  return 'TaskMemberEvent.onFetch(memberId: $memberId, noteId: $noteId)';
}


}

/// @nodoc
abstract mixin class _$OnFetchCopyWith<$Res> implements $TaskMemberEventCopyWith<$Res> {
  factory _$OnFetchCopyWith(_OnFetch value, $Res Function(_OnFetch) _then) = __$OnFetchCopyWithImpl;
@useResult
$Res call({
 String memberId, String noteId
});




}
/// @nodoc
class __$OnFetchCopyWithImpl<$Res>
    implements _$OnFetchCopyWith<$Res> {
  __$OnFetchCopyWithImpl(this._self, this._then);

  final _OnFetch _self;
  final $Res Function(_OnFetch) _then;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? noteId = null,}) {
  return _then(_OnFetch(
null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnGetTaskOnly implements TaskMemberEvent {
  const _OnGetTaskOnly(this.noteId);
  

 final  String noteId;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnGetTaskOnlyCopyWith<_OnGetTaskOnly> get copyWith => __$OnGetTaskOnlyCopyWithImpl<_OnGetTaskOnly>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnGetTaskOnly&&(identical(other.noteId, noteId) || other.noteId == noteId));
}


@override
int get hashCode => Object.hash(runtimeType,noteId);

@override
String toString() {
  return 'TaskMemberEvent.onGetTaskOnly(noteId: $noteId)';
}


}

/// @nodoc
abstract mixin class _$OnGetTaskOnlyCopyWith<$Res> implements $TaskMemberEventCopyWith<$Res> {
  factory _$OnGetTaskOnlyCopyWith(_OnGetTaskOnly value, $Res Function(_OnGetTaskOnly) _then) = __$OnGetTaskOnlyCopyWithImpl;
@useResult
$Res call({
 String noteId
});




}
/// @nodoc
class __$OnGetTaskOnlyCopyWithImpl<$Res>
    implements _$OnGetTaskOnlyCopyWith<$Res> {
  __$OnGetTaskOnlyCopyWithImpl(this._self, this._then);

  final _OnGetTaskOnly _self;
  final $Res Function(_OnGetTaskOnly) _then;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,}) {
  return _then(_OnGetTaskOnly(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnAddTask implements TaskMemberEvent {
  const _OnAddTask(this.request);
  

 final  TaskModel request;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnAddTaskCopyWith<_OnAddTask> get copyWith => __$OnAddTaskCopyWithImpl<_OnAddTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnAddTask&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'TaskMemberEvent.onAddTask(request: $request)';
}


}

/// @nodoc
abstract mixin class _$OnAddTaskCopyWith<$Res> implements $TaskMemberEventCopyWith<$Res> {
  factory _$OnAddTaskCopyWith(_OnAddTask value, $Res Function(_OnAddTask) _then) = __$OnAddTaskCopyWithImpl;
@useResult
$Res call({
 TaskModel request
});




}
/// @nodoc
class __$OnAddTaskCopyWithImpl<$Res>
    implements _$OnAddTaskCopyWith<$Res> {
  __$OnAddTaskCopyWithImpl(this._self, this._then);

  final _OnAddTask _self;
  final $Res Function(_OnAddTask) _then;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_OnAddTask(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as TaskModel,
  ));
}


}

/// @nodoc


class _OnGetTaskWhenMember implements TaskMemberEvent {
  const _OnGetTaskWhenMember(this.noteId);
  

 final  String noteId;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnGetTaskWhenMemberCopyWith<_OnGetTaskWhenMember> get copyWith => __$OnGetTaskWhenMemberCopyWithImpl<_OnGetTaskWhenMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnGetTaskWhenMember&&(identical(other.noteId, noteId) || other.noteId == noteId));
}


@override
int get hashCode => Object.hash(runtimeType,noteId);

@override
String toString() {
  return 'TaskMemberEvent.onGetTaskWhenMember(noteId: $noteId)';
}


}

/// @nodoc
abstract mixin class _$OnGetTaskWhenMemberCopyWith<$Res> implements $TaskMemberEventCopyWith<$Res> {
  factory _$OnGetTaskWhenMemberCopyWith(_OnGetTaskWhenMember value, $Res Function(_OnGetTaskWhenMember) _then) = __$OnGetTaskWhenMemberCopyWithImpl;
@useResult
$Res call({
 String noteId
});




}
/// @nodoc
class __$OnGetTaskWhenMemberCopyWithImpl<$Res>
    implements _$OnGetTaskWhenMemberCopyWith<$Res> {
  __$OnGetTaskWhenMemberCopyWithImpl(this._self, this._then);

  final _OnGetTaskWhenMember _self;
  final $Res Function(_OnGetTaskWhenMember) _then;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,}) {
  return _then(_OnGetTaskWhenMember(
null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnUploadFileTask implements TaskMemberEvent {
  const _OnUploadFileTask(this.taskId, final  List<File> file, final  List<String> fileName, this.noteId): _file = file,_fileName = fileName;
  

 final  String taskId;
 final  List<File> _file;
 List<File> get file {
  if (_file is EqualUnmodifiableListView) return _file;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_file);
}

 final  List<String> _fileName;
 List<String> get fileName {
  if (_fileName is EqualUnmodifiableListView) return _fileName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fileName);
}

 final  String noteId;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnUploadFileTaskCopyWith<_OnUploadFileTask> get copyWith => __$OnUploadFileTaskCopyWithImpl<_OnUploadFileTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnUploadFileTask&&(identical(other.taskId, taskId) || other.taskId == taskId)&&const DeepCollectionEquality().equals(other._file, _file)&&const DeepCollectionEquality().equals(other._fileName, _fileName)&&(identical(other.noteId, noteId) || other.noteId == noteId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId,const DeepCollectionEquality().hash(_file),const DeepCollectionEquality().hash(_fileName),noteId);

@override
String toString() {
  return 'TaskMemberEvent.onUploadFileTask(taskId: $taskId, file: $file, fileName: $fileName, noteId: $noteId)';
}


}

/// @nodoc
abstract mixin class _$OnUploadFileTaskCopyWith<$Res> implements $TaskMemberEventCopyWith<$Res> {
  factory _$OnUploadFileTaskCopyWith(_OnUploadFileTask value, $Res Function(_OnUploadFileTask) _then) = __$OnUploadFileTaskCopyWithImpl;
@useResult
$Res call({
 String taskId, List<File> file, List<String> fileName, String noteId
});




}
/// @nodoc
class __$OnUploadFileTaskCopyWithImpl<$Res>
    implements _$OnUploadFileTaskCopyWith<$Res> {
  __$OnUploadFileTaskCopyWithImpl(this._self, this._then);

  final _OnUploadFileTask _self;
  final $Res Function(_OnUploadFileTask) _then;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? file = null,Object? fileName = null,Object? noteId = null,}) {
  return _then(_OnUploadFileTask(
null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,null == file ? _self._file : file // ignore: cast_nullable_to_non_nullable
as List<File>,null == fileName ? _self._fileName : fileName // ignore: cast_nullable_to_non_nullable
as List<String>,null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnDeleteFileTask implements TaskMemberEvent {
  const _OnDeleteFileTask(this.taskId, this.fileId);
  

 final  String taskId;
 final  int fileId;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnDeleteFileTaskCopyWith<_OnDeleteFileTask> get copyWith => __$OnDeleteFileTaskCopyWithImpl<_OnDeleteFileTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnDeleteFileTask&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.fileId, fileId) || other.fileId == fileId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId,fileId);

@override
String toString() {
  return 'TaskMemberEvent.onDeleteFileTask(taskId: $taskId, fileId: $fileId)';
}


}

/// @nodoc
abstract mixin class _$OnDeleteFileTaskCopyWith<$Res> implements $TaskMemberEventCopyWith<$Res> {
  factory _$OnDeleteFileTaskCopyWith(_OnDeleteFileTask value, $Res Function(_OnDeleteFileTask) _then) = __$OnDeleteFileTaskCopyWithImpl;
@useResult
$Res call({
 String taskId, int fileId
});




}
/// @nodoc
class __$OnDeleteFileTaskCopyWithImpl<$Res>
    implements _$OnDeleteFileTaskCopyWith<$Res> {
  __$OnDeleteFileTaskCopyWithImpl(this._self, this._then);

  final _OnDeleteFileTask _self;
  final $Res Function(_OnDeleteFileTask) _then;

/// Create a copy of TaskMemberEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? fileId = null,}) {
  return _then(_OnDeleteFileTask(
null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,null == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TaskMemberState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskMemberState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskMemberState()';
}


}

/// @nodoc
class $TaskMemberStateCopyWith<$Res>  {
$TaskMemberStateCopyWith(TaskMemberState _, $Res Function(TaskMemberState) __);
}


/// Adds pattern-matching-related methods to [TaskMemberState].
extension TaskMemberStatePatterns on TaskMemberState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<TaskModel> listOfTask)?  success,TResult Function()?  successPost,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.listOfTask);case _SuccessPost() when successPost != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<TaskModel> listOfTask)  success,required TResult Function()  successPost,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Success():
return success(_that.listOfTask);case _SuccessPost():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<TaskModel> listOfTask)?  success,TResult? Function()?  successPost,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.listOfTask);case _SuccessPost() when successPost != null:
return successPost();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements TaskMemberState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskMemberState.initial()';
}


}




/// @nodoc


class _Loading implements TaskMemberState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskMemberState.loading()';
}


}




/// @nodoc


class _Success implements TaskMemberState {
  const _Success(final  List<TaskModel> listOfTask): _listOfTask = listOfTask;
  

 final  List<TaskModel> _listOfTask;
 List<TaskModel> get listOfTask {
  if (_listOfTask is EqualUnmodifiableListView) return _listOfTask;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listOfTask);
}


/// Create a copy of TaskMemberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&const DeepCollectionEquality().equals(other._listOfTask, _listOfTask));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_listOfTask));

@override
String toString() {
  return 'TaskMemberState.success(listOfTask: $listOfTask)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $TaskMemberStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 List<TaskModel> listOfTask
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of TaskMemberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listOfTask = null,}) {
  return _then(_Success(
null == listOfTask ? _self._listOfTask : listOfTask // ignore: cast_nullable_to_non_nullable
as List<TaskModel>,
  ));
}


}

/// @nodoc


class _SuccessPost implements TaskMemberState {
  const _SuccessPost();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessPost);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskMemberState.successPost()';
}


}




/// @nodoc


class _Error implements TaskMemberState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of TaskMemberState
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
  return 'TaskMemberState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TaskMemberStateCopyWith<$Res> {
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

/// Create a copy of TaskMemberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
