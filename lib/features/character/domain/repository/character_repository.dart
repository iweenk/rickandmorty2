import '../entities/character_entity.dart';
import '../entities/character_list_entity.dart';

abstract interface class CharacterRepository {
  Future<CharacterListEntity> getCharacters({
    int page,
    String? name,
    String? status,
    String? species,
    String? gender,
  });

  Future<CharacterListEntity> getFavoriteCharacters();

  /*Future<void> actionFavoriteCharacter({
    required String action,
    required CharacterListEntity favoriteCharactersList,
    required CharacterEntity favoriteCharacter,
  });*/

  Future<void> toggleFavoriteCharacter({
    required CharacterEntity character,
    required bool addToFavorites, // true - добавить, false - удалить
  });
}