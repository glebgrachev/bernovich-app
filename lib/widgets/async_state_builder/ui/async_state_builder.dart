import 'package:flutter/material.dart';

import '/shared/index.dart';

/// Standardized async builder with visible loading, error handling, and empty fallback.
class AsyncStateBuilder<T> extends StatelessWidget {
  const AsyncStateBuilder({
    super.key,
    required this.future,
    required this.builder,
    this.onRetry,
    this.loadingWidget,
    this.emptyWidget,
    this.isEmpty,
    this.errorMessage = 'Не удалось загрузить данные',
  });

  final Future<T> future;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback? onRetry;
  final Widget? loadingWidget;
  final Widget? emptyWidget;
  final bool Function(T data)? isEmpty;
  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return AppErrorView(
            message: errorMessage,
            onRetry: onRetry,
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
          return loadingWidget ?? const AppLoader();
        }
        final data = snapshot.data;
        if (data == null || (isEmpty?.call(data) ?? false)) {
          return emptyWidget ?? const SizedBox.shrink();
        }
        return builder(context, data);
      },
    );
  }
}
