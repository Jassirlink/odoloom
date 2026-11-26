import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/domain/garage_repository.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/theme/midnight_garage.dart';
import '../../core/widgets/garage_art.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onComplete});
  final Future<void> Function() onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;
  bool _saving = false;
  static const _total = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await widget.onComplete();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).startupError)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _next() {
    if (_index == _total - 1) {
      _finish();
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(_index + 1);
    } else {
      _controller.nextPage(
        duration: GarageTheme.standard,
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final slides = [
      (
        texts.onboardGarage,
        texts.onboardGarageBody,
        VehicleType.car,
        Icons.garage_outlined,
      ),
      (
        texts.onboardMiles,
        texts.onboardMilesBody,
        VehicleType.electricCar,
        Icons.speed,
      ),
      (
        texts.onboardService,
        texts.onboardServiceBody,
        VehicleType.motorcycle,
        Icons.event_available_outlined,
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      const GarageMark(size: 36),
                      const SizedBox(width: 8),
                      Text('odoloom.', style: theme.textTheme.titleLarge),
                      const Spacer(),
                      TextButton(
                        onPressed: _saving ? null : _finish,
                        child: Text(texts.skip),
                      ),
                    ],
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _controller,
                      itemCount: slides.length,
                      onPageChanged: (index) => setState(() => _index = index),
                      itemBuilder: (context, index) {
                        final (title, description, type, symbol) =
                            slides[index];
                        return LayoutBuilder(
                          builder: (context, constraints) =>
                              SingleChildScrollView(
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minHeight: constraints.maxHeight,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 20),
                                      Container(
                                        height: math.max(
                                          140,
                                          math.min(
                                            240,
                                            constraints.maxHeight * .48,
                                          ),
                                        ),
                                        decoration: BoxDecoration(
                                          color: theme
                                              .colorScheme
                                              .surfaceContainer,
                                          border: Border.all(
                                            color: theme.colorScheme.outline,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            26,
                                          ),
                                        ),
                                        child: Stack(
                                          children: [
                                            Positioned.fill(
                                              child: VehicleArt(type: type),
                                            ),
                                            Positioned(
                                              top: 15,
                                              left: 15,
                                              child: Icon(
                                                symbol,
                                                color:
                                                    theme.colorScheme.primary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 28),
                                      Text(
                                        title,
                                        style: theme.textTheme.displaySmall,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        description,
                                        style: theme.textTheme.bodyLarge
                                            ?.copyWith(
                                              height: 1.55,
                                              color: theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                      const SizedBox(height: 18),
                                    ],
                                  ),
                                ),
                              ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        for (var index = 0; index < _total; index++)
                          AnimatedContainer(
                            margin: const EdgeInsets.only(right: 6),
                            duration: GarageTheme.motion(
                              context,
                              GarageTheme.short,
                            ),
                            width: index == _index ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: index == _index
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.outline,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _saving ? null : _next,
                      icon: _saving
                          ? const SizedBox.square(
                              dimension: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.arrow_forward_rounded),
                      label: Text(
                        _index == _total - 1 ? texts.start : texts.next,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
