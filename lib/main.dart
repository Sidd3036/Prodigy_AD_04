import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/navigation/main_shell.dart';

void main() {
  runApp(
    const ProviderScope(
      child: XOInfinity(),
    ),
  );
}

class XOInfinity extends StatelessWidget {
  const XOInfinity({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainShell();
  }
}