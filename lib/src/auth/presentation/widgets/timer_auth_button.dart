import 'dart:async';

import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/material.dart';

class TimerAuthButton extends StatefulWidget {
  const TimerAuthButton({
    required this.onTap,
    super.key,
  });

  final VoidCallback onTap;

  @override
  State<TimerAuthButton> createState() => _TimerAuthButtonState();
}

class _TimerAuthButtonState extends State<TimerAuthButton> {
  late final loc = AppStrings.of(context);

  static const _secondsDuration = 59;

  int _seconds = _secondsDuration;

  Timer? _timer;

  void _startTimer() {
    _seconds = _secondsDuration;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void initState() {
    _startTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onPressed: _timer?.isActive == true
            ? null
            : () {
                widget.onTap();
                _startTimer();
              },
        child: Text(_timer?.isActive == true ? '${loc.resendIn} 0:$_seconds' : loc.resend),
      ),
    );
  }
}
