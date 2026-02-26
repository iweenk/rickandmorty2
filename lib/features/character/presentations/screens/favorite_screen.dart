import 'package:flutter/material.dart';
import '../../../../core/constants/app_texts.dart';
import '../widgets/favorite/character_list_widget.dart';
import '../widgets/floating_theme_button.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppTexts.favorite,
          style: Theme.of(context)
              .textTheme
              .bodyLarge!
              .copyWith(fontSize: 24),
        ),
        centerTitle: true,
        elevation: 1,
        automaticallyImplyLeading: false,
      ),
      body: CharacterListWidget(isFavoriteScreen: true),
      floatingActionButton: const FloatingThemeButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}