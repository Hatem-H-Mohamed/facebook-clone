import 'package:facebook_clone/core/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateStorySection extends StatefulWidget {
  const CreateStorySection({super.key});

  @override
  State<CreateStorySection> createState() => _CreateStorySectionState();
}

class _CreateStorySectionState extends State<CreateStorySection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 178,
      width: 112,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      child: Stack(
        children: [
          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                child: Image.asset(AppAssets.avatarStory, fit: BoxFit.cover),
              ),
              SizedBox(height: 12),
              Text(
                " Create a \n    Story",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              ),
            ],
          ),
          Positioned(
            top: 112,
            left: 45,
            child: Container(
              height: 26,
              width: 26,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              child: SvgPicture.asset(AppAssets.plus),
            ),
          ),
        ],
      ),
    );
  }
}
