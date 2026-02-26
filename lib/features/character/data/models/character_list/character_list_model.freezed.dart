// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterListModel {

 InfoModel get info; List<CharacterModel> get results;
/// Create a copy of CharacterListModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterListModelCopyWith<CharacterListModel> get copyWith => _$CharacterListModelCopyWithImpl<CharacterListModel>(this as CharacterListModel, _$identity);

  /// Serializes this CharacterListModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterListModel&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'CharacterListModel(info: $info, results: $results)';
}


}

/// @nodoc
abstract mixin class $CharacterListModelCopyWith<$Res>  {
  factory $CharacterListModelCopyWith(CharacterListModel value, $Res Function(CharacterListModel) _then) = _$CharacterListModelCopyWithImpl;
@useResult
$Res call({
 InfoModel info, List<CharacterModel> results
});


$InfoModelCopyWith<$Res> get info;

}
/// @nodoc
class _$CharacterListModelCopyWithImpl<$Res>
    implements $CharacterListModelCopyWith<$Res> {
  _$CharacterListModelCopyWithImpl(this._self, this._then);

  final CharacterListModel _self;
  final $Res Function(CharacterListModel) _then;

/// Create a copy of CharacterListModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? info = null,Object? results = null,}) {
  return _then(_self.copyWith(
info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as InfoModel,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<CharacterModel>,
  ));
}
/// Create a copy of CharacterListModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoModelCopyWith<$Res> get info {
  
  return $InfoModelCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharacterListModel].
extension CharacterListModelPatterns on CharacterListModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterListModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterListModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterListModel value)  $default,){
final _that = this;
switch (_that) {
case _CharacterListModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterListModel value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterListModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InfoModel info,  List<CharacterModel> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterListModel() when $default != null:
return $default(_that.info,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InfoModel info,  List<CharacterModel> results)  $default,) {final _that = this;
switch (_that) {
case _CharacterListModel():
return $default(_that.info,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InfoModel info,  List<CharacterModel> results)?  $default,) {final _that = this;
switch (_that) {
case _CharacterListModel() when $default != null:
return $default(_that.info,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CharacterListModel implements CharacterListModel {
   _CharacterListModel({required this.info, required final  List<CharacterModel> results}): _results = results;
  factory _CharacterListModel.fromJson(Map<String, dynamic> json) => _$CharacterListModelFromJson(json);

@override final  InfoModel info;
 final  List<CharacterModel> _results;
@override List<CharacterModel> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of CharacterListModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterListModelCopyWith<_CharacterListModel> get copyWith => __$CharacterListModelCopyWithImpl<_CharacterListModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterListModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterListModel&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'CharacterListModel(info: $info, results: $results)';
}


}

/// @nodoc
abstract mixin class _$CharacterListModelCopyWith<$Res> implements $CharacterListModelCopyWith<$Res> {
  factory _$CharacterListModelCopyWith(_CharacterListModel value, $Res Function(_CharacterListModel) _then) = __$CharacterListModelCopyWithImpl;
@override @useResult
$Res call({
 InfoModel info, List<CharacterModel> results
});


@override $InfoModelCopyWith<$Res> get info;

}
/// @nodoc
class __$CharacterListModelCopyWithImpl<$Res>
    implements _$CharacterListModelCopyWith<$Res> {
  __$CharacterListModelCopyWithImpl(this._self, this._then);

  final _CharacterListModel _self;
  final $Res Function(_CharacterListModel) _then;

/// Create a copy of CharacterListModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? info = null,Object? results = null,}) {
  return _then(_CharacterListModel(
info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as InfoModel,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<CharacterModel>,
  ));
}

/// Create a copy of CharacterListModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoModelCopyWith<$Res> get info {
  
  return $InfoModelCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

// dart format on
