import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_texts.dart';
import '../../bloc/search/search_bloc.dart';

class SearchWidget extends StatelessWidget {
  SearchWidget({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onSubmitted: (String text) {
        context.read<SearchBloc>().add(SearchEvent.onSearch(query: text));
      },
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      onChanged: (String text) {
        if (text.isEmpty) {
          context.read<SearchBloc>().add(SearchEvent.onSearch(query: ''));
        }
      },
      style: Theme.of(context)
          .textTheme
          .bodyMedium!
          .copyWith(color: Colors.black, fontSize: 22),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.only(left: 16, right: 12),
          child: Icon(Icons.search, color: Colors.grey[600]),
        ),
        suffixIcon: ValueListenableBuilder(
          valueListenable: controller,
          builder: (context, value, child) {
            return Visibility(
              visible: value.text.isNotEmpty,
              child: Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: GestureDetector(
                  onTap: () {
                    controller.clear();
                    context.read<SearchBloc>().add(SearchEvent.onSearch(query: ''));
                  },
                  child: Icon(Icons.close, color: Colors.grey[600]),
                ),
              ),
            );
          },
        ),
        hintText: AppTexts.searchCharacters,
        hintStyle: Theme.of(context)
            .textTheme
            .bodyMedium!
            .copyWith(color: Colors.grey[600], fontSize: 22),
        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      ),
    );
  }
}