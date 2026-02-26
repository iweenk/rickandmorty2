import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:http/http.dart' as http;
import 'package:rickandmorty2/core/constants/app_error_text.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';
import 'package:rickandmorty2/features/character/domain/repository/character_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity_extension.dart';

part 'search_event.dart';
part 'search_state.dart';
part 'search_bloc.freezed.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(this._characterRepository) : super(const _Initial()) {
    on<SearchEvent>(
          (event, emit) => event.when(
        started: () => _init(emit),
        onSearch: (String query) => _search(emit, query),
        onStatusFilter: (String status) => _filterByStatus(emit, status),
        onGenderFilter: (String gender) => _filterByGender(emit, gender),
        loadMore: () => _loadMore(emit),
      ),
      transformer: restartable(),
    );
  }

  final CharacterRepository _characterRepository;
  int _currentPage = 1;
  bool _hasNextPage = true;

  Future<void> _init(emit) async {
    try {
      emit(SearchState.loading(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: state.currentPage,
      ));
      await _getCharacters(emit: emit, page: 1);
    } on http.ClientException {
      emit(SearchState.error(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: state.currentPage,
        error: AppErrorText.internetError,
      ));
      await Future.delayed(const Duration(seconds: 3));
      add(const SearchEvent.started());
    } on Object {
      emit(SearchState.error(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: state.currentPage,
        error: AppErrorText.commonError,
      ));
      rethrow;
    }
  }

  Future<void> _search(emit, String query) async {
    try {
      _currentPage = 1;
      emit(SearchState.loading(
        query: query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: 1,
      ));
      await _getCharacters(emit: emit, page: 1, query: query);
    } on http.ClientException {
      emit(SearchState.error(
        query: query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: 1,
        error: AppErrorText.internetError,
      ));
    } on Object {
      emit(SearchState.error(
        query: query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: 1,
        error: AppErrorText.commonError,
      ));
      rethrow;
    }
  }

  Future<void> _filterByStatus(emit, String status) async {
    try {
      _currentPage = 1;
      emit(SearchState.loading(
        query: state.query,
        filterStatus: status,
        filterGender: state.filterGender,
        currentPage: 1,
      ));
      await _getCharacters(emit: emit, page: 1, status: status);
    } on http.ClientException {
      emit(SearchState.error(
        query: state.query,
        filterStatus: status,
        filterGender: state.filterGender,
        currentPage: 1,
        error: AppErrorText.internetError,
      ));
    } on Object {
      emit(SearchState.error(
        query: state.query,
        filterStatus: status,
        filterGender: state.filterGender,
        currentPage: 1,
        error: AppErrorText.commonError,
      ));
      rethrow;
    }
  }

  Future<void> _filterByGender(emit, String gender) async {
    try {
      _currentPage = 1;
      emit(SearchState.loading(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: gender,
        currentPage: 1,
      ));
      await _getCharacters(emit: emit, page: 1, gender: gender);
    } on http.ClientException {
      emit(SearchState.error(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: gender,
        currentPage: 1,
        error: AppErrorText.internetError,
      ));
    } on Object {
      emit(SearchState.error(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: gender,
        currentPage: 1,
        error: AppErrorText.commonError,
      ));
      rethrow;
    }
  }

  Future<void> _loadMore(emit) async {
    if (!_hasNextPage) return;

    try {
      _currentPage++;

      emit(SearchState.loadingMore(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: _currentPage,
        characters: state.characters,
      ));

      await _getCharacters(emit: emit, page: _currentPage, isLoadMore: true);
    } on Object {
      _currentPage--;
      rethrow;
    }
  }

  Future<void> _getCharacters({
    emit,
    int page = 1,
    String? query,
    String? status,
    String? gender,
    bool isLoadMore = false,
  }) async {
    try {
      final characters = await _characterRepository.getCharacters(
        page: page,
        name: query,
        status: status,
        gender: gender,
      );

      _hasNextPage = characters.hasNextPage;

      if (isLoadMore) {
        final currentCharacters = state.characters;
        final combinedCharacters = currentCharacters.mergeWith(characters);

        emit(SearchState.loaded(
          query: state.query,
          filterStatus: state.filterStatus,
          filterGender: state.filterGender,
          currentPage: _currentPage,
          characters: combinedCharacters,
        ));
      } else {
        emit(SearchState.loaded(
          query: query ?? state.query,
          filterStatus: status ?? state.filterStatus,
          filterGender: gender ?? state.filterGender,
          currentPage: page,
          characters: characters,
        ));
      }
    } on Object {
      emit(SearchState.error(
        query: state.query,
        filterStatus: state.filterStatus,
        filterGender: state.filterGender,
        currentPage: state.currentPage,
        error: AppErrorText.commonError,
      ));
      rethrow;
    }
  }
}