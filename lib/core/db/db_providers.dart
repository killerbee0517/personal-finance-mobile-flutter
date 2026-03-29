import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_providers.dart';
import '../services/notification_service.dart';
import 'app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final auth = ref.watch(authControllerProvider);
  final tenantKey = auth.currentUser?.tenantKey ?? 'guest';
  final db = AppDatabase(tenantKey: tenantKey);
  ref.onDispose(db.close);
  return db;
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(FlutterLocalNotificationsPlugin());
});

final fdListProvider = StreamProvider<List<FdMasterData>>((ref) => ref.watch(appDatabaseProvider).watchFds());
final rdListProvider = StreamProvider<List<RdMasterData>>((ref) => ref.watch(appDatabaseProvider).watchRds());
final loanListProvider = StreamProvider<List<LoanMasterData>>((ref) => ref.watch(appDatabaseProvider).watchLoans());
final bondListProvider = StreamProvider<List<BondMasterData>>((ref) => ref.watch(appDatabaseProvider).watchBonds());
final incentiveListProvider = StreamProvider<List<IncentiveTrackerData>>((ref) => ref.watch(appDatabaseProvider).watchIncentives());
final incentiveSyncProvider = FutureProvider<void>((ref) async {
  await ref.watch(appDatabaseProvider).syncIncentivesFromDeposits();
});
final insuranceListProvider = StreamProvider<List<InsuranceTrackerData>>((ref) => ref.watch(appDatabaseProvider).watchInsurances());
final physicalAssetListProvider = StreamProvider<List<PhysicalAsset>>((ref) => ref.watch(appDatabaseProvider).watchPhysicalAssets());
final epfListProvider = StreamProvider<List<EpfAccountData>>((ref) => ref.watch(appDatabaseProvider).watchEpf());
final ppfListProvider = StreamProvider<List<PpfAccountData>>((ref) => ref.watch(appDatabaseProvider).watchPpf());
final equityListProvider = StreamProvider<List<EquityHoldingData>>((ref) => ref.watch(appDatabaseProvider).watchEquity());
final familyListProvider = StreamProvider<List<FamilyMember>>((ref) => ref.watch(appDatabaseProvider).watchFamily());
final persistedAlertListProvider = StreamProvider<List<AppAlert>>((ref) => ref.watch(appDatabaseProvider).watchAlerts());

final upcomingFdProvider = StreamProvider<List<FdMasterData>>((ref) {
  return ref.watch(appDatabaseProvider).watchUpcomingMaturities(30);
});

final upcomingEventsProvider = FutureProvider<List<UpcomingEvent>>((ref) {
  return ref.watch(appDatabaseProvider).getUpcomingEvents(30);
});
