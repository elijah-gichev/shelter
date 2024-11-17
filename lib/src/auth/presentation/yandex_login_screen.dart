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
class YandexLoginScreen extends StatefulWidget {
  const YandexLoginScreen({super.key});

  @override
  State<YandexLoginScreen> createState() => _YandexLoginScreenState();
}

class _YandexLoginScreenState extends State<YandexLoginScreen> {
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

  ReactionDisposer _buildLoadYandexUriReaction(BuildContext context) => reaction(
        (_) => authState.socialLoginStatus,
        (socialLoginStatus) {
          if (socialLoginStatus.isSuccess) {
            final yandexLoginUri = authState.yandexLoginUri!;

            controller.loadRequest(yandexLoginUri);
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
    authState.loginYandex();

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
        builder: _buildLoadYandexUriReaction,
        child: Observer(
          builder: (_) {
            final isLoading = authState.socialLoginStatus.isLoading;
            return Scaffold(
              appBar: AppBar(
                title: Text(loc.loginYandex),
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
