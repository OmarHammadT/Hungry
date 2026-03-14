// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Widgets/text_field.dart';
import 'package:hungry/Widgets/text_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(30.0),
              child: Column(
                children: [
                  Gap(30),
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(
                      CupertinoIcons.person,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  Gap(20),
                  CustomTextField(
                    isPass: false,
                    label: 'Name',
                    preicon: CupertinoIcons.person,
                    fillColor: AppColors.primary.withOpacity(0.5),
                  ),
                  Gap(20),
                  CustomTextField(
                    isPass: false,
                    label: 'Email',
                    preicon: CupertinoIcons.mail,
                    fillColor: AppColors.primary.withOpacity(0.5),
                  ),
                  Gap(20),
                  CustomTextField(
                    isPass: false,
                    label: 'Phone',
                    preicon: CupertinoIcons.phone,
                    fillColor: AppColors.primary.withOpacity(0.5),
                  ),
                  Gap(20),
                  CustomTextField(
                    isPass: false,
                    label: 'Address',
                    preicon: CupertinoIcons.home,
                    fillColor: AppColors.primary.withOpacity(0.5),
                  ),
                  Gap(20),
                  Divider(height: 5, color: AppColors.primary),
                  Gap(20),
                  ListTile(
                    minTileHeight: 70,
                    tileColor: AppColors.primary,
                    leading: Image.asset('lib/Assets/Visa_Logo.png', width: 50),
                    title: CustomText(text: 'Debit Card', color: Colors.white),
                    subtitle: CustomText(
                      text: '**** **** 2342',
                      color: Colors.white60,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
