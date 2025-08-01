import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_text.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final double borderRadius;
  final double? height;
  final double? width;
  final double fontSize;
  final int fontWeight;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final bool enabled;
  final Widget? child;

  final BorderSide? border;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.borderRadius = 32,
    this.height = 60,
    this.fontSize = 20,
    this.width,
    this.fontWeight = 6,
    this.textColor,
    this.padding,
    this.child,
    this.border,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(width ?? double.infinity, height ?? 60.sp),
        backgroundColor:
            enabled ? (color ?? const Color(0xFF191919)) : Colors.grey.shade400,
        side: border,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: padding,
      ),
      onPressed: enabled ? onPressed : null,
      child: Center(
        child:
            child ??
            AppText(
              label,
              fontSize.sp,
              fontWeight,
              color: textColor ?? Colors.white,
            ),
      ),
    );
  }
}
