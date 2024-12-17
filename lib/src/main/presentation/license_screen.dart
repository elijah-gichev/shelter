import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage()
class WebResourceScreen extends StatefulWidget {
  const WebResourceScreen({
    required this.url,
    super.key,
  });

  final String url;

  @override
  State<WebResourceScreen> createState() => _WebResourceScreenState();
}

class _WebResourceScreenState extends State<WebResourceScreen> {
  late final WebViewController controller;

  void _initPdf() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {},
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  void initState() {
    _initPdf();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}
