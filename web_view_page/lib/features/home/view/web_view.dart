import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:web_view_package/features/home/cubit/web_view_cubit.dart';
import 'package:web_view_package/features/home/cubit/web_view_state.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatelessWidget {
  const WebViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WebViewCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Batı Tıp Merkezi"),
          backgroundColor: Colors.blueAccent,
        ),
        body: BlocBuilder<WebViewCubit, WebViewState>(
          builder: (context, state) {
            return Stack(
              children: [
                // Esas WebView içeriği
                WebViewWidget(
                  controller: context.read<WebViewCubit>().controller,
                ),

                // Eğer yükleniyorsa progress bar göster
                if (state is WebViewLoading)
                  LinearProgressIndicator(
                    value: state.progress / 100.0,
                    backgroundColor: Colors.white,
                    color: Colors.orange,
                  ),

                // Hata oluşursa mesaj göster
                if (state is WebViewError)
                  Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
