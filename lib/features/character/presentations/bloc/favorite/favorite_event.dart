part of 'favorite_bloc.dart';

@freezed
class FavoriteEvent with _$FavoriteEvent {
  const factory FavoriteEvent.started() = _Started;

  // Упрощенное событие
  const factory FavoriteEvent.toggleFavorite({
    required CharacterEntity character,
    required bool addToFavorites,
  }) = _ToggleFavorite;
}


/*
part of 'favorite_bloc.dart';

@freezed
class FavoriteEvent with _$FavoriteEvent {
  const factory FavoriteEvent.started() = _Started;
  const factory FavoriteEvent.onActionFavoriteCharacter({
    @Default('add') String action,
    required CharacterListEntity favoriteCharactersList,
    required CharacterEntity favoriteCharacter,
  }) = _OnActionFavoriteCharacter;
}*/
