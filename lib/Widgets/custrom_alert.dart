// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Widgets/text_widget.dart';

class CustomAlert extends StatelessWidget {
  const CustomAlert({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 170),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.primary,
              child: Icon(
                CupertinoIcons.check_mark,
                color: Colors.white,
                fontWeight: FontWeight.w900,
                size: 30,
              ),
            ),
            Gap(10),
            CustomText(
              text: 'Success!',
              color: AppColors.primary,
              size: 25,
              weight: FontWeight.bold,
            ),
            Center(
              child: CustomText(
                text: 'Your payment was successful.',
                color: Colors.grey.shade400,
              ),
            ),
            Gap(20),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 100,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: CustomText(
                    text: 'Go Back',
                    color: Colors.white,
                    size: 15,
                    weight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
