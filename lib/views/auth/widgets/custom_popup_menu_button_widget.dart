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
    this.onOpened,
    this.onClosed,
    this.padding,
    this.enabled = true,
  });

  final List<CustomPopupMenuItemWidget<T>> Function(BuildContext) items;
  final Widget? icon;
  final PopupMenuPosition? position;
  final Widget? child;
  final Function(T)? onSelected;
  final Function()? onOpened;
  final Function()? onClosed;
  final EdgeInsetsGeometry? padding;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      itemBuilder: items,
      icon: icon,
      position: position,
      padding: padding ?? const EdgeInsets.all(8),
      onSelected: (value) => onSelected?.call(value),
      onCanceled: () {
        FocusScope.of(context).requestFocus(FocusNode());
        onClosed?.call();
      },
      enabled: enabled,
      constraints: const BoxConstraints(
        maxHeight: 200,
      ),
      onOpened: onOpened,
      child: child,
    );
  }
}
