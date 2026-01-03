import 'package:flutter/material.dart';
import 'package:tracking_app/core/resources/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  final String label;
  final void Function() onTap;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final bool isStadiumBorder;
  final double? radius;
  final EdgeInsets? padding;
  const CustomElevatedButton({
    super.key,
    this.padding,
    required this.label,
    required this.onTap,
    this.backgroundColor,
    this.prefixIcon,
    this.suffixIcon,
    this.textStyle,
    this.isStadiumBorder= true,
    this.radius,

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ButtonStyle(
          backgroundColor:  WidgetStatePropertyAll(
            backgroundColor ?? AppColors.primary,),
            padding: WidgetStatePropertyAll(EdgeInsets.all(16)),
            shape: isStadiumBorder?
            const WidgetStatePropertyAll(StadiumBorder()):
            WidgetStatePropertyAll(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius??17),))
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            prefixIcon?? const SizedBox(),
            const SizedBox(width: 22,),
            Text(label , style: textStyle,),
            const SizedBox(width: 22,),
            suffixIcon ?? const SizedBox(),
          ],
        ),

    );
  }
}
