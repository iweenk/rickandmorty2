import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:rickandmorty2/core/constants/app_api.dart';

import '../models/character/character_model.dart';
import '../models/character_list/character_list_model.dart';
import '../models/info/info_model.dart';

abstract interface class CharacterRemoteDataSource {
  Future<CharacterListModel> getCharacters({
    int page = 1,
    String? name,
    String? status,
    String? species,
    String? gender,
  });

  Future<CharacterListModel> searchCharacters(String query);

  Future<CharacterModel> getCharacterById(int id);
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final http.Client _client;

  CharacterRemoteDataSourceImpl({http.Client? client})
      : _client = client ?? http.Client();

  @override
  Future<CharacterListModel> getCharacters({
    int page = 1,
    String? name,
    String? status,
    String? species,
    String? gender,
  }) async {
    try {
      final Map<String, String> queryParams = {'page': page.toString()};

      if (name != null && name.isNotEmpty) queryParams[AppApi.nameFilter] = name;
      if (status != null && status.isNotEmpty) queryParams[AppApi.statusFilter] = status;
      if (species != null && species.isNotEmpty) queryParams[AppApi.speciesFilter] = species;
      if (gender != null && gender.isNotEmpty) queryParams[AppApi.genderFilter] = gender;

      final url = Uri.https(AppApi.host, AppApi.path, queryParams);

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final characters = CharacterListModel.fromJson(json);
        return characters;
      } else {
        throw Exception('Failed to load characters: ${response.statusCode}');
      }
    } on Object {
      rethrow;
    }
  }

  @override
  Future<CharacterListModel> searchCharacters(String query) async {
    try {
      return await getCharacters(name: query);
    } on Object {
      rethrow;
    }
  }

  @override
  Future<CharacterModel> getCharacterById(int id) async {
    try {
      final url = Uri.https(AppApi.host, '${AppApi.path}/$id');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return CharacterModel.fromJson(json);
      } else {
        throw Exception('Failed to load character $id: ${response.statusCode}');
      }
    } on Object {
      rethrow;
    }
  }

  Future<CharacterListModel> getMultipleCharacters(List<int> ids) async {
    try {
      final idsString = ids.join(',');
      final url = Uri.https(AppApi.host, '${AppApi.path}/$idsString');

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final results = (json as List).map((item) => CharacterModel.fromJson(item)).toList();
        return CharacterListModel(
          info: InfoModel(count: results.length, pages: 1, next: null, prev: null),
          results: results,
        );
      } else {
        throw Exception('Failed to load multiple characters: ${response.statusCode}');
      }
    } on Object {
      rethrow;
    }
  }

  void dispose() {
    _client.close();
  }
}