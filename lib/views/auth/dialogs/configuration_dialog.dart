import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../entities/config_entity.dart';
import '../../../language/language.dart';

class ConfigurationDialog extends StatelessWidget {
  ConfigurationDialog({
    super.key,
    this.config,
    this.onTestConnection,
    this.onSaved,
  }) {
    serverIPController.text = config?.serverIp ?? '';
    pathController.text = config?.path ?? '';
    imgUrlController.text = config?.imgUrl ?? '';
    storeNoController.text = config?.storeNo ?? '';
    posGroupController.text = config?.posGroup ?? '';
    posIdController.text = config?.posId ?? '';
    vatController.text = config?.vat ?? '';
    typeController.text = config?.type ?? '';
  }
  final ConfigEntity? config;
  final Function(String?, String?)? onTestConnection;
  final Function(ConfigEntity)? onSaved;

  final TextEditingController serverIPController = TextEditingController();
  final TextEditingController pathController = TextEditingController();
  final TextEditingController imgUrlController = TextEditingController();
  final TextEditingController storeNoController = TextEditingController();
  final TextEditingController posGroupController = TextEditingController();
  final TextEditingController posIdController = TextEditingController();
  final TextEditingController vatController = TextEditingController();
  final TextEditingController typeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: FocusScope.of(context).unfocus,
      child: AlertDialog(
        title: Text(LanguageKey.configuration.tr),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Gap(16),
              TextField(
                controller: serverIPController,
                decoration: const InputDecoration(
                  labelText: 'ServerIP',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: pathController,
                decoration: const InputDecoration(
                  labelText: 'Path',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: imgUrlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: storeNoController,
                decoration: const InputDecoration(
                  labelText: 'StoreNo',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: posGroupController,
                decoration: const InputDecoration(
                  labelText: 'POSGroup',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: posIdController,
                decoration: const InputDecoration(
                  labelText: 'POSId',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: vatController,
                decoration: const InputDecoration(
                  labelText: 'VAT',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
              TextField(
                controller: typeController,
                decoration: const InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(),
                ),
              ),
              const Gap(16),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: Theme.of(context).primaryColor,
                  width: 2,
                ),
              ),
            ),
            child: Text(LanguageKey.close.tr),
          ),
          FilledButton(
            onPressed: () => onTestConnection?.call(
              (config?.serverIp?.isNotEmpty ?? false)
                  ? serverIPController.text == config?.serverIp
                      ? null
                      : serverIPController.text
                  : serverIPController.text,
              (config?.path?.isNotEmpty ?? false)
                  ? pathController.text == config?.path
                      ? null
                      : pathController.text
                  : pathController.text,
            ),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
            child: Text(LanguageKey.testConnection.tr),
          ),
          FilledButton(
            onPressed: () => onSaved?.call(
              ConfigEntity(
                serverIp: serverIPController.text,
                path: pathController.text,
                imgUrl: imgUrlController.text,
                storeNo: storeNoController.text,
                posGroup: posGroupController.text,
                posId: posIdController.text,
                vat: vatController.text,
                type: typeController.text,
              ),
            ),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
            child: Text(LanguageKey.save.tr),
          ),
        ],
      ),
    );
  }
}
