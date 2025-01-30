import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/domain/states/auth_state.dart';
import 'package:belgorod_shelter/src/auth/presentation/widgets/auth_form_field.dart';
import 'package:belgorod_shelter/src/auth/presentation/widgets/social_button.dart';
import 'package:belgorod_shelter/src/auth/presentation/widgets/terms_of_use_fragment.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/core/utils/snackbar.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:mobx/mobx.dart';
import 'package:provider/provider.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final loc = AppStrings.of(context);

  late final TextEditingController phoneController;

  late final AuthState authState = context.read();

  late final SettingsState settingsState = context.read();

  @override
  void initState() {
    phoneController = TextEditingController()
      ..addListener(() {
        final value = phoneController.text;
        authState.setPhone(value);

        if (value.length > 1 && value[1] == '8') {
          phoneController.text = '+7';
        }
      });

    authState.loadRetryDuration();

    Utils.checkNeedUpdate(
      context: context,
      forceUpgrade: settingsState.forceUpgrade,
      recommendUpgrade: settingsState.recommendUpgrade,
    );

    super.initState();
  }

  Widget _buildSocialButtons() {
    return IntrinsicWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SocialButton(
            icon: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.redColor,
                borderRadius: BorderRadius.circular(12),
              ),
              width: 20,
              height: 20,
              child: AppAssets.svg.yandexIcon.svg(),
            ),
            title: loc.loginYandex,
            onTap: () {
              context.router.push(const YandexLoginRoute());
            },
          ),
          const SizedBox(height: 10),
          SocialButton(
            icon: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.lightBlueColor,
                borderRadius: BorderRadius.circular(6),
              ),
              width: 20,
              height: 20,
              child: AppAssets.svg.vkIcon.svg(),
            ),
            title: loc.loginVk,
            onTap: () {
              context.router.push(const VkLoginRoute());
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReactionBuilder(
      builder: (context) => reaction(
        (_) => authState.loginStatus,
        (loginStatus) {
          if (loginStatus.isSuccess) {
            context.router.replace(const VerifyPhoneRoute());
          }

          if (loginStatus.isFailed) {
            showSnackBar(
              title: loc.somethingWentWrongTryAnotherApproach,
              context: context,
              backgroundColor: Colors.red[300]!,
            );
          }
        },
      ),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: KeyboardDismissOnTap(
          dismissOnCapturedTaps: true,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: KeyboardVisibilityBuilder(
              builder: (context, isKeyboardVisible) {
                return Observer(
                  builder: (context) {
                    final licenseAggreementLink = settingsState.licenseAggreement?.url;
                    final showSocialAuth = settingsState.showSocialAuth;

                    return Column(
                      children: [
                        const Spacer(),
                        Text(
                          loc.enterPhoneNumberForAuth,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 20),
                        AuthFormField(
                          textController: phoneController,
                          errorText: authState.phone.cause?.localize(context),
                          hintText: '+7 (000) 000-00-00',
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            MaskTextInputFormatter(mask: '+# (###) ###-##-##'),
                          ],
                          onReset: () => phoneController.clear(),
                          hasSuffixIcon: authState.phone.value?.isNotEmpty == true,
                          keyboardType: TextInputType.phone,
                        ),
                        const Spacer(),
                        if (!isKeyboardVisible && showSocialAuth) _buildSocialButtons(),
                        const SizedBox(height: 20),
                        if (licenseAggreementLink != null)
                          TermsOfUse(
                            licensePolicyLink: licenseAggreementLink,
                          ),
                        const SizedBox(height: 20),
                        if (isKeyboardVisible)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.only(bottom: 20),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              onPressed: authState.canAuth ? authState.login : null,
                              child: Text(loc.loginContinue),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
