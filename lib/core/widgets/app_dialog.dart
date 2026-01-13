import 'package:flutter/material.dart';

String _formatError(Object? e) {
  if (e == null) return 'Something went wrong.';
  final s = e.toString();
  // Remove 'Exception: ' prefix if present
  return s.replaceFirst(RegExp(r'^Exception\(?\:?\ ?'), '');
}

Future<void> showErrorDialog(BuildContext context,
    {String title = 'Error', required Object? error}) {
  final message = _formatError(error);
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.red),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        )
      ],
    ),
  );
}

Future<void> showInfoDialog(BuildContext context,
    {String title = 'Info', required String message}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.blue),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        )
      ],
    ),
  );
}
