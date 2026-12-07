import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/model/products_model.dart';

class DescriptionDetails extends StatefulWidget {
  const DescriptionDetails({super.key, required this.product});
final ProductModel product;
  @override
  State<DescriptionDetails> createState() => _DescriptionDetailsState();
}

class _DescriptionDetailsState extends State<DescriptionDetails> {
  bool isExpanded = false;

 

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('DESCREPTION',style: AppTextStyle.descriptionTitle,),
        SizedBox(height: 8,),
        Text(
          widget.product.description,
          maxLines: isExpanded ? null : 4,
          overflow: isExpanded
              ? TextOverflow.visible
              : TextOverflow.ellipsis,
          style: AppTextStyle.description
        ),

        const SizedBox(height: 4),

        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? 'Show less' : '...detail',
            style:AppTextStyle.description.copyWith(color: Colors.black,decoration: TextDecoration.underline,)
          ),
        ),
      ],
    );
  }
}