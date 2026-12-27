import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleWebViewScreen extends StatefulWidget {
  const ArticleWebViewScreen({super.key, required this.url, this.title = ''});

  final String url;
  final String title;

  @override
  State<ArticleWebViewScreen> createState() => _ArticleWebViewScreenState();
}

class _ArticleWebViewScreenState extends State<ArticleWebViewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: context.textTheme.displayMedium),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
