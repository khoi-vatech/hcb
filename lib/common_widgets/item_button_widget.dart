import 'package:flutter/material.dart';

class ItemButtonWidget extends StatelessWidget {
  const ItemButtonWidget({
    super.key,
    this.onPressed,
    this.onLongPressed,
    this.bgColor,
    this.fgColor,
    this.border,
    required this.text,
    this.fontWeight,
    this.fontSize,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.textAlign = TextAlign.center,
    this.overflow = TextOverflow.ellipsis,
    this.maxLines,
    this.padding = const EdgeInsets.all(4),
  });

  final Function()? onPressed;
  final Function()? onLongPressed;
  final Color? bgColor;
  final Color? fgColor;
  final BorderSide? border;
  final String text;
  final FontWeight? fontWeight;
  final double? fontSize;
  final BorderRadius borderRadius;
  final TextAlign textAlign;
  final TextOverflow overflow;
  final int? maxLines;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: border ?? BorderSide.none,
        ),
        padding: padding,
      ),
      onPressed: onPressed,
      onLongPress: onLongPressed,
      child: Text(
        text,
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        maxLines: 3,
        style: TextStyle(
          color: fgColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          decoration: onPressed == null
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
    );
  }
}
