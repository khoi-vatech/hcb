import 'package:flutter/material.dart';

class DataModel {
  final String? name;
  final Widget? child;
  final double width;
  final TextStyle? textStyle;
  final Alignment? alignment;
  const DataModel({
    this.name,
    this.child,
    required this.width,
    this.textStyle = const TextStyle(fontWeight: FontWeight.w500),
    this.alignment,
  });
}
