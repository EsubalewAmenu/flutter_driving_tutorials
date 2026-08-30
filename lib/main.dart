import 'package:flutter/material.dart';

import 'app.dart';
import 'core/ads/ad_service.dart';
export 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AdService.initialize();
  runApp(const DrivingTutorApp());
}
