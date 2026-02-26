// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharacterListModel _$CharacterListModelFromJson(Map<String, dynamic> json) =>
    _CharacterListModel(
      info: InfoModel.fromJson(json['info'] as Map<String, dynamic>),
      results: (json['results'] as List<dynamic>)
          .map((e) => CharacterModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CharacterListModelToJson(_CharacterListModel instance) =>
    <String, dynamic>{'info': instance.info, 'results': instance.results};
