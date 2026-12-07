import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_svg/flutter_svg.dart';
class CustomCheckbox extends StatelessWidget {
  final bool value;
  final double wid;
  final double hei;
  final double rad;
       double iconSize;
  final ValueChanged<bool> onChanged;

   CustomCheckbox({
    super.key,
    required this.wid,
    required this.hei, 
    required this.rad,
     required this.iconSize,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: wid,
        height: hei,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(rad), 
          border: Border.all(
            color: Colors.grey.shade400,
            width:1,
          ),
        ),
        child: value
            ? Center(
              child:  SvgPicture.asset(AssetsData.rememberMe,width:10,height:8,),
            )
            : null,
      ),
    );
  }
}