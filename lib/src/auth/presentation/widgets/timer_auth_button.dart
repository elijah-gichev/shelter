import 'dart:async';

import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/material.dart';

class TimerAuthButton extends StatefulWidget {
  const TimerAuthButton({
    required this.onTap,
    required this.retryDuration,
    super.key,
  });

  final VoidCallback onTap;

  final Duration retryDuration;

  @override
  State<TimerAuthButton> createState() => _TimerAuthButtonState();
}

class _TimerAuthButtonState extends State<TimerAuthButton> {
  late final loc = AppStrings.of(context);

  late Duration _duration;

  Timer? _timer;

  void _startTimer() {
    _duration = widget.retryDuration;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_duration.inSeconds > 0) {
          _duration = _duration - const Duration(seconds: 1);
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
    final minutes = _duration.inMinutes;
    final seconds = _duration.inSeconds % 60;
    final secondsString = seconds.toString().padLeft(2, '0');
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
        child: Text(_timer?.isActive == true ? '${loc.resendIn} $minutes:$secondsString' : loc.resend),
      ),
    );
  }
}
