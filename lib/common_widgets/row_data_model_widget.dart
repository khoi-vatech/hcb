import 'package:flutter/material.dart';

import 'data_model_widget.dart';

class RowDataModelWidget extends StatelessWidget {
  const RowDataModelWidget({
    super.key,
    required this.dataModelWidgets,
    this.isDiveder = true,
    this.color,
    this.onTap,
    this.onLongPress,
  });

  final List<DataModelWidget> dataModelWidgets;
  final bool isDiveder;
  final Color? color;
  final Function()? onTap;
  final Function()? onLongPress;

  @override
  Widget build(BuildContext context) {
    List<Widget> list = [];

    for (int i = 0; i < dataModelWidgets.length; i++) {
      list.add(dataModelWidgets[i]);
      if (i < dataModelWidgets.length - 1) {
        list.add(
          VerticalDivider(
            width: 1,
            thickness: 1,
            color: isDiveder ? null : Colors.transparent,
          ),
        );
      }
    }

    return IntrinsicHeight(
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          color: color,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: list,
          ),
        ),
      ),
    );
  }
}
