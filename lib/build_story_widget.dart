import 'package:flutter/material.dart';

class BuildStoryWidget extends StatelessWidget {
  final String name;
  final String imageUrl;
  final bool isOnline;

  const BuildStoryWidget({
    super.key,
    required this.name,
    required this.imageUrl,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(radius: 35, backgroundImage: NetworkImage(imageUrl)),
            if (isOnline)
              const CircleAvatar(radius: 7, backgroundColor: Colors.green),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 70,
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
