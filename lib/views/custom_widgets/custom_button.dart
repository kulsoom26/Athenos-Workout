import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class GradientButton extends StatelessWidget {
  final String image;
  final String text;
  final double? width;
  final double? height;
  final double? lineHeight;
  final bool? showIcon;
  final bool rightImage;
  final bool useWithExpanded;
  final bool useSpace;
  final bool useWidth;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final TextStyle? fontStyle;
  final double? space;
  final double? iconSize;
  final Color? iconColor;
  final Color? borderColor;
  final Color? backgroundColor;
  final Gradient? gradient;
  final double? fontSize;
  final double? borderRadius;
  final BorderRadiusGeometry? borderRadiusGeometry;

  const GradientButton({
    super.key,
    required this.image,
    required this.text,
    this.useWidth = true,
    this.rightImage = false,
    this.showIcon = true,
    this.useWithExpanded = true,
    this.backgroundColor,
    this.borderRadius,
    this.borderColor,
    this.gradient,
    this.borderRadiusGeometry,
    this.fontSize,
    this.fontStyle,
    this.width,
    this.iconColor,
    this.padding,
    this.lineHeight,
    this.iconSize,
    this.height,
    this.useSpace = true,
    this.margin,
    this.space,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: margin ?? EdgeInsets.zero,
      padding:
          padding ?? const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      height: height ?? Adaptive.sp(27),
      width: useWidth ? width ?? Adaptive.sp(42) : null,
      decoration: BoxDecoration(
        borderRadius:
            borderRadiusGeometry ?? BorderRadius.circular(borderRadius ?? 19),
        color: gradient == null ? backgroundColor ?? kPrimaryColor : null,
        gradient: gradient,
        border: borderColor != null
            ? Border.all(color: borderColor!)
            : const GradientBoxBorder(
                gradient: LinearGradient(
                  stops: [0.0, 1.0],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kPrimaryColor, kSecondaryColor],
                ),
                width: 1,
              ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: useWithExpanded ? MainAxisSize.max : MainAxisSize.min,
        children: [
          if (showIcon ?? false)
              // const Icon(
              //   Icons.add,
              //   size: 20,
              //   color: kButtonTextColor,
              // ),
              Image.asset(image,
              height: iconSize ?? Adaptive.sp(19), color: iconColor),
          
          if (useSpace) const Spacer(),
          SizedBox(width: space ?? 0),
          if (useSpace)
            Text(
              text,
              style: fontStyle ??
                  TextStyle(
                    color: Colors.white,
                    fontSize: fontSize ?? 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          if (!useSpace)
            useWithExpanded
                ? Expanded(
                    child: Center(
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        style: fontStyle ??
                            TextStyle(
                              color: Colors.white,
                              fontSize: fontSize ?? 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  )
                : Text(
                    text,
                    textAlign: TextAlign.center,
                    style: fontStyle ??
                        TextStyle(
                          color: Colors.white,
                          height: lineHeight,
                          fontSize: fontSize ?? 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
        ],
      ),
    );
  }
}
