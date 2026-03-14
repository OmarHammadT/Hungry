import 'package:flutter/material.dart';
import 'package:hungry/Constants/colors.dart';
import 'package:hungry/Widgets/text_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CatogorySlider extends StatefulWidget {
  const CatogorySlider({super.key, required this.selectedItem});

  final int selectedItem;

  @override
  State<CatogorySlider> createState() => _CatogorySliderState();
}

class _CatogorySliderState extends State<CatogorySlider> {
  late int selectedItem;
  List<String> _categories = [];

  @override
  void initState() {
    super.initState();
    selectedItem = widget.selectedItem;
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('Catogry')
          .get();
      final categories = snapshot.docs.map((doc) => doc.id).toList();
      setState(() {
        _categories = categories;
      });
    } catch (e) {
      print('Error loading categories: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_categories.length, (index) {
          final category = _categories[index];
          return GestureDetector(
            onTap: () => setState(() => selectedItem = index),
            child: Container(
              margin: EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: selectedItem == index
                    ? AppColors.primary
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              child: CustomText(
                text: category,
                weight: FontWeight.w600,
                color: selectedItem == index ? Colors.white : Colors.black,
              ),
            ),
          );
        }),
      ),
    );
  }
}
