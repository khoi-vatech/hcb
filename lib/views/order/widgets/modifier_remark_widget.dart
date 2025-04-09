import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../entities/remark_entity.dart';
import '../../../language/language.dart';
import '../../auth/widgets/custom_popup_menu_button_widget.dart';
import '../../auth/widgets/custom_popup_menu_item_widget.dart';

class ModifierRemarkWidget extends StatefulWidget {
  const ModifierRemarkWidget(
      {super.key,
      required this.title,
      this.onChangedRemark,
      this.remark = '',
      this.remarks});
  final String title;
  final String remark;
  final Function(String)? onChangedRemark;
  final List<RemarkEntity>? remarks;

  @override
  State<ModifierRemarkWidget> createState() => _ModifierRemarkWidgetState();
}

class _ModifierRemarkWidgetState extends State<ModifierRemarkWidget> {
  final TextEditingController remarkController = TextEditingController();
  @override
  void initState() {
    super.initState();
    remarkController.text = widget.remark;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            widget.title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(
            height: 40,
            child: TextField(
              controller: remarkController,
              decoration: InputDecoration(
                labelText: LanguageKey.remark.tr,
                contentPadding: const EdgeInsets.only(left: 8),
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                widget.onChangedRemark?.call(value);
              },
            ),
          ),
          if (widget.remarks?.isNotEmpty ?? false)
            CustomPopupMenuButtonWidget<RemarkEntity>(
              position: PopupMenuPosition.under,
              items: (context) {
                return widget.remarks!.map((e) {
                  return CustomPopupMenuItemWidget<RemarkEntity>(
                    value: e,
                    onTap: () {
                      final text = remarkController.text;
                      remarkController.text =
                          '$text${text.isEmpty || text[text.length - 1] == ';' ? '' : ';'}${e.name ?? ''}';
                      widget.onChangedRemark?.call(remarkController.text);
                    },
                    child: Text(e.name ?? ''),
                  );
                }).toList();
              },
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).dividerColor,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(4)),
                height: 41,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    LanguageKey.sampleRemark.tr,
                  ).paddingOnly(left: 12),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
