import 'package:flutter/material.dart';
import 'package:hungry/Widgets/text_widget.dart';

class OrderSummray extends StatelessWidget {
  const OrderSummray({
    super.key,
    required this.text,
    required this.data,
    this.color,
    this.weight,
  });

  final String text;
  final String data;
  final Color? color;
  final FontWeight? weight;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(text: text, weight: weight, color: color),
        Spacer(),
        CustomText(text: data, weight:weight, color: color),
      ],
    );
  }
}
