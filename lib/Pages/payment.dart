// ignore_for_file: prefer_const_constructors_in_immutables, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Widgets/order_summray.dart';
import 'package:hungry/Widgets/payment_sheet.dart';
import 'package:hungry/Widgets/text_widget.dart';

class PaymentPage extends StatefulWidget {
  PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selectedmethod = 'cash';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: 'Order Summary',
              size: 20,
              weight: FontWeight.w600,
            ),
            OrderSummray(
              text: 'Order',
              data: '18.5 \$',
              weight: FontWeight.w300,
              color: Colors.grey,
            ),
            OrderSummray(
              text: 'Taxes',
              data: '3.50 \$',
              weight: FontWeight.w300,
              color: Colors.grey,
            ),
            OrderSummray(
              text: 'Delvery Fees',
              data: '30.25 \$',
              weight: FontWeight.w300,
              color: Colors.grey,
            ),
            Divider(thickness: 1, color: Colors.grey),
            OrderSummray(text: 'Total:', data: '100.00 \$'),
            OrderSummray(text: 'Estmated Delivery Time:', data: '15 - 30 mins'),
            Gap(50),
            ListTile(
              onTap: () => setState(() {
                selectedmethod = 'cash';
              }),
              minTileHeight: 70,
              tileColor: Colors.brown,
              leading: Image.asset('lib/Assets/Cash_Logo.png', width: 50),
              title: CustomText(text: 'Cash On Delivery', color: Colors.white),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              trailing: Radio<String>(
                value: 'cash',
                activeColor: Colors.white,
                groupValue: selectedmethod,
                onChanged: (v) => setState(() {
                  selectedmethod = v!;
                }),
              ),
            ),
            Gap(20),
            ListTile(
              onTap: () => setState(() {
                selectedmethod = 'visa';
              }),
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
              trailing: Radio<String>(
                value: 'visa',
                activeColor: Colors.white,
                groupValue: selectedmethod,
                onChanged: (v) => setState(() {
                  selectedmethod = v!;
                }),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: PaymentSheet(),
    );
  }
}
