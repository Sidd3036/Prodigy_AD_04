import 'package:flutter/material.dart';

import '../../features/home/screens/home_screen.dart';
import '../theme/app_theme.dart';

class MainShell extends StatelessWidget {
  const MainShell({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
      false,

      title: "XO Infinity",

      theme: AppTheme.darkTheme,

      home: const HomeScreen(),
    );
  }
}