// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent()';
}


}

/// @nodoc
class $SearchEventCopyWith<$Res>  {
$SearchEventCopyWith(SearchEvent _, $Res Function(SearchEvent) __);
}


/// Adds pattern-matching-related methods to [SearchEvent].
extension SearchEventPatterns on SearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _OnSearch value)?  onSearch,TResult Function( _OnStatusFilter value)?  onStatusFilter,TResult Function( _OnGenderFilter value)?  onGenderFilter,TResult Function( _LoadMore value)?  loadMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _OnSearch() when onSearch != null:
return onSearch(_that);case _OnStatusFilter() when onStatusFilter != null:
return onStatusFilter(_that);case _OnGenderFilter() when onGenderFilter != null:
return onGenderFilter(_that);case _LoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _OnSearch value)  onSearch,required TResult Function( _OnStatusFilter value)  onStatusFilter,required TResult Function( _OnGenderFilter value)  onGenderFilter,required TResult Function( _LoadMore value)  loadMore,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _OnSearch():
return onSearch(_that);case _OnStatusFilter():
return onStatusFilter(_that);case _OnGenderFilter():
return onGenderFilter(_that);case _LoadMore():
return loadMore(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _OnSearch value)?  onSearch,TResult? Function( _OnStatusFilter value)?  onStatusFilter,TResult? Function( _OnGenderFilter value)?  onGenderFilter,TResult? Function( _LoadMore value)?  loadMore,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _OnSearch() when onSearch != null:
return onSearch(_that);case _OnStatusFilter() when onStatusFilter != null:
return onStatusFilter(_that);case _OnGenderFilter() when onGenderFilter != null:
return onGenderFilter(_that);case _LoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String query)?  onSearch,TResult Function( String status)?  onStatusFilter,TResult Function( String gender)?  onGenderFilter,TResult Function()?  loadMore,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _OnSearch() when onSearch != null:
return onSearch(_that.query);case _OnStatusFilter() when onStatusFilter != null:
return onStatusFilter(_that.status);case _OnGenderFilter() when onGenderFilter != null:
return onGenderFilter(_that.gender);case _LoadMore() when loadMore != null:
return loadMore();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String query)  onSearch,required TResult Function( String status)  onStatusFilter,required TResult Function( String gender)  onGenderFilter,required TResult Function()  loadMore,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _OnSearch():
return onSearch(_that.query);case _OnStatusFilter():
return onStatusFilter(_that.status);case _OnGenderFilter():
return onGenderFilter(_that.gender);case _LoadMore():
return loadMore();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String query)?  onSearch,TResult? Function( String status)?  onStatusFilter,TResult? Function( String gender)?  onGenderFilter,TResult? Function()?  loadMore,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _OnSearch() when onSearch != null:
return onSearch(_that.query);case _OnStatusFilter() when onStatusFilter != null:
return onStatusFilter(_that.status);case _OnGenderFilter() when onGenderFilter != null:
return onGenderFilter(_that.gender);case _LoadMore() when loadMore != null:
return loadMore();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements SearchEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.started()';
}


}




/// @nodoc


class _OnSearch implements SearchEvent {
  const _OnSearch({this.query = ''});
  

@JsonKey() final  String query;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnSearchCopyWith<_OnSearch> get copyWith => __$OnSearchCopyWithImpl<_OnSearch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSearch&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'SearchEvent.onSearch(query: $query)';
}


}

/// @nodoc
abstract mixin class _$OnSearchCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$OnSearchCopyWith(_OnSearch value, $Res Function(_OnSearch) _then) = __$OnSearchCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$OnSearchCopyWithImpl<$Res>
    implements _$OnSearchCopyWith<$Res> {
  __$OnSearchCopyWithImpl(this._self, this._then);

  final _OnSearch _self;
  final $Res Function(_OnSearch) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_OnSearch(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnStatusFilter implements SearchEvent {
  const _OnStatusFilter({this.status = ''});
  

@JsonKey() final  String status;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnStatusFilterCopyWith<_OnStatusFilter> get copyWith => __$OnStatusFilterCopyWithImpl<_OnStatusFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnStatusFilter&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'SearchEvent.onStatusFilter(status: $status)';
}


}

/// @nodoc
abstract mixin class _$OnStatusFilterCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$OnStatusFilterCopyWith(_OnStatusFilter value, $Res Function(_OnStatusFilter) _then) = __$OnStatusFilterCopyWithImpl;
@useResult
$Res call({
 String status
});




}
/// @nodoc
class __$OnStatusFilterCopyWithImpl<$Res>
    implements _$OnStatusFilterCopyWith<$Res> {
  __$OnStatusFilterCopyWithImpl(this._self, this._then);

  final _OnStatusFilter _self;
  final $Res Function(_OnStatusFilter) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_OnStatusFilter(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnGenderFilter implements SearchEvent {
  const _OnGenderFilter({this.gender = ''});
  

@JsonKey() final  String gender;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnGenderFilterCopyWith<_OnGenderFilter> get copyWith => __$OnGenderFilterCopyWithImpl<_OnGenderFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnGenderFilter&&(identical(other.gender, gender) || other.gender == gender));
}


@override
int get hashCode => Object.hash(runtimeType,gender);

@override
String toString() {
  return 'SearchEvent.onGenderFilter(gender: $gender)';
}


}

/// @nodoc
abstract mixin class _$OnGenderFilterCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$OnGenderFilterCopyWith(_OnGenderFilter value, $Res Function(_OnGenderFilter) _then) = __$OnGenderFilterCopyWithImpl;
@useResult
$Res call({
 String gender
});




}
/// @nodoc
class __$OnGenderFilterCopyWithImpl<$Res>
    implements _$OnGenderFilterCopyWith<$Res> {
  __$OnGenderFilterCopyWithImpl(this._self, this._then);

  final _OnGenderFilter _self;
  final $Res Function(_OnGenderFilter) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gender = null,}) {
  return _then(_OnGenderFilter(
gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LoadMore implements SearchEvent {
  const _LoadMore();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.loadMore()';
}


}




/// @nodoc
mixin _$SearchState {

 String get query; String get filterStatus; String get filterGender; int get currentPage;
/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchStateCopyWith<SearchState> get copyWith => _$SearchStateCopyWithImpl<SearchState>(this as SearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchState&&(identical(other.query, query) || other.query == query)&&(identical(other.filterStatus, filterStatus) || other.filterStatus == filterStatus)&&(identical(other.filterGender, filterGender) || other.filterGender == filterGender)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode => Object.hash(runtimeType,query,filterStatus,filterGender,currentPage);

@override
String toString() {
  return 'SearchState(query: $query, filterStatus: $filterStatus, filterGender: $filterGender, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class $SearchStateCopyWith<$Res>  {
  factory $SearchStateCopyWith(SearchState value, $Res Function(SearchState) _then) = _$SearchStateCopyWithImpl;
@useResult
$Res call({
 String query, String filterStatus, String filterGender, int currentPage
});




}
/// @nodoc
class _$SearchStateCopyWithImpl<$Res>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._self, this._then);

  final SearchState _self;
  final $Res Function(SearchState) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? filterStatus = null,Object? filterGender = null,Object? currentPage = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filterStatus: null == filterStatus ? _self.filterStatus : filterStatus // ignore: cast_nullable_to_non_nullable
as String,filterGender: null == filterGender ? _self.filterGender : filterGender // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchState].
extension SearchStatePatterns on SearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _LoadingMore value)?  loadingMore,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _LoadingMore() when loadingMore != null:
return loadingMore(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _LoadingMore value)  loadingMore,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _LoadingMore():
return loadingMore(_that);case _Loaded():
return loaded(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _LoadingMore value)?  loadingMore,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _LoadingMore() when loadingMore != null:
return loadingMore(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage)?  initial,TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage)?  loading,TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage,  CharacterListEntity characters)?  loadingMore,TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage,  CharacterListEntity characters)?  loaded,TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage,  String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage);case _Loading() when loading != null:
return loading(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage);case _LoadingMore() when loadingMore != null:
return loadingMore(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.characters);case _Loaded() when loaded != null:
return loaded(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.characters);case _Error() when error != null:
return error(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage)  initial,required TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage)  loading,required TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage,  CharacterListEntity characters)  loadingMore,required TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage,  CharacterListEntity characters)  loaded,required TResult Function( String query,  String filterStatus,  String filterGender,  int currentPage,  String error)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage);case _Loading():
return loading(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage);case _LoadingMore():
return loadingMore(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.characters);case _Loaded():
return loaded(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.characters);case _Error():
return error(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query,  String filterStatus,  String filterGender,  int currentPage)?  initial,TResult? Function( String query,  String filterStatus,  String filterGender,  int currentPage)?  loading,TResult? Function( String query,  String filterStatus,  String filterGender,  int currentPage,  CharacterListEntity characters)?  loadingMore,TResult? Function( String query,  String filterStatus,  String filterGender,  int currentPage,  CharacterListEntity characters)?  loaded,TResult? Function( String query,  String filterStatus,  String filterGender,  int currentPage,  String error)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage);case _Loading() when loading != null:
return loading(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage);case _LoadingMore() when loadingMore != null:
return loadingMore(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.characters);case _Loaded() when loaded != null:
return loaded(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.characters);case _Error() when error != null:
return error(_that.query,_that.filterStatus,_that.filterGender,_that.currentPage,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SearchState {
  const _Initial({this.query = '', this.filterStatus = '', this.filterGender = '', this.currentPage = 1});
  

@override@JsonKey() final  String query;
@override@JsonKey() final  String filterStatus;
@override@JsonKey() final  String filterGender;
@override@JsonKey() final  int currentPage;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.query, query) || other.query == query)&&(identical(other.filterStatus, filterStatus) || other.filterStatus == filterStatus)&&(identical(other.filterGender, filterGender) || other.filterGender == filterGender)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode => Object.hash(runtimeType,query,filterStatus,filterGender,currentPage);

@override
String toString() {
  return 'SearchState.initial(query: $query, filterStatus: $filterStatus, filterGender: $filterGender, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 String query, String filterStatus, String filterGender, int currentPage
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? filterStatus = null,Object? filterGender = null,Object? currentPage = null,}) {
  return _then(_Initial(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filterStatus: null == filterStatus ? _self.filterStatus : filterStatus // ignore: cast_nullable_to_non_nullable
as String,filterGender: null == filterGender ? _self.filterGender : filterGender // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Loading implements SearchState {
  const _Loading({required this.query, required this.filterStatus, required this.filterGender, required this.currentPage});
  

@override final  String query;
@override final  String filterStatus;
@override final  String filterGender;
@override final  int currentPage;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&(identical(other.query, query) || other.query == query)&&(identical(other.filterStatus, filterStatus) || other.filterStatus == filterStatus)&&(identical(other.filterGender, filterGender) || other.filterGender == filterGender)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode => Object.hash(runtimeType,query,filterStatus,filterGender,currentPage);

@override
String toString() {
  return 'SearchState.loading(query: $query, filterStatus: $filterStatus, filterGender: $filterGender, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@override @useResult
$Res call({
 String query, String filterStatus, String filterGender, int currentPage
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? filterStatus = null,Object? filterGender = null,Object? currentPage = null,}) {
  return _then(_Loading(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filterStatus: null == filterStatus ? _self.filterStatus : filterStatus // ignore: cast_nullable_to_non_nullable
as String,filterGender: null == filterGender ? _self.filterGender : filterGender // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _LoadingMore implements SearchState {
  const _LoadingMore({required this.query, required this.filterStatus, required this.filterGender, required this.currentPage, required this.characters});
  

@override final  String query;
@override final  String filterStatus;
@override final  String filterGender;
@override final  int currentPage;
 final  CharacterListEntity characters;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingMoreCopyWith<_LoadingMore> get copyWith => __$LoadingMoreCopyWithImpl<_LoadingMore>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingMore&&(identical(other.query, query) || other.query == query)&&(identical(other.filterStatus, filterStatus) || other.filterStatus == filterStatus)&&(identical(other.filterGender, filterGender) || other.filterGender == filterGender)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.characters, characters) || other.characters == characters));
}


@override
int get hashCode => Object.hash(runtimeType,query,filterStatus,filterGender,currentPage,characters);

@override
String toString() {
  return 'SearchState.loadingMore(query: $query, filterStatus: $filterStatus, filterGender: $filterGender, currentPage: $currentPage, characters: $characters)';
}


}

/// @nodoc
abstract mixin class _$LoadingMoreCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$LoadingMoreCopyWith(_LoadingMore value, $Res Function(_LoadingMore) _then) = __$LoadingMoreCopyWithImpl;
@override @useResult
$Res call({
 String query, String filterStatus, String filterGender, int currentPage, CharacterListEntity characters
});


$CharacterListEntityCopyWith<$Res> get characters;

}
/// @nodoc
class __$LoadingMoreCopyWithImpl<$Res>
    implements _$LoadingMoreCopyWith<$Res> {
  __$LoadingMoreCopyWithImpl(this._self, this._then);

  final _LoadingMore _self;
  final $Res Function(_LoadingMore) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? filterStatus = null,Object? filterGender = null,Object? currentPage = null,Object? characters = null,}) {
  return _then(_LoadingMore(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filterStatus: null == filterStatus ? _self.filterStatus : filterStatus // ignore: cast_nullable_to_non_nullable
as String,filterGender: null == filterGender ? _self.filterGender : filterGender // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as CharacterListEntity,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterListEntityCopyWith<$Res> get characters {
  
  return $CharacterListEntityCopyWith<$Res>(_self.characters, (value) {
    return _then(_self.copyWith(characters: value));
  });
}
}

/// @nodoc


class _Loaded implements SearchState {
  const _Loaded({required this.query, required this.filterStatus, required this.filterGender, required this.currentPage, required this.characters});
  

@override final  String query;
@override final  String filterStatus;
@override final  String filterGender;
@override final  int currentPage;
 final  CharacterListEntity characters;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.query, query) || other.query == query)&&(identical(other.filterStatus, filterStatus) || other.filterStatus == filterStatus)&&(identical(other.filterGender, filterGender) || other.filterGender == filterGender)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.characters, characters) || other.characters == characters));
}


@override
int get hashCode => Object.hash(runtimeType,query,filterStatus,filterGender,currentPage,characters);

@override
String toString() {
  return 'SearchState.loaded(query: $query, filterStatus: $filterStatus, filterGender: $filterGender, currentPage: $currentPage, characters: $characters)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@override @useResult
$Res call({
 String query, String filterStatus, String filterGender, int currentPage, CharacterListEntity characters
});


$CharacterListEntityCopyWith<$Res> get characters;

}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? filterStatus = null,Object? filterGender = null,Object? currentPage = null,Object? characters = null,}) {
  return _then(_Loaded(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filterStatus: null == filterStatus ? _self.filterStatus : filterStatus // ignore: cast_nullable_to_non_nullable
as String,filterGender: null == filterGender ? _self.filterGender : filterGender // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as CharacterListEntity,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterListEntityCopyWith<$Res> get characters {
  
  return $CharacterListEntityCopyWith<$Res>(_self.characters, (value) {
    return _then(_self.copyWith(characters: value));
  });
}
}

/// @nodoc


class _Error implements SearchState {
  const _Error({required this.query, required this.filterStatus, required this.filterGender, required this.currentPage, required this.error});
  

@override final  String query;
@override final  String filterStatus;
@override final  String filterGender;
@override final  int currentPage;
 final  String error;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.query, query) || other.query == query)&&(identical(other.filterStatus, filterStatus) || other.filterStatus == filterStatus)&&(identical(other.filterGender, filterGender) || other.filterGender == filterGender)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,query,filterStatus,filterGender,currentPage,error);

@override
String toString() {
  return 'SearchState.error(query: $query, filterStatus: $filterStatus, filterGender: $filterGender, currentPage: $currentPage, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@override @useResult
$Res call({
 String query, String filterStatus, String filterGender, int currentPage, String error
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? filterStatus = null,Object? filterGender = null,Object? currentPage = null,Object? error = null,}) {
  return _then(_Error(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filterStatus: null == filterStatus ? _self.filterStatus : filterStatus // ignore: cast_nullable_to_non_nullable
as String,filterGender: null == filterGender ? _self.filterGender : filterGender // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
