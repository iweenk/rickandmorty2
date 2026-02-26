import '../info/info_model.dart';
import 'character_list_model.dart';
import '../info/info_model_extension.dart';

extension CharacterListModelExtension on CharacterListModel {
  static CharacterListModel empty() => CharacterListModel(
    info: InfoModel(count: 0, pages: 0, next: null, prev: null),
    results: [],
  );

  CharacterListModel mergeWith(CharacterListModel other) {
    return CharacterListModel(
      info: other.info,
      results: [...results, ...other.results],
    );
  }

  bool get hasNextPage => info.hasNext;
  int? get nextPage => info.nextPage;
  int get totalCount => info.count;
  int get totalPages => info.pages;
}