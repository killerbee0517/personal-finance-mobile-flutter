import 'dart:io';

import 'package:excel/excel.dart';
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../db/app_database.dart';

class GoogleDriveService extends ChangeNotifier {
  GoogleDriveService()
    : _googleSignIn = GoogleSignIn(
        scopes: <String>[drive.DriveApi.driveFileScope],
      );

  final GoogleSignIn _googleSignIn;
  GoogleSignInAccount? _account;
  bool _busy = false;
  bool _disposed = false;

  bool get isConnected => _account != null;
  bool get isBusy => _busy;
  String? get email => _account?.email;

  Future<void> init() async {
    _account = await _googleSignIn.signInSilently();
    _safeNotify();
  }

  Future<bool> signIn() async {
    _setBusy(true);
    try {
      _account = await _googleSignIn.signIn();
      _safeNotify();
      return _account != null;
    } finally {
      _setBusy(false);
    }
  }

  Future<void> signOut() async {
    _setBusy(true);
    try {
      await _googleSignIn.signOut();
      _account = null;
      _safeNotify();
    } finally {
      _setBusy(false);
    }
  }

  Future<String> exportBackupExcel({
    required AppDatabase db,
    required String username,
  }) async {
    _setBusy(true);
    try {
      _account ??= await _googleSignIn.signInSilently();
      final client = await _googleSignIn.authenticatedClient();
      if (client == null) {
        throw Exception(
          'Google authentication not available. Please connect Google account.',
        );
      }

      final driveApi = drive.DriveApi(client);
      final excel = Excel.createExcel();
      final defaultSheet = excel.getDefaultSheet();
      if (defaultSheet != null && defaultSheet != 'Summary') {
        excel.rename(defaultSheet, 'Summary');
      }

      _writeSheet(excel, 'Summary', [
        {'field': 'Exported by', 'value': username},
        {'field': 'Exported at', 'value': DateTime.now().toIso8601String()},
        {'field': 'Schema', 'value': 'personal_finance_mobile_v1'},
      ]);

      final fds = await db.watchFds().first;
      final rds = await db.watchRds().first;
      final loans = await db.watchLoans().first;
      final bonds = await db.watchBonds().first;
      final incentives = await db.watchIncentives().first;
      final insurance = await db.watchInsurances().first;
      final physical = await db.watchPhysicalAssets().first;
      final epf = await db.watchEpf().first;
      final ppf = await db.watchPpf().first;
      final equity = await db.watchEquity().first;
      final family = await db.watchFamily().first;
      final alerts = await db.watchAlerts().first;

      _writeSheet(
        excel,
        'FDs',
        fds.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'RDs',
        rds.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'Loans',
        loans.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'Bonds',
        bonds.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'Incentives',
        incentives.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'Insurance',
        insurance.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'PhysicalAssets',
        physical.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'EPF',
        epf.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'PPF',
        ppf.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'EquityMF',
        equity.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'Family',
        family.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );
      _writeSheet(
        excel,
        'Alerts',
        alerts.map((x) => Map<String, dynamic>.from(x.toJson())).toList(),
      );

      final bytes = excel.encode();
      if (bytes == null) {
        throw Exception('Failed to generate Excel file');
      }

      final dir = await getTemporaryDirectory();
      final stamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      final fileName = 'pfm_backup_${username}_$stamp.xlsx';
      final localPath = p.join(dir.path, fileName);
      final file = File(localPath)..writeAsBytesSync(bytes, flush: true);

      final driveFile = drive.File()
        ..name = fileName
        ..mimeType =
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

      await driveApi.files.create(
        driveFile,
        uploadMedia: drive.Media(file.openRead(), file.lengthSync()),
      );

      client.close();
      return fileName;
    } finally {
      _setBusy(false);
    }
  }

  void _writeSheet(Excel excel, String name, List<Map<String, dynamic>> rows) {
    final safeName = name.length > 31 ? name.substring(0, 31) : name;
    final sheet = excel[safeName];

    if (rows.isEmpty) {
      sheet.appendRow([TextCellValue('No data')]);
      return;
    }

    final headers = rows.first.keys.toList(growable: false);
    sheet.appendRow(headers.map((h) => TextCellValue(h)).toList());

    for (final row in rows) {
      sheet.appendRow(
        headers.map((h) => TextCellValue('${row[h] ?? ''}')).toList(),
      );
    }
  }

  void _setBusy(bool value) {
    if (_busy == value) return;
    _busy = value;
    _safeNotify();
  }

  void _safeNotify() {
    if (_disposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
