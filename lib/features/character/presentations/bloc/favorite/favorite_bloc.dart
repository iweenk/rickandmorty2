import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rickandmorty2/core/constants/app_error_text.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';
import 'package:rickandmorty2/features/character/domain/repository/character_repository.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';
part 'favorite_bloc.freezed.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc(this._characterRepository) : super(const _Initial()) {
    /*on<FavoriteEvent>(
          (event, emit) => event.when(
        started: () => _init(emit),
        onActionFavoriteCharacter: (String action, CharacterListEntity favoriteCharactersList, CharacterEntity favoriteCharacter) => _actionFavoriteCharacter(
          emit,
          action,
          favoriteCharactersList,
          favoriteCharacter,
        ),
      ),
      transformer: sequential(),
    );*/
    on<FavoriteEvent>(
          (event, emit) => event.when(
        started: () => _init(emit),
        toggleFavorite: (character, addToFavorites) => _toggleFavorite(
          emit,
          character,
          addToFavorites,
        ),
      ),
      transformer: sequential(),
    );
  }

  final CharacterRepository _characterRepository;

  Future<void> _init(emit) async {
    try {
      emit(FavoriteState.loading());
      await _getCharacters(emit: emit);
    } on Object {
      emit(FavoriteState.error(error: AppErrorText.commonError));
      rethrow;
    }
  }

  /*Future<void> _actionFavoriteCharacter(emit, String action, CharacterListEntity favoriteCharactersList, CharacterEntity favoriteCharacter) async {
    try {
      await _characterRepository.actionFavoriteCharacter(
        action: action,
        favoriteCharactersList: favoriteCharactersList,
        favoriteCharacter: favoriteCharacter,
      );
      await _getCharacters(emit: emit);
    } on Object {
      rethrow;
    }
  }*/
  Future<void> _toggleFavorite(
      emit,
      CharacterEntity character,
      bool addToFavorites,
      ) async {
    try {
      await _characterRepository.toggleFavoriteCharacter(
        character: character,
        addToFavorites: addToFavorites,
      );
      await _getCharacters(emit: emit);
    } on Object {
      rethrow;
    }
  }

  Future<void> _getCharacters({emit}) async {
    try {
      final favoriteCharacters = await _characterRepository.getFavoriteCharacters();
      emit(FavoriteState.loaded(favoriteCharacters: favoriteCharacters));
    } on Object {
      emit(FavoriteState.error(error: AppErrorText.commonError));
      rethrow;
    }
  }
}