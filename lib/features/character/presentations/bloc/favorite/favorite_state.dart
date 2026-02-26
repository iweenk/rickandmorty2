part of 'favorite_bloc.dart';

@freezed
abstract class FavoriteState with _$FavoriteState {
  const factory FavoriteState.initial() = _Initial;
  const factory FavoriteState.loading() = _Loading;
  const factory FavoriteState.loaded({
    required CharacterListEntity favoriteCharacters,
  }) = _Loaded;
  const factory FavoriteState.error({
    required String error,
  }) = _Error;
}