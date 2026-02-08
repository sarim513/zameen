import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'AIzaSyBFw0Qbyq9zTFTd-tUY6dZWTgaQzuU17R8',
      authDomain: 'zameen-app.firebaseapp.com',
      projectId: 'zameen-app',
      storageBucket: 'zameen-app.appspot.com',
      messagingSenderId: '123456789012',
      appId: '1:123456789012:android:abcdef123456',
      databaseURL: 'https://zameen-app-default-rtdb.firebaseio.com',
    ),
  );
  runApp(ZameenApp());
}

class ZameenApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zameen',
      theme: ThemeData(
        primaryColor: Color(0xFF23A455),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF23A455)),
      ),
      home: WebViewScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WebViewScreen extends StatefulWidget {
  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late WebViewController controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse('file:///android_asset/flutter_assets/assets/website/index.html'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            WebViewWidget(controller: controller),
            if (isLoading)
              Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF23A455),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
