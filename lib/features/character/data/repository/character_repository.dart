import 'package:rickandmorty2/features/character/data/datasources/character_local_datasource.dart';
import 'package:rickandmorty2/features/character/data/datasources/character_remote_datasource.dart';
import 'package:rickandmorty2/features/character/data/mapper/character_list_mapper.dart';
import 'package:rickandmorty2/features/character/data/mapper/character_mapper.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';
import 'package:rickandmorty2/features/character/domain/repository/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource characterRemoteDataSource;
  final CharacterLocalDataSource characterLocalDataSource;

  CharacterRepositoryImpl({
    required this.characterRemoteDataSource,
    required this.characterLocalDataSource,
  });

  @override
  Future<CharacterListEntity> getCharacters({
    int page = 1,
    String? name,
    String? status,
    String? species,
    String? gender,
  }) async {
    try {
      final characterListModel = await characterRemoteDataSource.getCharacters(
        page: page,
        name: name,
        status: status,
        species: species,
        gender: gender,
      );
      return CharacterListMapper.toEntity(characterListModel);
    } on Object {
      rethrow;
    }
  }

  @override
  Future<CharacterListEntity> getFavoriteCharacters() async {
    try {
      final characterListModel = await characterLocalDataSource.getFavoriteCharacters();
      return CharacterListMapper.toEntity(characterListModel);
    } on Object {
      rethrow;
    }
  }

  @override
  Future<void> toggleFavoriteCharacter({
    required CharacterEntity character,
    required bool addToFavorites,
  }) async {
    try {
      final characterModel = CharacterMapper.fromEntity(character);

      await characterLocalDataSource.toggleFavoriteCharacter(
        character: characterModel,
        addToFavorites: addToFavorites,
      );
    } on Object {
      rethrow;
    }
  }
}


/*
import 'package:rickandmorty2/features/character/data/datasources/character_local_datasource.dart';
import 'package:rickandmorty2/features/character/data/datasources/character_remote_datasource.dart';
import 'package:rickandmorty2/features/character/data/mapper/character_list_mapper.dart';
import 'package:rickandmorty2/features/character/data/mapper/character_mapper.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';
import 'package:rickandmorty2/features/character/domain/repository/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource characterRemoteDataSource;
  final CharacterLocalDataSource characterLocalDataSource;

  CharacterRepositoryImpl({
    required this.characterRemoteDataSource,
    required this.characterLocalDataSource,
  });

  @override
  Future<CharacterListEntity> getCharacters({
    int page = 1,
    String? name,
    String? status,
    String? species,
    String? gender,
  }) async {
    try {
      final characterListModel = await characterRemoteDataSource.getCharacters(
        page: page,
        name: name,
        status: status,
        species: species,
        gender: gender,
      );
      return CharacterListMapper.toEntity(characterListModel);
    } on Object {
      rethrow;
    }
  }

  @override
  Future<CharacterListEntity> getFavoriteCharacters() async {
    try {
      final characterListModel = await characterLocalDataSource.getFavoriteCharacters();
      return CharacterListMapper.toEntity(characterListModel);
    } on Object {
      rethrow;
    }
  }

  @override
  Future<void> actionFavoriteCharacter({
    required String action,
    required CharacterListEntity favoriteCharactersList,
    required CharacterEntity favoriteCharacter,
  }) async {
    try {
      final favoriteCharactersListModel = CharacterListMapper.fromEntity(favoriteCharactersList);
      final favoriteCharacterModel = CharacterMapper.fromEntity(favoriteCharacter);
      await characterLocalDataSource.actionFavoriteCharacter(
        action: action,
        favoriteCharactersList: favoriteCharactersListModel,
        favoriteCharacter: favoriteCharacterModel,
      );
    } on Object {
      rethrow;
    }
  }
}*/
