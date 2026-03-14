import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Pages/payment.dart';
import 'package:hungry/Widgets/text_widget.dart';

class CheckoutSheet extends StatelessWidget {
  const CheckoutSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      height: 80,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CustomText(text: 'Total', weight: FontWeight.bold),
              CustomText(text: '\$ 20', size: 25, weight: FontWeight.bold),
            ],
          ),
          Gap(100),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PaymentPage()),
            ),
            child: Container(
              width: 100,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: CustomText(
                  text: 'Checkout',
                  color: Colors.white,
                  size: 15,
                  weight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
