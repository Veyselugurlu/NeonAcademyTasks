import 'package:equatable/equatable.dart';

abstract class WebViewState extends Equatable {
  @override
  List<Object> get props => [];
}

class WebViewLoading extends WebViewState {
  final int progress; // Yüklenme yüzdesi
  WebViewLoading(this.progress);

  @override
  List<Object> get props => [progress];
}

class WebViewLoaded extends WebViewState {}

class WebViewError extends WebViewState {
  final String message;
  WebViewError(this.message);

  @override
  List<Object> get props => [message];
}
