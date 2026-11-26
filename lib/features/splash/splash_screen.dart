import 'package:flutter/material.dart';

import '../../core/localization/generated/app_localizations.dart';
import '../../core/theme/midnight_garage.dart';
import '../../core/widgets/garage_art.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, this.retry});

  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final texts = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder(
                  duration: GarageTheme.motion(
                    context,
                    const Duration(milliseconds: 520),
                  ),
                  curve: Curves.easeOutCubic,
                  tween: Tween<double>(begin: .04, end: 1),
                  builder: (context, value, _) =>
                      GarageMark(size: 86, progress: value),
                ),
                Text('odoloom.', style: theme.textTheme.displaySmall),
                const SizedBox(height: 12),
                Text(
                  retry == null ? texts.tagline : texts.startupError,
                  textAlign: TextAlign.center,
                ),
                if (retry != null) ...[
                  const SizedBox(height: 24),
                  FilledButton(onPressed: retry, child: Text(texts.tryAgain)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
