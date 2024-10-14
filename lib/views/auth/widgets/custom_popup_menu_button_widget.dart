import 'package:flutter/material.dart';
import 'custom_popup_menu_item_widget.dart';

class CustomPopupMenuButtonWidget<T> extends StatelessWidget {
  const CustomPopupMenuButtonWidget({
    super.key,
    required this.items,
    this.icon,
    this.position,
    this.child,
    this.onSelected,
    this.padding,
  });
  final List<CustomPopupMenuItemWidget<T>> Function(BuildContext) items;
  final Widget? icon;
  final PopupMenuPosition? position;
  final Widget? child;
  final Function(T)? onSelected;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: items,
      icon: icon,
      position: position,
      padding: padding ?? const EdgeInsets.all(8),
      onSelected: (value) => onSelected?.call(value),
      child: child,
      onCanceled: () => FocusScope.of(context).requestFocus(FocusNode()),
    );
  }
}
