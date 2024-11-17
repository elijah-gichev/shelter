import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/domain/states/auth_state.dart';
import 'package:belgorod_shelter/src/core/constants/api_constants.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage()
class VkLoginScreen extends StatefulWidget {
  const VkLoginScreen({super.key});

  @override
  State<VkLoginScreen> createState() => _VkLoginScreenState();
}

class _VkLoginScreenState extends State<VkLoginScreen> {
  late final AuthState authState = context.read();

  late final loc = AppStrings.of(context);

  late final WebViewController controller;

  Future<void> _onPageFinished(String url) async {
    if (!url.contains(ApiConstants.baseUrl)) {
      return;
    }

    final data = await controller.runJavaScriptReturningResult('document.body.innerHTML');

    if (data is String) {
      final regExp = RegExp('"token":"([^"]+)"');
      final match = regExp.firstMatch(data.replaceAll('\\', ''));
      final token = match?.group(1);

      if (token != null) {
        await authState.socialLoginConfirmation(token);
      }
    }
  }

  ReactionDisposer _buildLoginReaction(BuildContext context) => reaction(
        (_) => authState.confirmationStatus,
        (state) {
          if (state.isSuccess) {
            context.router.push(const MainRoute());
            return;
          }
        },
      );

  ReactionDisposer _buildLoadVkUriReaction(BuildContext context) => reaction(
        (_) => authState.socialLoginStatus,
        (socialLoginStatus) {
          if (socialLoginStatus.isSuccess) {
            final vkLoginUri = authState.vkLoginUri!;

            controller.loadRequest(vkLoginUri);
          }
        },
      );

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.blueColor,
      ),
    );
  }

  @override
  void initState() {
    authState.loginVk();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          // onProgress: (progress) {},
          // onPageStarted: (url) {},
          onPageFinished: _onPageFinished,
          // ignore: unnecessary_lambdas
          // onHttpError: (error) {
          //   print(error);
          // },
          // // ignore: unnecessary_lambdas
          // onWebResourceError: (error) {
          //   print(error);
          // },
        ),
      );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ReactionBuilder(
      builder: _buildLoginReaction,
      child: ReactionBuilder(
        builder: _buildLoadVkUriReaction,
        child: Observer(
          builder: (_) {
            final isLoading = authState.socialLoginStatus.isLoading;
            return Scaffold(
              appBar: AppBar(
                title: Text(loc.loginVk),
                actions: [
                  IconButton(
                    onPressed: () {
                      controller.reload();
                    },
                    icon: const Icon(
                      Icons.replay_outlined,
                    ),
                  ),
                ],
              ),
              body: isLoading
                  ? _buildLoading()
                  : WebViewWidget(
                      controller: controller,
                    ),
            );
          },
        ),
      ),
    );
  }
}
