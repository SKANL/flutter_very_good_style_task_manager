import 'dart:async';

import 'package:flutter/material.dart';

/// Small reusable back button used across the app.
///
/// Uses [Navigator.maybePop] so it behaves correctly whether the
/// route can be popped or not.
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    this.color,
    this.tooltip,
    super.key,
  });

  /// Icon color. Defaults to [Colors.black87].
  final Color? color;

  /// Optional tooltip text.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.arrow_back,
        color: color ?? Colors.black87,
      ),
      tooltip: tooltip ?? 'Back',
      onPressed: () {
        // Try to pop. If there is no previous route this resolves to false.
        unawaited(Navigator.of(context).maybePop());
      },
    );
  }
}
