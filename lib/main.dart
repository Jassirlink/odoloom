import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(const [
      'Manrope',
    ], await rootBundle.loadString('assets/fonts/Manrope-OFL.txt'));
    yield LicenseEntryWithLineBreaks(const [
      'Noto Sans Malayalam',
    ], await rootBundle.loadString('assets/fonts/NotoSansMalayalam-OFL.txt'));
  });
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const OdoLoomBootstrap());
}
