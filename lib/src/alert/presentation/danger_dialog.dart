import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger_status.dart';
import 'package:belgorod_shelter/src/alert/domain/states/alert_state.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DangerDialog extends StatelessWidget {
  DangerDialog({
    required this.dangerStatus,
    required this.dangers,
    super.key,
  });

  final DangerStatus dangerStatus;

  final List<Danger> dangers;

  static Future<bool?> show({
    required BuildContext context,
    required DangerStatus dangerStatus,
    required List<Danger> dangers,
  }) =>
      showDialog<bool>(
        context: context,
        builder: (context) => DangerDialog(
          dangerStatus: dangerStatus,
          dangers: dangers,
        ),
      );

  bool get _hasDanger => dangerStatus != DangerStatus.clear;

  final _dateFormat = DateFormat('dd.MM.yyyy HH:mm:ss');

  Widget _buildButton(BuildContext context) {
    final loc = AppStrings.of(context);

    // final title = _hasDanger ? loc.goToShelter : loc.buildRoute;
    final title = loc.close;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: _hasDanger ? AppColors.lightBlueColor : AppColors.greyColor,
        ),
        onPressed: () async {
          await context.read<AlertState>().updateAlertStatus();

          // ignore: use_build_context_synchronously
          await context.router.maybePop();
        },
        child: Text(
          title,
          style: TextStyle(
            color: _hasDanger ? Colors.white : AppColors.blueColor,
          ),
        ),
      ),
    );
  }

  Widget _buildDangerText(Danger danger) {
    final date = danger.beginDate?.toLocal();
    final name = danger.name;
    final region = danger.region;

    String text = '';

    if (date != null) {
      text += _dateFormat.format(date);
    }

    if (name != null) {
      text += ' $name';
    }

    if (region != null) {
      text += ' $region';
    }

    return _buildText(text);
  }

  Widget _buildText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              dangerStatus.iconPath(),
              width: 60,
              height: 60,
            ),
            const SizedBox(height: 20),
            if (!_hasDanger) _buildText(loc.noAlertDangerDescription) else ...dangers.map(_buildDangerText),
            _buildButton(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
