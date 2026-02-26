import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rickandmorty2/features/character/data/models/character/character_model.dart';
import 'package:rickandmorty2/features/character/data/models/character_list/character_list_model.dart';
import 'package:rickandmorty2/features/character/data/models/info/info_model.dart';

abstract interface class CharacterLocalDataSource {
  Future<CharacterListModel> getFavoriteCharacters();

  // Упрощенный метод
  Future<void> toggleFavoriteCharacter({
    required CharacterModel character,
    required bool addToFavorites,
  });
}

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  static const String _favoriteCharactersKey = 'favorite_characters';

  @override
  Future<CharacterListModel> getFavoriteCharacters() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? data = prefs.getString(_favoriteCharactersKey);

      if (data != null) {
        final json = jsonDecode(data);
        final favoriteCharacters = CharacterListModel.fromJson(json);
        return favoriteCharacters;
      } else {
        // Возвращаем пустой список
        return CharacterListModel(
          info: InfoModel(count: 0, pages: 0, next: null, prev: null),
          results: [],
        );
      }
    } on Object {
      rethrow;
    }
  }

  @override
  Future<void> toggleFavoriteCharacter({
    required CharacterModel character,
    required bool addToFavorites,
  }) async {
    try {
      // 1. Загружаем текущий список избранных
      final currentFavorites = await getFavoriteCharacters();

      List<CharacterModel> updatedResults;

      if (addToFavorites) {
        // Добавляем, если еще нет
        if (!currentFavorites.results.any((c) => c.id == character.id)) {
          updatedResults = [...currentFavorites.results, character];
        } else {
          return; // Уже есть, ничего не делаем
        }
      } else {
        // Удаляем
        updatedResults = currentFavorites.results
            .where((c) => c.id != character.id)
            .toList();
      }

      // 2. Создаем обновленный список
      final updatedList = CharacterListModel(
        info: InfoModel(
          count: updatedResults.length,
          pages: 1,
          next: null,
          prev: null,
        ),
        results: updatedResults,
      );

      // 3. Сохраняем
      final json = jsonEncode(updatedList.toJson());
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_favoriteCharactersKey, json);
    } on Object {
      rethrow;
    }
  }
}


/*
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/character/character_model.dart';
import '../models/character_list/character_list_model.dart';
import '../models/info/info_model.dart';


abstract interface class CharacterLocalDataSource {
  Future<CharacterListModel> getFavoriteCharacters();
  Future<void> actionFavoriteCharacter({
    required String action,
    required CharacterListModel favoriteCharactersList,
    required CharacterModel favoriteCharacter,
  });
}

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  static const String _favoriteCharactersKey = 'favorite_characters';

  @override
  Future<CharacterListModel> getFavoriteCharacters() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? data = prefs.getString(_favoriteCharactersKey);

      if (data != null) {
        final json = jsonDecode(data);
        final favoriteCharacters = CharacterListModel.fromJson(json);
        return favoriteCharacters;
      } else {
        return CharacterListModel(
          info: InfoModel(count: 0, pages: 0, next: null, prev: null),
          results: [],
        );
      }
    } on Object {
      rethrow;
    }
  }

  @override
  Future<void> actionFavoriteCharacter({
    required String action,
    required CharacterListModel favoriteCharactersList,
    required CharacterModel favoriteCharacter,
  }) async {
    try {
      if (action == 'add') {
        if (!favoriteCharactersList.results.contains(favoriteCharacter)) {
          favoriteCharactersList = favoriteCharactersList.copyWith(
            results: [...favoriteCharactersList.results, favoriteCharacter],
            info: favoriteCharactersList.info.copyWith(
              count: favoriteCharactersList.results.length + 1,
            ),
          );
        }
      } else if (action == 'remove') {
        favoriteCharactersList = favoriteCharactersList.copyWith(
          results: favoriteCharactersList.results
              .where((character) => character.id != favoriteCharacter.id)
              .toList(),
          info: favoriteCharactersList.info.copyWith(
            count: favoriteCharactersList.results.length - 1,
          ),
        );
      }

      final data = favoriteCharactersList.toJson();
      final json = jsonEncode(data);

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_favoriteCharactersKey, json);
    } on Object {
      rethrow;
    }
  }

  Future<bool> isCharacterFavorite(int characterId) async {
    try {
      final favorites = await getFavoriteCharacters();
      return favorites.results.any((character) => character.id == characterId);
    } on Object {
      rethrow;
    }
  }
}*/
