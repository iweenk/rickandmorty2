import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rickandmorty2/core/constants/app_texts.dart';

import '../../../core/constants/app_colors.dart';


class CustomBottomBar extends StatefulWidget {
  const CustomBottomBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<CustomBottomBar> createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar> {
  int _index = 0;

  void _onChanged(int index) {
    _index = index;
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 19, right: 19),
          child: Container(
            height: 84,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () => _onChanged(0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people,
                        color: _index == 0
                            ? AppColors.mainColor
                            : Colors.grey,
                        size: 30,
                      ),
                      SizedBox(height: 4),
                      Text(
                        AppTexts.allCharacters,
                        style: TextStyle(
                          fontSize: 12,
                          color: _index == 0
                              ? AppColors.mainColor
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => _onChanged(1),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.favorite,
                        color: _index == 1
                            ? AppColors.mainColor
                            : Colors.grey,
                        size: 30,
                      ),
                      SizedBox(height: 4),
                      Text(
                        AppTexts.favorite,
                        style: TextStyle(
                          fontSize: 12,
                          color: _index == 1
                              ? AppColors.mainColor
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}