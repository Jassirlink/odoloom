import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

import '../../core/services/preferences.dart';

class DeviceLock {
  DeviceLock({LocalAuthentication? authentication})
    : _auth = authentication ?? LocalAuthentication();

  final LocalAuthentication _auth;

  Future<bool> confirm(String reason) async {
    if (!await _auth.isDeviceSupported()) {
      throw const FormatException(
        'Set up a device PIN, password, or biometrics first.',
      );
    }
    return _auth.authenticate(
      localizedReason: reason,
      persistAcrossBackgrounding: true,
    );
  }
}

class AppLockGate extends StatefulWidget {
  const AppLockGate({
    super.key,
    required this.preferences,
    required this.child,
  });

  final Preferences preferences;
  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> {
  late bool _locked = widget.preferences.appLockEnabled;
  final _deviceLock = DeviceLock();
  late final AppLifecycleListener _lifecycle;
  DateTime? _backgroundedAt;
  bool _verifying = false;
  bool _hidePreview = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.preferences.addListener(_preferencesChanged);
    _lifecycle = AppLifecycleListener(onStateChange: _lifecycleChanged);
  }

  @override
  void didUpdateWidget(covariant AppLockGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.preferences != oldWidget.preferences) {
      oldWidget.preferences.removeListener(_preferencesChanged);
      widget.preferences.addListener(_preferencesChanged);
      _locked = widget.preferences.appLockEnabled;
    }
  }

  void _preferencesChanged() {
    if (!widget.preferences.appLockEnabled && (_locked || _hidePreview)) {
      setState(() {
        _locked = false;
        _hidePreview = false;
      });
    }
  }

  void _lifecycleChanged(AppLifecycleState state) {
    if (!widget.preferences.appLockEnabled || _verifying) return;
    if (state == AppLifecycleState.resumed) {
      final previous = _backgroundedAt;
      _backgroundedAt = null;
      setState(() {
        if (previous != null &&
            DateTime.now().difference(previous) >=
                widget.preferences.lockTimeout) {
          _locked = true;
        }
        _hidePreview = false;
      });
    } else if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      _backgroundedAt ??= DateTime.now();
      if (!_hidePreview) setState(() => _hidePreview = true);
    } else if (state == AppLifecycleState.inactive && !_hidePreview) {
      setState(() => _hidePreview = true);
    }
  }

  Future<void> _authenticate() async {
    setState(() {
      _verifying = true;
      _error = null;
    });
    try {
      final success = await _deviceLock.confirm('Unlock your OdoLoom garage');
      if (mounted && success) setState(() => _locked = false);
    } on Exception {
      if (mounted) {
        setState(
          () => _error = 'Unlock is unavailable. Check your device screen lock and try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  @override
  void dispose() {
    widget.preferences.removeListener(_preferencesChanged);
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final blocking = _locked || _hidePreview;
    return Stack(
      fit: StackFit.expand,
      children: [
        Offstage(
          offstage: blocking,
          child: ExcludeFocus(
            excluding: blocking,
            child: TickerMode(enabled: !blocking, child: widget.child),
          ),
        ),
        if (blocking)
          Material(
            color: Theme.of(context).colorScheme.surface,
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(28),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.lock_outline_rounded,
                          size: 46,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'odoloom.',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        if (_locked) ...[
                          const SizedBox(height: 12),
                          Text(
                            _error ?? 'Unlock with your device credentials or biometrics.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          FilledButton.icon(
                            onPressed: _verifying ? null : _authenticate,
                            label: Text(
                              _verifying ? 'Unlocking…' : 'Unlock garage',
                            ),
                            icon: const Icon(Icons.fingerprint_rounded),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
