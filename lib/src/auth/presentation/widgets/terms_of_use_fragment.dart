import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TermsOfUse extends StatelessWidget {
  const TermsOfUse({
    required this.licensePolicyLink,
    super.key,
  });

  final String licensePolicyLink;

  TapGestureRecognizer _tapUrl(BuildContext context, {required String url}) => TapGestureRecognizer()
    ..onTap = () {
      context.router.push(
        WebResourceRoute(url: url),
      );
    };

  TextSpan _buildText(String text, {GestureRecognizer? recognizer}) => TextSpan(
        text: '$text ',
        style: TextStyle(
          color: recognizer != null ? AppColors.lightBlueColor : AppColors.textGreyColor,
          fontSize: 10,
          height: 1.2,
        ),
        recognizer: recognizer,
      );

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return RichText(
      text: TextSpan(
        children: [
          _buildText(loc.loginConfirmation),
          _buildText(
            loc.loginLicenseAgreement,
            recognizer: _tapUrl(
              context,
              url: licensePolicyLink,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.justify,
    );
  }
}
