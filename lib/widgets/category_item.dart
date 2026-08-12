import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.image,
    required this.bgcolor,
    required this.catname,
  });

  final String image;
  final int bgcolor;
  final String catname;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Color(bgcolor),
          child: Image.asset(image),
        ),
        SizedBox(height: 6),
        Text(catname),
      ],
    );
  }
}
