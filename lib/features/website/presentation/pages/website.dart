import 'dart:io';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ShowcaseWebViewPage extends StatefulWidget {
  const ShowcaseWebViewPage({super.key});

  static const String initialUrl = 'https://mobile-dev-showcase-24.web.app/';

  @override
  State<ShowcaseWebViewPage> createState() => _ShowcaseWebViewPageState();
}

class _ShowcaseWebViewPageState extends State<ShowcaseWebViewPage> {
  late final WebViewController _controller;
  int _progress = 0;
  bool _hasError = false;
  String? _errorDescription;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            setState(() => _progress = progress);
          },
          onPageStarted: (url) {
            setState(() {
              _hasError = false;
              _errorDescription = null;
            });
          },
          onPageFinished: (url) {
            // hide progress handled by progress == 100
          },
          onWebResourceError: (err) {
            setState(() {
              _hasError = true;
              _errorDescription = err.description;
            });
          },
          onNavigationRequest: (request) {
            // Allow navigation within the same domain; if you want to open external links in browser:
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(ShowcaseWebViewPage.initialUrl));
  }

  Future<void> _reload() async {
    try {
      await _controller.reload();
    } catch (_) {}
  }

  Future<void> _openInBrowser() async {
    final uri = Uri.parse(ShowcaseWebViewPage.initialUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Cannot open browser')));
    }
  }

  Future<bool> _onWillPop() async {
    // If webview can go back, go back instead of popping route
    final canGoBack = await _controller.canGoBack();
    if (canGoBack) {
      await _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Showcase'),
          actions: [
            IconButton(
              tooltip: 'Reload',
              icon: const Icon(Icons.refresh),
              onPressed: _reload,
            ),
            IconButton(
              tooltip: 'Open in browser',
              icon: const Icon(Icons.open_in_new),
              onPressed: _openInBrowser,
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(3),
            child: _progress < 100
                ? LinearProgressIndicator(
                    value: (_progress / 100.0),
                    color: theme.colorScheme.secondary,
                    backgroundColor: theme.colorScheme.onBackground.withOpacity(
                      0.08,
                    ),
                    minHeight: 3,
                  )
                : const SizedBox(height: 3),
          ),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              // WebView widget
              WebViewWidget(controller: _controller),

              // Error overlay
              if (_hasError)
                Positioned.fill(
                  child: Container(
                    color: theme.scaffoldBackgroundColor,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.wifi_off,
                          size: 64,
                          color: Colors.redAccent,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Failed to load page',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _errorDescription ?? 'Unknown error',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _reload,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: _openInBrowser,
                          icon: const Icon(Icons.open_in_new),
                          label: const Text('Open in browser'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
