import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rickandmorty2/core/constants/app_colors.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';

import '../../../../core/router/app_router_name.dart';
import '../bloc/favorite/favorite_bloc.dart';

class CharacterCardWidget extends StatelessWidget {
  const CharacterCardWidget({
    super.key,
    required this.isFavoriteScreen,
    required this.character,
  });

  final bool isFavoriteScreen;
  final CharacterEntity character;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteBloc, FavoriteState>(
      builder: (context, state) {
        final isFavorite = state.maybeWhen(
          loaded: (favoriteCharacters) =>
              favoriteCharacters.characters.any((c) => c.id == character.id),
          orElse: () => false,
        );

        return _buildCard(context, isFavorite);
      },
    );
  }

  Widget _buildCard(BuildContext context, bool isFavorite) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 8),
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).pushNamed(
            AppRouterName.characterDetail,
            pathParameters: {'id': character.id.toString()},
            extra: character,
          );
        },
        child: Container(
          height: 112,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            border: Border.all(color: Theme.of(context).dividerColor, width: 0.5),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                offset: Offset(0, 3),
                blurRadius: 6.1,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: Image.network(
                  character.image,
                  height: 112,
                  width: 112,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return Container(
                      height: 112,
                      width: 112,
                      color: AppColors.mainColor,
                      child: Icon(Icons.person, size: 40),
                    );
                  },
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  character.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: AppColors.mainColor,
                                ),
                                onPressed: () {
                                  final bloc = context.read<FavoriteBloc>();
                                  bloc.add(FavoriteEvent.toggleFavorite(
                                    character: character,
                                    addToFavorites: !isFavorite,
                                  ));
                                },
                              ),
                            ],
                          ),
                          Text(
                            '${character.status} • ${character.species} • ${character.gender}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                              color: _getStatusColor(character.status),
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 10,),
                          Text(
                            character.location['name'],
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                              color: Colors.grey[600]!,
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return Colors.green;
      case 'dead':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}








