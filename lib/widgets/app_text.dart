// ignore_for_file: must_be_immutable
import 'package:fithigh/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// ==============================[Text Widget]===================
/// ==============================[Text Widget]===================
/// ==============================[Text Widget]===================
class AppText extends StatelessWidget {
  AppText(
    this.text,
    this.size,
    this.weight, {
    this.align = TextAlign.center,
    this.textOverflow = TextOverflow.visible,
    this.color,
    this.maxLines,
    this.height,
    this.fontStyle,
    this.decoration = TextDecoration.none,
    this.letterSpacing = 0,
    this.wordSpacing = 0,
    this.textStyle,
    super.key,
  });
  String text;

  Color? color;
  TextAlign align;
  double? size, height;
  TextDecoration decoration;
  FontStyle? fontStyle;
  int? weight, maxLines;
  double? wordSpacing;
  double? letterSpacing;
  TextStyle? textStyle;

  TextOverflow textOverflow;

  TextStyle defaultTextStyle(
    double? defaultSize,
    int? defaultWeight,
    BuildContext context,
  ) => TextStyle(
    wordSpacing: wordSpacing,
    height: height,
    fontStyle: fontStyle,

    decorationColor: color ?? AppTheme.colorScheme(context).primary,
    decoration: decoration,
    color: color ?? AppTheme.colorScheme(context).primary,
    fontSize: defaultSize,
    letterSpacing: letterSpacing,
    fontWeight: AppTheme.fontWeight[defaultWeight],
  );
  @override
  Widget build(BuildContext context) {
    final defaultWeight = weight ?? 4;
    final defaultSize = size ?? 16.0;
    assert(
      AppTheme.fontWeight.containsKey(defaultWeight),
      "Only font weight 0-10 is allowed",
    );
    return Text(
      text,
      maxLines: maxLines,
      textAlign: align,

      textHeightBehavior: TextHeightBehavior(
        applyHeightToFirstAscent: false,
        applyHeightToLastDescent: false,
      ),
      overflow: textOverflow,
      style: textStyle ?? defaultTextStyle(defaultSize, defaultWeight, context),
    );
  }
}

/// ==============================[Animated Text Widget]===================
/// ==============================[Animated Text Widget]===================
/// ==============================[Animated Text Widget]===================
class AppAnimatedText extends StatelessWidget {
  AppAnimatedText(
    this.text,
    this.size,
    this.weight, {
    required this.duration,
    this.align = TextAlign.center,
    this.textOverflow = TextOverflow.visible,
    this.color,
    this.maxLines,
    this.height,
    this.curves,
    this.fontStyle,
    this.decoration = TextDecoration.none,
    this.letterSpacing = 0,
    this.wordSpacing = 0,
    super.key,
  });
  String text;
  Duration duration;
  Color? color;
  TextAlign align;
  double? size, height;

  TextDecoration decoration;
  FontStyle? fontStyle;
  int? weight, maxLines;
  double? wordSpacing;
  double? letterSpacing;

  TextOverflow textOverflow;
  Curve? curves;
  @override
  Widget build(BuildContext context) {
    assert(
      AppTheme.fontWeight.containsKey(weight),
      "Only font weight 0-10 is allowed",
    );
    return AnimatedDefaultTextStyle(
      duration: duration,
      curve: curves ?? Curves.easeInOut,
      style: TextStyle(
        wordSpacing: wordSpacing,
        height: height,
        fontStyle: fontStyle,
        decorationColor: color ?? AppTheme.colorScheme(context).primary,
        decoration: decoration,
        color: color ?? AppTheme.colorScheme(context).primary,
        fontSize: size!,
        letterSpacing: letterSpacing,
        fontWeight: AppTheme.fontWeight[weight ?? 4],
      ),
      child: Text(
        text,
        maxLines: maxLines,
        textAlign: align,
        textHeightBehavior: TextHeightBehavior(
          applyHeightToFirstAscent: false,
          applyHeightToLastDescent: false,
        ),
        overflow: textOverflow,
      ),
    );
  }
}
