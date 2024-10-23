import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ActionButtonWidget extends StatelessWidget {
  const ActionButtonWidget({
    super.key,
    required this.disabled,
    required this.onRemove,
    required this.onAdd,
    required this.onDelete,
  });

  final List<bool> disabled;
  final Function() onRemove;
  final Function() onAdd;
  final Function() onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton.filledTonal(
            onPressed: disabled[0] ? null : onDelete,
            icon: const Icon(Icons.delete),
          ),
          const Gap(4),
          IconButton.filledTonal(
            onPressed: disabled[1] ? null : onRemove,
            icon: const Icon(Icons.remove),
          ),
          const Gap(4),
          IconButton.filledTonal(
            onPressed: disabled[2] ? null : onAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
