import 'package:rickandmorty2/features/character/data/models/character/character_model.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';

class CharacterMapper {
  static CharacterModel fromEntity(CharacterEntity entity) {
    return CharacterModel(
      id: entity.id,
      name: entity.name,
      status: entity.status,
      species: entity.species,
      type: entity.type,
      gender: entity.gender,
      origin: entity.origin,
      location: entity.location,
      image: entity.image,
      episode: entity.episode,
      url: entity.url,
      created: entity.created,
    );
  }

  static CharacterEntity toEntity(CharacterModel model) {
    return CharacterEntity(
      id: model.id,
      name: model.name,
      status: model.status,
      species: model.species,
      type: model.type,
      gender: model.gender,
      origin: model.origin,
      location: model.location,
      image: model.image,
      episode: model.episode,
      url: model.url,
      created: model.created,
    );
  }
}