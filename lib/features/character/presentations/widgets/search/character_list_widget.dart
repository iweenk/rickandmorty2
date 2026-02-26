import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';

import '../../bloc/search/search_bloc.dart';
import '../character_item_widget.dart';
import '../loading_widget.dart';

class SearchCharacterListWidget extends StatefulWidget {
  const SearchCharacterListWidget({super.key});

  @override
  State<SearchCharacterListWidget> createState() =>
      _SearchCharacterListWidgetState();
}

class _SearchCharacterListWidgetState extends State<SearchCharacterListWidget> {
  final ScrollController _scrollController = ScrollController();
  Timer? _loadMoreTimer;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _loadMoreTimer?.cancel();
    super.dispose();
  }

  void _onScroll() {
    _loadMoreTimer?.cancel();

    _loadMoreTimer = Timer(const Duration(milliseconds: 300), () {
      if (!_scrollController.hasClients) return;

      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;

      if (currentScroll >= maxScroll - 200) {
        _loadMore();
      }
    });
  }

  void _loadMore() {
    final searchBloc = context.read<SearchBloc>();
    final state = searchBloc.state;

    if (state.characters.hasNextPage) {
      searchBloc.add(const SearchEvent.loadMore());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) => state.maybeWhen(
        orElse: () => LoadingWidget(),
        error: (String query, String filterStatus, String filterGender,
            int currentPage, String error) =>
            Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
                    SizedBox(height: 16),
                    Text(
                      error,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: Colors.black, fontSize: 17),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context.read<SearchBloc>().add(const SearchEvent.started());
                      },
                      child: Text('Повторить'),
                    ),
                  ],
                ),
              ),
            ),
        loaded: (String query, String filterStatus, String filterGender,
            int currentPage, CharacterListEntity characters) {
          final charactersList = characters.characters;

          if (charactersList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                  SizedBox(height: 16),
                  Text(
                    query.isEmpty
                        ? 'Начните поиск персонажей'
                        : 'Персонажи не найдены',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.grey[600], fontSize: 17),
                  ),
                ],
              ),
            );
          }

          return NotificationListener<ScrollNotification>(
            onNotification: (scrollNotification) {
              if (scrollNotification is ScrollEndNotification &&
                  scrollNotification.metrics.pixels >=
                      scrollNotification.metrics.maxScrollExtent - 100 &&
                  characters.hasNextPage) {
                _loadMore();
              }
              return false;
            },
            child: ListView.separated(
              controller: _scrollController,
              physics: AlwaysScrollableScrollPhysics(),
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 12);
              },
              itemCount: charactersList.length + 1,
              itemBuilder: (BuildContext context, int index) {
                if (index == charactersList.length) {
                  // Индикатор внизу списка
                  return _buildBottomIndicator(characters);
                }

                return CharacterCardWidget(
                  isFavoriteScreen: false,
                  character: charactersList[index],
                );
              },
            ),
          );
        },
        loadingMore: (String query, String filterStatus, String filterGender,
            int currentPage, CharacterListEntity characters) {
          final charactersList = characters.characters;

          if (charactersList.isEmpty) {
            return LoadingWidget();
          }

          return NotificationListener<ScrollNotification>(
            child: ListView.separated(
              controller: _scrollController,
              physics: AlwaysScrollableScrollPhysics(),
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 12);
              },
              itemCount: charactersList.length + 1,
              itemBuilder: (BuildContext context, int index) {
                if (index == charactersList.length) {
                  return _buildLoadingIndicator();
                }

                return CharacterCardWidget(
                  isFavoriteScreen: false,
                  character: charactersList[index],
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomIndicator(CharacterListEntity characters) {
    if (!characters.hasNextPage) {
      if (characters.characters.isEmpty) return SizedBox.shrink();

      return Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Text(
            'Всего персонажей: ${characters.totalCount}',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Column(
          children: [
            CircularProgressIndicator(strokeWidth: 2),
            SizedBox(height: 8),
            Text(
              'Загрузка...',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Column(
          children: [
            CircularProgressIndicator(strokeWidth: 2),
            SizedBox(height: 8),
            Text(
              'Загрузка...',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}