import 'package:facebook_clone/core/app_assets.dart';
import 'package:facebook_clone/features/home/widgets/create_post_section.dart';
import 'package:facebook_clone/features/home/widgets/create_story_section.dart';
import 'package:facebook_clone/features/home/widgets/post_section.dart';
import 'package:facebook_clone/features/home/widgets/story_item.dart';
import 'package:facebook_clone/features/home/widgets/story_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Facebook",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1877F2),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.add),
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.search),
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.messenger),
              visualDensity: VisualDensity.compact,
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(icon: SvgPicture.asset(AppAssets.home)),
              Tab(icon: SvgPicture.asset(AppAssets.watch)),
              Tab(icon: SvgPicture.asset(AppAssets.store)),
              Tab(icon: SvgPicture.asset(AppAssets.profile)),
              Tab(icon: SvgPicture.asset(AppAssets.notification)),
              Tab(
                icon: CircleAvatar(
                  backgroundImage: AssetImage(AppAssets.avatar),
                ),
              ),
            ],
          ),
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CreatePostSection()),
            SliverToBoxAdapter(child: Divider(height: 1, thickness: 2)),
            SliverToBoxAdapter(
              child: SizedBox(height: 190, child: StorySection()),
            ),
            SliverToBoxAdapter(child: Divider(height: 1, thickness: 2)),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => PostSection(),
                childCount: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
