import 'package:flutter/material.dart';

class ItemGridviewWidget extends StatelessWidget {
  const ItemGridviewWidget({
    super.key,
    this.gridDelegate = const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      childAspectRatio: 1.5,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
    ),
    required this.itemCount,
    this.shrinkWrap = true,
    required this.itemBuilder,
    this.physics = const AlwaysScrollableScrollPhysics(),
    this.padding = const EdgeInsets.all(8),
  });
  final SliverGridDelegate gridDelegate;
  final int itemCount;
  final bool shrinkWrap;
  final IndexedWidgetBuilder itemBuilder;
  final ScrollPhysics physics;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: physics,
      shrinkWrap: shrinkWrap,
      gridDelegate: gridDelegate,
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      padding: padding,
    );
  }
}
