import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Widgets/text_widget.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.desc,
    required this.rating,
  });

  final String imagePath, name, desc, rating;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(imagePath, width: 170),
            Gap(10),
            CustomText(text: name, weight: FontWeight.bold),
            CustomText(text: desc, color: Colors.grey.shade500),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(CupertinoIcons.star, size: 16, color: Colors.amber),
                SizedBox(width: 4),
                CustomText(text: rating),
                Spacer(),
                Icon(CupertinoIcons.heart_fill, color: AppColors.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
