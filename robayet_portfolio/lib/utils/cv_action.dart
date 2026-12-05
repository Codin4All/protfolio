import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import 'cv_action_stub.dart'
    if (dart.library.html) 'cv_action_web.dart' as platform;

Future<void> openAndDownloadCv(BuildContext context) async {
  if (cvUrl.isEmpty) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('CV coming soon.')));
    return;
  }

  await platform.openAndDownloadCv(cvUrl, cvFileName);
}
