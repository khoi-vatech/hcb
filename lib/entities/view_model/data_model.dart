import 'package:flutter/material.dart';

class DataModel {
  final String? name;
  final double width;
  final TextStyle? textStyle;
  final Alignment? alignment;
  const DataModel({
    this.name,
    required this.width,
    this.textStyle = const TextStyle(fontWeight: FontWeight.w500),
    this.alignment,
  });
}
