import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty2/core/utils/provider/provider_value.dart';
import 'package:rickandmorty2/features/init/di/di_container.dart';

import '../bloc/favorite/favorite_bloc.dart';
import '../bloc/search/search_bloc.dart';
import '../widgets/floating_theme_button.dart';
import '../widgets/search/character_list_widget.dart';
import '../widgets/search/search_widget.dart';


class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final diContainer = ProviderValue.of<DIContainer>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SearchBloc(diContainer.getCharacterRepository())
            ..add(const SearchEvent.started()),
        ),
        BlocProvider.value(
          value: BlocProvider.of<FavoriteBloc>(context),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          elevation: 0.0,
          title: SearchWidget(),
        ),
        body: const SearchCharacterListWidget(),
        floatingActionButton: const FloatingThemeButton(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }
}
