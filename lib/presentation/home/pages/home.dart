import 'package:flutter/material.dart';

import '../widgets/content/category_content.dart';
import '../widgets/content/category_content_near_by.dart';
import '../widgets/content/tab_content.dart';
import '../widgets/header/header.dart';
import '../widgets/news/banners.dart';
import '../widgets/search/search.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderHome(),
            const HomeSearch(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(
                    child: BannersController(),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: StickyContentDelegate(
                      child: TabContent(
                        selectedIndex: _selectedIndex,
                        onTabSelected: _onTabSelected,
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (BuildContext context, int index) {
                        return _selectedIndex == 0
                            ? const CategoryContent()
                            : const CategoryContentNearBy();
                      },
                      childCount: 1, // Only one content widget per tab
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StickyContentDelegate extends SliverPersistentHeaderDelegate {
  StickyContentDelegate({
    required this.child,
  });

  final Widget child;

  @override
  double get minExtent => 48.0;

  @override
  double get maxExtent => 50.0;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(covariant StickyContentDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
