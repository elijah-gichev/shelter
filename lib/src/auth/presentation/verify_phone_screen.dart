import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/domain/states/auth_state.dart';
import 'package:belgorod_shelter/src/auth/presentation/widgets/auth_form_field.dart';
import 'package:belgorod_shelter/src/auth/presentation/widgets/terms_of_use_fragment.dart';
import 'package:belgorod_shelter/src/auth/presentation/widgets/timer_auth_button.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'package:provider/provider.dart';

@RoutePage()
class VerifyPhoneScreen extends StatefulWidget {
  const VerifyPhoneScreen({super.key});

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  late final loc = AppStrings.of(context);

  late final TextEditingController verifyController;

  late final AuthState authState = context.read();

  late final SettingsState settingsState = context.read();

  @override
  void initState() {
    verifyController = TextEditingController()
      ..addListener(() {
        authState.setVerifyCode(verifyController.text);
      });

    super.initState();
  }

  ReactionDisposer _buildReaction(BuildContext context) => reaction(
        (_) => (
          verifyCode: authState.verifyCode,
          confirmationStatus: authState.confirmationStatus,
        ),
        (state) {
          final isLoading = state.confirmationStatus.isLoading;
          final isSuccess = state.confirmationStatus.isSuccess;

          if (state.confirmationStatus.isSuccess) {
            context.router.replace(const MainRoute());
            return;
          }

          if (state.verifyCode.isValid && !isLoading && !isSuccess) {
            authState.loginConfirmation();
            return;
          }
        },
      );

  Widget _buildLoadingButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onPressed: null,
        child: const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(
            color: AppColors.blueColor,
          ),
        ),
      ),
    );
  }

  Widget _buildRetryButton(bool isLoading) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: !isLoading
          ? TimerAuthButton(
              onTap: authState.login,
              retryDuration: authState.retryDuration,
            )
          : _buildLoadingButton(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReactionBuilder(
      builder: _buildReaction,
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: SafeArea(
          child: KeyboardDismissOnTap(
            dismissOnCapturedTaps: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: KeyboardVisibilityBuilder(
                builder: (context, isKeyboardVisible) {
                  return Observer(
                    builder: (context) {
                      final phone = authState.phone.value ?? '';
                      final retryDurationStatus = authState.retryDurationStatus;
                      final licenseAggreementLink = settingsState.licenseAggreement?.url;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 200),
                          Text(
                            loc.codeFromSms,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${loc.sentItToNumber} $phone',
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 20),
                          AuthFormField(
                            textController: verifyController,
                            hintText: '0000',
                            errorText: authState.verifyCode.cause?.localize(context),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onReset: verifyController.clear,
                            hasSuffixIcon: authState.verifyCode.value?.isNotEmpty == true,
                            keyboardType: TextInputType.number,
                          ),
                          const Spacer(),
                          const SizedBox(height: 20),
                          if (licenseAggreementLink != null)
                            TermsOfUse(
                              licensePolicyLink: licenseAggreementLink,
                            ),
                          const SizedBox(height: 20),
                          _buildRetryButton(retryDurationStatus.isLoading),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
