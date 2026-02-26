import 'package:flutter/material.dart';
import 'package:rickandmorty2/features/character/domain/entities/character_entity.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_texts.dart';

class CharacterDetailScreen extends StatelessWidget {
  const CharacterDetailScreen({super.key, required this.character});

  final CharacterEntity character;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CharacterDetailWidget(character: character),
    );
  }
}

class CharacterDetailWidget extends StatelessWidget {
  const CharacterDetailWidget({super.key, required this.character});

  final CharacterEntity character;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity! > 0) {
            Navigator.of(context).pop();
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.mainColor,
                    Colors.transparent,
                  ],
                ),
              ),
              child: Center(
                child: Hero(
                  tag: 'character_${character.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      character.image,
                      width: 250,
                      height: 250,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Container(
                          width: 250,
                          height: 250,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.person,
                            size: 100,
                            color: Colors.grey[400],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          character.name,
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        character.status,
                        style: TextStyle(
                            color: _getStatusColor(character.status),
                          fontSize: 26,
                          fontWeight: FontWeight.w600
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 16),
                  _buildInfoGrid(context),
                  SizedBox(height: 24),
                  if (character.origin['name'] != null &&
                      character.origin['name'] != 'unknown')
                    _buildInfoSection(
                      context,
                      title: AppTexts.origin,
                      content: character.origin['name']!,
                      icon: Icons.public,
                    ),
                  SizedBox(height: 20),
                  if (character.location['name'] != null &&
                      character.location['name'] != 'unknown')
                    _buildInfoSection(
                      context,
                      title: AppTexts.location,
                      content: character.location['name']!,
                      icon: Icons.location_on,
                    ),
                  SizedBox(height: 20),
                  if (character.episode.isNotEmpty)
                    _buildInfoSection(
                      context,
                      title: AppTexts.appearedInEpisodes,
                      content: '${character.episode.length} ${AppTexts.episodes}',
                      icon: Icons.tv,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoGrid(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildInfoItem(
            context,
            title: AppTexts.species,
            value: character.species,
            icon: Icons.category,
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          _buildInfoItem(
            context,
            title: AppTexts.gender,
            value: character.gender,
            icon: Icons.person_outline,
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          _buildInfoItem(
            context,
            title: AppTexts.type,
            value: character.type.isNotEmpty ? character.type : AppTexts.common,
            icon: Icons.info_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
      BuildContext context, {
        required String title,
        required String value,
        required IconData icon,
      }) {
    return Column(
      children: [
        Icon(icon, size: 24, color: AppColors.mainColor),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyMedium!,
        ),
      ],
    );
  }

  Widget _buildInfoSection(
      BuildContext context, {
        required String title,
        required String content,
        required IconData icon,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppColors.mainColor),
            SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Text(
          content,
          style: Theme.of(context)
              .textTheme
              .bodyMedium!,
        ),
      ],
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