import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';

part 'character_list_entity.freezed.dart';

@freezed
abstract class CharacterListEntity with _$CharacterListEntity {
  factory CharacterListEntity({
    required List<CharacterEntity> characters,
    @Default(false) bool hasNextPage,
    @Default(1) int currentPage,
    @Default(0) int totalCount,
  }) = _CharacterListEntity;

  factory CharacterListEntity.empty() => CharacterListEntity(
    characters: [],
    hasNextPage: true,
    currentPage: 0,
    totalCount: 0,
  );
}