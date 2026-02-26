import 'package:rickandmorty2/features/character/data/mapper/character_mapper.dart';
import 'package:rickandmorty2/features/character/data/models/character_list/character_list_model.dart';
import 'package:rickandmorty2/features/character/data/models/info/info_model.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';

class CharacterListMapper {
  static CharacterListModel fromEntity(CharacterListEntity entity) {
    return CharacterListModel(
      info: InfoModel(
        count: entity.totalCount,
        pages: entity.totalCount ~/ 20 + 1,
        next: entity.hasNextPage ? 'https://rickandmortyapi.com/api/character/?page=${entity.currentPage + 1}' : null,
        prev: entity.currentPage > 1 ? 'https://rickandmortyapi.com/api/character/?page=${entity.currentPage - 1}' : null,
      ),
      results: entity.characters
          .map((entity) => CharacterMapper.fromEntity(entity))
          .toList(),
    );
  }

  static CharacterListEntity toEntity(CharacterListModel model) {
    return CharacterListEntity(
      characters: model.results
          .map((model) => CharacterMapper.toEntity(model))
          .toList(),
      hasNextPage: model.info.next != null,
      currentPage: _extractPageFromUrl(model.info.next) ?? 1,
      totalCount: model.info.count,
    );
  }

  static int? _extractPageFromUrl(String? url) {
    if (url == null) return null;
    try {
      final uri = Uri.parse(url);
      final pageParam = uri.queryParameters['page'];
      return pageParam != null ? int.tryParse(pageParam) : null;
    } catch (_) {
      return null;
    }
  }
}