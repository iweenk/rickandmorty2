import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rickandmorty2/features/character/data/models/character/character_model.dart';
import 'package:rickandmorty2/features/character/data/models/info/info_model.dart';

part 'character_list_model.freezed.dart';
part 'character_list_model.g.dart';

@freezed
abstract class CharacterListModel with _$CharacterListModel {
  factory CharacterListModel({
    required InfoModel info,
    required List<CharacterModel> results,
  }) = _CharacterListModel;

  factory CharacterListModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterListModelFromJson(json);
}