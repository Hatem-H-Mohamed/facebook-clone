import 'package:facebook_clone/core/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostSection extends StatelessWidget {
  const PostSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(AppAssets.storyImage),
              ),
              const SizedBox(width: 8),
              Column(
                children: [
                  Text("Route", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "2h",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        WidgetSpan(child: SizedBox(width: 5)),
                        WidgetSpan(
                          child: Icon(
                            Icons.public,
                            size: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.more_horiz, size: 30),
              ),
            ],
          ),
        ),
        Container(
          height: 300,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.postImage),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.love),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.comment),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.share),
            ),
            Spacer(),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AppAssets.bookmark),
            ),
          ],
        ),
      ],
    );
  }
}
