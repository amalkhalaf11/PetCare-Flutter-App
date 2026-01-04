import 'package:flutter/material.dart';

class LoadingOverlay {
  static bool _isShowing = false;
  static BuildContext? _dialogContext;

  //
  static void show(BuildContext context, {String? message}) {
    if (_isShowing) return;

    _isShowing = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        _dialogContext = dialogContext;
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            backgroundColor: Colors.black.withOpacity(0.3),
            elevation: 0,
            insetPadding: EdgeInsets.zero,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  if (message != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      message,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  //
  static void cancel() {
    if (_isShowing && _dialogContext != null) {
      Navigator.of(_dialogContext!).pop();
      _isShowing = false;
      _dialogContext = null;
    }
  }
}
