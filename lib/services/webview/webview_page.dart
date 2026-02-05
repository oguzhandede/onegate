import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../../data/models/app_item.dart';

/// WebView Page for displaying apps
class WebViewPage extends StatefulWidget {
  final AppItem app;

  const WebViewPage({
    super.key,
    required this.app,
  });

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  InAppWebViewController? _webViewController;
  double _progress = 0;
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.app.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _webViewController?.reload();
            },
          ),
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              _webViewController?.loadUrl(
                urlRequest: URLRequest(url: WebUri(widget.app.url)),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'forward':
                  _webViewController?.goForward();
                  break;
                case 'back':
                  _webViewController?.goBack();
                  break;
                case 'clear_cache':
                  _clearCache();
                  break;
                case 'clear_cookies':
                  _clearCookies();
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'back',
                child: Text('Geri'),
              ),
              const PopupMenuItem(
                value: 'forward',
                child: Text('İleri'),
              ),
              const PopupMenuItem(
                value: 'clear_cache',
                child: Text('Cache Temizle'),
              ),
              const PopupMenuItem(
                value: 'clear_cookies',
                child: Text('Çerezleri Temizle'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (_isLoading)
            LinearProgressIndicator(
              value: _progress,
              backgroundColor: Colors.grey[200],
            ),
          Expanded(
            child: InAppWebView(
              initialUrlRequest: URLRequest(
                url: WebUri(widget.app.url),
              ),
              initialSettings: InAppWebViewSettings(
                // Cookie Settings
                sharedCookiesEnabled: true,
                thirdPartyCookiesEnabled: true,

                // Cache Settings
                cacheEnabled: true,
                clearCache: false,

                // JavaScript
                javaScriptEnabled: true,
                javaScriptCanOpenWindowsAutomatically: true,

                // Media
                mediaPlaybackRequiresUserGesture: false,

                // User Agent
                userAgent:
                    'Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36',

                // Other Settings
                useShouldOverrideUrlLoading: true,
                useOnLoadResource: true,
                supportZoom: true,
                builtInZoomControls: true,
                displayZoomControls: false,

                // Mixed Content
                mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
              ),
              onWebViewCreated: (controller) {
                _webViewController = controller;
              },
              onLoadStart: (controller, url) {
                setState(() {
                  _isLoading = true;
                });
              },
              onLoadStop: (controller, url) async {
                setState(() {
                  _isLoading = false;
                });
              },
              onProgressChanged: (controller, progress) {
                setState(() {
                  _progress = progress / 100;
                });
              },
              onReceivedError: (controller, request, error) {
                debugPrint('WebView Error: ${error.description}');
              },
              shouldOverrideUrlLoading: (controller, navigationAction) async {
                return NavigationActionPolicy.ALLOW;
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _clearCache() async {
    await _webViewController?.clearCache();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cache temizlendi')),
      );
    }
  }

  Future<void> _clearCookies() async {
    final cookieManager = CookieManager.instance();
    await cookieManager.deleteAllCookies();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Çerezler temizlendi')),
      );
    }
  }
}
