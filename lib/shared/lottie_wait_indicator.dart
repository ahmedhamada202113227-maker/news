import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:news_app/core/extensions/app_build_context_extension.dart';

class LottieWaitIndicator extends StatelessWidget {
  const LottieWaitIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: .scaleDown,
      child: Lottie.asset(
        'assets/lottie/loading.json',
        height: context.height * 0.1,
        width: context.width,
      ),
    );
  }
}
