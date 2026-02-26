// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterListEntity {

 List<CharacterEntity> get characters; bool get hasNextPage; int get currentPage; int get totalCount;
/// Create a copy of CharacterListEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterListEntityCopyWith<CharacterListEntity> get copyWith => _$CharacterListEntityCopyWithImpl<CharacterListEntity>(this as CharacterListEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterListEntity&&const DeepCollectionEquality().equals(other.characters, characters)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(characters),hasNextPage,currentPage,totalCount);

@override
String toString() {
  return 'CharacterListEntity(characters: $characters, hasNextPage: $hasNextPage, currentPage: $currentPage, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class $CharacterListEntityCopyWith<$Res>  {
  factory $CharacterListEntityCopyWith(CharacterListEntity value, $Res Function(CharacterListEntity) _then) = _$CharacterListEntityCopyWithImpl;
@useResult
$Res call({
 List<CharacterEntity> characters, bool hasNextPage, int currentPage, int totalCount
});




}
/// @nodoc
class _$CharacterListEntityCopyWithImpl<$Res>
    implements $CharacterListEntityCopyWith<$Res> {
  _$CharacterListEntityCopyWithImpl(this._self, this._then);

  final CharacterListEntity _self;
  final $Res Function(CharacterListEntity) _then;

/// Create a copy of CharacterListEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characters = null,Object? hasNextPage = null,Object? currentPage = null,Object? totalCount = null,}) {
  return _then(_self.copyWith(
characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<CharacterEntity>,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterListEntity].
extension CharacterListEntityPatterns on CharacterListEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterListEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterListEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterListEntity value)  $default,){
final _that = this;
switch (_that) {
case _CharacterListEntity():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterListEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterListEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CharacterEntity> characters,  bool hasNextPage,  int currentPage,  int totalCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterListEntity() when $default != null:
return $default(_that.characters,_that.hasNextPage,_that.currentPage,_that.totalCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CharacterEntity> characters,  bool hasNextPage,  int currentPage,  int totalCount)  $default,) {final _that = this;
switch (_that) {
case _CharacterListEntity():
return $default(_that.characters,_that.hasNextPage,_that.currentPage,_that.totalCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CharacterEntity> characters,  bool hasNextPage,  int currentPage,  int totalCount)?  $default,) {final _that = this;
switch (_that) {
case _CharacterListEntity() when $default != null:
return $default(_that.characters,_that.hasNextPage,_that.currentPage,_that.totalCount);case _:
  return null;

}
}

}

/// @nodoc


class _CharacterListEntity implements CharacterListEntity {
   _CharacterListEntity({required final  List<CharacterEntity> characters, this.hasNextPage = false, this.currentPage = 1, this.totalCount = 0}): _characters = characters;
  

 final  List<CharacterEntity> _characters;
@override List<CharacterEntity> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

@override@JsonKey() final  bool hasNextPage;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalCount;

/// Create a copy of CharacterListEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterListEntityCopyWith<_CharacterListEntity> get copyWith => __$CharacterListEntityCopyWithImpl<_CharacterListEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterListEntity&&const DeepCollectionEquality().equals(other._characters, _characters)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_characters),hasNextPage,currentPage,totalCount);

@override
String toString() {
  return 'CharacterListEntity(characters: $characters, hasNextPage: $hasNextPage, currentPage: $currentPage, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$CharacterListEntityCopyWith<$Res> implements $CharacterListEntityCopyWith<$Res> {
  factory _$CharacterListEntityCopyWith(_CharacterListEntity value, $Res Function(_CharacterListEntity) _then) = __$CharacterListEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CharacterEntity> characters, bool hasNextPage, int currentPage, int totalCount
});




}
/// @nodoc
class __$CharacterListEntityCopyWithImpl<$Res>
    implements _$CharacterListEntityCopyWith<$Res> {
  __$CharacterListEntityCopyWithImpl(this._self, this._then);

  final _CharacterListEntity _self;
  final $Res Function(_CharacterListEntity) _then;

/// Create a copy of CharacterListEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characters = null,Object? hasNextPage = null,Object? currentPage = null,Object? totalCount = null,}) {
  return _then(_CharacterListEntity(
characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<CharacterEntity>,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
