import 'package:facebook_clone/features/home/widgets/create_story_section.dart';
import 'package:facebook_clone/features/home/widgets/story_item.dart';
import 'package:flutter/material.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(10),
      itemCount: 8,
      scrollDirection: Axis.horizontal,
      separatorBuilder: (context, index) => const SizedBox(width: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return const CreateStorySection();
        } else {
          return const StoryItem();
        }
      },
    );
  }
}
