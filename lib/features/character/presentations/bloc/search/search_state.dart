part of 'search_bloc.dart';

@freezed
abstract class SearchState with _$SearchState {
  const factory SearchState.initial({
    @Default('') String query,
    @Default('') String filterStatus,
    @Default('') String filterGender,
    @Default(1) int currentPage,
  }) = _Initial;

  const factory SearchState.loading({
    required String query,
    required String filterStatus,
    required String filterGender,
    required int currentPage,
  }) = _Loading;

  const factory SearchState.loadingMore({
    required String query,
    required String filterStatus,
    required String filterGender,
    required int currentPage,
    required CharacterListEntity characters,
  }) = _LoadingMore;

  const factory SearchState.loaded({
    required String query,
    required String filterStatus,
    required String filterGender,
    required int currentPage,
    required CharacterListEntity characters,
  }) = _Loaded;

  const factory SearchState.error({
    required String query,
    required String filterStatus,
    required String filterGender,
    required int currentPage,
    required String error,
  }) = _Error;
}

extension SearchStateExtension on SearchState {
  CharacterListEntity get characters {
    return whenOrNull(
      loaded: (query, filterStatus, filterGender, currentPage, chars) => chars,
      loadingMore: (query, filterStatus, filterGender, currentPage, chars) => chars,
    ) ?? CharacterListEntity.empty();
  }

  String get query => whenOrNull(
    initial: (q, fs, fg, cp) => q,
    loading: (q, fs, fg, cp) => q,
    loadingMore: (q, fs, fg, cp, chars) => q,
    loaded: (q, fs, fg, cp, chars) => q,
    error: (q, fs, fg, cp, err) => q,
  ) ?? '';

  String get filterStatus => whenOrNull(
    initial: (q, fs, fg, cp) => fs,
    loading: (q, fs, fg, cp) => fs,
    loadingMore: (q, fs, fg, cp, chars) => fs,
    loaded: (q, fs, fg, cp, chars) => fs,
    error: (q, fs, fg, cp, err) => fs,
  ) ?? '';

  String get filterGender => whenOrNull(
    initial: (q, fs, fg, cp) => fg,
    loading: (q, fs, fg, cp) => fg,
    loadingMore: (q, fs, fg, cp, chars) => fg,
    loaded: (q, fs, fg, cp, chars) => fg,
    error: (q, fs, fg, cp, err) => fg,
  ) ?? '';

  int get currentPage => whenOrNull(
    initial: (q, fs, fg, cp) => cp,
    loading: (q, fs, fg, cp) => cp,
    loadingMore: (q, fs, fg, cp, chars) => cp,
    loaded: (q, fs, fg, cp, chars) => cp,
    error: (q, fs, fg, cp, err) => cp,
  ) ?? 1;
}