import 'package:facebook_clone/features/home/widgets/post_section.dart';
import 'package:flutter/material.dart';

class PostsList extends StatelessWidget {
  const PostsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 9,
      itemBuilder: (context, index) => PostSection(),
    );
  }
}
