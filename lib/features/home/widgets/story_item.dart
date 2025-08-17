import 'package:facebook_clone/core/app_assets.dart';
import 'package:flutter/material.dart';

class StoryItem extends StatefulWidget {
  const StoryItem({super.key});

  @override
  State<StoryItem> createState() => _StoryItemState();
}

class _StoryItemState extends State<StoryItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 178,
      width: 112,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            child: Image.asset(AppAssets.storyImage, fit: BoxFit.cover),
          ),
          Positioned(
            left: 5,
            top: 5,
            height: 40,
            child: CircleAvatar(backgroundImage: AssetImage(AppAssets.avatar)),
          ),
        ],
      ),
    );
  }
}
