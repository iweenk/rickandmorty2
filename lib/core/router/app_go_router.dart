import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rickandmorty2/features/app/presentations/widgets/app.dart';
import 'package:rickandmorty2/features/common/widgets/custom_bottom_bar.dart';

import '../../features/character/domain/entities/character_entity.dart';
import '../../features/character/presentations/screens/character_detail_screen.dart';
import '../../features/character/presentations/screens/favorite_screen.dart';
import '../../features/character/presentations/screens/search_screen.dart';
import 'app_router_name.dart';

class AppGoRouter implements AppRoute {
  @override
  RouterConfig<Object>? get router => GoRouter(
    initialLocation: AppRouterUrl.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            CustomBottomBar(navigationShell: navigationShell),
        branches: [
          // Ветка главного экрана (Все персонажи)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRouterUrl.home,
                name: AppRouterName.home,  // ← Добавить name
                builder: (BuildContext context, GoRouterState state) =>
                const SearchScreen(),
                routes: [
                  // Вложенный маршрут для деталей персонажа
                  GoRoute(
                    path: 'character/:id',
                    name: AppRouterName.characterDetail,  // ← Добавить name
                    builder: (BuildContext context, GoRouterState state) {
                      final character = state.extra as CharacterEntity?;
                      if (character == null) {
                        return const Scaffold(
                          body: Center(child: Text('Персонаж не найден')),
                        );
                      }
                      return CharacterDetailScreen(character: character);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Ветка избранного
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRouterUrl.favorite,
                name: AppRouterName.favorite,  // ← Добавить name
                builder: (BuildContext context, GoRouterState state) =>
                const FavoriteScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}