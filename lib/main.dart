import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/prefs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await P3Prefs.init();
  runApp(const MyApp());
}

