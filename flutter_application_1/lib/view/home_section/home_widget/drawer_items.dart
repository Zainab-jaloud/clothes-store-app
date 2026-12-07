
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
  });

  final  Widget icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:   EdgeInsets.symmetric(vertical: 10.0),
      child: InkWell(
        onTap: () {
      
        },
        child: Row(
          children: [
           icon,
               SizedBox(width: 20),
            Text(
              title,
              style: AppTextStyle.title.copyWith(color: Colors.white,fontSize: 14)
            ),
          ],
        ),
      ),
    );
  }
}