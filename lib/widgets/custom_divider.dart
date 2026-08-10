import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
class CustomDividerWidget extends StatelessWidget {
  final double? height ;
  const CustomDividerWidget({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height:3,
          width: 130,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              color: Color(0xfff50327)
          ),
        ),
        Container(
          height:20,
          width: 20,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffFFFFFF)
          ),
          child: Container(
            height:10,
            width: 10,
            margin: EdgeInsets.all(3),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xfff50327)
            ),
          ),
        ),

      ],
    );
  }
}
