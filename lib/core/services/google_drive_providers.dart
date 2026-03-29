import 'package:flutter_riverpod/legacy.dart' show ChangeNotifierProvider;

import 'google_drive_service.dart';

final googleDriveServiceProvider = ChangeNotifierProvider<GoogleDriveService>((
  ref,
) {
  final svc = GoogleDriveService();
  svc.init();
  return svc;
});
