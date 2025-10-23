//
// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// class WebViewPage extends StatefulWidget {
//   const WebViewPage({super.key});
//
//   @override
//   State<WebViewPage> createState() => _WebViewPageState();
// }
//
// class _WebViewPageState extends State<WebViewPage> {
//   late final WebViewController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://demo.homefixgroup.com.au/admin/authentication'));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//        appBar: PreferredSize(
//            preferredSize: Size.fromHeight(3),
//            child: AppBar(
//              automaticallyImplyLeading: false,
//            backgroundColor: Colors.white
//            ,title: const Text(" "))),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class WebViewApp extends StatefulWidget {
  const
  WebViewApp({super.key});

  @override
  State<WebViewApp> createState() => _WebViewAppState();
}

class _WebViewAppState extends State<WebViewApp> {
  InAppWebViewController? webViewController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(

          preferredSize: Size.fromHeight(10),
          child: AppBar(
              backgroundColor: Colors.white,
              title:   Text(" "))),
      body: SafeArea(
        child: InAppWebView(
          initialUrlRequest: URLRequest(
            // url: WebUri("https://home.homefixgroup.com.au/admin/authentication"),
            // url: WebUri("https://brctindia.com/"),
            // url: WebUri("https://iskillpreneur.in/"),
            // url: WebUri("https://jsjpwelfarefoundation.com/"),
            //  url: WebUri("https://home.homefixgroup.com.au/admin/authentication"),
            url: WebUri("https://demo.homefixgroup.com.au/admin/authentication"),


          ),
          onWebViewCreated: (controller) {
            webViewController = controller;
          },

        ),
      ),
    );
  }
}
