import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_list_entity.dart';

import '../../bloc/favorite/favorite_bloc.dart';
import '../character_item_widget.dart';
import '../loading_widget.dart';

class CharacterListWidget extends StatelessWidget {
  const CharacterListWidget({
    super.key,
    required this.isFavoriteScreen,
  });

  final bool isFavoriteScreen;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteBloc, FavoriteState>(
      builder: (context, state) => state.maybeWhen(
        orElse: () => LoadingWidget(),
        error: (String error) => Center(
          child: Text(
            error,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: Colors.black, fontSize: 17),
          ),
        ),
        loaded: (CharacterListEntity favoriteCharacters) {
          final charactersList = favoriteCharacters.characters;

          if (charactersList.isEmpty) {
            return Center(
              child: Text(
                isFavoriteScreen
                    ? 'Нет избранных персонажей'
                    : 'Персонажи не найдены',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.grey, fontSize: 17),
              ),
            );
          }

          return ListView.separated(
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 12);
            },
            itemCount: charactersList.length,
            itemBuilder: (BuildContext context, int index) {
              return CharacterCardWidget(
                isFavoriteScreen: isFavoriteScreen,
                character: charactersList[index],
              );
            },
          );
        },
      ),
    );
  }
}