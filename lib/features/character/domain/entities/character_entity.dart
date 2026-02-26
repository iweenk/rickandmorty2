import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_entity.freezed.dart';

@freezed
abstract class CharacterEntity with _$CharacterEntity {
  factory CharacterEntity({
    required int id,
    required String name,
    required String status,
    required String species,
    required String type,
    required String gender,
    required Map<String, dynamic> origin,
    required Map<String, dynamic> location,
    required String image,
    required List<String> episode,
    required String url,
    required String created,
  }) = _CharacterEntity;
}