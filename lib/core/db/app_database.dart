import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class FdMaster extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get instrumentType => text().withDefault(const Constant('FD'))();
  TextColumn get ownerName => text()();
  TextColumn get bankName => text()();
  TextColumn get fdNumber => text()();
  TextColumn get fundingType => text().withDefault(const Constant('self'))();
  RealColumn get principal => real()();
  RealColumn get interestRate => real()();
  RealColumn get incentivePercentage => real().withDefault(const Constant(0))();
  RealColumn get incentiveReceived => real().withDefault(const Constant(0))();
  TextColumn get depositDate => text()();
  TextColumn get maturityDate => text()();
  BoolColumn get isReserved => boolean().withDefault(const Constant(false))();
  BoolColumn get isLoanBacked => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();
}

class RdMaster extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get bankName => text()();
  TextColumn get rdNumber => text()();
  RealColumn get monthlyAmount => real()();
  RealColumn get interestRate => real()();
  TextColumn get startDate => text()();
  TextColumn get maturityDate => text()();
  IntColumn get totalMonths => integer().withDefault(const Constant(12))();
  IntColumn get paidMonths => integer().withDefault(const Constant(0))();
  BoolColumn get isReserved => boolean().withDefault(const Constant(false))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
}

class LoanMaster extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get holderName => text()();
  TextColumn get bankName => text()();
  TextColumn get accountNumber => text()();
  TextColumn get loanType => text().withDefault(const Constant('Loan'))();
  RealColumn get principalAmount => real()();
  RealColumn get outstandingPrincipal => real()();
  RealColumn get interestRate => real()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
}

class FdLoanLink extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get fdId => integer()();
  IntColumn get loanId => integer()();
  RealColumn get linkedAmount => real()();
  TextColumn get linkType => text().withDefault(const Constant('collateral'))();
  TextColumn get purpose => text().nullable()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text().nullable()();
  TextColumn get notes => text().nullable()();
}

class BondMaster extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get issuerName => text()();
  TextColumn get instrumentName => text()();
  TextColumn get isin => text().nullable()();
  RealColumn get principal => real()();
  RealColumn get couponRate => real()();
  TextColumn get payoutFrequency => text().withDefault(const Constant('monthly'))();
  TextColumn get startDate => text()();
  TextColumn get maturityDate => text()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
}

class IncentiveTracker extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get relatedType => text().withDefault(const Constant('FD'))();
  IntColumn get relatedId => integer().nullable()();
  TextColumn get bankName => text()();
  RealColumn get expectedAmount => real()();
  RealColumn get receivedAmount => real().withDefault(const Constant(0))();
  TextColumn get expectedDate => text()();
  TextColumn get receivedDate => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get notes => text().nullable()();
}

class InsuranceTracker extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get insurer => text()();
  TextColumn get policyType => text()();
  TextColumn get policyNumber => text()();
  RealColumn get premiumAmount => real()();
  RealColumn get coverageAmount => real().withDefault(const Constant(0))();
  TextColumn get dueDate => text()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
}

class PhysicalAssets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get assetType => text()();
  RealColumn get quantity => real().withDefault(const Constant(1))();
  RealColumn get purchaseRate => real()();
  RealColumn get currentValue => real()();
  TextColumn get purchaseDate => text()();
  TextColumn get notes => text().nullable()();
}

class EpfAccount extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get uan => text()();
  RealColumn get balance => real()();
  TextColumn get asOfDate => text()();
  TextColumn get notes => text().nullable()();
}

class PpfAccount extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get accountNumber => text()();
  RealColumn get balance => real()();
  TextColumn get asOfDate => text()();
  TextColumn get maturityDate => text()();
  TextColumn get notes => text().nullable()();
}

class EquityHolding extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerName => text()();
  TextColumn get instrumentName => text()();
  TextColumn get instrumentType => text().withDefault(const Constant('stock'))();
  RealColumn get qty => real()();
  RealColumn get investedAmount => real()();
  RealColumn get currentValue => real()();
  TextColumn get asOfDate => text()();
  TextColumn get notes => text().nullable()();
}

class FamilyMembers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get relation => text().nullable()();
  TextColumn get notes => text().nullable()();
}

class AppAlerts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get alertType => text()();
  TextColumn get title => text()();
  TextColumn get message => text()();
  TextColumn get relatedEntityType => text().nullable()();
  IntColumn get relatedEntityId => integer().nullable()();
  TextColumn get dueDate => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get createdAt => text().withDefault(const Constant(''))();
}

class UpcomingEvent {
  UpcomingEvent({
    required this.date,
    required this.title,
    this.alertType = 'general',
    this.message = '',
    this.relatedEntityType,
    this.relatedEntityId,
  });
  final String date;
  final String title;
  final String alertType;
  final String message;
  final String? relatedEntityType;
  final int? relatedEntityId;
}

@DriftDatabase(
  tables: [
    FdMaster,
    RdMaster,
    LoanMaster,
    FdLoanLink,
    BondMaster,
    IncentiveTracker,
    InsuranceTracker,
    PhysicalAssets,
    EpfAccount,
    PpfAccount,
    EquityHolding,
    FamilyMembers,
    AppAlerts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase({required String tenantKey})
      : super(_openConnection(tenantKey: tenantKey));

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedIfEmpty();
    },
    onUpgrade: (m, from, to) async {
      if (from < 4) {
        await m.deleteTable('fd_master');
        await m.deleteTable('rd_master');
        await m.deleteTable('loan_master');
        await m.deleteTable('fd_loan_link');
        await m.deleteTable('bond_master');
        await m.deleteTable('incentive_tracker');
        await m.deleteTable('insurance_tracker');
        await m.deleteTable('physical_assets');
        await m.deleteTable('epf_account');
        await m.deleteTable('ppf_account');
        await m.deleteTable('equity_holding');
        await m.deleteTable('family_members');
        await m.deleteTable('app_alerts');
        await m.createAll();
        await _seedIfEmpty();
      }
      if (from < 5) {
        await customStatement(
          'ALTER TABLE fd_master ADD COLUMN incentive_percentage REAL NOT NULL DEFAULT 0',
        );
        await customStatement(
          'ALTER TABLE fd_master ADD COLUMN incentive_received REAL NOT NULL DEFAULT 0',
        );
      }
    },
  );

  Stream<List<FdMasterData>> watchFds() => (select(fdMaster)
        ..orderBy([(t) => OrderingTerm(expression: t.maturityDate)]))
      .watch();

  Stream<List<RdMasterData>> watchRds() => (select(rdMaster)
        ..orderBy([(t) => OrderingTerm(expression: t.maturityDate)]))
      .watch();

  Stream<List<LoanMasterData>> watchLoans() => (select(loanMaster)
        ..orderBy([(t) => OrderingTerm(expression: t.endDate)]))
      .watch();

  Stream<List<BondMasterData>> watchBonds() => (select(bondMaster)
        ..orderBy([(t) => OrderingTerm(expression: t.maturityDate)]))
      .watch();

  Stream<List<IncentiveTrackerData>> watchIncentives() => (select(incentiveTracker)
        ..orderBy([(t) => OrderingTerm(expression: t.expectedDate)]))
      .watch();

  Stream<List<InsuranceTrackerData>> watchInsurances() => (select(insuranceTracker)
        ..orderBy([(t) => OrderingTerm(expression: t.dueDate)]))
      .watch();

  Stream<List<PhysicalAsset>> watchPhysicalAssets() => select(physicalAssets).watch();

  Stream<List<EpfAccountData>> watchEpf() => select(epfAccount).watch();

  Stream<List<PpfAccountData>> watchPpf() => select(ppfAccount).watch();

  Stream<List<EquityHoldingData>> watchEquity() => select(equityHolding).watch();

  Stream<List<FamilyMember>> watchFamily() => select(familyMembers).watch();
  Stream<List<AppAlert>> watchAlerts() =>
      (select(appAlerts)..orderBy([(t) => OrderingTerm(expression: t.dueDate)])).watch();

  Future<int> addFd(FdMasterCompanion data) => into(fdMaster).insert(data);
  Future<int> addRd(RdMasterCompanion data) => into(rdMaster).insert(data);
  Future<int> addLoan(LoanMasterCompanion data) => into(loanMaster).insert(data);
  Future<int> addFdLoanLink(FdLoanLinkCompanion data) => into(fdLoanLink).insert(data);
  Future<int> addBond(BondMasterCompanion data) => into(bondMaster).insert(data);
  Future<int> addIncentive(IncentiveTrackerCompanion data) => into(incentiveTracker).insert(data);
  Future<int> addInsurance(InsuranceTrackerCompanion data) => into(insuranceTracker).insert(data);
  Future<int> addPhysicalAsset(PhysicalAssetsCompanion data) => into(physicalAssets).insert(data);
  Future<int> addEpf(EpfAccountCompanion data) => into(epfAccount).insert(data);
  Future<int> addPpf(PpfAccountCompanion data) => into(ppfAccount).insert(data);
  Future<int> addEquity(EquityHoldingCompanion data) => into(equityHolding).insert(data);
  Future<int> addFamily(FamilyMembersCompanion data) => into(familyMembers).insert(data);
  Future<int> addAlert(AppAlertsCompanion data) => into(appAlerts).insert(data);
  Future<int> markAlertRead(int id) => (update(appAlerts)..where((t) => t.id.equals(id)))
      .write(const AppAlertsCompanion(status: Value('read')));

  String _deriveIncentiveStatus(double expected, double received) {
    if (received <= 0) return 'pending';
    if (received < expected) return 'partial';
    return 'received';
  }

  Future<void> syncIncentivesFromDeposits() async {
    final fds = await select(fdMaster).get();
    for (final fd in fds) {
      final expected = (fd.principal * fd.incentivePercentage / 100).clamp(
        0,
        double.infinity,
      );
      final received = fd.incentiveReceived.clamp(0, double.infinity);

      final existing = await (select(incentiveTracker)
            ..where((t) => t.relatedType.equals('FD'))
            ..where((t) => t.relatedId.equals(fd.id)))
          .getSingleOrNull();

      if (expected == 0 && received == 0) {
        if (existing != null) {
          await deleteIncentive(existing.id);
        }
        continue;
      }

      final status = _deriveIncentiveStatus(expected.toDouble(), received.toDouble());
      final receivedDate = received > 0
          ? (existing?.receivedDate ??
              DateFormat('yyyy-MM-dd').format(DateTime.now()))
          : null;

      if (existing == null) {
        await addIncentive(
          IncentiveTrackerCompanion.insert(
            relatedType: const Value('FD'),
            relatedId: Value(fd.id),
            bankName: fd.bankName,
            expectedAmount: expected.toDouble(),
            receivedAmount: Value(received.toDouble()),
            expectedDate: fd.maturityDate,
            receivedDate: Value(receivedDate),
            status: Value(status),
            notes: Value(fd.notes),
          ),
        );
      } else {
        await updateIncentiveRecord(
          existing.copyWith(
            bankName: fd.bankName,
            expectedAmount: expected.toDouble(),
            receivedAmount: received.toDouble(),
            expectedDate: fd.maturityDate,
            receivedDate: Value(receivedDate),
            status: status,
          ),
        );
      }
    }
  }

  Future<bool> updateFdRecord(FdMasterData data) => update(fdMaster).replace(data);
  Future<bool> updateRdRecord(RdMasterData data) => update(rdMaster).replace(data);
  Future<bool> updateLoanRecord(LoanMasterData data) => update(loanMaster).replace(data);
  Future<bool> updateBondRecord(BondMasterData data) => update(bondMaster).replace(data);
  Future<bool> updateIncentiveRecord(IncentiveTrackerData data) =>
      update(incentiveTracker).replace(data);
  Future<bool> updateInsuranceRecord(InsuranceTrackerData data) =>
      update(insuranceTracker).replace(data);
  Future<bool> updatePhysicalAssetRecord(PhysicalAsset data) =>
      update(physicalAssets).replace(data);
  Future<bool> updateEpfRecord(EpfAccountData data) => update(epfAccount).replace(data);
  Future<bool> updatePpfRecord(PpfAccountData data) => update(ppfAccount).replace(data);
  Future<bool> updateEquityRecord(EquityHoldingData data) => update(equityHolding).replace(data);
  Future<bool> updateFamilyRecord(FamilyMember data) => update(familyMembers).replace(data);

  Future<int> deleteFd(int id) => (delete(fdMaster)..where((t) => t.id.equals(id))).go();
  Future<int> deleteRd(int id) => (delete(rdMaster)..where((t) => t.id.equals(id))).go();
  Future<int> deleteLoan(int id) => (delete(loanMaster)..where((t) => t.id.equals(id))).go();
  Future<int> deleteBond(int id) => (delete(bondMaster)..where((t) => t.id.equals(id))).go();
  Future<int> deleteIncentive(int id) =>
      (delete(incentiveTracker)..where((t) => t.id.equals(id))).go();
  Future<int> deleteInsurance(int id) =>
      (delete(insuranceTracker)..where((t) => t.id.equals(id))).go();
  Future<int> deletePhysicalAsset(int id) =>
      (delete(physicalAssets)..where((t) => t.id.equals(id))).go();
  Future<int> deleteEpf(int id) => (delete(epfAccount)..where((t) => t.id.equals(id))).go();
  Future<int> deletePpf(int id) => (delete(ppfAccount)..where((t) => t.id.equals(id))).go();
  Future<int> deleteEquity(int id) =>
      (delete(equityHolding)..where((t) => t.id.equals(id))).go();
  Future<int> deleteFamily(int id) => (delete(familyMembers)..where((t) => t.id.equals(id))).go();

  Stream<List<FdMasterData>> watchUpcomingMaturities(int days) {
    final now = DateTime.now();
    final toDate = now.add(Duration(days: days));
    final fmt = DateFormat('yyyy-MM-dd');
    final query = select(fdMaster)
      ..where((tbl) => tbl.status.equals('active'))
      ..where((tbl) => tbl.maturityDate.isBetweenValues(fmt.format(now), fmt.format(toDate)))
      ..orderBy([(t) => OrderingTerm(expression: t.maturityDate)]);
    return query.watch();
  }

  Future<List<UpcomingEvent>> getUpcomingEvents(int days) async {
    final now = DateTime.now();
    final end = now.add(Duration(days: days));
    final f = DateFormat('yyyy-MM-dd');
    final start = f.format(now);
    final finish = f.format(end);

    final events = <UpcomingEvent>[];

    final fds = await (select(fdMaster)
          ..where((t) => t.maturityDate.isBetweenValues(start, finish)))
        .get();
    events.addAll(
      fds.map(
        (e) => UpcomingEvent(
          date: e.maturityDate,
          title: 'FD maturity: ${e.bankName}',
          alertType: e.isReserved ? 'reserved_fd_maturing' : 'fd_maturity_due',
          message: '${e.bankName} FD ${e.fdNumber} matures on ${e.maturityDate}',
          relatedEntityType: 'fd',
          relatedEntityId: e.id,
        ),
      ),
    );

    final rds = await (select(rdMaster)
          ..where((t) => t.maturityDate.isBetweenValues(start, finish)))
        .get();
    events.addAll(
      rds.map(
        (e) => UpcomingEvent(
          date: e.maturityDate,
          title: 'RD maturity: ${e.bankName}',
          alertType: 'rd_maturity_due',
          message: '${e.bankName} RD ${e.rdNumber} matures on ${e.maturityDate}',
          relatedEntityType: 'rd',
          relatedEntityId: e.id,
        ),
      ),
    );

    final loans = await (select(loanMaster)
          ..where((t) => t.endDate.isBetweenValues(start, finish)))
        .get();
    events.addAll(
      loans.map(
        (e) => UpcomingEvent(
          date: e.endDate,
          title: 'Loan due: ${e.bankName}',
          alertType: 'loan_due',
          message: '${e.bankName} loan ${e.accountNumber} due on ${e.endDate}',
          relatedEntityType: 'loan',
          relatedEntityId: e.id,
        ),
      ),
    );

    final ins = await (select(insuranceTracker)
          ..where((t) => t.dueDate.isBetweenValues(start, finish)))
        .get();
    events.addAll(
      ins.map(
        (e) => UpcomingEvent(
          date: e.dueDate,
          title: 'Insurance due: ${e.policyType}',
          alertType: 'insurance_premium_due',
          message: '${e.policyType} policy premium due on ${e.dueDate}',
          relatedEntityType: 'insurance',
          relatedEntityId: e.id,
        ),
      ),
    );

    final inc = await (select(incentiveTracker)
          ..where((t) => t.expectedDate.isBetweenValues(start, finish)))
        .get();
    events.addAll(
      inc.map(
        (e) => UpcomingEvent(
          date: e.expectedDate,
          title: 'Incentive expected: ${e.bankName}',
          alertType: 'incentive_overdue',
          message: '${e.bankName} incentive expected by ${e.expectedDate}',
          relatedEntityType: 'incentive',
          relatedEntityId: e.id,
        ),
      ),
    );

    events.sort((a, b) => a.date.compareTo(b.date));
    return events;
  }

  Future<void> regenerateAlerts() async {
    final nowStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    await delete(appAlerts).go();
    final events = await getUpcomingEvents(30);
    for (final event in events) {
      await addAlert(
        AppAlertsCompanion.insert(
          alertType: event.alertType,
          title: event.title,
          message: event.message.isEmpty ? event.title : event.message,
          relatedEntityType: Value(event.relatedEntityType),
          relatedEntityId: Value(event.relatedEntityId),
          dueDate: event.date,
          status: const Value('pending'),
          createdAt: Value(nowStr),
        ),
      );
    }
  }

  Future<void> resetWithSeed() async {
    await batch((b) {
      b.deleteAll(fdMaster);
      b.deleteAll(rdMaster);
      b.deleteAll(loanMaster);
      b.deleteAll(fdLoanLink);
      b.deleteAll(bondMaster);
      b.deleteAll(incentiveTracker);
      b.deleteAll(insuranceTracker);
      b.deleteAll(physicalAssets);
      b.deleteAll(epfAccount);
      b.deleteAll(ppfAccount);
      b.deleteAll(equityHolding);
      b.deleteAll(familyMembers);
      b.deleteAll(appAlerts);
    });
    await _seedIfEmpty();
    await regenerateAlerts();
  }

  Future<void> _seedIfEmpty() async {
    final fdCount = await (selectOnly(fdMaster)..addColumns([fdMaster.id.count()])).getSingle();
    if ((fdCount.read(fdMaster.id.count()) ?? 0) > 0) return;

    await addFd(FdMasterCompanion.insert(
      instrumentType: const Value('FD'),
      ownerName: 'Owner',
      bankName: 'HDFC Bank',
      fdNumber: 'HDFD099',
      principal: 950000,
      interestRate: 7.4,
      depositDate: '2025-08-20',
      maturityDate: '2026-03-14',
      isReserved: const Value(false),
      isLoanBacked: const Value(false),
      incentivePercentage: const Value(0.6),
      incentiveReceived: const Value(0),
      fundingType: const Value('self'),
      status: const Value('active'),
    ));
    await addFd(FdMasterCompanion.insert(
      instrumentType: const Value('FD'),
      ownerName: 'Owner',
      bankName: 'Axis Bank',
      fdNumber: 'AXFD200',
      principal: 1250000,
      interestRate: 7.05,
      depositDate: '2025-04-02',
      maturityDate: '2026-04-02',
      isReserved: const Value(true),
      isLoanBacked: const Value(false),
      incentivePercentage: const Value(0.2),
      incentiveReceived: const Value(0),
      fundingType: const Value('self'),
      status: const Value('active'),
    ));

    await addRd(RdMasterCompanion.insert(
      ownerName: 'Owner',
      bankName: 'SBI',
      rdNumber: 'SBIRD001',
      monthlyAmount: 25000,
      interestRate: 7.0,
      startDate: '2025-05-08',
      maturityDate: '2027-05-08',
      totalMonths: const Value(24),
      paidMonths: const Value(10),
    ));

    await addLoan(LoanMasterCompanion.insert(
      holderName: 'Owner',
      bankName: 'ICICI',
      accountNumber: 'LN-001',
      loanType: const Value('OD against FD'),
      principalAmount: 2000000,
      outstandingPrincipal: 1450000,
      interestRate: 9.5,
      startDate: '2025-05-01',
      endDate: '2027-05-01',
    ));

    await addBond(BondMasterCompanion.insert(
      ownerName: 'Owner',
      issuerName: 'Navi Finserv',
      instrumentName: 'NCD Series A',
      isin: const Value('INE0AAA01010'),
      principal: 1000000,
      couponRate: 10.2,
      payoutFrequency: const Value('monthly'),
      startDate: '2025-11-08',
      maturityDate: '2028-11-08',
    ));

    await syncIncentivesFromDeposits();

    await addInsurance(InsuranceTrackerCompanion.insert(
      ownerName: 'Owner',
      insurer: 'HDFC Life',
      policyType: 'Term',
      policyNumber: 'POL-001',
      premiumAmount: 25000,
      coverageAmount: const Value(10000000),
      dueDate: '2026-04-17',
    ));

    await addPhysicalAsset(PhysicalAssetsCompanion.insert(
      ownerName: 'Owner',
      assetType: 'Gold',
      quantity: const Value(50),
      purchaseRate: 5200,
      currentValue: 325000,
      purchaseDate: '2024-02-10',
    ));

    await addEpf(EpfAccountCompanion.insert(
      ownerName: 'Owner',
      uan: 'UAN0001',
      balance: 1245000,
      asOfDate: '2025-04-30',
    ));

    await addPpf(PpfAccountCompanion.insert(
      ownerName: 'Owner',
      accountNumber: 'PPF001',
      balance: 980000,
      asOfDate: '2026-02-08',
      maturityDate: '2035-02-08',
    ));

    await addEquity(EquityHoldingCompanion.insert(
      ownerName: 'Owner',
      instrumentName: 'Infosys Ltd',
      instrumentType: const Value('stock'),
      qty: 35,
      investedAmount: 49350,
      currentValue: 58975,
      asOfDate: '2026-03-08',
    ));

    await addFamily(FamilyMembersCompanion.insert(name: 'Owner', relation: const Value('Self')));
    await addFamily(FamilyMembersCompanion.insert(name: 'Spouse', relation: const Value('Spouse')));

    await addFdLoanLink(
      FdLoanLinkCompanion.insert(
        fdId: 2,
        loanId: 1,
        linkedAmount: 1000000,
        linkType: const Value('collateral'),
        startDate: '2025-05-01',
      ),
    );

    await regenerateAlerts();
  }
}

LazyDatabase _openConnection({required String tenantKey}) {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final safeTenant = tenantKey.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final file = File(p.join(dir.path, 'personal_finance_mobile_$safeTenant.sqlite'));
    return NativeDatabase(file);
  });
}
