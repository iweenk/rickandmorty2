import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty2/core/constants/app_colors.dart';

import '../bloc/theme/theme_bloc.dart';

class FloatingThemeButton extends StatelessWidget {
  const FloatingThemeButton({
    super.key,
    this.bottomOffset = 100,
    this.rightOffset = 20,
  });

  final double bottomOffset;
  final double rightOffset;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: bottomOffset,
      right: rightOffset,
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return GestureDetector(
            onTap: () {
              context.read<ThemeBloc>().add(const ThemeEvent.toggleTheme());
            },
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor(context),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                state.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
                size: 30,
              ),
            ),
          );
        },
      ),
    );
  }
}