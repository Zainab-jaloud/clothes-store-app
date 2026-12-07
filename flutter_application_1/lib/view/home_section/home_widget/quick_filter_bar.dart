import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/catergories_model.dart';
import 'package:flutter_application_1/view/home_section/home_widget/build_category.dart';

class QuickFilterBar extends StatefulWidget {
  const QuickFilterBar({super.key, required this.onCategorySelected, required this.categories});
final Function(int?) onCategorySelected;
 final List<CategoryModel> categories;
  @override
  State<QuickFilterBar> createState() => _QuickFilterBarState();
}

class _QuickFilterBarState extends State<QuickFilterBar> {
  int? selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            buildCategory(
              title: 'Popular',
              isSelected: selectedCategoryId == null,
              onTap: () {
                setState(() {
                  selectedCategoryId = null;
                });

                widget.onCategorySelected(null);
              },
            ),

            ...widget.categories.map(
              (category) {
                return Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: buildCategory(
                    title: category.name,
                    isSelected: selectedCategoryId == category.id,
                    onTap: () {
                      setState(() {
                        selectedCategoryId = category.id;
                      });

                      widget.onCategorySelected(category.id);
                    },
                  ),
                );})
                ])));
  }
}