import 'package:flutter/material.dart';

/// Friendly inline error placeholder shown when async data loading fails.
class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    this.message = 'Не удалось загрузить данные',
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              color: Color(0xFF797979),
              size: 28.0,
            ),
            const SizedBox(height: 8.0),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF797979),
                fontSize: 13.0,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 8.0),
              TextButton(
                onPressed: onRetry,
                child: const Text(
                  'Повторить',
                  style: TextStyle(color: Color(0xFFCD8882)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
