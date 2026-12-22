import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: NestedScroll()));
}

class NestedScroll extends StatelessWidget {
  const NestedScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverOverlapAbsorber(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
                sliver: SliverAppBar(
                  title: Text('앱바'),
                  pinned: true,
                  expandedHeight: 200,
                  forceElevated: innerBoxIsScrolled,
                  bottom: TabBar(
                    tabs: [
                      Tab(text: '탭 1'),
                      Tab(text: '탭 2'),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              TabList(name: '탭 1'),
              TabList(name: '탭 2'),
            ],
          ),
        ),
      ),
    );
  }
}

class TabList extends StatelessWidget {
  const TabList({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: PageStorageKey(name),
      slivers: [
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        SliverList.builder(
          itemCount: 30,
          itemBuilder: (context, index) {
            return ListTile(title: Text('$name 항목 $index'));
          },
        ),
      ],
    );
  }
}