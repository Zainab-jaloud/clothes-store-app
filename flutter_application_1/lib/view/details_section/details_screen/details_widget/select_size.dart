import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';

class SelectSize extends StatefulWidget {
  const SelectSize({super.key});

  @override
  State<SelectSize> createState() => _SelectSizeState();
}

class _SelectSizeState extends State<SelectSize> {
  final List<String> sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment:CrossAxisAlignment.start,
      children: [
        Text('Select Size',style:AppTextStyle.detailTitle,),
        SizedBox(height: 10,),
       Padding(
         padding: const EdgeInsets.only(right:30),
         child: Row(
               children: List.generate(
          sizes.length,
          (index) {
            final bool isSelected = selectedIndex == index;
         
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Container(
                width: 50,
                height: 50,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryColors
                      :AppColors.productsBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        sizes[index],
                        style:AppTextStyle.detailTitle.copyWith(fontSize:15,color: isSelected?Colors.white:Colors.black)
                      ),
                    ),
         
                    if (isSelected)
                      const Positioned(
                        top:2,
                        right:3,
                        child: Icon(
                          Icons.check,
                          color: Colors.white,
                          size:16,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
               ),
             ),
       )
      ],
    );
  }
}