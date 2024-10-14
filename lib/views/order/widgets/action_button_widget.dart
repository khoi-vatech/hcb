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

  final bool disabled;
  final Function() onRemove;
  final Function() onAdd;
  final Function() onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: disabled ? null : onDelete,
              label: const Text('Delete'),
              icon: const Icon(Icons.delete),
            ),
          ),
          const Gap(8),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: disabled ? null : onRemove,
              label: const Text('Remove'),
              icon: const Icon(Icons.remove),
            ),
          ),
          const Gap(8),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: disabled ? null : onAdd,
              label: const Text('Add'),
              icon: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}
