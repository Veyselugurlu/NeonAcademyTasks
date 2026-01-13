import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:web_view_package/features/home/cubit/web_view_state.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewCubit extends Cubit<WebViewState> {
  late final WebViewController controller;

  WebViewCubit() : super(WebViewLoading(0)) {
    _initController();
  }

  void _initController() {
    controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                if (progress < 100) {
                  emit(WebViewLoading(progress));
                }
              },
              onPageFinished: (String url) {
                emit(WebViewLoaded());
              },
              onWebResourceError: (error) {
                emit(WebViewError("Bağlantı hatası: ${error.description}"));
              },
            ),
          )
          ..loadRequest(Uri.parse('https://www.batitipmerkezi.com'));
  }
}
