import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hcb/entities/view_model/data_model.dart';

class DataModelWidget extends StatelessWidget {
  const DataModelWidget({
    super.key,
    required this.dataModel,
  });

  final DataModel dataModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        width: dataModel.width,
        alignment: dataModel.alignment == null
            ? (dataModel.name?.length ?? 0) > 2
                ? Alignment.centerLeft
                : Alignment.center
            : dataModel.alignment!,
        child: dataModel.child == null
            ? Text(
                dataModel.name ?? '',
                style: dataModel.textStyle,
              ).paddingOnly(
                left: [
                  Alignment.centerLeft,
                  Alignment.center,
                  Alignment.centerRight
                ].any((alignment) => alignment == dataModel.alignment)
                    ? 8
                    : (dataModel.name?.length ?? 0) > 2
                        ? 8
                        : 0,
                right: [
                  Alignment.centerLeft,
                  Alignment.center,
                  Alignment.centerRight
                ].any((alignment) => alignment == dataModel.alignment)
                    ? 8
                    : (dataModel.name?.length ?? 0) > 2
                        ? 8
                        : 0,
              )
            : FittedBox(
                fit: BoxFit.scaleDown,
                child: dataModel.child,
              ),
      ),
    );
  }
}
