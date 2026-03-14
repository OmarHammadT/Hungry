import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Widgets/text_widget.dart';

class CartTile extends StatefulWidget {
  const CartTile({
    super.key,
    required this.productname,
    required this.productimage,
  });

  final String productname;
  final String productimage;

  @override
  State<CartTile> createState() => _CartTileState();
}

class _CartTileState extends State<CartTile> {
  int quantity = 0;

  changequantity(ope) {
    if (ope == 'add') {
      setState(() {
        quantity += 1;
      });
    } else if (ope == 'remove' && quantity != 0) {
      setState(() {
        quantity -= 1;
      });
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Gap(15),
              Image.asset(widget.productimage, width: 100),
              Gap(5),
              CustomText(
                text: widget.productname,
                size: 15,
                weight: FontWeight.bold,
              ),
              Gap(15),
            ],
          ),
          Gap(50),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => changequantity('add'),
                    child: Container(
                      width: 40,
                      height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(CupertinoIcons.add, color: Colors.white),
                    ),
                  ),
                  Gap(10),
                  CustomText(text: quantity.toString(), size: 25),
                  Gap(10),
                  GestureDetector(
                    onTap: () => changequantity('remove'),
                    child: Container(
                      width: 40,
                      height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(Icons.remove, color: Colors.white),
                    ),
                  ),
                ],
              ),
              Gap(20),
              GestureDetector(
                child: Container(
                  height: 40,
                  width: 120,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: CustomText(
                      text: 'Remove',
                      color: Colors.white,
                      size: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
