import 'character_list_entity.dart';

extension CharacterListEntityExtension on CharacterListEntity {
  CharacterListEntity mergeWith(CharacterListEntity other) {
    return CharacterListEntity(
      characters: [...characters, ...other.characters],
      hasNextPage: other.hasNextPage,
      currentPage: other.currentPage,
      totalCount: other.totalCount,
    );
  }

  bool get isEmpty => characters.isEmpty;

  int get count => characters.length;
}