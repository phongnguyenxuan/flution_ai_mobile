import 'package:flution_ai/share/routes/app_routes.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      AppRoutes.navigateToLogin(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
