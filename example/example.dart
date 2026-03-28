import 'package:flutter/material.dart';
import 'package:like_button_plus/like_button_plus.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: LikeButtonPlus(
            size: 40,
            likeCount: 100,
            isLiked: false,
            countPostion: CountPostion.bottom,
            likeBuilder: (isLiked) {
              return Icon(
                Icons.favorite,
                color: isLiked ? Colors.red : Colors.grey,
                size: 22,
              );
            },
            countBuilder: (likeCount, isLiked, text) {
              return Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isLiked ? Colors.red : Colors.grey,
                    fontSize: 14,
                  ),
                ),
              );
            },
            onTap: (isLiked) async {
              return !isLiked;
            },
          ),
        ),
      ),
    );
  }
}