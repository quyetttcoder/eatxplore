import 'package:flutter/material.dart';

import '../../../../common/widgets/list_content.dart';

class CategoryContent extends StatelessWidget {
  const CategoryContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
        ),
        itemCount: 10, // Number of items in the grid
        itemBuilder: (BuildContext context, int index) {
          return const ListContent();
        },
      ),
    );
  }
}
