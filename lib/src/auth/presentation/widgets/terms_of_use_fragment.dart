import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TermsOfUse extends StatelessWidget {
  const TermsOfUse({
    required this.licensePolicyLink,
    required this.privacyPolicyLink,
    super.key,
  });

  final String licensePolicyLink;

  final String privacyPolicyLink;

  TapGestureRecognizer _tapUrl(String url) => TapGestureRecognizer()
    ..onTap = () {
      // ignore: deprecated_member_use
      // launch(
      //   url,
      //   forceWebView: false,
      // );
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
          _buildText(loc.loginLicenseAgreement, recognizer: _tapUrl(licensePolicyLink)),
          _buildText(loc.loginAnd),
          _buildText(loc.loginPrivacyPolicy, recognizer: _tapUrl(privacyPolicyLink)),
        ],
      ),
      textAlign: TextAlign.justify,
    );
  }
}
