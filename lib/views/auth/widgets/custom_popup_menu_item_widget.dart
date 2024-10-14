import 'package:flutter/material.dart';

class CustomPopupMenuItemWidget<T> extends PopupMenuItem {
  const CustomPopupMenuItemWidget({
    super.key,
    required super.child,
    super.value,
    super.onTap,
    super.padding,
  });

  Widget build(BuildContext context) {
    return PopupMenuItem(
      onTap: onTap,
      value: value,
      padding: padding,
      child: child,
    );
  }
}
