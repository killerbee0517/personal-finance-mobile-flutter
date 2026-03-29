// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FdMasterTable extends FdMaster
    with TableInfo<$FdMasterTable, FdMasterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FdMasterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _instrumentTypeMeta = const VerificationMeta(
    'instrumentType',
  );
  @override
  late final GeneratedColumn<String> instrumentType = GeneratedColumn<String>(
    'instrument_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('FD'),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fdNumberMeta = const VerificationMeta(
    'fdNumber',
  );
  @override
  late final GeneratedColumn<String> fdNumber = GeneratedColumn<String>(
    'fd_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fundingTypeMeta = const VerificationMeta(
    'fundingType',
  );
  @override
  late final GeneratedColumn<String> fundingType = GeneratedColumn<String>(
    'funding_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _principalMeta = const VerificationMeta(
    'principal',
  );
  @override
  late final GeneratedColumn<double> principal = GeneratedColumn<double>(
    'principal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incentivePercentageMeta =
      const VerificationMeta('incentivePercentage');
  @override
  late final GeneratedColumn<double> incentivePercentage =
      GeneratedColumn<double>(
        'incentive_percentage',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _incentiveReceivedMeta = const VerificationMeta(
    'incentiveReceived',
  );
  @override
  late final GeneratedColumn<double> incentiveReceived =
      GeneratedColumn<double>(
        'incentive_received',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _depositDateMeta = const VerificationMeta(
    'depositDate',
  );
  @override
  late final GeneratedColumn<String> depositDate = GeneratedColumn<String>(
    'deposit_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<String> maturityDate = GeneratedColumn<String>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isReservedMeta = const VerificationMeta(
    'isReserved',
  );
  @override
  late final GeneratedColumn<bool> isReserved = GeneratedColumn<bool>(
    'is_reserved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reserved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isLoanBackedMeta = const VerificationMeta(
    'isLoanBacked',
  );
  @override
  late final GeneratedColumn<bool> isLoanBacked = GeneratedColumn<bool>(
    'is_loan_backed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_loan_backed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentType,
    ownerName,
    bankName,
    fdNumber,
    fundingType,
    principal,
    interestRate,
    incentivePercentage,
    incentiveReceived,
    depositDate,
    maturityDate,
    isReserved,
    isLoanBacked,
    notes,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fd_master';
  @override
  VerificationContext validateIntegrity(
    Insertable<FdMasterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instrument_type')) {
      context.handle(
        _instrumentTypeMeta,
        instrumentType.isAcceptableOrUnknown(
          data['instrument_type']!,
          _instrumentTypeMeta,
        ),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bankNameMeta);
    }
    if (data.containsKey('fd_number')) {
      context.handle(
        _fdNumberMeta,
        fdNumber.isAcceptableOrUnknown(data['fd_number']!, _fdNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_fdNumberMeta);
    }
    if (data.containsKey('funding_type')) {
      context.handle(
        _fundingTypeMeta,
        fundingType.isAcceptableOrUnknown(
          data['funding_type']!,
          _fundingTypeMeta,
        ),
      );
    }
    if (data.containsKey('principal')) {
      context.handle(
        _principalMeta,
        principal.isAcceptableOrUnknown(data['principal']!, _principalMeta),
      );
    } else if (isInserting) {
      context.missing(_principalMeta);
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_interestRateMeta);
    }
    if (data.containsKey('incentive_percentage')) {
      context.handle(
        _incentivePercentageMeta,
        incentivePercentage.isAcceptableOrUnknown(
          data['incentive_percentage']!,
          _incentivePercentageMeta,
        ),
      );
    }
    if (data.containsKey('incentive_received')) {
      context.handle(
        _incentiveReceivedMeta,
        incentiveReceived.isAcceptableOrUnknown(
          data['incentive_received']!,
          _incentiveReceivedMeta,
        ),
      );
    }
    if (data.containsKey('deposit_date')) {
      context.handle(
        _depositDateMeta,
        depositDate.isAcceptableOrUnknown(
          data['deposit_date']!,
          _depositDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_depositDateMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('is_reserved')) {
      context.handle(
        _isReservedMeta,
        isReserved.isAcceptableOrUnknown(data['is_reserved']!, _isReservedMeta),
      );
    }
    if (data.containsKey('is_loan_backed')) {
      context.handle(
        _isLoanBackedMeta,
        isLoanBacked.isAcceptableOrUnknown(
          data['is_loan_backed']!,
          _isLoanBackedMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FdMasterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FdMasterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instrumentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_type'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      fdNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fd_number'],
      )!,
      fundingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}funding_type'],
      )!,
      principal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}principal'],
      )!,
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      )!,
      incentivePercentage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}incentive_percentage'],
      )!,
      incentiveReceived: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}incentive_received'],
      )!,
      depositDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deposit_date'],
      )!,
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}maturity_date'],
      )!,
      isReserved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reserved'],
      )!,
      isLoanBacked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_loan_backed'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $FdMasterTable createAlias(String alias) {
    return $FdMasterTable(attachedDatabase, alias);
  }
}

class FdMasterData extends DataClass implements Insertable<FdMasterData> {
  final int id;
  final String instrumentType;
  final String ownerName;
  final String bankName;
  final String fdNumber;
  final String fundingType;
  final double principal;
  final double interestRate;
  final double incentivePercentage;
  final double incentiveReceived;
  final String depositDate;
  final String maturityDate;
  final bool isReserved;
  final bool isLoanBacked;
  final String? notes;
  final String status;
  const FdMasterData({
    required this.id,
    required this.instrumentType,
    required this.ownerName,
    required this.bankName,
    required this.fdNumber,
    required this.fundingType,
    required this.principal,
    required this.interestRate,
    required this.incentivePercentage,
    required this.incentiveReceived,
    required this.depositDate,
    required this.maturityDate,
    required this.isReserved,
    required this.isLoanBacked,
    this.notes,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instrument_type'] = Variable<String>(instrumentType);
    map['owner_name'] = Variable<String>(ownerName);
    map['bank_name'] = Variable<String>(bankName);
    map['fd_number'] = Variable<String>(fdNumber);
    map['funding_type'] = Variable<String>(fundingType);
    map['principal'] = Variable<double>(principal);
    map['interest_rate'] = Variable<double>(interestRate);
    map['incentive_percentage'] = Variable<double>(incentivePercentage);
    map['incentive_received'] = Variable<double>(incentiveReceived);
    map['deposit_date'] = Variable<String>(depositDate);
    map['maturity_date'] = Variable<String>(maturityDate);
    map['is_reserved'] = Variable<bool>(isReserved);
    map['is_loan_backed'] = Variable<bool>(isLoanBacked);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  FdMasterCompanion toCompanion(bool nullToAbsent) {
    return FdMasterCompanion(
      id: Value(id),
      instrumentType: Value(instrumentType),
      ownerName: Value(ownerName),
      bankName: Value(bankName),
      fdNumber: Value(fdNumber),
      fundingType: Value(fundingType),
      principal: Value(principal),
      interestRate: Value(interestRate),
      incentivePercentage: Value(incentivePercentage),
      incentiveReceived: Value(incentiveReceived),
      depositDate: Value(depositDate),
      maturityDate: Value(maturityDate),
      isReserved: Value(isReserved),
      isLoanBacked: Value(isLoanBacked),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      status: Value(status),
    );
  }

  factory FdMasterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FdMasterData(
      id: serializer.fromJson<int>(json['id']),
      instrumentType: serializer.fromJson<String>(json['instrumentType']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      bankName: serializer.fromJson<String>(json['bankName']),
      fdNumber: serializer.fromJson<String>(json['fdNumber']),
      fundingType: serializer.fromJson<String>(json['fundingType']),
      principal: serializer.fromJson<double>(json['principal']),
      interestRate: serializer.fromJson<double>(json['interestRate']),
      incentivePercentage: serializer.fromJson<double>(
        json['incentivePercentage'],
      ),
      incentiveReceived: serializer.fromJson<double>(json['incentiveReceived']),
      depositDate: serializer.fromJson<String>(json['depositDate']),
      maturityDate: serializer.fromJson<String>(json['maturityDate']),
      isReserved: serializer.fromJson<bool>(json['isReserved']),
      isLoanBacked: serializer.fromJson<bool>(json['isLoanBacked']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instrumentType': serializer.toJson<String>(instrumentType),
      'ownerName': serializer.toJson<String>(ownerName),
      'bankName': serializer.toJson<String>(bankName),
      'fdNumber': serializer.toJson<String>(fdNumber),
      'fundingType': serializer.toJson<String>(fundingType),
      'principal': serializer.toJson<double>(principal),
      'interestRate': serializer.toJson<double>(interestRate),
      'incentivePercentage': serializer.toJson<double>(incentivePercentage),
      'incentiveReceived': serializer.toJson<double>(incentiveReceived),
      'depositDate': serializer.toJson<String>(depositDate),
      'maturityDate': serializer.toJson<String>(maturityDate),
      'isReserved': serializer.toJson<bool>(isReserved),
      'isLoanBacked': serializer.toJson<bool>(isLoanBacked),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(status),
    };
  }

  FdMasterData copyWith({
    int? id,
    String? instrumentType,
    String? ownerName,
    String? bankName,
    String? fdNumber,
    String? fundingType,
    double? principal,
    double? interestRate,
    double? incentivePercentage,
    double? incentiveReceived,
    String? depositDate,
    String? maturityDate,
    bool? isReserved,
    bool? isLoanBacked,
    Value<String?> notes = const Value.absent(),
    String? status,
  }) => FdMasterData(
    id: id ?? this.id,
    instrumentType: instrumentType ?? this.instrumentType,
    ownerName: ownerName ?? this.ownerName,
    bankName: bankName ?? this.bankName,
    fdNumber: fdNumber ?? this.fdNumber,
    fundingType: fundingType ?? this.fundingType,
    principal: principal ?? this.principal,
    interestRate: interestRate ?? this.interestRate,
    incentivePercentage: incentivePercentage ?? this.incentivePercentage,
    incentiveReceived: incentiveReceived ?? this.incentiveReceived,
    depositDate: depositDate ?? this.depositDate,
    maturityDate: maturityDate ?? this.maturityDate,
    isReserved: isReserved ?? this.isReserved,
    isLoanBacked: isLoanBacked ?? this.isLoanBacked,
    notes: notes.present ? notes.value : this.notes,
    status: status ?? this.status,
  );
  FdMasterData copyWithCompanion(FdMasterCompanion data) {
    return FdMasterData(
      id: data.id.present ? data.id.value : this.id,
      instrumentType: data.instrumentType.present
          ? data.instrumentType.value
          : this.instrumentType,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      fdNumber: data.fdNumber.present ? data.fdNumber.value : this.fdNumber,
      fundingType: data.fundingType.present
          ? data.fundingType.value
          : this.fundingType,
      principal: data.principal.present ? data.principal.value : this.principal,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      incentivePercentage: data.incentivePercentage.present
          ? data.incentivePercentage.value
          : this.incentivePercentage,
      incentiveReceived: data.incentiveReceived.present
          ? data.incentiveReceived.value
          : this.incentiveReceived,
      depositDate: data.depositDate.present
          ? data.depositDate.value
          : this.depositDate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      isReserved: data.isReserved.present
          ? data.isReserved.value
          : this.isReserved,
      isLoanBacked: data.isLoanBacked.present
          ? data.isLoanBacked.value
          : this.isLoanBacked,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FdMasterData(')
          ..write('id: $id, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('ownerName: $ownerName, ')
          ..write('bankName: $bankName, ')
          ..write('fdNumber: $fdNumber, ')
          ..write('fundingType: $fundingType, ')
          ..write('principal: $principal, ')
          ..write('interestRate: $interestRate, ')
          ..write('incentivePercentage: $incentivePercentage, ')
          ..write('incentiveReceived: $incentiveReceived, ')
          ..write('depositDate: $depositDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('isReserved: $isReserved, ')
          ..write('isLoanBacked: $isLoanBacked, ')
          ..write('notes: $notes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentType,
    ownerName,
    bankName,
    fdNumber,
    fundingType,
    principal,
    interestRate,
    incentivePercentage,
    incentiveReceived,
    depositDate,
    maturityDate,
    isReserved,
    isLoanBacked,
    notes,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FdMasterData &&
          other.id == this.id &&
          other.instrumentType == this.instrumentType &&
          other.ownerName == this.ownerName &&
          other.bankName == this.bankName &&
          other.fdNumber == this.fdNumber &&
          other.fundingType == this.fundingType &&
          other.principal == this.principal &&
          other.interestRate == this.interestRate &&
          other.incentivePercentage == this.incentivePercentage &&
          other.incentiveReceived == this.incentiveReceived &&
          other.depositDate == this.depositDate &&
          other.maturityDate == this.maturityDate &&
          other.isReserved == this.isReserved &&
          other.isLoanBacked == this.isLoanBacked &&
          other.notes == this.notes &&
          other.status == this.status);
}

class FdMasterCompanion extends UpdateCompanion<FdMasterData> {
  final Value<int> id;
  final Value<String> instrumentType;
  final Value<String> ownerName;
  final Value<String> bankName;
  final Value<String> fdNumber;
  final Value<String> fundingType;
  final Value<double> principal;
  final Value<double> interestRate;
  final Value<double> incentivePercentage;
  final Value<double> incentiveReceived;
  final Value<String> depositDate;
  final Value<String> maturityDate;
  final Value<bool> isReserved;
  final Value<bool> isLoanBacked;
  final Value<String?> notes;
  final Value<String> status;
  const FdMasterCompanion({
    this.id = const Value.absent(),
    this.instrumentType = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.bankName = const Value.absent(),
    this.fdNumber = const Value.absent(),
    this.fundingType = const Value.absent(),
    this.principal = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.incentivePercentage = const Value.absent(),
    this.incentiveReceived = const Value.absent(),
    this.depositDate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.isReserved = const Value.absent(),
    this.isLoanBacked = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
  });
  FdMasterCompanion.insert({
    this.id = const Value.absent(),
    this.instrumentType = const Value.absent(),
    required String ownerName,
    required String bankName,
    required String fdNumber,
    this.fundingType = const Value.absent(),
    required double principal,
    required double interestRate,
    this.incentivePercentage = const Value.absent(),
    this.incentiveReceived = const Value.absent(),
    required String depositDate,
    required String maturityDate,
    this.isReserved = const Value.absent(),
    this.isLoanBacked = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
  }) : ownerName = Value(ownerName),
       bankName = Value(bankName),
       fdNumber = Value(fdNumber),
       principal = Value(principal),
       interestRate = Value(interestRate),
       depositDate = Value(depositDate),
       maturityDate = Value(maturityDate);
  static Insertable<FdMasterData> custom({
    Expression<int>? id,
    Expression<String>? instrumentType,
    Expression<String>? ownerName,
    Expression<String>? bankName,
    Expression<String>? fdNumber,
    Expression<String>? fundingType,
    Expression<double>? principal,
    Expression<double>? interestRate,
    Expression<double>? incentivePercentage,
    Expression<double>? incentiveReceived,
    Expression<String>? depositDate,
    Expression<String>? maturityDate,
    Expression<bool>? isReserved,
    Expression<bool>? isLoanBacked,
    Expression<String>? notes,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentType != null) 'instrument_type': instrumentType,
      if (ownerName != null) 'owner_name': ownerName,
      if (bankName != null) 'bank_name': bankName,
      if (fdNumber != null) 'fd_number': fdNumber,
      if (fundingType != null) 'funding_type': fundingType,
      if (principal != null) 'principal': principal,
      if (interestRate != null) 'interest_rate': interestRate,
      if (incentivePercentage != null)
        'incentive_percentage': incentivePercentage,
      if (incentiveReceived != null) 'incentive_received': incentiveReceived,
      if (depositDate != null) 'deposit_date': depositDate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (isReserved != null) 'is_reserved': isReserved,
      if (isLoanBacked != null) 'is_loan_backed': isLoanBacked,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
    });
  }

  FdMasterCompanion copyWith({
    Value<int>? id,
    Value<String>? instrumentType,
    Value<String>? ownerName,
    Value<String>? bankName,
    Value<String>? fdNumber,
    Value<String>? fundingType,
    Value<double>? principal,
    Value<double>? interestRate,
    Value<double>? incentivePercentage,
    Value<double>? incentiveReceived,
    Value<String>? depositDate,
    Value<String>? maturityDate,
    Value<bool>? isReserved,
    Value<bool>? isLoanBacked,
    Value<String?>? notes,
    Value<String>? status,
  }) {
    return FdMasterCompanion(
      id: id ?? this.id,
      instrumentType: instrumentType ?? this.instrumentType,
      ownerName: ownerName ?? this.ownerName,
      bankName: bankName ?? this.bankName,
      fdNumber: fdNumber ?? this.fdNumber,
      fundingType: fundingType ?? this.fundingType,
      principal: principal ?? this.principal,
      interestRate: interestRate ?? this.interestRate,
      incentivePercentage: incentivePercentage ?? this.incentivePercentage,
      incentiveReceived: incentiveReceived ?? this.incentiveReceived,
      depositDate: depositDate ?? this.depositDate,
      maturityDate: maturityDate ?? this.maturityDate,
      isReserved: isReserved ?? this.isReserved,
      isLoanBacked: isLoanBacked ?? this.isLoanBacked,
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instrumentType.present) {
      map['instrument_type'] = Variable<String>(instrumentType.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (fdNumber.present) {
      map['fd_number'] = Variable<String>(fdNumber.value);
    }
    if (fundingType.present) {
      map['funding_type'] = Variable<String>(fundingType.value);
    }
    if (principal.present) {
      map['principal'] = Variable<double>(principal.value);
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (incentivePercentage.present) {
      map['incentive_percentage'] = Variable<double>(incentivePercentage.value);
    }
    if (incentiveReceived.present) {
      map['incentive_received'] = Variable<double>(incentiveReceived.value);
    }
    if (depositDate.present) {
      map['deposit_date'] = Variable<String>(depositDate.value);
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<String>(maturityDate.value);
    }
    if (isReserved.present) {
      map['is_reserved'] = Variable<bool>(isReserved.value);
    }
    if (isLoanBacked.present) {
      map['is_loan_backed'] = Variable<bool>(isLoanBacked.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FdMasterCompanion(')
          ..write('id: $id, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('ownerName: $ownerName, ')
          ..write('bankName: $bankName, ')
          ..write('fdNumber: $fdNumber, ')
          ..write('fundingType: $fundingType, ')
          ..write('principal: $principal, ')
          ..write('interestRate: $interestRate, ')
          ..write('incentivePercentage: $incentivePercentage, ')
          ..write('incentiveReceived: $incentiveReceived, ')
          ..write('depositDate: $depositDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('isReserved: $isReserved, ')
          ..write('isLoanBacked: $isLoanBacked, ')
          ..write('notes: $notes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $RdMasterTable extends RdMaster
    with TableInfo<$RdMasterTable, RdMasterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RdMasterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rdNumberMeta = const VerificationMeta(
    'rdNumber',
  );
  @override
  late final GeneratedColumn<String> rdNumber = GeneratedColumn<String>(
    'rd_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyAmountMeta = const VerificationMeta(
    'monthlyAmount',
  );
  @override
  late final GeneratedColumn<double> monthlyAmount = GeneratedColumn<double>(
    'monthly_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<String> maturityDate = GeneratedColumn<String>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMonthsMeta = const VerificationMeta(
    'totalMonths',
  );
  @override
  late final GeneratedColumn<int> totalMonths = GeneratedColumn<int>(
    'total_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(12),
  );
  static const VerificationMeta _paidMonthsMeta = const VerificationMeta(
    'paidMonths',
  );
  @override
  late final GeneratedColumn<int> paidMonths = GeneratedColumn<int>(
    'paid_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isReservedMeta = const VerificationMeta(
    'isReserved',
  );
  @override
  late final GeneratedColumn<bool> isReserved = GeneratedColumn<bool>(
    'is_reserved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reserved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    bankName,
    rdNumber,
    monthlyAmount,
    interestRate,
    startDate,
    maturityDate,
    totalMonths,
    paidMonths,
    isReserved,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rd_master';
  @override
  VerificationContext validateIntegrity(
    Insertable<RdMasterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bankNameMeta);
    }
    if (data.containsKey('rd_number')) {
      context.handle(
        _rdNumberMeta,
        rdNumber.isAcceptableOrUnknown(data['rd_number']!, _rdNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_rdNumberMeta);
    }
    if (data.containsKey('monthly_amount')) {
      context.handle(
        _monthlyAmountMeta,
        monthlyAmount.isAcceptableOrUnknown(
          data['monthly_amount']!,
          _monthlyAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyAmountMeta);
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_interestRateMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('total_months')) {
      context.handle(
        _totalMonthsMeta,
        totalMonths.isAcceptableOrUnknown(
          data['total_months']!,
          _totalMonthsMeta,
        ),
      );
    }
    if (data.containsKey('paid_months')) {
      context.handle(
        _paidMonthsMeta,
        paidMonths.isAcceptableOrUnknown(data['paid_months']!, _paidMonthsMeta),
      );
    }
    if (data.containsKey('is_reserved')) {
      context.handle(
        _isReservedMeta,
        isReserved.isAcceptableOrUnknown(data['is_reserved']!, _isReservedMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RdMasterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RdMasterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      rdNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rd_number'],
      )!,
      monthlyAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_amount'],
      )!,
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}maturity_date'],
      )!,
      totalMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_months'],
      )!,
      paidMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_months'],
      )!,
      isReserved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reserved'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $RdMasterTable createAlias(String alias) {
    return $RdMasterTable(attachedDatabase, alias);
  }
}

class RdMasterData extends DataClass implements Insertable<RdMasterData> {
  final int id;
  final String ownerName;
  final String bankName;
  final String rdNumber;
  final double monthlyAmount;
  final double interestRate;
  final String startDate;
  final String maturityDate;
  final int totalMonths;
  final int paidMonths;
  final bool isReserved;
  final String status;
  final String? notes;
  const RdMasterData({
    required this.id,
    required this.ownerName,
    required this.bankName,
    required this.rdNumber,
    required this.monthlyAmount,
    required this.interestRate,
    required this.startDate,
    required this.maturityDate,
    required this.totalMonths,
    required this.paidMonths,
    required this.isReserved,
    required this.status,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['bank_name'] = Variable<String>(bankName);
    map['rd_number'] = Variable<String>(rdNumber);
    map['monthly_amount'] = Variable<double>(monthlyAmount);
    map['interest_rate'] = Variable<double>(interestRate);
    map['start_date'] = Variable<String>(startDate);
    map['maturity_date'] = Variable<String>(maturityDate);
    map['total_months'] = Variable<int>(totalMonths);
    map['paid_months'] = Variable<int>(paidMonths);
    map['is_reserved'] = Variable<bool>(isReserved);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  RdMasterCompanion toCompanion(bool nullToAbsent) {
    return RdMasterCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      bankName: Value(bankName),
      rdNumber: Value(rdNumber),
      monthlyAmount: Value(monthlyAmount),
      interestRate: Value(interestRate),
      startDate: Value(startDate),
      maturityDate: Value(maturityDate),
      totalMonths: Value(totalMonths),
      paidMonths: Value(paidMonths),
      isReserved: Value(isReserved),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory RdMasterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RdMasterData(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      bankName: serializer.fromJson<String>(json['bankName']),
      rdNumber: serializer.fromJson<String>(json['rdNumber']),
      monthlyAmount: serializer.fromJson<double>(json['monthlyAmount']),
      interestRate: serializer.fromJson<double>(json['interestRate']),
      startDate: serializer.fromJson<String>(json['startDate']),
      maturityDate: serializer.fromJson<String>(json['maturityDate']),
      totalMonths: serializer.fromJson<int>(json['totalMonths']),
      paidMonths: serializer.fromJson<int>(json['paidMonths']),
      isReserved: serializer.fromJson<bool>(json['isReserved']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'bankName': serializer.toJson<String>(bankName),
      'rdNumber': serializer.toJson<String>(rdNumber),
      'monthlyAmount': serializer.toJson<double>(monthlyAmount),
      'interestRate': serializer.toJson<double>(interestRate),
      'startDate': serializer.toJson<String>(startDate),
      'maturityDate': serializer.toJson<String>(maturityDate),
      'totalMonths': serializer.toJson<int>(totalMonths),
      'paidMonths': serializer.toJson<int>(paidMonths),
      'isReserved': serializer.toJson<bool>(isReserved),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  RdMasterData copyWith({
    int? id,
    String? ownerName,
    String? bankName,
    String? rdNumber,
    double? monthlyAmount,
    double? interestRate,
    String? startDate,
    String? maturityDate,
    int? totalMonths,
    int? paidMonths,
    bool? isReserved,
    String? status,
    Value<String?> notes = const Value.absent(),
  }) => RdMasterData(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    bankName: bankName ?? this.bankName,
    rdNumber: rdNumber ?? this.rdNumber,
    monthlyAmount: monthlyAmount ?? this.monthlyAmount,
    interestRate: interestRate ?? this.interestRate,
    startDate: startDate ?? this.startDate,
    maturityDate: maturityDate ?? this.maturityDate,
    totalMonths: totalMonths ?? this.totalMonths,
    paidMonths: paidMonths ?? this.paidMonths,
    isReserved: isReserved ?? this.isReserved,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
  );
  RdMasterData copyWithCompanion(RdMasterCompanion data) {
    return RdMasterData(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      rdNumber: data.rdNumber.present ? data.rdNumber.value : this.rdNumber,
      monthlyAmount: data.monthlyAmount.present
          ? data.monthlyAmount.value
          : this.monthlyAmount,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      totalMonths: data.totalMonths.present
          ? data.totalMonths.value
          : this.totalMonths,
      paidMonths: data.paidMonths.present
          ? data.paidMonths.value
          : this.paidMonths,
      isReserved: data.isReserved.present
          ? data.isReserved.value
          : this.isReserved,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RdMasterData(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('bankName: $bankName, ')
          ..write('rdNumber: $rdNumber, ')
          ..write('monthlyAmount: $monthlyAmount, ')
          ..write('interestRate: $interestRate, ')
          ..write('startDate: $startDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('totalMonths: $totalMonths, ')
          ..write('paidMonths: $paidMonths, ')
          ..write('isReserved: $isReserved, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    bankName,
    rdNumber,
    monthlyAmount,
    interestRate,
    startDate,
    maturityDate,
    totalMonths,
    paidMonths,
    isReserved,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RdMasterData &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.bankName == this.bankName &&
          other.rdNumber == this.rdNumber &&
          other.monthlyAmount == this.monthlyAmount &&
          other.interestRate == this.interestRate &&
          other.startDate == this.startDate &&
          other.maturityDate == this.maturityDate &&
          other.totalMonths == this.totalMonths &&
          other.paidMonths == this.paidMonths &&
          other.isReserved == this.isReserved &&
          other.status == this.status &&
          other.notes == this.notes);
}

class RdMasterCompanion extends UpdateCompanion<RdMasterData> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> bankName;
  final Value<String> rdNumber;
  final Value<double> monthlyAmount;
  final Value<double> interestRate;
  final Value<String> startDate;
  final Value<String> maturityDate;
  final Value<int> totalMonths;
  final Value<int> paidMonths;
  final Value<bool> isReserved;
  final Value<String> status;
  final Value<String?> notes;
  const RdMasterCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.bankName = const Value.absent(),
    this.rdNumber = const Value.absent(),
    this.monthlyAmount = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.startDate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.totalMonths = const Value.absent(),
    this.paidMonths = const Value.absent(),
    this.isReserved = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  });
  RdMasterCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String bankName,
    required String rdNumber,
    required double monthlyAmount,
    required double interestRate,
    required String startDate,
    required String maturityDate,
    this.totalMonths = const Value.absent(),
    this.paidMonths = const Value.absent(),
    this.isReserved = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       bankName = Value(bankName),
       rdNumber = Value(rdNumber),
       monthlyAmount = Value(monthlyAmount),
       interestRate = Value(interestRate),
       startDate = Value(startDate),
       maturityDate = Value(maturityDate);
  static Insertable<RdMasterData> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? bankName,
    Expression<String>? rdNumber,
    Expression<double>? monthlyAmount,
    Expression<double>? interestRate,
    Expression<String>? startDate,
    Expression<String>? maturityDate,
    Expression<int>? totalMonths,
    Expression<int>? paidMonths,
    Expression<bool>? isReserved,
    Expression<String>? status,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (bankName != null) 'bank_name': bankName,
      if (rdNumber != null) 'rd_number': rdNumber,
      if (monthlyAmount != null) 'monthly_amount': monthlyAmount,
      if (interestRate != null) 'interest_rate': interestRate,
      if (startDate != null) 'start_date': startDate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (totalMonths != null) 'total_months': totalMonths,
      if (paidMonths != null) 'paid_months': paidMonths,
      if (isReserved != null) 'is_reserved': isReserved,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
    });
  }

  RdMasterCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? bankName,
    Value<String>? rdNumber,
    Value<double>? monthlyAmount,
    Value<double>? interestRate,
    Value<String>? startDate,
    Value<String>? maturityDate,
    Value<int>? totalMonths,
    Value<int>? paidMonths,
    Value<bool>? isReserved,
    Value<String>? status,
    Value<String?>? notes,
  }) {
    return RdMasterCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      bankName: bankName ?? this.bankName,
      rdNumber: rdNumber ?? this.rdNumber,
      monthlyAmount: monthlyAmount ?? this.monthlyAmount,
      interestRate: interestRate ?? this.interestRate,
      startDate: startDate ?? this.startDate,
      maturityDate: maturityDate ?? this.maturityDate,
      totalMonths: totalMonths ?? this.totalMonths,
      paidMonths: paidMonths ?? this.paidMonths,
      isReserved: isReserved ?? this.isReserved,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (rdNumber.present) {
      map['rd_number'] = Variable<String>(rdNumber.value);
    }
    if (monthlyAmount.present) {
      map['monthly_amount'] = Variable<double>(monthlyAmount.value);
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<String>(maturityDate.value);
    }
    if (totalMonths.present) {
      map['total_months'] = Variable<int>(totalMonths.value);
    }
    if (paidMonths.present) {
      map['paid_months'] = Variable<int>(paidMonths.value);
    }
    if (isReserved.present) {
      map['is_reserved'] = Variable<bool>(isReserved.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RdMasterCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('bankName: $bankName, ')
          ..write('rdNumber: $rdNumber, ')
          ..write('monthlyAmount: $monthlyAmount, ')
          ..write('interestRate: $interestRate, ')
          ..write('startDate: $startDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('totalMonths: $totalMonths, ')
          ..write('paidMonths: $paidMonths, ')
          ..write('isReserved: $isReserved, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $LoanMasterTable extends LoanMaster
    with TableInfo<$LoanMasterTable, LoanMasterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoanMasterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _holderNameMeta = const VerificationMeta(
    'holderName',
  );
  @override
  late final GeneratedColumn<String> holderName = GeneratedColumn<String>(
    'holder_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loanTypeMeta = const VerificationMeta(
    'loanType',
  );
  @override
  late final GeneratedColumn<String> loanType = GeneratedColumn<String>(
    'loan_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Loan'),
  );
  static const VerificationMeta _principalAmountMeta = const VerificationMeta(
    'principalAmount',
  );
  @override
  late final GeneratedColumn<double> principalAmount = GeneratedColumn<double>(
    'principal_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outstandingPrincipalMeta =
      const VerificationMeta('outstandingPrincipal');
  @override
  late final GeneratedColumn<double> outstandingPrincipal =
      GeneratedColumn<double>(
        'outstanding_principal',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    holderName,
    bankName,
    accountNumber,
    loanType,
    principalAmount,
    outstandingPrincipal,
    interestRate,
    startDate,
    endDate,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loan_master';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoanMasterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('holder_name')) {
      context.handle(
        _holderNameMeta,
        holderName.isAcceptableOrUnknown(data['holder_name']!, _holderNameMeta),
      );
    } else if (isInserting) {
      context.missing(_holderNameMeta);
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bankNameMeta);
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNumberMeta);
    }
    if (data.containsKey('loan_type')) {
      context.handle(
        _loanTypeMeta,
        loanType.isAcceptableOrUnknown(data['loan_type']!, _loanTypeMeta),
      );
    }
    if (data.containsKey('principal_amount')) {
      context.handle(
        _principalAmountMeta,
        principalAmount.isAcceptableOrUnknown(
          data['principal_amount']!,
          _principalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_principalAmountMeta);
    }
    if (data.containsKey('outstanding_principal')) {
      context.handle(
        _outstandingPrincipalMeta,
        outstandingPrincipal.isAcceptableOrUnknown(
          data['outstanding_principal']!,
          _outstandingPrincipalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_outstandingPrincipalMeta);
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_interestRateMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoanMasterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoanMasterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      holderName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}holder_name'],
      )!,
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      )!,
      loanType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loan_type'],
      )!,
      principalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}principal_amount'],
      )!,
      outstandingPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}outstanding_principal'],
      )!,
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $LoanMasterTable createAlias(String alias) {
    return $LoanMasterTable(attachedDatabase, alias);
  }
}

class LoanMasterData extends DataClass implements Insertable<LoanMasterData> {
  final int id;
  final String holderName;
  final String bankName;
  final String accountNumber;
  final String loanType;
  final double principalAmount;
  final double outstandingPrincipal;
  final double interestRate;
  final String startDate;
  final String endDate;
  final String status;
  final String? notes;
  const LoanMasterData({
    required this.id,
    required this.holderName,
    required this.bankName,
    required this.accountNumber,
    required this.loanType,
    required this.principalAmount,
    required this.outstandingPrincipal,
    required this.interestRate,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['holder_name'] = Variable<String>(holderName);
    map['bank_name'] = Variable<String>(bankName);
    map['account_number'] = Variable<String>(accountNumber);
    map['loan_type'] = Variable<String>(loanType);
    map['principal_amount'] = Variable<double>(principalAmount);
    map['outstanding_principal'] = Variable<double>(outstandingPrincipal);
    map['interest_rate'] = Variable<double>(interestRate);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  LoanMasterCompanion toCompanion(bool nullToAbsent) {
    return LoanMasterCompanion(
      id: Value(id),
      holderName: Value(holderName),
      bankName: Value(bankName),
      accountNumber: Value(accountNumber),
      loanType: Value(loanType),
      principalAmount: Value(principalAmount),
      outstandingPrincipal: Value(outstandingPrincipal),
      interestRate: Value(interestRate),
      startDate: Value(startDate),
      endDate: Value(endDate),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory LoanMasterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoanMasterData(
      id: serializer.fromJson<int>(json['id']),
      holderName: serializer.fromJson<String>(json['holderName']),
      bankName: serializer.fromJson<String>(json['bankName']),
      accountNumber: serializer.fromJson<String>(json['accountNumber']),
      loanType: serializer.fromJson<String>(json['loanType']),
      principalAmount: serializer.fromJson<double>(json['principalAmount']),
      outstandingPrincipal: serializer.fromJson<double>(
        json['outstandingPrincipal'],
      ),
      interestRate: serializer.fromJson<double>(json['interestRate']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'holderName': serializer.toJson<String>(holderName),
      'bankName': serializer.toJson<String>(bankName),
      'accountNumber': serializer.toJson<String>(accountNumber),
      'loanType': serializer.toJson<String>(loanType),
      'principalAmount': serializer.toJson<double>(principalAmount),
      'outstandingPrincipal': serializer.toJson<double>(outstandingPrincipal),
      'interestRate': serializer.toJson<double>(interestRate),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  LoanMasterData copyWith({
    int? id,
    String? holderName,
    String? bankName,
    String? accountNumber,
    String? loanType,
    double? principalAmount,
    double? outstandingPrincipal,
    double? interestRate,
    String? startDate,
    String? endDate,
    String? status,
    Value<String?> notes = const Value.absent(),
  }) => LoanMasterData(
    id: id ?? this.id,
    holderName: holderName ?? this.holderName,
    bankName: bankName ?? this.bankName,
    accountNumber: accountNumber ?? this.accountNumber,
    loanType: loanType ?? this.loanType,
    principalAmount: principalAmount ?? this.principalAmount,
    outstandingPrincipal: outstandingPrincipal ?? this.outstandingPrincipal,
    interestRate: interestRate ?? this.interestRate,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
  );
  LoanMasterData copyWithCompanion(LoanMasterCompanion data) {
    return LoanMasterData(
      id: data.id.present ? data.id.value : this.id,
      holderName: data.holderName.present
          ? data.holderName.value
          : this.holderName,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      loanType: data.loanType.present ? data.loanType.value : this.loanType,
      principalAmount: data.principalAmount.present
          ? data.principalAmount.value
          : this.principalAmount,
      outstandingPrincipal: data.outstandingPrincipal.present
          ? data.outstandingPrincipal.value
          : this.outstandingPrincipal,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoanMasterData(')
          ..write('id: $id, ')
          ..write('holderName: $holderName, ')
          ..write('bankName: $bankName, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('loanType: $loanType, ')
          ..write('principalAmount: $principalAmount, ')
          ..write('outstandingPrincipal: $outstandingPrincipal, ')
          ..write('interestRate: $interestRate, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    holderName,
    bankName,
    accountNumber,
    loanType,
    principalAmount,
    outstandingPrincipal,
    interestRate,
    startDate,
    endDate,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoanMasterData &&
          other.id == this.id &&
          other.holderName == this.holderName &&
          other.bankName == this.bankName &&
          other.accountNumber == this.accountNumber &&
          other.loanType == this.loanType &&
          other.principalAmount == this.principalAmount &&
          other.outstandingPrincipal == this.outstandingPrincipal &&
          other.interestRate == this.interestRate &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.notes == this.notes);
}

class LoanMasterCompanion extends UpdateCompanion<LoanMasterData> {
  final Value<int> id;
  final Value<String> holderName;
  final Value<String> bankName;
  final Value<String> accountNumber;
  final Value<String> loanType;
  final Value<double> principalAmount;
  final Value<double> outstandingPrincipal;
  final Value<double> interestRate;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String> status;
  final Value<String?> notes;
  const LoanMasterCompanion({
    this.id = const Value.absent(),
    this.holderName = const Value.absent(),
    this.bankName = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.loanType = const Value.absent(),
    this.principalAmount = const Value.absent(),
    this.outstandingPrincipal = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  });
  LoanMasterCompanion.insert({
    this.id = const Value.absent(),
    required String holderName,
    required String bankName,
    required String accountNumber,
    this.loanType = const Value.absent(),
    required double principalAmount,
    required double outstandingPrincipal,
    required double interestRate,
    required String startDate,
    required String endDate,
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  }) : holderName = Value(holderName),
       bankName = Value(bankName),
       accountNumber = Value(accountNumber),
       principalAmount = Value(principalAmount),
       outstandingPrincipal = Value(outstandingPrincipal),
       interestRate = Value(interestRate),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<LoanMasterData> custom({
    Expression<int>? id,
    Expression<String>? holderName,
    Expression<String>? bankName,
    Expression<String>? accountNumber,
    Expression<String>? loanType,
    Expression<double>? principalAmount,
    Expression<double>? outstandingPrincipal,
    Expression<double>? interestRate,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? status,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (holderName != null) 'holder_name': holderName,
      if (bankName != null) 'bank_name': bankName,
      if (accountNumber != null) 'account_number': accountNumber,
      if (loanType != null) 'loan_type': loanType,
      if (principalAmount != null) 'principal_amount': principalAmount,
      if (outstandingPrincipal != null)
        'outstanding_principal': outstandingPrincipal,
      if (interestRate != null) 'interest_rate': interestRate,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
    });
  }

  LoanMasterCompanion copyWith({
    Value<int>? id,
    Value<String>? holderName,
    Value<String>? bankName,
    Value<String>? accountNumber,
    Value<String>? loanType,
    Value<double>? principalAmount,
    Value<double>? outstandingPrincipal,
    Value<double>? interestRate,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<String>? status,
    Value<String?>? notes,
  }) {
    return LoanMasterCompanion(
      id: id ?? this.id,
      holderName: holderName ?? this.holderName,
      bankName: bankName ?? this.bankName,
      accountNumber: accountNumber ?? this.accountNumber,
      loanType: loanType ?? this.loanType,
      principalAmount: principalAmount ?? this.principalAmount,
      outstandingPrincipal: outstandingPrincipal ?? this.outstandingPrincipal,
      interestRate: interestRate ?? this.interestRate,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (holderName.present) {
      map['holder_name'] = Variable<String>(holderName.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (loanType.present) {
      map['loan_type'] = Variable<String>(loanType.value);
    }
    if (principalAmount.present) {
      map['principal_amount'] = Variable<double>(principalAmount.value);
    }
    if (outstandingPrincipal.present) {
      map['outstanding_principal'] = Variable<double>(
        outstandingPrincipal.value,
      );
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoanMasterCompanion(')
          ..write('id: $id, ')
          ..write('holderName: $holderName, ')
          ..write('bankName: $bankName, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('loanType: $loanType, ')
          ..write('principalAmount: $principalAmount, ')
          ..write('outstandingPrincipal: $outstandingPrincipal, ')
          ..write('interestRate: $interestRate, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $FdLoanLinkTable extends FdLoanLink
    with TableInfo<$FdLoanLinkTable, FdLoanLinkData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FdLoanLinkTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fdIdMeta = const VerificationMeta('fdId');
  @override
  late final GeneratedColumn<int> fdId = GeneratedColumn<int>(
    'fd_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loanIdMeta = const VerificationMeta('loanId');
  @override
  late final GeneratedColumn<int> loanId = GeneratedColumn<int>(
    'loan_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkedAmountMeta = const VerificationMeta(
    'linkedAmount',
  );
  @override
  late final GeneratedColumn<double> linkedAmount = GeneratedColumn<double>(
    'linked_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkTypeMeta = const VerificationMeta(
    'linkType',
  );
  @override
  late final GeneratedColumn<String> linkType = GeneratedColumn<String>(
    'link_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('collateral'),
  );
  static const VerificationMeta _purposeMeta = const VerificationMeta(
    'purpose',
  );
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
    'purpose',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fdId,
    loanId,
    linkedAmount,
    linkType,
    purpose,
    startDate,
    endDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fd_loan_link';
  @override
  VerificationContext validateIntegrity(
    Insertable<FdLoanLinkData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fd_id')) {
      context.handle(
        _fdIdMeta,
        fdId.isAcceptableOrUnknown(data['fd_id']!, _fdIdMeta),
      );
    } else if (isInserting) {
      context.missing(_fdIdMeta);
    }
    if (data.containsKey('loan_id')) {
      context.handle(
        _loanIdMeta,
        loanId.isAcceptableOrUnknown(data['loan_id']!, _loanIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loanIdMeta);
    }
    if (data.containsKey('linked_amount')) {
      context.handle(
        _linkedAmountMeta,
        linkedAmount.isAcceptableOrUnknown(
          data['linked_amount']!,
          _linkedAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_linkedAmountMeta);
    }
    if (data.containsKey('link_type')) {
      context.handle(
        _linkTypeMeta,
        linkType.isAcceptableOrUnknown(data['link_type']!, _linkTypeMeta),
      );
    }
    if (data.containsKey('purpose')) {
      context.handle(
        _purposeMeta,
        purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FdLoanLinkData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FdLoanLinkData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fdId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fd_id'],
      )!,
      loanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}loan_id'],
      )!,
      linkedAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}linked_amount'],
      )!,
      linkType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link_type'],
      )!,
      purpose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $FdLoanLinkTable createAlias(String alias) {
    return $FdLoanLinkTable(attachedDatabase, alias);
  }
}

class FdLoanLinkData extends DataClass implements Insertable<FdLoanLinkData> {
  final int id;
  final int fdId;
  final int loanId;
  final double linkedAmount;
  final String linkType;
  final String? purpose;
  final String startDate;
  final String? endDate;
  final String? notes;
  const FdLoanLinkData({
    required this.id,
    required this.fdId,
    required this.loanId,
    required this.linkedAmount,
    required this.linkType,
    this.purpose,
    required this.startDate,
    this.endDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fd_id'] = Variable<int>(fdId);
    map['loan_id'] = Variable<int>(loanId);
    map['linked_amount'] = Variable<double>(linkedAmount);
    map['link_type'] = Variable<String>(linkType);
    if (!nullToAbsent || purpose != null) {
      map['purpose'] = Variable<String>(purpose);
    }
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(endDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  FdLoanLinkCompanion toCompanion(bool nullToAbsent) {
    return FdLoanLinkCompanion(
      id: Value(id),
      fdId: Value(fdId),
      loanId: Value(loanId),
      linkedAmount: Value(linkedAmount),
      linkType: Value(linkType),
      purpose: purpose == null && nullToAbsent
          ? const Value.absent()
          : Value(purpose),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory FdLoanLinkData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FdLoanLinkData(
      id: serializer.fromJson<int>(json['id']),
      fdId: serializer.fromJson<int>(json['fdId']),
      loanId: serializer.fromJson<int>(json['loanId']),
      linkedAmount: serializer.fromJson<double>(json['linkedAmount']),
      linkType: serializer.fromJson<String>(json['linkType']),
      purpose: serializer.fromJson<String?>(json['purpose']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String?>(json['endDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fdId': serializer.toJson<int>(fdId),
      'loanId': serializer.toJson<int>(loanId),
      'linkedAmount': serializer.toJson<double>(linkedAmount),
      'linkType': serializer.toJson<String>(linkType),
      'purpose': serializer.toJson<String?>(purpose),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String?>(endDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  FdLoanLinkData copyWith({
    int? id,
    int? fdId,
    int? loanId,
    double? linkedAmount,
    String? linkType,
    Value<String?> purpose = const Value.absent(),
    String? startDate,
    Value<String?> endDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => FdLoanLinkData(
    id: id ?? this.id,
    fdId: fdId ?? this.fdId,
    loanId: loanId ?? this.loanId,
    linkedAmount: linkedAmount ?? this.linkedAmount,
    linkType: linkType ?? this.linkType,
    purpose: purpose.present ? purpose.value : this.purpose,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    notes: notes.present ? notes.value : this.notes,
  );
  FdLoanLinkData copyWithCompanion(FdLoanLinkCompanion data) {
    return FdLoanLinkData(
      id: data.id.present ? data.id.value : this.id,
      fdId: data.fdId.present ? data.fdId.value : this.fdId,
      loanId: data.loanId.present ? data.loanId.value : this.loanId,
      linkedAmount: data.linkedAmount.present
          ? data.linkedAmount.value
          : this.linkedAmount,
      linkType: data.linkType.present ? data.linkType.value : this.linkType,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FdLoanLinkData(')
          ..write('id: $id, ')
          ..write('fdId: $fdId, ')
          ..write('loanId: $loanId, ')
          ..write('linkedAmount: $linkedAmount, ')
          ..write('linkType: $linkType, ')
          ..write('purpose: $purpose, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fdId,
    loanId,
    linkedAmount,
    linkType,
    purpose,
    startDate,
    endDate,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FdLoanLinkData &&
          other.id == this.id &&
          other.fdId == this.fdId &&
          other.loanId == this.loanId &&
          other.linkedAmount == this.linkedAmount &&
          other.linkType == this.linkType &&
          other.purpose == this.purpose &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.notes == this.notes);
}

class FdLoanLinkCompanion extends UpdateCompanion<FdLoanLinkData> {
  final Value<int> id;
  final Value<int> fdId;
  final Value<int> loanId;
  final Value<double> linkedAmount;
  final Value<String> linkType;
  final Value<String?> purpose;
  final Value<String> startDate;
  final Value<String?> endDate;
  final Value<String?> notes;
  const FdLoanLinkCompanion({
    this.id = const Value.absent(),
    this.fdId = const Value.absent(),
    this.loanId = const Value.absent(),
    this.linkedAmount = const Value.absent(),
    this.linkType = const Value.absent(),
    this.purpose = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  FdLoanLinkCompanion.insert({
    this.id = const Value.absent(),
    required int fdId,
    required int loanId,
    required double linkedAmount,
    this.linkType = const Value.absent(),
    this.purpose = const Value.absent(),
    required String startDate,
    this.endDate = const Value.absent(),
    this.notes = const Value.absent(),
  }) : fdId = Value(fdId),
       loanId = Value(loanId),
       linkedAmount = Value(linkedAmount),
       startDate = Value(startDate);
  static Insertable<FdLoanLinkData> custom({
    Expression<int>? id,
    Expression<int>? fdId,
    Expression<int>? loanId,
    Expression<double>? linkedAmount,
    Expression<String>? linkType,
    Expression<String>? purpose,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fdId != null) 'fd_id': fdId,
      if (loanId != null) 'loan_id': loanId,
      if (linkedAmount != null) 'linked_amount': linkedAmount,
      if (linkType != null) 'link_type': linkType,
      if (purpose != null) 'purpose': purpose,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (notes != null) 'notes': notes,
    });
  }

  FdLoanLinkCompanion copyWith({
    Value<int>? id,
    Value<int>? fdId,
    Value<int>? loanId,
    Value<double>? linkedAmount,
    Value<String>? linkType,
    Value<String?>? purpose,
    Value<String>? startDate,
    Value<String?>? endDate,
    Value<String?>? notes,
  }) {
    return FdLoanLinkCompanion(
      id: id ?? this.id,
      fdId: fdId ?? this.fdId,
      loanId: loanId ?? this.loanId,
      linkedAmount: linkedAmount ?? this.linkedAmount,
      linkType: linkType ?? this.linkType,
      purpose: purpose ?? this.purpose,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fdId.present) {
      map['fd_id'] = Variable<int>(fdId.value);
    }
    if (loanId.present) {
      map['loan_id'] = Variable<int>(loanId.value);
    }
    if (linkedAmount.present) {
      map['linked_amount'] = Variable<double>(linkedAmount.value);
    }
    if (linkType.present) {
      map['link_type'] = Variable<String>(linkType.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FdLoanLinkCompanion(')
          ..write('id: $id, ')
          ..write('fdId: $fdId, ')
          ..write('loanId: $loanId, ')
          ..write('linkedAmount: $linkedAmount, ')
          ..write('linkType: $linkType, ')
          ..write('purpose: $purpose, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $BondMasterTable extends BondMaster
    with TableInfo<$BondMasterTable, BondMasterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BondMasterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuerNameMeta = const VerificationMeta(
    'issuerName',
  );
  @override
  late final GeneratedColumn<String> issuerName = GeneratedColumn<String>(
    'issuer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentNameMeta = const VerificationMeta(
    'instrumentName',
  );
  @override
  late final GeneratedColumn<String> instrumentName = GeneratedColumn<String>(
    'instrument_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isinMeta = const VerificationMeta('isin');
  @override
  late final GeneratedColumn<String> isin = GeneratedColumn<String>(
    'isin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _principalMeta = const VerificationMeta(
    'principal',
  );
  @override
  late final GeneratedColumn<double> principal = GeneratedColumn<double>(
    'principal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _couponRateMeta = const VerificationMeta(
    'couponRate',
  );
  @override
  late final GeneratedColumn<double> couponRate = GeneratedColumn<double>(
    'coupon_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payoutFrequencyMeta = const VerificationMeta(
    'payoutFrequency',
  );
  @override
  late final GeneratedColumn<String> payoutFrequency = GeneratedColumn<String>(
    'payout_frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('monthly'),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<String> maturityDate = GeneratedColumn<String>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    issuerName,
    instrumentName,
    isin,
    principal,
    couponRate,
    payoutFrequency,
    startDate,
    maturityDate,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bond_master';
  @override
  VerificationContext validateIntegrity(
    Insertable<BondMasterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('issuer_name')) {
      context.handle(
        _issuerNameMeta,
        issuerName.isAcceptableOrUnknown(data['issuer_name']!, _issuerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_issuerNameMeta);
    }
    if (data.containsKey('instrument_name')) {
      context.handle(
        _instrumentNameMeta,
        instrumentName.isAcceptableOrUnknown(
          data['instrument_name']!,
          _instrumentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentNameMeta);
    }
    if (data.containsKey('isin')) {
      context.handle(
        _isinMeta,
        isin.isAcceptableOrUnknown(data['isin']!, _isinMeta),
      );
    }
    if (data.containsKey('principal')) {
      context.handle(
        _principalMeta,
        principal.isAcceptableOrUnknown(data['principal']!, _principalMeta),
      );
    } else if (isInserting) {
      context.missing(_principalMeta);
    }
    if (data.containsKey('coupon_rate')) {
      context.handle(
        _couponRateMeta,
        couponRate.isAcceptableOrUnknown(data['coupon_rate']!, _couponRateMeta),
      );
    } else if (isInserting) {
      context.missing(_couponRateMeta);
    }
    if (data.containsKey('payout_frequency')) {
      context.handle(
        _payoutFrequencyMeta,
        payoutFrequency.isAcceptableOrUnknown(
          data['payout_frequency']!,
          _payoutFrequencyMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BondMasterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BondMasterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      issuerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issuer_name'],
      )!,
      instrumentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_name'],
      )!,
      isin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isin'],
      ),
      principal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}principal'],
      )!,
      couponRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}coupon_rate'],
      )!,
      payoutFrequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payout_frequency'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}maturity_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $BondMasterTable createAlias(String alias) {
    return $BondMasterTable(attachedDatabase, alias);
  }
}

class BondMasterData extends DataClass implements Insertable<BondMasterData> {
  final int id;
  final String ownerName;
  final String issuerName;
  final String instrumentName;
  final String? isin;
  final double principal;
  final double couponRate;
  final String payoutFrequency;
  final String startDate;
  final String maturityDate;
  final String status;
  final String? notes;
  const BondMasterData({
    required this.id,
    required this.ownerName,
    required this.issuerName,
    required this.instrumentName,
    this.isin,
    required this.principal,
    required this.couponRate,
    required this.payoutFrequency,
    required this.startDate,
    required this.maturityDate,
    required this.status,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['issuer_name'] = Variable<String>(issuerName);
    map['instrument_name'] = Variable<String>(instrumentName);
    if (!nullToAbsent || isin != null) {
      map['isin'] = Variable<String>(isin);
    }
    map['principal'] = Variable<double>(principal);
    map['coupon_rate'] = Variable<double>(couponRate);
    map['payout_frequency'] = Variable<String>(payoutFrequency);
    map['start_date'] = Variable<String>(startDate);
    map['maturity_date'] = Variable<String>(maturityDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  BondMasterCompanion toCompanion(bool nullToAbsent) {
    return BondMasterCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      issuerName: Value(issuerName),
      instrumentName: Value(instrumentName),
      isin: isin == null && nullToAbsent ? const Value.absent() : Value(isin),
      principal: Value(principal),
      couponRate: Value(couponRate),
      payoutFrequency: Value(payoutFrequency),
      startDate: Value(startDate),
      maturityDate: Value(maturityDate),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory BondMasterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BondMasterData(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      issuerName: serializer.fromJson<String>(json['issuerName']),
      instrumentName: serializer.fromJson<String>(json['instrumentName']),
      isin: serializer.fromJson<String?>(json['isin']),
      principal: serializer.fromJson<double>(json['principal']),
      couponRate: serializer.fromJson<double>(json['couponRate']),
      payoutFrequency: serializer.fromJson<String>(json['payoutFrequency']),
      startDate: serializer.fromJson<String>(json['startDate']),
      maturityDate: serializer.fromJson<String>(json['maturityDate']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'issuerName': serializer.toJson<String>(issuerName),
      'instrumentName': serializer.toJson<String>(instrumentName),
      'isin': serializer.toJson<String?>(isin),
      'principal': serializer.toJson<double>(principal),
      'couponRate': serializer.toJson<double>(couponRate),
      'payoutFrequency': serializer.toJson<String>(payoutFrequency),
      'startDate': serializer.toJson<String>(startDate),
      'maturityDate': serializer.toJson<String>(maturityDate),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  BondMasterData copyWith({
    int? id,
    String? ownerName,
    String? issuerName,
    String? instrumentName,
    Value<String?> isin = const Value.absent(),
    double? principal,
    double? couponRate,
    String? payoutFrequency,
    String? startDate,
    String? maturityDate,
    String? status,
    Value<String?> notes = const Value.absent(),
  }) => BondMasterData(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    issuerName: issuerName ?? this.issuerName,
    instrumentName: instrumentName ?? this.instrumentName,
    isin: isin.present ? isin.value : this.isin,
    principal: principal ?? this.principal,
    couponRate: couponRate ?? this.couponRate,
    payoutFrequency: payoutFrequency ?? this.payoutFrequency,
    startDate: startDate ?? this.startDate,
    maturityDate: maturityDate ?? this.maturityDate,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
  );
  BondMasterData copyWithCompanion(BondMasterCompanion data) {
    return BondMasterData(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      issuerName: data.issuerName.present
          ? data.issuerName.value
          : this.issuerName,
      instrumentName: data.instrumentName.present
          ? data.instrumentName.value
          : this.instrumentName,
      isin: data.isin.present ? data.isin.value : this.isin,
      principal: data.principal.present ? data.principal.value : this.principal,
      couponRate: data.couponRate.present
          ? data.couponRate.value
          : this.couponRate,
      payoutFrequency: data.payoutFrequency.present
          ? data.payoutFrequency.value
          : this.payoutFrequency,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BondMasterData(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('issuerName: $issuerName, ')
          ..write('instrumentName: $instrumentName, ')
          ..write('isin: $isin, ')
          ..write('principal: $principal, ')
          ..write('couponRate: $couponRate, ')
          ..write('payoutFrequency: $payoutFrequency, ')
          ..write('startDate: $startDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    issuerName,
    instrumentName,
    isin,
    principal,
    couponRate,
    payoutFrequency,
    startDate,
    maturityDate,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BondMasterData &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.issuerName == this.issuerName &&
          other.instrumentName == this.instrumentName &&
          other.isin == this.isin &&
          other.principal == this.principal &&
          other.couponRate == this.couponRate &&
          other.payoutFrequency == this.payoutFrequency &&
          other.startDate == this.startDate &&
          other.maturityDate == this.maturityDate &&
          other.status == this.status &&
          other.notes == this.notes);
}

class BondMasterCompanion extends UpdateCompanion<BondMasterData> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> issuerName;
  final Value<String> instrumentName;
  final Value<String?> isin;
  final Value<double> principal;
  final Value<double> couponRate;
  final Value<String> payoutFrequency;
  final Value<String> startDate;
  final Value<String> maturityDate;
  final Value<String> status;
  final Value<String?> notes;
  const BondMasterCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.issuerName = const Value.absent(),
    this.instrumentName = const Value.absent(),
    this.isin = const Value.absent(),
    this.principal = const Value.absent(),
    this.couponRate = const Value.absent(),
    this.payoutFrequency = const Value.absent(),
    this.startDate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  });
  BondMasterCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String issuerName,
    required String instrumentName,
    this.isin = const Value.absent(),
    required double principal,
    required double couponRate,
    this.payoutFrequency = const Value.absent(),
    required String startDate,
    required String maturityDate,
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       issuerName = Value(issuerName),
       instrumentName = Value(instrumentName),
       principal = Value(principal),
       couponRate = Value(couponRate),
       startDate = Value(startDate),
       maturityDate = Value(maturityDate);
  static Insertable<BondMasterData> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? issuerName,
    Expression<String>? instrumentName,
    Expression<String>? isin,
    Expression<double>? principal,
    Expression<double>? couponRate,
    Expression<String>? payoutFrequency,
    Expression<String>? startDate,
    Expression<String>? maturityDate,
    Expression<String>? status,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (issuerName != null) 'issuer_name': issuerName,
      if (instrumentName != null) 'instrument_name': instrumentName,
      if (isin != null) 'isin': isin,
      if (principal != null) 'principal': principal,
      if (couponRate != null) 'coupon_rate': couponRate,
      if (payoutFrequency != null) 'payout_frequency': payoutFrequency,
      if (startDate != null) 'start_date': startDate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
    });
  }

  BondMasterCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? issuerName,
    Value<String>? instrumentName,
    Value<String?>? isin,
    Value<double>? principal,
    Value<double>? couponRate,
    Value<String>? payoutFrequency,
    Value<String>? startDate,
    Value<String>? maturityDate,
    Value<String>? status,
    Value<String?>? notes,
  }) {
    return BondMasterCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      issuerName: issuerName ?? this.issuerName,
      instrumentName: instrumentName ?? this.instrumentName,
      isin: isin ?? this.isin,
      principal: principal ?? this.principal,
      couponRate: couponRate ?? this.couponRate,
      payoutFrequency: payoutFrequency ?? this.payoutFrequency,
      startDate: startDate ?? this.startDate,
      maturityDate: maturityDate ?? this.maturityDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (issuerName.present) {
      map['issuer_name'] = Variable<String>(issuerName.value);
    }
    if (instrumentName.present) {
      map['instrument_name'] = Variable<String>(instrumentName.value);
    }
    if (isin.present) {
      map['isin'] = Variable<String>(isin.value);
    }
    if (principal.present) {
      map['principal'] = Variable<double>(principal.value);
    }
    if (couponRate.present) {
      map['coupon_rate'] = Variable<double>(couponRate.value);
    }
    if (payoutFrequency.present) {
      map['payout_frequency'] = Variable<String>(payoutFrequency.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<String>(maturityDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BondMasterCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('issuerName: $issuerName, ')
          ..write('instrumentName: $instrumentName, ')
          ..write('isin: $isin, ')
          ..write('principal: $principal, ')
          ..write('couponRate: $couponRate, ')
          ..write('payoutFrequency: $payoutFrequency, ')
          ..write('startDate: $startDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $IncentiveTrackerTable extends IncentiveTracker
    with TableInfo<$IncentiveTrackerTable, IncentiveTrackerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncentiveTrackerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _relatedTypeMeta = const VerificationMeta(
    'relatedType',
  );
  @override
  late final GeneratedColumn<String> relatedType = GeneratedColumn<String>(
    'related_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('FD'),
  );
  static const VerificationMeta _relatedIdMeta = const VerificationMeta(
    'relatedId',
  );
  @override
  late final GeneratedColumn<int> relatedId = GeneratedColumn<int>(
    'related_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedAmountMeta = const VerificationMeta(
    'expectedAmount',
  );
  @override
  late final GeneratedColumn<double> expectedAmount = GeneratedColumn<double>(
    'expected_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedAmountMeta = const VerificationMeta(
    'receivedAmount',
  );
  @override
  late final GeneratedColumn<double> receivedAmount = GeneratedColumn<double>(
    'received_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _expectedDateMeta = const VerificationMeta(
    'expectedDate',
  );
  @override
  late final GeneratedColumn<String> expectedDate = GeneratedColumn<String>(
    'expected_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedDateMeta = const VerificationMeta(
    'receivedDate',
  );
  @override
  late final GeneratedColumn<String> receivedDate = GeneratedColumn<String>(
    'received_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    relatedType,
    relatedId,
    bankName,
    expectedAmount,
    receivedAmount,
    expectedDate,
    receivedDate,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'incentive_tracker';
  @override
  VerificationContext validateIntegrity(
    Insertable<IncentiveTrackerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('related_type')) {
      context.handle(
        _relatedTypeMeta,
        relatedType.isAcceptableOrUnknown(
          data['related_type']!,
          _relatedTypeMeta,
        ),
      );
    }
    if (data.containsKey('related_id')) {
      context.handle(
        _relatedIdMeta,
        relatedId.isAcceptableOrUnknown(data['related_id']!, _relatedIdMeta),
      );
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bankNameMeta);
    }
    if (data.containsKey('expected_amount')) {
      context.handle(
        _expectedAmountMeta,
        expectedAmount.isAcceptableOrUnknown(
          data['expected_amount']!,
          _expectedAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedAmountMeta);
    }
    if (data.containsKey('received_amount')) {
      context.handle(
        _receivedAmountMeta,
        receivedAmount.isAcceptableOrUnknown(
          data['received_amount']!,
          _receivedAmountMeta,
        ),
      );
    }
    if (data.containsKey('expected_date')) {
      context.handle(
        _expectedDateMeta,
        expectedDate.isAcceptableOrUnknown(
          data['expected_date']!,
          _expectedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedDateMeta);
    }
    if (data.containsKey('received_date')) {
      context.handle(
        _receivedDateMeta,
        receivedDate.isAcceptableOrUnknown(
          data['received_date']!,
          _receivedDateMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncentiveTrackerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncentiveTrackerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      relatedType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_type'],
      )!,
      relatedId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}related_id'],
      ),
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      expectedAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expected_amount'],
      )!,
      receivedAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}received_amount'],
      )!,
      expectedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expected_date'],
      )!,
      receivedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}received_date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $IncentiveTrackerTable createAlias(String alias) {
    return $IncentiveTrackerTable(attachedDatabase, alias);
  }
}

class IncentiveTrackerData extends DataClass
    implements Insertable<IncentiveTrackerData> {
  final int id;
  final String relatedType;
  final int? relatedId;
  final String bankName;
  final double expectedAmount;
  final double receivedAmount;
  final String expectedDate;
  final String? receivedDate;
  final String status;
  final String? notes;
  const IncentiveTrackerData({
    required this.id,
    required this.relatedType,
    this.relatedId,
    required this.bankName,
    required this.expectedAmount,
    required this.receivedAmount,
    required this.expectedDate,
    this.receivedDate,
    required this.status,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['related_type'] = Variable<String>(relatedType);
    if (!nullToAbsent || relatedId != null) {
      map['related_id'] = Variable<int>(relatedId);
    }
    map['bank_name'] = Variable<String>(bankName);
    map['expected_amount'] = Variable<double>(expectedAmount);
    map['received_amount'] = Variable<double>(receivedAmount);
    map['expected_date'] = Variable<String>(expectedDate);
    if (!nullToAbsent || receivedDate != null) {
      map['received_date'] = Variable<String>(receivedDate);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  IncentiveTrackerCompanion toCompanion(bool nullToAbsent) {
    return IncentiveTrackerCompanion(
      id: Value(id),
      relatedType: Value(relatedType),
      relatedId: relatedId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedId),
      bankName: Value(bankName),
      expectedAmount: Value(expectedAmount),
      receivedAmount: Value(receivedAmount),
      expectedDate: Value(expectedDate),
      receivedDate: receivedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(receivedDate),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory IncentiveTrackerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncentiveTrackerData(
      id: serializer.fromJson<int>(json['id']),
      relatedType: serializer.fromJson<String>(json['relatedType']),
      relatedId: serializer.fromJson<int?>(json['relatedId']),
      bankName: serializer.fromJson<String>(json['bankName']),
      expectedAmount: serializer.fromJson<double>(json['expectedAmount']),
      receivedAmount: serializer.fromJson<double>(json['receivedAmount']),
      expectedDate: serializer.fromJson<String>(json['expectedDate']),
      receivedDate: serializer.fromJson<String?>(json['receivedDate']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'relatedType': serializer.toJson<String>(relatedType),
      'relatedId': serializer.toJson<int?>(relatedId),
      'bankName': serializer.toJson<String>(bankName),
      'expectedAmount': serializer.toJson<double>(expectedAmount),
      'receivedAmount': serializer.toJson<double>(receivedAmount),
      'expectedDate': serializer.toJson<String>(expectedDate),
      'receivedDate': serializer.toJson<String?>(receivedDate),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  IncentiveTrackerData copyWith({
    int? id,
    String? relatedType,
    Value<int?> relatedId = const Value.absent(),
    String? bankName,
    double? expectedAmount,
    double? receivedAmount,
    String? expectedDate,
    Value<String?> receivedDate = const Value.absent(),
    String? status,
    Value<String?> notes = const Value.absent(),
  }) => IncentiveTrackerData(
    id: id ?? this.id,
    relatedType: relatedType ?? this.relatedType,
    relatedId: relatedId.present ? relatedId.value : this.relatedId,
    bankName: bankName ?? this.bankName,
    expectedAmount: expectedAmount ?? this.expectedAmount,
    receivedAmount: receivedAmount ?? this.receivedAmount,
    expectedDate: expectedDate ?? this.expectedDate,
    receivedDate: receivedDate.present ? receivedDate.value : this.receivedDate,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
  );
  IncentiveTrackerData copyWithCompanion(IncentiveTrackerCompanion data) {
    return IncentiveTrackerData(
      id: data.id.present ? data.id.value : this.id,
      relatedType: data.relatedType.present
          ? data.relatedType.value
          : this.relatedType,
      relatedId: data.relatedId.present ? data.relatedId.value : this.relatedId,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      expectedAmount: data.expectedAmount.present
          ? data.expectedAmount.value
          : this.expectedAmount,
      receivedAmount: data.receivedAmount.present
          ? data.receivedAmount.value
          : this.receivedAmount,
      expectedDate: data.expectedDate.present
          ? data.expectedDate.value
          : this.expectedDate,
      receivedDate: data.receivedDate.present
          ? data.receivedDate.value
          : this.receivedDate,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncentiveTrackerData(')
          ..write('id: $id, ')
          ..write('relatedType: $relatedType, ')
          ..write('relatedId: $relatedId, ')
          ..write('bankName: $bankName, ')
          ..write('expectedAmount: $expectedAmount, ')
          ..write('receivedAmount: $receivedAmount, ')
          ..write('expectedDate: $expectedDate, ')
          ..write('receivedDate: $receivedDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    relatedType,
    relatedId,
    bankName,
    expectedAmount,
    receivedAmount,
    expectedDate,
    receivedDate,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncentiveTrackerData &&
          other.id == this.id &&
          other.relatedType == this.relatedType &&
          other.relatedId == this.relatedId &&
          other.bankName == this.bankName &&
          other.expectedAmount == this.expectedAmount &&
          other.receivedAmount == this.receivedAmount &&
          other.expectedDate == this.expectedDate &&
          other.receivedDate == this.receivedDate &&
          other.status == this.status &&
          other.notes == this.notes);
}

class IncentiveTrackerCompanion extends UpdateCompanion<IncentiveTrackerData> {
  final Value<int> id;
  final Value<String> relatedType;
  final Value<int?> relatedId;
  final Value<String> bankName;
  final Value<double> expectedAmount;
  final Value<double> receivedAmount;
  final Value<String> expectedDate;
  final Value<String?> receivedDate;
  final Value<String> status;
  final Value<String?> notes;
  const IncentiveTrackerCompanion({
    this.id = const Value.absent(),
    this.relatedType = const Value.absent(),
    this.relatedId = const Value.absent(),
    this.bankName = const Value.absent(),
    this.expectedAmount = const Value.absent(),
    this.receivedAmount = const Value.absent(),
    this.expectedDate = const Value.absent(),
    this.receivedDate = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  });
  IncentiveTrackerCompanion.insert({
    this.id = const Value.absent(),
    this.relatedType = const Value.absent(),
    this.relatedId = const Value.absent(),
    required String bankName,
    required double expectedAmount,
    this.receivedAmount = const Value.absent(),
    required String expectedDate,
    this.receivedDate = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  }) : bankName = Value(bankName),
       expectedAmount = Value(expectedAmount),
       expectedDate = Value(expectedDate);
  static Insertable<IncentiveTrackerData> custom({
    Expression<int>? id,
    Expression<String>? relatedType,
    Expression<int>? relatedId,
    Expression<String>? bankName,
    Expression<double>? expectedAmount,
    Expression<double>? receivedAmount,
    Expression<String>? expectedDate,
    Expression<String>? receivedDate,
    Expression<String>? status,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (relatedType != null) 'related_type': relatedType,
      if (relatedId != null) 'related_id': relatedId,
      if (bankName != null) 'bank_name': bankName,
      if (expectedAmount != null) 'expected_amount': expectedAmount,
      if (receivedAmount != null) 'received_amount': receivedAmount,
      if (expectedDate != null) 'expected_date': expectedDate,
      if (receivedDate != null) 'received_date': receivedDate,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
    });
  }

  IncentiveTrackerCompanion copyWith({
    Value<int>? id,
    Value<String>? relatedType,
    Value<int?>? relatedId,
    Value<String>? bankName,
    Value<double>? expectedAmount,
    Value<double>? receivedAmount,
    Value<String>? expectedDate,
    Value<String?>? receivedDate,
    Value<String>? status,
    Value<String?>? notes,
  }) {
    return IncentiveTrackerCompanion(
      id: id ?? this.id,
      relatedType: relatedType ?? this.relatedType,
      relatedId: relatedId ?? this.relatedId,
      bankName: bankName ?? this.bankName,
      expectedAmount: expectedAmount ?? this.expectedAmount,
      receivedAmount: receivedAmount ?? this.receivedAmount,
      expectedDate: expectedDate ?? this.expectedDate,
      receivedDate: receivedDate ?? this.receivedDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (relatedType.present) {
      map['related_type'] = Variable<String>(relatedType.value);
    }
    if (relatedId.present) {
      map['related_id'] = Variable<int>(relatedId.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (expectedAmount.present) {
      map['expected_amount'] = Variable<double>(expectedAmount.value);
    }
    if (receivedAmount.present) {
      map['received_amount'] = Variable<double>(receivedAmount.value);
    }
    if (expectedDate.present) {
      map['expected_date'] = Variable<String>(expectedDate.value);
    }
    if (receivedDate.present) {
      map['received_date'] = Variable<String>(receivedDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncentiveTrackerCompanion(')
          ..write('id: $id, ')
          ..write('relatedType: $relatedType, ')
          ..write('relatedId: $relatedId, ')
          ..write('bankName: $bankName, ')
          ..write('expectedAmount: $expectedAmount, ')
          ..write('receivedAmount: $receivedAmount, ')
          ..write('expectedDate: $expectedDate, ')
          ..write('receivedDate: $receivedDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $InsuranceTrackerTable extends InsuranceTracker
    with TableInfo<$InsuranceTrackerTable, InsuranceTrackerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InsuranceTrackerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _insurerMeta = const VerificationMeta(
    'insurer',
  );
  @override
  late final GeneratedColumn<String> insurer = GeneratedColumn<String>(
    'insurer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _policyTypeMeta = const VerificationMeta(
    'policyType',
  );
  @override
  late final GeneratedColumn<String> policyType = GeneratedColumn<String>(
    'policy_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _policyNumberMeta = const VerificationMeta(
    'policyNumber',
  );
  @override
  late final GeneratedColumn<String> policyNumber = GeneratedColumn<String>(
    'policy_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _premiumAmountMeta = const VerificationMeta(
    'premiumAmount',
  );
  @override
  late final GeneratedColumn<double> premiumAmount = GeneratedColumn<double>(
    'premium_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _coverageAmountMeta = const VerificationMeta(
    'coverageAmount',
  );
  @override
  late final GeneratedColumn<double> coverageAmount = GeneratedColumn<double>(
    'coverage_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    insurer,
    policyType,
    policyNumber,
    premiumAmount,
    coverageAmount,
    dueDate,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'insurance_tracker';
  @override
  VerificationContext validateIntegrity(
    Insertable<InsuranceTrackerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('insurer')) {
      context.handle(
        _insurerMeta,
        insurer.isAcceptableOrUnknown(data['insurer']!, _insurerMeta),
      );
    } else if (isInserting) {
      context.missing(_insurerMeta);
    }
    if (data.containsKey('policy_type')) {
      context.handle(
        _policyTypeMeta,
        policyType.isAcceptableOrUnknown(data['policy_type']!, _policyTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_policyTypeMeta);
    }
    if (data.containsKey('policy_number')) {
      context.handle(
        _policyNumberMeta,
        policyNumber.isAcceptableOrUnknown(
          data['policy_number']!,
          _policyNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_policyNumberMeta);
    }
    if (data.containsKey('premium_amount')) {
      context.handle(
        _premiumAmountMeta,
        premiumAmount.isAcceptableOrUnknown(
          data['premium_amount']!,
          _premiumAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_premiumAmountMeta);
    }
    if (data.containsKey('coverage_amount')) {
      context.handle(
        _coverageAmountMeta,
        coverageAmount.isAcceptableOrUnknown(
          data['coverage_amount']!,
          _coverageAmountMeta,
        ),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InsuranceTrackerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InsuranceTrackerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      insurer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insurer'],
      )!,
      policyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}policy_type'],
      )!,
      policyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}policy_number'],
      )!,
      premiumAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}premium_amount'],
      )!,
      coverageAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}coverage_amount'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $InsuranceTrackerTable createAlias(String alias) {
    return $InsuranceTrackerTable(attachedDatabase, alias);
  }
}

class InsuranceTrackerData extends DataClass
    implements Insertable<InsuranceTrackerData> {
  final int id;
  final String ownerName;
  final String insurer;
  final String policyType;
  final String policyNumber;
  final double premiumAmount;
  final double coverageAmount;
  final String dueDate;
  final String status;
  final String? notes;
  const InsuranceTrackerData({
    required this.id,
    required this.ownerName,
    required this.insurer,
    required this.policyType,
    required this.policyNumber,
    required this.premiumAmount,
    required this.coverageAmount,
    required this.dueDate,
    required this.status,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['insurer'] = Variable<String>(insurer);
    map['policy_type'] = Variable<String>(policyType);
    map['policy_number'] = Variable<String>(policyNumber);
    map['premium_amount'] = Variable<double>(premiumAmount);
    map['coverage_amount'] = Variable<double>(coverageAmount);
    map['due_date'] = Variable<String>(dueDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  InsuranceTrackerCompanion toCompanion(bool nullToAbsent) {
    return InsuranceTrackerCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      insurer: Value(insurer),
      policyType: Value(policyType),
      policyNumber: Value(policyNumber),
      premiumAmount: Value(premiumAmount),
      coverageAmount: Value(coverageAmount),
      dueDate: Value(dueDate),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory InsuranceTrackerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InsuranceTrackerData(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      insurer: serializer.fromJson<String>(json['insurer']),
      policyType: serializer.fromJson<String>(json['policyType']),
      policyNumber: serializer.fromJson<String>(json['policyNumber']),
      premiumAmount: serializer.fromJson<double>(json['premiumAmount']),
      coverageAmount: serializer.fromJson<double>(json['coverageAmount']),
      dueDate: serializer.fromJson<String>(json['dueDate']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'insurer': serializer.toJson<String>(insurer),
      'policyType': serializer.toJson<String>(policyType),
      'policyNumber': serializer.toJson<String>(policyNumber),
      'premiumAmount': serializer.toJson<double>(premiumAmount),
      'coverageAmount': serializer.toJson<double>(coverageAmount),
      'dueDate': serializer.toJson<String>(dueDate),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  InsuranceTrackerData copyWith({
    int? id,
    String? ownerName,
    String? insurer,
    String? policyType,
    String? policyNumber,
    double? premiumAmount,
    double? coverageAmount,
    String? dueDate,
    String? status,
    Value<String?> notes = const Value.absent(),
  }) => InsuranceTrackerData(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    insurer: insurer ?? this.insurer,
    policyType: policyType ?? this.policyType,
    policyNumber: policyNumber ?? this.policyNumber,
    premiumAmount: premiumAmount ?? this.premiumAmount,
    coverageAmount: coverageAmount ?? this.coverageAmount,
    dueDate: dueDate ?? this.dueDate,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
  );
  InsuranceTrackerData copyWithCompanion(InsuranceTrackerCompanion data) {
    return InsuranceTrackerData(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      insurer: data.insurer.present ? data.insurer.value : this.insurer,
      policyType: data.policyType.present
          ? data.policyType.value
          : this.policyType,
      policyNumber: data.policyNumber.present
          ? data.policyNumber.value
          : this.policyNumber,
      premiumAmount: data.premiumAmount.present
          ? data.premiumAmount.value
          : this.premiumAmount,
      coverageAmount: data.coverageAmount.present
          ? data.coverageAmount.value
          : this.coverageAmount,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InsuranceTrackerData(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('insurer: $insurer, ')
          ..write('policyType: $policyType, ')
          ..write('policyNumber: $policyNumber, ')
          ..write('premiumAmount: $premiumAmount, ')
          ..write('coverageAmount: $coverageAmount, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    insurer,
    policyType,
    policyNumber,
    premiumAmount,
    coverageAmount,
    dueDate,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InsuranceTrackerData &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.insurer == this.insurer &&
          other.policyType == this.policyType &&
          other.policyNumber == this.policyNumber &&
          other.premiumAmount == this.premiumAmount &&
          other.coverageAmount == this.coverageAmount &&
          other.dueDate == this.dueDate &&
          other.status == this.status &&
          other.notes == this.notes);
}

class InsuranceTrackerCompanion extends UpdateCompanion<InsuranceTrackerData> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> insurer;
  final Value<String> policyType;
  final Value<String> policyNumber;
  final Value<double> premiumAmount;
  final Value<double> coverageAmount;
  final Value<String> dueDate;
  final Value<String> status;
  final Value<String?> notes;
  const InsuranceTrackerCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.insurer = const Value.absent(),
    this.policyType = const Value.absent(),
    this.policyNumber = const Value.absent(),
    this.premiumAmount = const Value.absent(),
    this.coverageAmount = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  });
  InsuranceTrackerCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String insurer,
    required String policyType,
    required String policyNumber,
    required double premiumAmount,
    this.coverageAmount = const Value.absent(),
    required String dueDate,
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       insurer = Value(insurer),
       policyType = Value(policyType),
       policyNumber = Value(policyNumber),
       premiumAmount = Value(premiumAmount),
       dueDate = Value(dueDate);
  static Insertable<InsuranceTrackerData> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? insurer,
    Expression<String>? policyType,
    Expression<String>? policyNumber,
    Expression<double>? premiumAmount,
    Expression<double>? coverageAmount,
    Expression<String>? dueDate,
    Expression<String>? status,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (insurer != null) 'insurer': insurer,
      if (policyType != null) 'policy_type': policyType,
      if (policyNumber != null) 'policy_number': policyNumber,
      if (premiumAmount != null) 'premium_amount': premiumAmount,
      if (coverageAmount != null) 'coverage_amount': coverageAmount,
      if (dueDate != null) 'due_date': dueDate,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
    });
  }

  InsuranceTrackerCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? insurer,
    Value<String>? policyType,
    Value<String>? policyNumber,
    Value<double>? premiumAmount,
    Value<double>? coverageAmount,
    Value<String>? dueDate,
    Value<String>? status,
    Value<String?>? notes,
  }) {
    return InsuranceTrackerCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      insurer: insurer ?? this.insurer,
      policyType: policyType ?? this.policyType,
      policyNumber: policyNumber ?? this.policyNumber,
      premiumAmount: premiumAmount ?? this.premiumAmount,
      coverageAmount: coverageAmount ?? this.coverageAmount,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (insurer.present) {
      map['insurer'] = Variable<String>(insurer.value);
    }
    if (policyType.present) {
      map['policy_type'] = Variable<String>(policyType.value);
    }
    if (policyNumber.present) {
      map['policy_number'] = Variable<String>(policyNumber.value);
    }
    if (premiumAmount.present) {
      map['premium_amount'] = Variable<double>(premiumAmount.value);
    }
    if (coverageAmount.present) {
      map['coverage_amount'] = Variable<double>(coverageAmount.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InsuranceTrackerCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('insurer: $insurer, ')
          ..write('policyType: $policyType, ')
          ..write('policyNumber: $policyNumber, ')
          ..write('premiumAmount: $premiumAmount, ')
          ..write('coverageAmount: $coverageAmount, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $PhysicalAssetsTable extends PhysicalAssets
    with TableInfo<$PhysicalAssetsTable, PhysicalAsset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhysicalAssetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetTypeMeta = const VerificationMeta(
    'assetType',
  );
  @override
  late final GeneratedColumn<String> assetType = GeneratedColumn<String>(
    'asset_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _purchaseRateMeta = const VerificationMeta(
    'purchaseRate',
  );
  @override
  late final GeneratedColumn<double> purchaseRate = GeneratedColumn<double>(
    'purchase_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    assetType,
    quantity,
    purchaseRate,
    currentValue,
    purchaseDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'physical_assets';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhysicalAsset> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('asset_type')) {
      context.handle(
        _assetTypeMeta,
        assetType.isAcceptableOrUnknown(data['asset_type']!, _assetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_assetTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('purchase_rate')) {
      context.handle(
        _purchaseRateMeta,
        purchaseRate.isAcceptableOrUnknown(
          data['purchase_rate']!,
          _purchaseRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseRateMeta);
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentValueMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhysicalAsset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhysicalAsset(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      assetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      purchaseRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_rate'],
      )!,
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PhysicalAssetsTable createAlias(String alias) {
    return $PhysicalAssetsTable(attachedDatabase, alias);
  }
}

class PhysicalAsset extends DataClass implements Insertable<PhysicalAsset> {
  final int id;
  final String ownerName;
  final String assetType;
  final double quantity;
  final double purchaseRate;
  final double currentValue;
  final String purchaseDate;
  final String? notes;
  const PhysicalAsset({
    required this.id,
    required this.ownerName,
    required this.assetType,
    required this.quantity,
    required this.purchaseRate,
    required this.currentValue,
    required this.purchaseDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['asset_type'] = Variable<String>(assetType);
    map['quantity'] = Variable<double>(quantity);
    map['purchase_rate'] = Variable<double>(purchaseRate);
    map['current_value'] = Variable<double>(currentValue);
    map['purchase_date'] = Variable<String>(purchaseDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PhysicalAssetsCompanion toCompanion(bool nullToAbsent) {
    return PhysicalAssetsCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      assetType: Value(assetType),
      quantity: Value(quantity),
      purchaseRate: Value(purchaseRate),
      currentValue: Value(currentValue),
      purchaseDate: Value(purchaseDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PhysicalAsset.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhysicalAsset(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      assetType: serializer.fromJson<String>(json['assetType']),
      quantity: serializer.fromJson<double>(json['quantity']),
      purchaseRate: serializer.fromJson<double>(json['purchaseRate']),
      currentValue: serializer.fromJson<double>(json['currentValue']),
      purchaseDate: serializer.fromJson<String>(json['purchaseDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'assetType': serializer.toJson<String>(assetType),
      'quantity': serializer.toJson<double>(quantity),
      'purchaseRate': serializer.toJson<double>(purchaseRate),
      'currentValue': serializer.toJson<double>(currentValue),
      'purchaseDate': serializer.toJson<String>(purchaseDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PhysicalAsset copyWith({
    int? id,
    String? ownerName,
    String? assetType,
    double? quantity,
    double? purchaseRate,
    double? currentValue,
    String? purchaseDate,
    Value<String?> notes = const Value.absent(),
  }) => PhysicalAsset(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    assetType: assetType ?? this.assetType,
    quantity: quantity ?? this.quantity,
    purchaseRate: purchaseRate ?? this.purchaseRate,
    currentValue: currentValue ?? this.currentValue,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    notes: notes.present ? notes.value : this.notes,
  );
  PhysicalAsset copyWithCompanion(PhysicalAssetsCompanion data) {
    return PhysicalAsset(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      assetType: data.assetType.present ? data.assetType.value : this.assetType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      purchaseRate: data.purchaseRate.present
          ? data.purchaseRate.value
          : this.purchaseRate,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhysicalAsset(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('assetType: $assetType, ')
          ..write('quantity: $quantity, ')
          ..write('purchaseRate: $purchaseRate, ')
          ..write('currentValue: $currentValue, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    assetType,
    quantity,
    purchaseRate,
    currentValue,
    purchaseDate,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhysicalAsset &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.assetType == this.assetType &&
          other.quantity == this.quantity &&
          other.purchaseRate == this.purchaseRate &&
          other.currentValue == this.currentValue &&
          other.purchaseDate == this.purchaseDate &&
          other.notes == this.notes);
}

class PhysicalAssetsCompanion extends UpdateCompanion<PhysicalAsset> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> assetType;
  final Value<double> quantity;
  final Value<double> purchaseRate;
  final Value<double> currentValue;
  final Value<String> purchaseDate;
  final Value<String?> notes;
  const PhysicalAssetsCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.assetType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.purchaseRate = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PhysicalAssetsCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String assetType,
    this.quantity = const Value.absent(),
    required double purchaseRate,
    required double currentValue,
    required String purchaseDate,
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       assetType = Value(assetType),
       purchaseRate = Value(purchaseRate),
       currentValue = Value(currentValue),
       purchaseDate = Value(purchaseDate);
  static Insertable<PhysicalAsset> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? assetType,
    Expression<double>? quantity,
    Expression<double>? purchaseRate,
    Expression<double>? currentValue,
    Expression<String>? purchaseDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (assetType != null) 'asset_type': assetType,
      if (quantity != null) 'quantity': quantity,
      if (purchaseRate != null) 'purchase_rate': purchaseRate,
      if (currentValue != null) 'current_value': currentValue,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (notes != null) 'notes': notes,
    });
  }

  PhysicalAssetsCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? assetType,
    Value<double>? quantity,
    Value<double>? purchaseRate,
    Value<double>? currentValue,
    Value<String>? purchaseDate,
    Value<String?>? notes,
  }) {
    return PhysicalAssetsCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      assetType: assetType ?? this.assetType,
      quantity: quantity ?? this.quantity,
      purchaseRate: purchaseRate ?? this.purchaseRate,
      currentValue: currentValue ?? this.currentValue,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (assetType.present) {
      map['asset_type'] = Variable<String>(assetType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (purchaseRate.present) {
      map['purchase_rate'] = Variable<double>(purchaseRate.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhysicalAssetsCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('assetType: $assetType, ')
          ..write('quantity: $quantity, ')
          ..write('purchaseRate: $purchaseRate, ')
          ..write('currentValue: $currentValue, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $EpfAccountTable extends EpfAccount
    with TableInfo<$EpfAccountTable, EpfAccountData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpfAccountTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uanMeta = const VerificationMeta('uan');
  @override
  late final GeneratedColumn<String> uan = GeneratedColumn<String>(
    'uan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asOfDateMeta = const VerificationMeta(
    'asOfDate',
  );
  @override
  late final GeneratedColumn<String> asOfDate = GeneratedColumn<String>(
    'as_of_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    uan,
    balance,
    asOfDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'epf_account';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpfAccountData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('uan')) {
      context.handle(
        _uanMeta,
        uan.isAcceptableOrUnknown(data['uan']!, _uanMeta),
      );
    } else if (isInserting) {
      context.missing(_uanMeta);
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    } else if (isInserting) {
      context.missing(_balanceMeta);
    }
    if (data.containsKey('as_of_date')) {
      context.handle(
        _asOfDateMeta,
        asOfDate.isAcceptableOrUnknown(data['as_of_date']!, _asOfDateMeta),
      );
    } else if (isInserting) {
      context.missing(_asOfDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EpfAccountData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpfAccountData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      uan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uan'],
      )!,
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      )!,
      asOfDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}as_of_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $EpfAccountTable createAlias(String alias) {
    return $EpfAccountTable(attachedDatabase, alias);
  }
}

class EpfAccountData extends DataClass implements Insertable<EpfAccountData> {
  final int id;
  final String ownerName;
  final String uan;
  final double balance;
  final String asOfDate;
  final String? notes;
  const EpfAccountData({
    required this.id,
    required this.ownerName,
    required this.uan,
    required this.balance,
    required this.asOfDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['uan'] = Variable<String>(uan);
    map['balance'] = Variable<double>(balance);
    map['as_of_date'] = Variable<String>(asOfDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  EpfAccountCompanion toCompanion(bool nullToAbsent) {
    return EpfAccountCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      uan: Value(uan),
      balance: Value(balance),
      asOfDate: Value(asOfDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory EpfAccountData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpfAccountData(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      uan: serializer.fromJson<String>(json['uan']),
      balance: serializer.fromJson<double>(json['balance']),
      asOfDate: serializer.fromJson<String>(json['asOfDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'uan': serializer.toJson<String>(uan),
      'balance': serializer.toJson<double>(balance),
      'asOfDate': serializer.toJson<String>(asOfDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  EpfAccountData copyWith({
    int? id,
    String? ownerName,
    String? uan,
    double? balance,
    String? asOfDate,
    Value<String?> notes = const Value.absent(),
  }) => EpfAccountData(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    uan: uan ?? this.uan,
    balance: balance ?? this.balance,
    asOfDate: asOfDate ?? this.asOfDate,
    notes: notes.present ? notes.value : this.notes,
  );
  EpfAccountData copyWithCompanion(EpfAccountCompanion data) {
    return EpfAccountData(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      uan: data.uan.present ? data.uan.value : this.uan,
      balance: data.balance.present ? data.balance.value : this.balance,
      asOfDate: data.asOfDate.present ? data.asOfDate.value : this.asOfDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpfAccountData(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('uan: $uan, ')
          ..write('balance: $balance, ')
          ..write('asOfDate: $asOfDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ownerName, uan, balance, asOfDate, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpfAccountData &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.uan == this.uan &&
          other.balance == this.balance &&
          other.asOfDate == this.asOfDate &&
          other.notes == this.notes);
}

class EpfAccountCompanion extends UpdateCompanion<EpfAccountData> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> uan;
  final Value<double> balance;
  final Value<String> asOfDate;
  final Value<String?> notes;
  const EpfAccountCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.uan = const Value.absent(),
    this.balance = const Value.absent(),
    this.asOfDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  EpfAccountCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String uan,
    required double balance,
    required String asOfDate,
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       uan = Value(uan),
       balance = Value(balance),
       asOfDate = Value(asOfDate);
  static Insertable<EpfAccountData> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? uan,
    Expression<double>? balance,
    Expression<String>? asOfDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (uan != null) 'uan': uan,
      if (balance != null) 'balance': balance,
      if (asOfDate != null) 'as_of_date': asOfDate,
      if (notes != null) 'notes': notes,
    });
  }

  EpfAccountCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? uan,
    Value<double>? balance,
    Value<String>? asOfDate,
    Value<String?>? notes,
  }) {
    return EpfAccountCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      uan: uan ?? this.uan,
      balance: balance ?? this.balance,
      asOfDate: asOfDate ?? this.asOfDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (uan.present) {
      map['uan'] = Variable<String>(uan.value);
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (asOfDate.present) {
      map['as_of_date'] = Variable<String>(asOfDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpfAccountCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('uan: $uan, ')
          ..write('balance: $balance, ')
          ..write('asOfDate: $asOfDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $PpfAccountTable extends PpfAccount
    with TableInfo<$PpfAccountTable, PpfAccountData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PpfAccountTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asOfDateMeta = const VerificationMeta(
    'asOfDate',
  );
  @override
  late final GeneratedColumn<String> asOfDate = GeneratedColumn<String>(
    'as_of_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<String> maturityDate = GeneratedColumn<String>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    accountNumber,
    balance,
    asOfDate,
    maturityDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ppf_account';
  @override
  VerificationContext validateIntegrity(
    Insertable<PpfAccountData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNumberMeta);
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    } else if (isInserting) {
      context.missing(_balanceMeta);
    }
    if (data.containsKey('as_of_date')) {
      context.handle(
        _asOfDateMeta,
        asOfDate.isAcceptableOrUnknown(data['as_of_date']!, _asOfDateMeta),
      );
    } else if (isInserting) {
      context.missing(_asOfDateMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PpfAccountData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PpfAccountData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      )!,
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      )!,
      asOfDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}as_of_date'],
      )!,
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}maturity_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PpfAccountTable createAlias(String alias) {
    return $PpfAccountTable(attachedDatabase, alias);
  }
}

class PpfAccountData extends DataClass implements Insertable<PpfAccountData> {
  final int id;
  final String ownerName;
  final String accountNumber;
  final double balance;
  final String asOfDate;
  final String maturityDate;
  final String? notes;
  const PpfAccountData({
    required this.id,
    required this.ownerName,
    required this.accountNumber,
    required this.balance,
    required this.asOfDate,
    required this.maturityDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['account_number'] = Variable<String>(accountNumber);
    map['balance'] = Variable<double>(balance);
    map['as_of_date'] = Variable<String>(asOfDate);
    map['maturity_date'] = Variable<String>(maturityDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PpfAccountCompanion toCompanion(bool nullToAbsent) {
    return PpfAccountCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      accountNumber: Value(accountNumber),
      balance: Value(balance),
      asOfDate: Value(asOfDate),
      maturityDate: Value(maturityDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PpfAccountData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PpfAccountData(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      accountNumber: serializer.fromJson<String>(json['accountNumber']),
      balance: serializer.fromJson<double>(json['balance']),
      asOfDate: serializer.fromJson<String>(json['asOfDate']),
      maturityDate: serializer.fromJson<String>(json['maturityDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'accountNumber': serializer.toJson<String>(accountNumber),
      'balance': serializer.toJson<double>(balance),
      'asOfDate': serializer.toJson<String>(asOfDate),
      'maturityDate': serializer.toJson<String>(maturityDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PpfAccountData copyWith({
    int? id,
    String? ownerName,
    String? accountNumber,
    double? balance,
    String? asOfDate,
    String? maturityDate,
    Value<String?> notes = const Value.absent(),
  }) => PpfAccountData(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    accountNumber: accountNumber ?? this.accountNumber,
    balance: balance ?? this.balance,
    asOfDate: asOfDate ?? this.asOfDate,
    maturityDate: maturityDate ?? this.maturityDate,
    notes: notes.present ? notes.value : this.notes,
  );
  PpfAccountData copyWithCompanion(PpfAccountCompanion data) {
    return PpfAccountData(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      balance: data.balance.present ? data.balance.value : this.balance,
      asOfDate: data.asOfDate.present ? data.asOfDate.value : this.asOfDate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PpfAccountData(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('balance: $balance, ')
          ..write('asOfDate: $asOfDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    accountNumber,
    balance,
    asOfDate,
    maturityDate,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PpfAccountData &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.accountNumber == this.accountNumber &&
          other.balance == this.balance &&
          other.asOfDate == this.asOfDate &&
          other.maturityDate == this.maturityDate &&
          other.notes == this.notes);
}

class PpfAccountCompanion extends UpdateCompanion<PpfAccountData> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> accountNumber;
  final Value<double> balance;
  final Value<String> asOfDate;
  final Value<String> maturityDate;
  final Value<String?> notes;
  const PpfAccountCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.balance = const Value.absent(),
    this.asOfDate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PpfAccountCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String accountNumber,
    required double balance,
    required String asOfDate,
    required String maturityDate,
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       accountNumber = Value(accountNumber),
       balance = Value(balance),
       asOfDate = Value(asOfDate),
       maturityDate = Value(maturityDate);
  static Insertable<PpfAccountData> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? accountNumber,
    Expression<double>? balance,
    Expression<String>? asOfDate,
    Expression<String>? maturityDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (accountNumber != null) 'account_number': accountNumber,
      if (balance != null) 'balance': balance,
      if (asOfDate != null) 'as_of_date': asOfDate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (notes != null) 'notes': notes,
    });
  }

  PpfAccountCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? accountNumber,
    Value<double>? balance,
    Value<String>? asOfDate,
    Value<String>? maturityDate,
    Value<String?>? notes,
  }) {
    return PpfAccountCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      accountNumber: accountNumber ?? this.accountNumber,
      balance: balance ?? this.balance,
      asOfDate: asOfDate ?? this.asOfDate,
      maturityDate: maturityDate ?? this.maturityDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (asOfDate.present) {
      map['as_of_date'] = Variable<String>(asOfDate.value);
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<String>(maturityDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PpfAccountCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('balance: $balance, ')
          ..write('asOfDate: $asOfDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $EquityHoldingTable extends EquityHolding
    with TableInfo<$EquityHoldingTable, EquityHoldingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquityHoldingTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentNameMeta = const VerificationMeta(
    'instrumentName',
  );
  @override
  late final GeneratedColumn<String> instrumentName = GeneratedColumn<String>(
    'instrument_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentTypeMeta = const VerificationMeta(
    'instrumentType',
  );
  @override
  late final GeneratedColumn<String> instrumentType = GeneratedColumn<String>(
    'instrument_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('stock'),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _investedAmountMeta = const VerificationMeta(
    'investedAmount',
  );
  @override
  late final GeneratedColumn<double> investedAmount = GeneratedColumn<double>(
    'invested_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asOfDateMeta = const VerificationMeta(
    'asOfDate',
  );
  @override
  late final GeneratedColumn<String> asOfDate = GeneratedColumn<String>(
    'as_of_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerName,
    instrumentName,
    instrumentType,
    qty,
    investedAmount,
    currentValue,
    asOfDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equity_holding';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquityHoldingData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('instrument_name')) {
      context.handle(
        _instrumentNameMeta,
        instrumentName.isAcceptableOrUnknown(
          data['instrument_name']!,
          _instrumentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentNameMeta);
    }
    if (data.containsKey('instrument_type')) {
      context.handle(
        _instrumentTypeMeta,
        instrumentType.isAcceptableOrUnknown(
          data['instrument_type']!,
          _instrumentTypeMeta,
        ),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('invested_amount')) {
      context.handle(
        _investedAmountMeta,
        investedAmount.isAcceptableOrUnknown(
          data['invested_amount']!,
          _investedAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_investedAmountMeta);
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentValueMeta);
    }
    if (data.containsKey('as_of_date')) {
      context.handle(
        _asOfDateMeta,
        asOfDate.isAcceptableOrUnknown(data['as_of_date']!, _asOfDateMeta),
      );
    } else if (isInserting) {
      context.missing(_asOfDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquityHoldingData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquityHoldingData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      instrumentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_name'],
      )!,
      instrumentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_type'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      )!,
      investedAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}invested_amount'],
      )!,
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      )!,
      asOfDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}as_of_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $EquityHoldingTable createAlias(String alias) {
    return $EquityHoldingTable(attachedDatabase, alias);
  }
}

class EquityHoldingData extends DataClass
    implements Insertable<EquityHoldingData> {
  final int id;
  final String ownerName;
  final String instrumentName;
  final String instrumentType;
  final double qty;
  final double investedAmount;
  final double currentValue;
  final String asOfDate;
  final String? notes;
  const EquityHoldingData({
    required this.id,
    required this.ownerName,
    required this.instrumentName,
    required this.instrumentType,
    required this.qty,
    required this.investedAmount,
    required this.currentValue,
    required this.asOfDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_name'] = Variable<String>(ownerName);
    map['instrument_name'] = Variable<String>(instrumentName);
    map['instrument_type'] = Variable<String>(instrumentType);
    map['qty'] = Variable<double>(qty);
    map['invested_amount'] = Variable<double>(investedAmount);
    map['current_value'] = Variable<double>(currentValue);
    map['as_of_date'] = Variable<String>(asOfDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  EquityHoldingCompanion toCompanion(bool nullToAbsent) {
    return EquityHoldingCompanion(
      id: Value(id),
      ownerName: Value(ownerName),
      instrumentName: Value(instrumentName),
      instrumentType: Value(instrumentType),
      qty: Value(qty),
      investedAmount: Value(investedAmount),
      currentValue: Value(currentValue),
      asOfDate: Value(asOfDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory EquityHoldingData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquityHoldingData(
      id: serializer.fromJson<int>(json['id']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      instrumentName: serializer.fromJson<String>(json['instrumentName']),
      instrumentType: serializer.fromJson<String>(json['instrumentType']),
      qty: serializer.fromJson<double>(json['qty']),
      investedAmount: serializer.fromJson<double>(json['investedAmount']),
      currentValue: serializer.fromJson<double>(json['currentValue']),
      asOfDate: serializer.fromJson<String>(json['asOfDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerName': serializer.toJson<String>(ownerName),
      'instrumentName': serializer.toJson<String>(instrumentName),
      'instrumentType': serializer.toJson<String>(instrumentType),
      'qty': serializer.toJson<double>(qty),
      'investedAmount': serializer.toJson<double>(investedAmount),
      'currentValue': serializer.toJson<double>(currentValue),
      'asOfDate': serializer.toJson<String>(asOfDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  EquityHoldingData copyWith({
    int? id,
    String? ownerName,
    String? instrumentName,
    String? instrumentType,
    double? qty,
    double? investedAmount,
    double? currentValue,
    String? asOfDate,
    Value<String?> notes = const Value.absent(),
  }) => EquityHoldingData(
    id: id ?? this.id,
    ownerName: ownerName ?? this.ownerName,
    instrumentName: instrumentName ?? this.instrumentName,
    instrumentType: instrumentType ?? this.instrumentType,
    qty: qty ?? this.qty,
    investedAmount: investedAmount ?? this.investedAmount,
    currentValue: currentValue ?? this.currentValue,
    asOfDate: asOfDate ?? this.asOfDate,
    notes: notes.present ? notes.value : this.notes,
  );
  EquityHoldingData copyWithCompanion(EquityHoldingCompanion data) {
    return EquityHoldingData(
      id: data.id.present ? data.id.value : this.id,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      instrumentName: data.instrumentName.present
          ? data.instrumentName.value
          : this.instrumentName,
      instrumentType: data.instrumentType.present
          ? data.instrumentType.value
          : this.instrumentType,
      qty: data.qty.present ? data.qty.value : this.qty,
      investedAmount: data.investedAmount.present
          ? data.investedAmount.value
          : this.investedAmount,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      asOfDate: data.asOfDate.present ? data.asOfDate.value : this.asOfDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquityHoldingData(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('instrumentName: $instrumentName, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('qty: $qty, ')
          ..write('investedAmount: $investedAmount, ')
          ..write('currentValue: $currentValue, ')
          ..write('asOfDate: $asOfDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerName,
    instrumentName,
    instrumentType,
    qty,
    investedAmount,
    currentValue,
    asOfDate,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquityHoldingData &&
          other.id == this.id &&
          other.ownerName == this.ownerName &&
          other.instrumentName == this.instrumentName &&
          other.instrumentType == this.instrumentType &&
          other.qty == this.qty &&
          other.investedAmount == this.investedAmount &&
          other.currentValue == this.currentValue &&
          other.asOfDate == this.asOfDate &&
          other.notes == this.notes);
}

class EquityHoldingCompanion extends UpdateCompanion<EquityHoldingData> {
  final Value<int> id;
  final Value<String> ownerName;
  final Value<String> instrumentName;
  final Value<String> instrumentType;
  final Value<double> qty;
  final Value<double> investedAmount;
  final Value<double> currentValue;
  final Value<String> asOfDate;
  final Value<String?> notes;
  const EquityHoldingCompanion({
    this.id = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.instrumentName = const Value.absent(),
    this.instrumentType = const Value.absent(),
    this.qty = const Value.absent(),
    this.investedAmount = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.asOfDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  EquityHoldingCompanion.insert({
    this.id = const Value.absent(),
    required String ownerName,
    required String instrumentName,
    this.instrumentType = const Value.absent(),
    required double qty,
    required double investedAmount,
    required double currentValue,
    required String asOfDate,
    this.notes = const Value.absent(),
  }) : ownerName = Value(ownerName),
       instrumentName = Value(instrumentName),
       qty = Value(qty),
       investedAmount = Value(investedAmount),
       currentValue = Value(currentValue),
       asOfDate = Value(asOfDate);
  static Insertable<EquityHoldingData> custom({
    Expression<int>? id,
    Expression<String>? ownerName,
    Expression<String>? instrumentName,
    Expression<String>? instrumentType,
    Expression<double>? qty,
    Expression<double>? investedAmount,
    Expression<double>? currentValue,
    Expression<String>? asOfDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerName != null) 'owner_name': ownerName,
      if (instrumentName != null) 'instrument_name': instrumentName,
      if (instrumentType != null) 'instrument_type': instrumentType,
      if (qty != null) 'qty': qty,
      if (investedAmount != null) 'invested_amount': investedAmount,
      if (currentValue != null) 'current_value': currentValue,
      if (asOfDate != null) 'as_of_date': asOfDate,
      if (notes != null) 'notes': notes,
    });
  }

  EquityHoldingCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerName,
    Value<String>? instrumentName,
    Value<String>? instrumentType,
    Value<double>? qty,
    Value<double>? investedAmount,
    Value<double>? currentValue,
    Value<String>? asOfDate,
    Value<String?>? notes,
  }) {
    return EquityHoldingCompanion(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      instrumentName: instrumentName ?? this.instrumentName,
      instrumentType: instrumentType ?? this.instrumentType,
      qty: qty ?? this.qty,
      investedAmount: investedAmount ?? this.investedAmount,
      currentValue: currentValue ?? this.currentValue,
      asOfDate: asOfDate ?? this.asOfDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (instrumentName.present) {
      map['instrument_name'] = Variable<String>(instrumentName.value);
    }
    if (instrumentType.present) {
      map['instrument_type'] = Variable<String>(instrumentType.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (investedAmount.present) {
      map['invested_amount'] = Variable<double>(investedAmount.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (asOfDate.present) {
      map['as_of_date'] = Variable<String>(asOfDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquityHoldingCompanion(')
          ..write('id: $id, ')
          ..write('ownerName: $ownerName, ')
          ..write('instrumentName: $instrumentName, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('qty: $qty, ')
          ..write('investedAmount: $investedAmount, ')
          ..write('currentValue: $currentValue, ')
          ..write('asOfDate: $asOfDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $FamilyMembersTable extends FamilyMembers
    with TableInfo<$FamilyMembersTable, FamilyMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamilyMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relationMeta = const VerificationMeta(
    'relation',
  );
  @override
  late final GeneratedColumn<String> relation = GeneratedColumn<String>(
    'relation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, relation, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'family_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<FamilyMember> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('relation')) {
      context.handle(
        _relationMeta,
        relation.isAcceptableOrUnknown(data['relation']!, _relationMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyMember map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyMember(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      relation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $FamilyMembersTable createAlias(String alias) {
    return $FamilyMembersTable(attachedDatabase, alias);
  }
}

class FamilyMember extends DataClass implements Insertable<FamilyMember> {
  final int id;
  final String name;
  final String? relation;
  final String? notes;
  const FamilyMember({
    required this.id,
    required this.name,
    this.relation,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || relation != null) {
      map['relation'] = Variable<String>(relation);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  FamilyMembersCompanion toCompanion(bool nullToAbsent) {
    return FamilyMembersCompanion(
      id: Value(id),
      name: Value(name),
      relation: relation == null && nullToAbsent
          ? const Value.absent()
          : Value(relation),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory FamilyMember.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyMember(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      relation: serializer.fromJson<String?>(json['relation']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'relation': serializer.toJson<String?>(relation),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  FamilyMember copyWith({
    int? id,
    String? name,
    Value<String?> relation = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => FamilyMember(
    id: id ?? this.id,
    name: name ?? this.name,
    relation: relation.present ? relation.value : this.relation,
    notes: notes.present ? notes.value : this.notes,
  );
  FamilyMember copyWithCompanion(FamilyMembersCompanion data) {
    return FamilyMember(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      relation: data.relation.present ? data.relation.value : this.relation,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyMember(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('relation: $relation, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, relation, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyMember &&
          other.id == this.id &&
          other.name == this.name &&
          other.relation == this.relation &&
          other.notes == this.notes);
}

class FamilyMembersCompanion extends UpdateCompanion<FamilyMember> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> relation;
  final Value<String?> notes;
  const FamilyMembersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.relation = const Value.absent(),
    this.notes = const Value.absent(),
  });
  FamilyMembersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.relation = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name);
  static Insertable<FamilyMember> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? relation,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (relation != null) 'relation': relation,
      if (notes != null) 'notes': notes,
    });
  }

  FamilyMembersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? relation,
    Value<String?>? notes,
  }) {
    return FamilyMembersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      relation: relation ?? this.relation,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (relation.present) {
      map['relation'] = Variable<String>(relation.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamilyMembersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('relation: $relation, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $AppAlertsTable extends AppAlerts
    with TableInfo<$AppAlertsTable, AppAlert> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppAlertsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _alertTypeMeta = const VerificationMeta(
    'alertType',
  );
  @override
  late final GeneratedColumn<String> alertType = GeneratedColumn<String>(
    'alert_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relatedEntityTypeMeta = const VerificationMeta(
    'relatedEntityType',
  );
  @override
  late final GeneratedColumn<String> relatedEntityType =
      GeneratedColumn<String>(
        'related_entity_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _relatedEntityIdMeta = const VerificationMeta(
    'relatedEntityId',
  );
  @override
  late final GeneratedColumn<int> relatedEntityId = GeneratedColumn<int>(
    'related_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    alertType,
    title,
    message,
    relatedEntityType,
    relatedEntityId,
    dueDate,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_alerts';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppAlert> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('alert_type')) {
      context.handle(
        _alertTypeMeta,
        alertType.isAcceptableOrUnknown(data['alert_type']!, _alertTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_alertTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('related_entity_type')) {
      context.handle(
        _relatedEntityTypeMeta,
        relatedEntityType.isAcceptableOrUnknown(
          data['related_entity_type']!,
          _relatedEntityTypeMeta,
        ),
      );
    }
    if (data.containsKey('related_entity_id')) {
      context.handle(
        _relatedEntityIdMeta,
        relatedEntityId.isAcceptableOrUnknown(
          data['related_entity_id']!,
          _relatedEntityIdMeta,
        ),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppAlert map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppAlert(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      alertType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alert_type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      relatedEntityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_entity_type'],
      ),
      relatedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}related_entity_id'],
      ),
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AppAlertsTable createAlias(String alias) {
    return $AppAlertsTable(attachedDatabase, alias);
  }
}

class AppAlert extends DataClass implements Insertable<AppAlert> {
  final int id;
  final String alertType;
  final String title;
  final String message;
  final String? relatedEntityType;
  final int? relatedEntityId;
  final String dueDate;
  final String status;
  final String createdAt;
  const AppAlert({
    required this.id,
    required this.alertType,
    required this.title,
    required this.message,
    this.relatedEntityType,
    this.relatedEntityId,
    required this.dueDate,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['alert_type'] = Variable<String>(alertType);
    map['title'] = Variable<String>(title);
    map['message'] = Variable<String>(message);
    if (!nullToAbsent || relatedEntityType != null) {
      map['related_entity_type'] = Variable<String>(relatedEntityType);
    }
    if (!nullToAbsent || relatedEntityId != null) {
      map['related_entity_id'] = Variable<int>(relatedEntityId);
    }
    map['due_date'] = Variable<String>(dueDate);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  AppAlertsCompanion toCompanion(bool nullToAbsent) {
    return AppAlertsCompanion(
      id: Value(id),
      alertType: Value(alertType),
      title: Value(title),
      message: Value(message),
      relatedEntityType: relatedEntityType == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedEntityType),
      relatedEntityId: relatedEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedEntityId),
      dueDate: Value(dueDate),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory AppAlert.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppAlert(
      id: serializer.fromJson<int>(json['id']),
      alertType: serializer.fromJson<String>(json['alertType']),
      title: serializer.fromJson<String>(json['title']),
      message: serializer.fromJson<String>(json['message']),
      relatedEntityType: serializer.fromJson<String?>(
        json['relatedEntityType'],
      ),
      relatedEntityId: serializer.fromJson<int?>(json['relatedEntityId']),
      dueDate: serializer.fromJson<String>(json['dueDate']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'alertType': serializer.toJson<String>(alertType),
      'title': serializer.toJson<String>(title),
      'message': serializer.toJson<String>(message),
      'relatedEntityType': serializer.toJson<String?>(relatedEntityType),
      'relatedEntityId': serializer.toJson<int?>(relatedEntityId),
      'dueDate': serializer.toJson<String>(dueDate),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  AppAlert copyWith({
    int? id,
    String? alertType,
    String? title,
    String? message,
    Value<String?> relatedEntityType = const Value.absent(),
    Value<int?> relatedEntityId = const Value.absent(),
    String? dueDate,
    String? status,
    String? createdAt,
  }) => AppAlert(
    id: id ?? this.id,
    alertType: alertType ?? this.alertType,
    title: title ?? this.title,
    message: message ?? this.message,
    relatedEntityType: relatedEntityType.present
        ? relatedEntityType.value
        : this.relatedEntityType,
    relatedEntityId: relatedEntityId.present
        ? relatedEntityId.value
        : this.relatedEntityId,
    dueDate: dueDate ?? this.dueDate,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  AppAlert copyWithCompanion(AppAlertsCompanion data) {
    return AppAlert(
      id: data.id.present ? data.id.value : this.id,
      alertType: data.alertType.present ? data.alertType.value : this.alertType,
      title: data.title.present ? data.title.value : this.title,
      message: data.message.present ? data.message.value : this.message,
      relatedEntityType: data.relatedEntityType.present
          ? data.relatedEntityType.value
          : this.relatedEntityType,
      relatedEntityId: data.relatedEntityId.present
          ? data.relatedEntityId.value
          : this.relatedEntityId,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppAlert(')
          ..write('id: $id, ')
          ..write('alertType: $alertType, ')
          ..write('title: $title, ')
          ..write('message: $message, ')
          ..write('relatedEntityType: $relatedEntityType, ')
          ..write('relatedEntityId: $relatedEntityId, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    alertType,
    title,
    message,
    relatedEntityType,
    relatedEntityId,
    dueDate,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppAlert &&
          other.id == this.id &&
          other.alertType == this.alertType &&
          other.title == this.title &&
          other.message == this.message &&
          other.relatedEntityType == this.relatedEntityType &&
          other.relatedEntityId == this.relatedEntityId &&
          other.dueDate == this.dueDate &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class AppAlertsCompanion extends UpdateCompanion<AppAlert> {
  final Value<int> id;
  final Value<String> alertType;
  final Value<String> title;
  final Value<String> message;
  final Value<String?> relatedEntityType;
  final Value<int?> relatedEntityId;
  final Value<String> dueDate;
  final Value<String> status;
  final Value<String> createdAt;
  const AppAlertsCompanion({
    this.id = const Value.absent(),
    this.alertType = const Value.absent(),
    this.title = const Value.absent(),
    this.message = const Value.absent(),
    this.relatedEntityType = const Value.absent(),
    this.relatedEntityId = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AppAlertsCompanion.insert({
    this.id = const Value.absent(),
    required String alertType,
    required String title,
    required String message,
    this.relatedEntityType = const Value.absent(),
    this.relatedEntityId = const Value.absent(),
    required String dueDate,
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : alertType = Value(alertType),
       title = Value(title),
       message = Value(message),
       dueDate = Value(dueDate);
  static Insertable<AppAlert> custom({
    Expression<int>? id,
    Expression<String>? alertType,
    Expression<String>? title,
    Expression<String>? message,
    Expression<String>? relatedEntityType,
    Expression<int>? relatedEntityId,
    Expression<String>? dueDate,
    Expression<String>? status,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (alertType != null) 'alert_type': alertType,
      if (title != null) 'title': title,
      if (message != null) 'message': message,
      if (relatedEntityType != null) 'related_entity_type': relatedEntityType,
      if (relatedEntityId != null) 'related_entity_id': relatedEntityId,
      if (dueDate != null) 'due_date': dueDate,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AppAlertsCompanion copyWith({
    Value<int>? id,
    Value<String>? alertType,
    Value<String>? title,
    Value<String>? message,
    Value<String?>? relatedEntityType,
    Value<int?>? relatedEntityId,
    Value<String>? dueDate,
    Value<String>? status,
    Value<String>? createdAt,
  }) {
    return AppAlertsCompanion(
      id: id ?? this.id,
      alertType: alertType ?? this.alertType,
      title: title ?? this.title,
      message: message ?? this.message,
      relatedEntityType: relatedEntityType ?? this.relatedEntityType,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (alertType.present) {
      map['alert_type'] = Variable<String>(alertType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (relatedEntityType.present) {
      map['related_entity_type'] = Variable<String>(relatedEntityType.value);
    }
    if (relatedEntityId.present) {
      map['related_entity_id'] = Variable<int>(relatedEntityId.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppAlertsCompanion(')
          ..write('id: $id, ')
          ..write('alertType: $alertType, ')
          ..write('title: $title, ')
          ..write('message: $message, ')
          ..write('relatedEntityType: $relatedEntityType, ')
          ..write('relatedEntityId: $relatedEntityId, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FdMasterTable fdMaster = $FdMasterTable(this);
  late final $RdMasterTable rdMaster = $RdMasterTable(this);
  late final $LoanMasterTable loanMaster = $LoanMasterTable(this);
  late final $FdLoanLinkTable fdLoanLink = $FdLoanLinkTable(this);
  late final $BondMasterTable bondMaster = $BondMasterTable(this);
  late final $IncentiveTrackerTable incentiveTracker = $IncentiveTrackerTable(
    this,
  );
  late final $InsuranceTrackerTable insuranceTracker = $InsuranceTrackerTable(
    this,
  );
  late final $PhysicalAssetsTable physicalAssets = $PhysicalAssetsTable(this);
  late final $EpfAccountTable epfAccount = $EpfAccountTable(this);
  late final $PpfAccountTable ppfAccount = $PpfAccountTable(this);
  late final $EquityHoldingTable equityHolding = $EquityHoldingTable(this);
  late final $FamilyMembersTable familyMembers = $FamilyMembersTable(this);
  late final $AppAlertsTable appAlerts = $AppAlertsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    fdMaster,
    rdMaster,
    loanMaster,
    fdLoanLink,
    bondMaster,
    incentiveTracker,
    insuranceTracker,
    physicalAssets,
    epfAccount,
    ppfAccount,
    equityHolding,
    familyMembers,
    appAlerts,
  ];
}

typedef $$FdMasterTableCreateCompanionBuilder =
    FdMasterCompanion Function({
      Value<int> id,
      Value<String> instrumentType,
      required String ownerName,
      required String bankName,
      required String fdNumber,
      Value<String> fundingType,
      required double principal,
      required double interestRate,
      Value<double> incentivePercentage,
      Value<double> incentiveReceived,
      required String depositDate,
      required String maturityDate,
      Value<bool> isReserved,
      Value<bool> isLoanBacked,
      Value<String?> notes,
      Value<String> status,
    });
typedef $$FdMasterTableUpdateCompanionBuilder =
    FdMasterCompanion Function({
      Value<int> id,
      Value<String> instrumentType,
      Value<String> ownerName,
      Value<String> bankName,
      Value<String> fdNumber,
      Value<String> fundingType,
      Value<double> principal,
      Value<double> interestRate,
      Value<double> incentivePercentage,
      Value<double> incentiveReceived,
      Value<String> depositDate,
      Value<String> maturityDate,
      Value<bool> isReserved,
      Value<bool> isLoanBacked,
      Value<String?> notes,
      Value<String> status,
    });

class $$FdMasterTableFilterComposer
    extends Composer<_$AppDatabase, $FdMasterTable> {
  $$FdMasterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fdNumber => $composableBuilder(
    column: $table.fdNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fundingType => $composableBuilder(
    column: $table.fundingType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get principal => $composableBuilder(
    column: $table.principal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incentivePercentage => $composableBuilder(
    column: $table.incentivePercentage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get incentiveReceived => $composableBuilder(
    column: $table.incentiveReceived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get depositDate => $composableBuilder(
    column: $table.depositDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReserved => $composableBuilder(
    column: $table.isReserved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLoanBacked => $composableBuilder(
    column: $table.isLoanBacked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FdMasterTableOrderingComposer
    extends Composer<_$AppDatabase, $FdMasterTable> {
  $$FdMasterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fdNumber => $composableBuilder(
    column: $table.fdNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fundingType => $composableBuilder(
    column: $table.fundingType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get principal => $composableBuilder(
    column: $table.principal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incentivePercentage => $composableBuilder(
    column: $table.incentivePercentage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get incentiveReceived => $composableBuilder(
    column: $table.incentiveReceived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get depositDate => $composableBuilder(
    column: $table.depositDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReserved => $composableBuilder(
    column: $table.isReserved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLoanBacked => $composableBuilder(
    column: $table.isLoanBacked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FdMasterTableAnnotationComposer
    extends Composer<_$AppDatabase, $FdMasterTable> {
  $$FdMasterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get fdNumber =>
      $composableBuilder(column: $table.fdNumber, builder: (column) => column);

  GeneratedColumn<String> get fundingType => $composableBuilder(
    column: $table.fundingType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get principal =>
      $composableBuilder(column: $table.principal, builder: (column) => column);

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get incentivePercentage => $composableBuilder(
    column: $table.incentivePercentage,
    builder: (column) => column,
  );

  GeneratedColumn<double> get incentiveReceived => $composableBuilder(
    column: $table.incentiveReceived,
    builder: (column) => column,
  );

  GeneratedColumn<String> get depositDate => $composableBuilder(
    column: $table.depositDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReserved => $composableBuilder(
    column: $table.isReserved,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLoanBacked => $composableBuilder(
    column: $table.isLoanBacked,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$FdMasterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FdMasterTable,
          FdMasterData,
          $$FdMasterTableFilterComposer,
          $$FdMasterTableOrderingComposer,
          $$FdMasterTableAnnotationComposer,
          $$FdMasterTableCreateCompanionBuilder,
          $$FdMasterTableUpdateCompanionBuilder,
          (
            FdMasterData,
            BaseReferences<_$AppDatabase, $FdMasterTable, FdMasterData>,
          ),
          FdMasterData,
          PrefetchHooks Function()
        > {
  $$FdMasterTableTableManager(_$AppDatabase db, $FdMasterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FdMasterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FdMasterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FdMasterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> instrumentType = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> fdNumber = const Value.absent(),
                Value<String> fundingType = const Value.absent(),
                Value<double> principal = const Value.absent(),
                Value<double> interestRate = const Value.absent(),
                Value<double> incentivePercentage = const Value.absent(),
                Value<double> incentiveReceived = const Value.absent(),
                Value<String> depositDate = const Value.absent(),
                Value<String> maturityDate = const Value.absent(),
                Value<bool> isReserved = const Value.absent(),
                Value<bool> isLoanBacked = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => FdMasterCompanion(
                id: id,
                instrumentType: instrumentType,
                ownerName: ownerName,
                bankName: bankName,
                fdNumber: fdNumber,
                fundingType: fundingType,
                principal: principal,
                interestRate: interestRate,
                incentivePercentage: incentivePercentage,
                incentiveReceived: incentiveReceived,
                depositDate: depositDate,
                maturityDate: maturityDate,
                isReserved: isReserved,
                isLoanBacked: isLoanBacked,
                notes: notes,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> instrumentType = const Value.absent(),
                required String ownerName,
                required String bankName,
                required String fdNumber,
                Value<String> fundingType = const Value.absent(),
                required double principal,
                required double interestRate,
                Value<double> incentivePercentage = const Value.absent(),
                Value<double> incentiveReceived = const Value.absent(),
                required String depositDate,
                required String maturityDate,
                Value<bool> isReserved = const Value.absent(),
                Value<bool> isLoanBacked = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => FdMasterCompanion.insert(
                id: id,
                instrumentType: instrumentType,
                ownerName: ownerName,
                bankName: bankName,
                fdNumber: fdNumber,
                fundingType: fundingType,
                principal: principal,
                interestRate: interestRate,
                incentivePercentage: incentivePercentage,
                incentiveReceived: incentiveReceived,
                depositDate: depositDate,
                maturityDate: maturityDate,
                isReserved: isReserved,
                isLoanBacked: isLoanBacked,
                notes: notes,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FdMasterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FdMasterTable,
      FdMasterData,
      $$FdMasterTableFilterComposer,
      $$FdMasterTableOrderingComposer,
      $$FdMasterTableAnnotationComposer,
      $$FdMasterTableCreateCompanionBuilder,
      $$FdMasterTableUpdateCompanionBuilder,
      (
        FdMasterData,
        BaseReferences<_$AppDatabase, $FdMasterTable, FdMasterData>,
      ),
      FdMasterData,
      PrefetchHooks Function()
    >;
typedef $$RdMasterTableCreateCompanionBuilder =
    RdMasterCompanion Function({
      Value<int> id,
      required String ownerName,
      required String bankName,
      required String rdNumber,
      required double monthlyAmount,
      required double interestRate,
      required String startDate,
      required String maturityDate,
      Value<int> totalMonths,
      Value<int> paidMonths,
      Value<bool> isReserved,
      Value<String> status,
      Value<String?> notes,
    });
typedef $$RdMasterTableUpdateCompanionBuilder =
    RdMasterCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> bankName,
      Value<String> rdNumber,
      Value<double> monthlyAmount,
      Value<double> interestRate,
      Value<String> startDate,
      Value<String> maturityDate,
      Value<int> totalMonths,
      Value<int> paidMonths,
      Value<bool> isReserved,
      Value<String> status,
      Value<String?> notes,
    });

class $$RdMasterTableFilterComposer
    extends Composer<_$AppDatabase, $RdMasterTable> {
  $$RdMasterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rdNumber => $composableBuilder(
    column: $table.rdNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyAmount => $composableBuilder(
    column: $table.monthlyAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidMonths => $composableBuilder(
    column: $table.paidMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReserved => $composableBuilder(
    column: $table.isReserved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RdMasterTableOrderingComposer
    extends Composer<_$AppDatabase, $RdMasterTable> {
  $$RdMasterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rdNumber => $composableBuilder(
    column: $table.rdNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyAmount => $composableBuilder(
    column: $table.monthlyAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidMonths => $composableBuilder(
    column: $table.paidMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReserved => $composableBuilder(
    column: $table.isReserved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RdMasterTableAnnotationComposer
    extends Composer<_$AppDatabase, $RdMasterTable> {
  $$RdMasterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get rdNumber =>
      $composableBuilder(column: $table.rdNumber, builder: (column) => column);

  GeneratedColumn<double> get monthlyAmount => $composableBuilder(
    column: $table.monthlyAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidMonths => $composableBuilder(
    column: $table.paidMonths,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReserved => $composableBuilder(
    column: $table.isReserved,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$RdMasterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RdMasterTable,
          RdMasterData,
          $$RdMasterTableFilterComposer,
          $$RdMasterTableOrderingComposer,
          $$RdMasterTableAnnotationComposer,
          $$RdMasterTableCreateCompanionBuilder,
          $$RdMasterTableUpdateCompanionBuilder,
          (
            RdMasterData,
            BaseReferences<_$AppDatabase, $RdMasterTable, RdMasterData>,
          ),
          RdMasterData,
          PrefetchHooks Function()
        > {
  $$RdMasterTableTableManager(_$AppDatabase db, $RdMasterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RdMasterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RdMasterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RdMasterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> rdNumber = const Value.absent(),
                Value<double> monthlyAmount = const Value.absent(),
                Value<double> interestRate = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> maturityDate = const Value.absent(),
                Value<int> totalMonths = const Value.absent(),
                Value<int> paidMonths = const Value.absent(),
                Value<bool> isReserved = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => RdMasterCompanion(
                id: id,
                ownerName: ownerName,
                bankName: bankName,
                rdNumber: rdNumber,
                monthlyAmount: monthlyAmount,
                interestRate: interestRate,
                startDate: startDate,
                maturityDate: maturityDate,
                totalMonths: totalMonths,
                paidMonths: paidMonths,
                isReserved: isReserved,
                status: status,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String bankName,
                required String rdNumber,
                required double monthlyAmount,
                required double interestRate,
                required String startDate,
                required String maturityDate,
                Value<int> totalMonths = const Value.absent(),
                Value<int> paidMonths = const Value.absent(),
                Value<bool> isReserved = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => RdMasterCompanion.insert(
                id: id,
                ownerName: ownerName,
                bankName: bankName,
                rdNumber: rdNumber,
                monthlyAmount: monthlyAmount,
                interestRate: interestRate,
                startDate: startDate,
                maturityDate: maturityDate,
                totalMonths: totalMonths,
                paidMonths: paidMonths,
                isReserved: isReserved,
                status: status,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RdMasterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RdMasterTable,
      RdMasterData,
      $$RdMasterTableFilterComposer,
      $$RdMasterTableOrderingComposer,
      $$RdMasterTableAnnotationComposer,
      $$RdMasterTableCreateCompanionBuilder,
      $$RdMasterTableUpdateCompanionBuilder,
      (
        RdMasterData,
        BaseReferences<_$AppDatabase, $RdMasterTable, RdMasterData>,
      ),
      RdMasterData,
      PrefetchHooks Function()
    >;
typedef $$LoanMasterTableCreateCompanionBuilder =
    LoanMasterCompanion Function({
      Value<int> id,
      required String holderName,
      required String bankName,
      required String accountNumber,
      Value<String> loanType,
      required double principalAmount,
      required double outstandingPrincipal,
      required double interestRate,
      required String startDate,
      required String endDate,
      Value<String> status,
      Value<String?> notes,
    });
typedef $$LoanMasterTableUpdateCompanionBuilder =
    LoanMasterCompanion Function({
      Value<int> id,
      Value<String> holderName,
      Value<String> bankName,
      Value<String> accountNumber,
      Value<String> loanType,
      Value<double> principalAmount,
      Value<double> outstandingPrincipal,
      Value<double> interestRate,
      Value<String> startDate,
      Value<String> endDate,
      Value<String> status,
      Value<String?> notes,
    });

class $$LoanMasterTableFilterComposer
    extends Composer<_$AppDatabase, $LoanMasterTable> {
  $$LoanMasterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get holderName => $composableBuilder(
    column: $table.holderName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loanType => $composableBuilder(
    column: $table.loanType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get outstandingPrincipal => $composableBuilder(
    column: $table.outstandingPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LoanMasterTableOrderingComposer
    extends Composer<_$AppDatabase, $LoanMasterTable> {
  $$LoanMasterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get holderName => $composableBuilder(
    column: $table.holderName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loanType => $composableBuilder(
    column: $table.loanType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get outstandingPrincipal => $composableBuilder(
    column: $table.outstandingPrincipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LoanMasterTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoanMasterTable> {
  $$LoanMasterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get holderName => $composableBuilder(
    column: $table.holderName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loanType =>
      $composableBuilder(column: $table.loanType, builder: (column) => column);

  GeneratedColumn<double> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get outstandingPrincipal => $composableBuilder(
    column: $table.outstandingPrincipal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$LoanMasterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoanMasterTable,
          LoanMasterData,
          $$LoanMasterTableFilterComposer,
          $$LoanMasterTableOrderingComposer,
          $$LoanMasterTableAnnotationComposer,
          $$LoanMasterTableCreateCompanionBuilder,
          $$LoanMasterTableUpdateCompanionBuilder,
          (
            LoanMasterData,
            BaseReferences<_$AppDatabase, $LoanMasterTable, LoanMasterData>,
          ),
          LoanMasterData,
          PrefetchHooks Function()
        > {
  $$LoanMasterTableTableManager(_$AppDatabase db, $LoanMasterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoanMasterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoanMasterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoanMasterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> holderName = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> accountNumber = const Value.absent(),
                Value<String> loanType = const Value.absent(),
                Value<double> principalAmount = const Value.absent(),
                Value<double> outstandingPrincipal = const Value.absent(),
                Value<double> interestRate = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => LoanMasterCompanion(
                id: id,
                holderName: holderName,
                bankName: bankName,
                accountNumber: accountNumber,
                loanType: loanType,
                principalAmount: principalAmount,
                outstandingPrincipal: outstandingPrincipal,
                interestRate: interestRate,
                startDate: startDate,
                endDate: endDate,
                status: status,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String holderName,
                required String bankName,
                required String accountNumber,
                Value<String> loanType = const Value.absent(),
                required double principalAmount,
                required double outstandingPrincipal,
                required double interestRate,
                required String startDate,
                required String endDate,
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => LoanMasterCompanion.insert(
                id: id,
                holderName: holderName,
                bankName: bankName,
                accountNumber: accountNumber,
                loanType: loanType,
                principalAmount: principalAmount,
                outstandingPrincipal: outstandingPrincipal,
                interestRate: interestRate,
                startDate: startDate,
                endDate: endDate,
                status: status,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LoanMasterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoanMasterTable,
      LoanMasterData,
      $$LoanMasterTableFilterComposer,
      $$LoanMasterTableOrderingComposer,
      $$LoanMasterTableAnnotationComposer,
      $$LoanMasterTableCreateCompanionBuilder,
      $$LoanMasterTableUpdateCompanionBuilder,
      (
        LoanMasterData,
        BaseReferences<_$AppDatabase, $LoanMasterTable, LoanMasterData>,
      ),
      LoanMasterData,
      PrefetchHooks Function()
    >;
typedef $$FdLoanLinkTableCreateCompanionBuilder =
    FdLoanLinkCompanion Function({
      Value<int> id,
      required int fdId,
      required int loanId,
      required double linkedAmount,
      Value<String> linkType,
      Value<String?> purpose,
      required String startDate,
      Value<String?> endDate,
      Value<String?> notes,
    });
typedef $$FdLoanLinkTableUpdateCompanionBuilder =
    FdLoanLinkCompanion Function({
      Value<int> id,
      Value<int> fdId,
      Value<int> loanId,
      Value<double> linkedAmount,
      Value<String> linkType,
      Value<String?> purpose,
      Value<String> startDate,
      Value<String?> endDate,
      Value<String?> notes,
    });

class $$FdLoanLinkTableFilterComposer
    extends Composer<_$AppDatabase, $FdLoanLinkTable> {
  $$FdLoanLinkTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fdId => $composableBuilder(
    column: $table.fdId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loanId => $composableBuilder(
    column: $table.loanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get linkedAmount => $composableBuilder(
    column: $table.linkedAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkType => $composableBuilder(
    column: $table.linkType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FdLoanLinkTableOrderingComposer
    extends Composer<_$AppDatabase, $FdLoanLinkTable> {
  $$FdLoanLinkTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fdId => $composableBuilder(
    column: $table.fdId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loanId => $composableBuilder(
    column: $table.loanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get linkedAmount => $composableBuilder(
    column: $table.linkedAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkType => $composableBuilder(
    column: $table.linkType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FdLoanLinkTableAnnotationComposer
    extends Composer<_$AppDatabase, $FdLoanLinkTable> {
  $$FdLoanLinkTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get fdId =>
      $composableBuilder(column: $table.fdId, builder: (column) => column);

  GeneratedColumn<int> get loanId =>
      $composableBuilder(column: $table.loanId, builder: (column) => column);

  GeneratedColumn<double> get linkedAmount => $composableBuilder(
    column: $table.linkedAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkType =>
      $composableBuilder(column: $table.linkType, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$FdLoanLinkTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FdLoanLinkTable,
          FdLoanLinkData,
          $$FdLoanLinkTableFilterComposer,
          $$FdLoanLinkTableOrderingComposer,
          $$FdLoanLinkTableAnnotationComposer,
          $$FdLoanLinkTableCreateCompanionBuilder,
          $$FdLoanLinkTableUpdateCompanionBuilder,
          (
            FdLoanLinkData,
            BaseReferences<_$AppDatabase, $FdLoanLinkTable, FdLoanLinkData>,
          ),
          FdLoanLinkData,
          PrefetchHooks Function()
        > {
  $$FdLoanLinkTableTableManager(_$AppDatabase db, $FdLoanLinkTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FdLoanLinkTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FdLoanLinkTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FdLoanLinkTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> fdId = const Value.absent(),
                Value<int> loanId = const Value.absent(),
                Value<double> linkedAmount = const Value.absent(),
                Value<String> linkType = const Value.absent(),
                Value<String?> purpose = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> endDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => FdLoanLinkCompanion(
                id: id,
                fdId: fdId,
                loanId: loanId,
                linkedAmount: linkedAmount,
                linkType: linkType,
                purpose: purpose,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int fdId,
                required int loanId,
                required double linkedAmount,
                Value<String> linkType = const Value.absent(),
                Value<String?> purpose = const Value.absent(),
                required String startDate,
                Value<String?> endDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => FdLoanLinkCompanion.insert(
                id: id,
                fdId: fdId,
                loanId: loanId,
                linkedAmount: linkedAmount,
                linkType: linkType,
                purpose: purpose,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FdLoanLinkTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FdLoanLinkTable,
      FdLoanLinkData,
      $$FdLoanLinkTableFilterComposer,
      $$FdLoanLinkTableOrderingComposer,
      $$FdLoanLinkTableAnnotationComposer,
      $$FdLoanLinkTableCreateCompanionBuilder,
      $$FdLoanLinkTableUpdateCompanionBuilder,
      (
        FdLoanLinkData,
        BaseReferences<_$AppDatabase, $FdLoanLinkTable, FdLoanLinkData>,
      ),
      FdLoanLinkData,
      PrefetchHooks Function()
    >;
typedef $$BondMasterTableCreateCompanionBuilder =
    BondMasterCompanion Function({
      Value<int> id,
      required String ownerName,
      required String issuerName,
      required String instrumentName,
      Value<String?> isin,
      required double principal,
      required double couponRate,
      Value<String> payoutFrequency,
      required String startDate,
      required String maturityDate,
      Value<String> status,
      Value<String?> notes,
    });
typedef $$BondMasterTableUpdateCompanionBuilder =
    BondMasterCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> issuerName,
      Value<String> instrumentName,
      Value<String?> isin,
      Value<double> principal,
      Value<double> couponRate,
      Value<String> payoutFrequency,
      Value<String> startDate,
      Value<String> maturityDate,
      Value<String> status,
      Value<String?> notes,
    });

class $$BondMasterTableFilterComposer
    extends Composer<_$AppDatabase, $BondMasterTable> {
  $$BondMasterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issuerName => $composableBuilder(
    column: $table.issuerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isin => $composableBuilder(
    column: $table.isin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get principal => $composableBuilder(
    column: $table.principal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get couponRate => $composableBuilder(
    column: $table.couponRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payoutFrequency => $composableBuilder(
    column: $table.payoutFrequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BondMasterTableOrderingComposer
    extends Composer<_$AppDatabase, $BondMasterTable> {
  $$BondMasterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issuerName => $composableBuilder(
    column: $table.issuerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isin => $composableBuilder(
    column: $table.isin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get principal => $composableBuilder(
    column: $table.principal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get couponRate => $composableBuilder(
    column: $table.couponRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payoutFrequency => $composableBuilder(
    column: $table.payoutFrequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BondMasterTableAnnotationComposer
    extends Composer<_$AppDatabase, $BondMasterTable> {
  $$BondMasterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get issuerName => $composableBuilder(
    column: $table.issuerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get isin =>
      $composableBuilder(column: $table.isin, builder: (column) => column);

  GeneratedColumn<double> get principal =>
      $composableBuilder(column: $table.principal, builder: (column) => column);

  GeneratedColumn<double> get couponRate => $composableBuilder(
    column: $table.couponRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payoutFrequency => $composableBuilder(
    column: $table.payoutFrequency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$BondMasterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BondMasterTable,
          BondMasterData,
          $$BondMasterTableFilterComposer,
          $$BondMasterTableOrderingComposer,
          $$BondMasterTableAnnotationComposer,
          $$BondMasterTableCreateCompanionBuilder,
          $$BondMasterTableUpdateCompanionBuilder,
          (
            BondMasterData,
            BaseReferences<_$AppDatabase, $BondMasterTable, BondMasterData>,
          ),
          BondMasterData,
          PrefetchHooks Function()
        > {
  $$BondMasterTableTableManager(_$AppDatabase db, $BondMasterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BondMasterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BondMasterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BondMasterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> issuerName = const Value.absent(),
                Value<String> instrumentName = const Value.absent(),
                Value<String?> isin = const Value.absent(),
                Value<double> principal = const Value.absent(),
                Value<double> couponRate = const Value.absent(),
                Value<String> payoutFrequency = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> maturityDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => BondMasterCompanion(
                id: id,
                ownerName: ownerName,
                issuerName: issuerName,
                instrumentName: instrumentName,
                isin: isin,
                principal: principal,
                couponRate: couponRate,
                payoutFrequency: payoutFrequency,
                startDate: startDate,
                maturityDate: maturityDate,
                status: status,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String issuerName,
                required String instrumentName,
                Value<String?> isin = const Value.absent(),
                required double principal,
                required double couponRate,
                Value<String> payoutFrequency = const Value.absent(),
                required String startDate,
                required String maturityDate,
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => BondMasterCompanion.insert(
                id: id,
                ownerName: ownerName,
                issuerName: issuerName,
                instrumentName: instrumentName,
                isin: isin,
                principal: principal,
                couponRate: couponRate,
                payoutFrequency: payoutFrequency,
                startDate: startDate,
                maturityDate: maturityDate,
                status: status,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BondMasterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BondMasterTable,
      BondMasterData,
      $$BondMasterTableFilterComposer,
      $$BondMasterTableOrderingComposer,
      $$BondMasterTableAnnotationComposer,
      $$BondMasterTableCreateCompanionBuilder,
      $$BondMasterTableUpdateCompanionBuilder,
      (
        BondMasterData,
        BaseReferences<_$AppDatabase, $BondMasterTable, BondMasterData>,
      ),
      BondMasterData,
      PrefetchHooks Function()
    >;
typedef $$IncentiveTrackerTableCreateCompanionBuilder =
    IncentiveTrackerCompanion Function({
      Value<int> id,
      Value<String> relatedType,
      Value<int?> relatedId,
      required String bankName,
      required double expectedAmount,
      Value<double> receivedAmount,
      required String expectedDate,
      Value<String?> receivedDate,
      Value<String> status,
      Value<String?> notes,
    });
typedef $$IncentiveTrackerTableUpdateCompanionBuilder =
    IncentiveTrackerCompanion Function({
      Value<int> id,
      Value<String> relatedType,
      Value<int?> relatedId,
      Value<String> bankName,
      Value<double> expectedAmount,
      Value<double> receivedAmount,
      Value<String> expectedDate,
      Value<String?> receivedDate,
      Value<String> status,
      Value<String?> notes,
    });

class $$IncentiveTrackerTableFilterComposer
    extends Composer<_$AppDatabase, $IncentiveTrackerTable> {
  $$IncentiveTrackerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relatedType => $composableBuilder(
    column: $table.relatedType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get relatedId => $composableBuilder(
    column: $table.relatedId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expectedAmount => $composableBuilder(
    column: $table.expectedAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get receivedAmount => $composableBuilder(
    column: $table.receivedAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expectedDate => $composableBuilder(
    column: $table.expectedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receivedDate => $composableBuilder(
    column: $table.receivedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IncentiveTrackerTableOrderingComposer
    extends Composer<_$AppDatabase, $IncentiveTrackerTable> {
  $$IncentiveTrackerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relatedType => $composableBuilder(
    column: $table.relatedType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get relatedId => $composableBuilder(
    column: $table.relatedId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expectedAmount => $composableBuilder(
    column: $table.expectedAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get receivedAmount => $composableBuilder(
    column: $table.receivedAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expectedDate => $composableBuilder(
    column: $table.expectedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receivedDate => $composableBuilder(
    column: $table.receivedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IncentiveTrackerTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncentiveTrackerTable> {
  $$IncentiveTrackerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get relatedType => $composableBuilder(
    column: $table.relatedType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get relatedId =>
      $composableBuilder(column: $table.relatedId, builder: (column) => column);

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<double> get expectedAmount => $composableBuilder(
    column: $table.expectedAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get receivedAmount => $composableBuilder(
    column: $table.receivedAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get expectedDate => $composableBuilder(
    column: $table.expectedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receivedDate => $composableBuilder(
    column: $table.receivedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$IncentiveTrackerTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IncentiveTrackerTable,
          IncentiveTrackerData,
          $$IncentiveTrackerTableFilterComposer,
          $$IncentiveTrackerTableOrderingComposer,
          $$IncentiveTrackerTableAnnotationComposer,
          $$IncentiveTrackerTableCreateCompanionBuilder,
          $$IncentiveTrackerTableUpdateCompanionBuilder,
          (
            IncentiveTrackerData,
            BaseReferences<
              _$AppDatabase,
              $IncentiveTrackerTable,
              IncentiveTrackerData
            >,
          ),
          IncentiveTrackerData,
          PrefetchHooks Function()
        > {
  $$IncentiveTrackerTableTableManager(
    _$AppDatabase db,
    $IncentiveTrackerTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncentiveTrackerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncentiveTrackerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncentiveTrackerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> relatedType = const Value.absent(),
                Value<int?> relatedId = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<double> expectedAmount = const Value.absent(),
                Value<double> receivedAmount = const Value.absent(),
                Value<String> expectedDate = const Value.absent(),
                Value<String?> receivedDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => IncentiveTrackerCompanion(
                id: id,
                relatedType: relatedType,
                relatedId: relatedId,
                bankName: bankName,
                expectedAmount: expectedAmount,
                receivedAmount: receivedAmount,
                expectedDate: expectedDate,
                receivedDate: receivedDate,
                status: status,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> relatedType = const Value.absent(),
                Value<int?> relatedId = const Value.absent(),
                required String bankName,
                required double expectedAmount,
                Value<double> receivedAmount = const Value.absent(),
                required String expectedDate,
                Value<String?> receivedDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => IncentiveTrackerCompanion.insert(
                id: id,
                relatedType: relatedType,
                relatedId: relatedId,
                bankName: bankName,
                expectedAmount: expectedAmount,
                receivedAmount: receivedAmount,
                expectedDate: expectedDate,
                receivedDate: receivedDate,
                status: status,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IncentiveTrackerTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IncentiveTrackerTable,
      IncentiveTrackerData,
      $$IncentiveTrackerTableFilterComposer,
      $$IncentiveTrackerTableOrderingComposer,
      $$IncentiveTrackerTableAnnotationComposer,
      $$IncentiveTrackerTableCreateCompanionBuilder,
      $$IncentiveTrackerTableUpdateCompanionBuilder,
      (
        IncentiveTrackerData,
        BaseReferences<
          _$AppDatabase,
          $IncentiveTrackerTable,
          IncentiveTrackerData
        >,
      ),
      IncentiveTrackerData,
      PrefetchHooks Function()
    >;
typedef $$InsuranceTrackerTableCreateCompanionBuilder =
    InsuranceTrackerCompanion Function({
      Value<int> id,
      required String ownerName,
      required String insurer,
      required String policyType,
      required String policyNumber,
      required double premiumAmount,
      Value<double> coverageAmount,
      required String dueDate,
      Value<String> status,
      Value<String?> notes,
    });
typedef $$InsuranceTrackerTableUpdateCompanionBuilder =
    InsuranceTrackerCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> insurer,
      Value<String> policyType,
      Value<String> policyNumber,
      Value<double> premiumAmount,
      Value<double> coverageAmount,
      Value<String> dueDate,
      Value<String> status,
      Value<String?> notes,
    });

class $$InsuranceTrackerTableFilterComposer
    extends Composer<_$AppDatabase, $InsuranceTrackerTable> {
  $$InsuranceTrackerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get insurer => $composableBuilder(
    column: $table.insurer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get policyType => $composableBuilder(
    column: $table.policyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get policyNumber => $composableBuilder(
    column: $table.policyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get premiumAmount => $composableBuilder(
    column: $table.premiumAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get coverageAmount => $composableBuilder(
    column: $table.coverageAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InsuranceTrackerTableOrderingComposer
    extends Composer<_$AppDatabase, $InsuranceTrackerTable> {
  $$InsuranceTrackerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insurer => $composableBuilder(
    column: $table.insurer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get policyType => $composableBuilder(
    column: $table.policyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get policyNumber => $composableBuilder(
    column: $table.policyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get premiumAmount => $composableBuilder(
    column: $table.premiumAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get coverageAmount => $composableBuilder(
    column: $table.coverageAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InsuranceTrackerTableAnnotationComposer
    extends Composer<_$AppDatabase, $InsuranceTrackerTable> {
  $$InsuranceTrackerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get insurer =>
      $composableBuilder(column: $table.insurer, builder: (column) => column);

  GeneratedColumn<String> get policyType => $composableBuilder(
    column: $table.policyType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get policyNumber => $composableBuilder(
    column: $table.policyNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get premiumAmount => $composableBuilder(
    column: $table.premiumAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get coverageAmount => $composableBuilder(
    column: $table.coverageAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$InsuranceTrackerTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InsuranceTrackerTable,
          InsuranceTrackerData,
          $$InsuranceTrackerTableFilterComposer,
          $$InsuranceTrackerTableOrderingComposer,
          $$InsuranceTrackerTableAnnotationComposer,
          $$InsuranceTrackerTableCreateCompanionBuilder,
          $$InsuranceTrackerTableUpdateCompanionBuilder,
          (
            InsuranceTrackerData,
            BaseReferences<
              _$AppDatabase,
              $InsuranceTrackerTable,
              InsuranceTrackerData
            >,
          ),
          InsuranceTrackerData,
          PrefetchHooks Function()
        > {
  $$InsuranceTrackerTableTableManager(
    _$AppDatabase db,
    $InsuranceTrackerTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InsuranceTrackerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InsuranceTrackerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InsuranceTrackerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> insurer = const Value.absent(),
                Value<String> policyType = const Value.absent(),
                Value<String> policyNumber = const Value.absent(),
                Value<double> premiumAmount = const Value.absent(),
                Value<double> coverageAmount = const Value.absent(),
                Value<String> dueDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => InsuranceTrackerCompanion(
                id: id,
                ownerName: ownerName,
                insurer: insurer,
                policyType: policyType,
                policyNumber: policyNumber,
                premiumAmount: premiumAmount,
                coverageAmount: coverageAmount,
                dueDate: dueDate,
                status: status,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String insurer,
                required String policyType,
                required String policyNumber,
                required double premiumAmount,
                Value<double> coverageAmount = const Value.absent(),
                required String dueDate,
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => InsuranceTrackerCompanion.insert(
                id: id,
                ownerName: ownerName,
                insurer: insurer,
                policyType: policyType,
                policyNumber: policyNumber,
                premiumAmount: premiumAmount,
                coverageAmount: coverageAmount,
                dueDate: dueDate,
                status: status,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InsuranceTrackerTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InsuranceTrackerTable,
      InsuranceTrackerData,
      $$InsuranceTrackerTableFilterComposer,
      $$InsuranceTrackerTableOrderingComposer,
      $$InsuranceTrackerTableAnnotationComposer,
      $$InsuranceTrackerTableCreateCompanionBuilder,
      $$InsuranceTrackerTableUpdateCompanionBuilder,
      (
        InsuranceTrackerData,
        BaseReferences<
          _$AppDatabase,
          $InsuranceTrackerTable,
          InsuranceTrackerData
        >,
      ),
      InsuranceTrackerData,
      PrefetchHooks Function()
    >;
typedef $$PhysicalAssetsTableCreateCompanionBuilder =
    PhysicalAssetsCompanion Function({
      Value<int> id,
      required String ownerName,
      required String assetType,
      Value<double> quantity,
      required double purchaseRate,
      required double currentValue,
      required String purchaseDate,
      Value<String?> notes,
    });
typedef $$PhysicalAssetsTableUpdateCompanionBuilder =
    PhysicalAssetsCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> assetType,
      Value<double> quantity,
      Value<double> purchaseRate,
      Value<double> currentValue,
      Value<String> purchaseDate,
      Value<String?> notes,
    });

class $$PhysicalAssetsTableFilterComposer
    extends Composer<_$AppDatabase, $PhysicalAssetsTable> {
  $$PhysicalAssetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchaseRate => $composableBuilder(
    column: $table.purchaseRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PhysicalAssetsTableOrderingComposer
    extends Composer<_$AppDatabase, $PhysicalAssetsTable> {
  $$PhysicalAssetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetType => $composableBuilder(
    column: $table.assetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchaseRate => $composableBuilder(
    column: $table.purchaseRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhysicalAssetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhysicalAssetsTable> {
  $$PhysicalAssetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get assetType =>
      $composableBuilder(column: $table.assetType, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get purchaseRate => $composableBuilder(
    column: $table.purchaseRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$PhysicalAssetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhysicalAssetsTable,
          PhysicalAsset,
          $$PhysicalAssetsTableFilterComposer,
          $$PhysicalAssetsTableOrderingComposer,
          $$PhysicalAssetsTableAnnotationComposer,
          $$PhysicalAssetsTableCreateCompanionBuilder,
          $$PhysicalAssetsTableUpdateCompanionBuilder,
          (
            PhysicalAsset,
            BaseReferences<_$AppDatabase, $PhysicalAssetsTable, PhysicalAsset>,
          ),
          PhysicalAsset,
          PrefetchHooks Function()
        > {
  $$PhysicalAssetsTableTableManager(
    _$AppDatabase db,
    $PhysicalAssetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhysicalAssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhysicalAssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhysicalAssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> assetType = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> purchaseRate = const Value.absent(),
                Value<double> currentValue = const Value.absent(),
                Value<String> purchaseDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PhysicalAssetsCompanion(
                id: id,
                ownerName: ownerName,
                assetType: assetType,
                quantity: quantity,
                purchaseRate: purchaseRate,
                currentValue: currentValue,
                purchaseDate: purchaseDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String assetType,
                Value<double> quantity = const Value.absent(),
                required double purchaseRate,
                required double currentValue,
                required String purchaseDate,
                Value<String?> notes = const Value.absent(),
              }) => PhysicalAssetsCompanion.insert(
                id: id,
                ownerName: ownerName,
                assetType: assetType,
                quantity: quantity,
                purchaseRate: purchaseRate,
                currentValue: currentValue,
                purchaseDate: purchaseDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PhysicalAssetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhysicalAssetsTable,
      PhysicalAsset,
      $$PhysicalAssetsTableFilterComposer,
      $$PhysicalAssetsTableOrderingComposer,
      $$PhysicalAssetsTableAnnotationComposer,
      $$PhysicalAssetsTableCreateCompanionBuilder,
      $$PhysicalAssetsTableUpdateCompanionBuilder,
      (
        PhysicalAsset,
        BaseReferences<_$AppDatabase, $PhysicalAssetsTable, PhysicalAsset>,
      ),
      PhysicalAsset,
      PrefetchHooks Function()
    >;
typedef $$EpfAccountTableCreateCompanionBuilder =
    EpfAccountCompanion Function({
      Value<int> id,
      required String ownerName,
      required String uan,
      required double balance,
      required String asOfDate,
      Value<String?> notes,
    });
typedef $$EpfAccountTableUpdateCompanionBuilder =
    EpfAccountCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> uan,
      Value<double> balance,
      Value<String> asOfDate,
      Value<String?> notes,
    });

class $$EpfAccountTableFilterComposer
    extends Composer<_$AppDatabase, $EpfAccountTable> {
  $$EpfAccountTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uan => $composableBuilder(
    column: $table.uan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asOfDate => $composableBuilder(
    column: $table.asOfDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EpfAccountTableOrderingComposer
    extends Composer<_$AppDatabase, $EpfAccountTable> {
  $$EpfAccountTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uan => $composableBuilder(
    column: $table.uan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asOfDate => $composableBuilder(
    column: $table.asOfDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EpfAccountTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpfAccountTable> {
  $$EpfAccountTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get uan =>
      $composableBuilder(column: $table.uan, builder: (column) => column);

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<String> get asOfDate =>
      $composableBuilder(column: $table.asOfDate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$EpfAccountTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpfAccountTable,
          EpfAccountData,
          $$EpfAccountTableFilterComposer,
          $$EpfAccountTableOrderingComposer,
          $$EpfAccountTableAnnotationComposer,
          $$EpfAccountTableCreateCompanionBuilder,
          $$EpfAccountTableUpdateCompanionBuilder,
          (
            EpfAccountData,
            BaseReferences<_$AppDatabase, $EpfAccountTable, EpfAccountData>,
          ),
          EpfAccountData,
          PrefetchHooks Function()
        > {
  $$EpfAccountTableTableManager(_$AppDatabase db, $EpfAccountTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpfAccountTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpfAccountTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EpfAccountTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> uan = const Value.absent(),
                Value<double> balance = const Value.absent(),
                Value<String> asOfDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => EpfAccountCompanion(
                id: id,
                ownerName: ownerName,
                uan: uan,
                balance: balance,
                asOfDate: asOfDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String uan,
                required double balance,
                required String asOfDate,
                Value<String?> notes = const Value.absent(),
              }) => EpfAccountCompanion.insert(
                id: id,
                ownerName: ownerName,
                uan: uan,
                balance: balance,
                asOfDate: asOfDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EpfAccountTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpfAccountTable,
      EpfAccountData,
      $$EpfAccountTableFilterComposer,
      $$EpfAccountTableOrderingComposer,
      $$EpfAccountTableAnnotationComposer,
      $$EpfAccountTableCreateCompanionBuilder,
      $$EpfAccountTableUpdateCompanionBuilder,
      (
        EpfAccountData,
        BaseReferences<_$AppDatabase, $EpfAccountTable, EpfAccountData>,
      ),
      EpfAccountData,
      PrefetchHooks Function()
    >;
typedef $$PpfAccountTableCreateCompanionBuilder =
    PpfAccountCompanion Function({
      Value<int> id,
      required String ownerName,
      required String accountNumber,
      required double balance,
      required String asOfDate,
      required String maturityDate,
      Value<String?> notes,
    });
typedef $$PpfAccountTableUpdateCompanionBuilder =
    PpfAccountCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> accountNumber,
      Value<double> balance,
      Value<String> asOfDate,
      Value<String> maturityDate,
      Value<String?> notes,
    });

class $$PpfAccountTableFilterComposer
    extends Composer<_$AppDatabase, $PpfAccountTable> {
  $$PpfAccountTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asOfDate => $composableBuilder(
    column: $table.asOfDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PpfAccountTableOrderingComposer
    extends Composer<_$AppDatabase, $PpfAccountTable> {
  $$PpfAccountTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asOfDate => $composableBuilder(
    column: $table.asOfDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PpfAccountTableAnnotationComposer
    extends Composer<_$AppDatabase, $PpfAccountTable> {
  $$PpfAccountTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<String> get asOfDate =>
      $composableBuilder(column: $table.asOfDate, builder: (column) => column);

  GeneratedColumn<String> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$PpfAccountTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PpfAccountTable,
          PpfAccountData,
          $$PpfAccountTableFilterComposer,
          $$PpfAccountTableOrderingComposer,
          $$PpfAccountTableAnnotationComposer,
          $$PpfAccountTableCreateCompanionBuilder,
          $$PpfAccountTableUpdateCompanionBuilder,
          (
            PpfAccountData,
            BaseReferences<_$AppDatabase, $PpfAccountTable, PpfAccountData>,
          ),
          PpfAccountData,
          PrefetchHooks Function()
        > {
  $$PpfAccountTableTableManager(_$AppDatabase db, $PpfAccountTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PpfAccountTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PpfAccountTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PpfAccountTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> accountNumber = const Value.absent(),
                Value<double> balance = const Value.absent(),
                Value<String> asOfDate = const Value.absent(),
                Value<String> maturityDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PpfAccountCompanion(
                id: id,
                ownerName: ownerName,
                accountNumber: accountNumber,
                balance: balance,
                asOfDate: asOfDate,
                maturityDate: maturityDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String accountNumber,
                required double balance,
                required String asOfDate,
                required String maturityDate,
                Value<String?> notes = const Value.absent(),
              }) => PpfAccountCompanion.insert(
                id: id,
                ownerName: ownerName,
                accountNumber: accountNumber,
                balance: balance,
                asOfDate: asOfDate,
                maturityDate: maturityDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PpfAccountTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PpfAccountTable,
      PpfAccountData,
      $$PpfAccountTableFilterComposer,
      $$PpfAccountTableOrderingComposer,
      $$PpfAccountTableAnnotationComposer,
      $$PpfAccountTableCreateCompanionBuilder,
      $$PpfAccountTableUpdateCompanionBuilder,
      (
        PpfAccountData,
        BaseReferences<_$AppDatabase, $PpfAccountTable, PpfAccountData>,
      ),
      PpfAccountData,
      PrefetchHooks Function()
    >;
typedef $$EquityHoldingTableCreateCompanionBuilder =
    EquityHoldingCompanion Function({
      Value<int> id,
      required String ownerName,
      required String instrumentName,
      Value<String> instrumentType,
      required double qty,
      required double investedAmount,
      required double currentValue,
      required String asOfDate,
      Value<String?> notes,
    });
typedef $$EquityHoldingTableUpdateCompanionBuilder =
    EquityHoldingCompanion Function({
      Value<int> id,
      Value<String> ownerName,
      Value<String> instrumentName,
      Value<String> instrumentType,
      Value<double> qty,
      Value<double> investedAmount,
      Value<double> currentValue,
      Value<String> asOfDate,
      Value<String?> notes,
    });

class $$EquityHoldingTableFilterComposer
    extends Composer<_$AppDatabase, $EquityHoldingTable> {
  $$EquityHoldingTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get investedAmount => $composableBuilder(
    column: $table.investedAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asOfDate => $composableBuilder(
    column: $table.asOfDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EquityHoldingTableOrderingComposer
    extends Composer<_$AppDatabase, $EquityHoldingTable> {
  $$EquityHoldingTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get investedAmount => $composableBuilder(
    column: $table.investedAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asOfDate => $composableBuilder(
    column: $table.asOfDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EquityHoldingTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquityHoldingTable> {
  $$EquityHoldingTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get investedAmount => $composableBuilder(
    column: $table.investedAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get asOfDate =>
      $composableBuilder(column: $table.asOfDate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$EquityHoldingTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquityHoldingTable,
          EquityHoldingData,
          $$EquityHoldingTableFilterComposer,
          $$EquityHoldingTableOrderingComposer,
          $$EquityHoldingTableAnnotationComposer,
          $$EquityHoldingTableCreateCompanionBuilder,
          $$EquityHoldingTableUpdateCompanionBuilder,
          (
            EquityHoldingData,
            BaseReferences<
              _$AppDatabase,
              $EquityHoldingTable,
              EquityHoldingData
            >,
          ),
          EquityHoldingData,
          PrefetchHooks Function()
        > {
  $$EquityHoldingTableTableManager(_$AppDatabase db, $EquityHoldingTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquityHoldingTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquityHoldingTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquityHoldingTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> instrumentName = const Value.absent(),
                Value<String> instrumentType = const Value.absent(),
                Value<double> qty = const Value.absent(),
                Value<double> investedAmount = const Value.absent(),
                Value<double> currentValue = const Value.absent(),
                Value<String> asOfDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => EquityHoldingCompanion(
                id: id,
                ownerName: ownerName,
                instrumentName: instrumentName,
                instrumentType: instrumentType,
                qty: qty,
                investedAmount: investedAmount,
                currentValue: currentValue,
                asOfDate: asOfDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerName,
                required String instrumentName,
                Value<String> instrumentType = const Value.absent(),
                required double qty,
                required double investedAmount,
                required double currentValue,
                required String asOfDate,
                Value<String?> notes = const Value.absent(),
              }) => EquityHoldingCompanion.insert(
                id: id,
                ownerName: ownerName,
                instrumentName: instrumentName,
                instrumentType: instrumentType,
                qty: qty,
                investedAmount: investedAmount,
                currentValue: currentValue,
                asOfDate: asOfDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EquityHoldingTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquityHoldingTable,
      EquityHoldingData,
      $$EquityHoldingTableFilterComposer,
      $$EquityHoldingTableOrderingComposer,
      $$EquityHoldingTableAnnotationComposer,
      $$EquityHoldingTableCreateCompanionBuilder,
      $$EquityHoldingTableUpdateCompanionBuilder,
      (
        EquityHoldingData,
        BaseReferences<_$AppDatabase, $EquityHoldingTable, EquityHoldingData>,
      ),
      EquityHoldingData,
      PrefetchHooks Function()
    >;
typedef $$FamilyMembersTableCreateCompanionBuilder =
    FamilyMembersCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> relation,
      Value<String?> notes,
    });
typedef $$FamilyMembersTableUpdateCompanionBuilder =
    FamilyMembersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> relation,
      Value<String?> notes,
    });

class $$FamilyMembersTableFilterComposer
    extends Composer<_$AppDatabase, $FamilyMembersTable> {
  $$FamilyMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relation => $composableBuilder(
    column: $table.relation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FamilyMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $FamilyMembersTable> {
  $$FamilyMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relation => $composableBuilder(
    column: $table.relation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FamilyMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamilyMembersTable> {
  $$FamilyMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get relation =>
      $composableBuilder(column: $table.relation, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$FamilyMembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FamilyMembersTable,
          FamilyMember,
          $$FamilyMembersTableFilterComposer,
          $$FamilyMembersTableOrderingComposer,
          $$FamilyMembersTableAnnotationComposer,
          $$FamilyMembersTableCreateCompanionBuilder,
          $$FamilyMembersTableUpdateCompanionBuilder,
          (
            FamilyMember,
            BaseReferences<_$AppDatabase, $FamilyMembersTable, FamilyMember>,
          ),
          FamilyMember,
          PrefetchHooks Function()
        > {
  $$FamilyMembersTableTableManager(_$AppDatabase db, $FamilyMembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamilyMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamilyMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamilyMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> relation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => FamilyMembersCompanion(
                id: id,
                name: name,
                relation: relation,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> relation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => FamilyMembersCompanion.insert(
                id: id,
                name: name,
                relation: relation,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FamilyMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FamilyMembersTable,
      FamilyMember,
      $$FamilyMembersTableFilterComposer,
      $$FamilyMembersTableOrderingComposer,
      $$FamilyMembersTableAnnotationComposer,
      $$FamilyMembersTableCreateCompanionBuilder,
      $$FamilyMembersTableUpdateCompanionBuilder,
      (
        FamilyMember,
        BaseReferences<_$AppDatabase, $FamilyMembersTable, FamilyMember>,
      ),
      FamilyMember,
      PrefetchHooks Function()
    >;
typedef $$AppAlertsTableCreateCompanionBuilder =
    AppAlertsCompanion Function({
      Value<int> id,
      required String alertType,
      required String title,
      required String message,
      Value<String?> relatedEntityType,
      Value<int?> relatedEntityId,
      required String dueDate,
      Value<String> status,
      Value<String> createdAt,
    });
typedef $$AppAlertsTableUpdateCompanionBuilder =
    AppAlertsCompanion Function({
      Value<int> id,
      Value<String> alertType,
      Value<String> title,
      Value<String> message,
      Value<String?> relatedEntityType,
      Value<int?> relatedEntityId,
      Value<String> dueDate,
      Value<String> status,
      Value<String> createdAt,
    });

class $$AppAlertsTableFilterComposer
    extends Composer<_$AppDatabase, $AppAlertsTable> {
  $$AppAlertsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alertType => $composableBuilder(
    column: $table.alertType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relatedEntityType => $composableBuilder(
    column: $table.relatedEntityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppAlertsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppAlertsTable> {
  $$AppAlertsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alertType => $composableBuilder(
    column: $table.alertType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relatedEntityType => $composableBuilder(
    column: $table.relatedEntityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppAlertsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppAlertsTable> {
  $$AppAlertsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get alertType =>
      $composableBuilder(column: $table.alertType, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<String> get relatedEntityType => $composableBuilder(
    column: $table.relatedEntityType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AppAlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppAlertsTable,
          AppAlert,
          $$AppAlertsTableFilterComposer,
          $$AppAlertsTableOrderingComposer,
          $$AppAlertsTableAnnotationComposer,
          $$AppAlertsTableCreateCompanionBuilder,
          $$AppAlertsTableUpdateCompanionBuilder,
          (AppAlert, BaseReferences<_$AppDatabase, $AppAlertsTable, AppAlert>),
          AppAlert,
          PrefetchHooks Function()
        > {
  $$AppAlertsTableTableManager(_$AppDatabase db, $AppAlertsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppAlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppAlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppAlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> alertType = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<String?> relatedEntityType = const Value.absent(),
                Value<int?> relatedEntityId = const Value.absent(),
                Value<String> dueDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => AppAlertsCompanion(
                id: id,
                alertType: alertType,
                title: title,
                message: message,
                relatedEntityType: relatedEntityType,
                relatedEntityId: relatedEntityId,
                dueDate: dueDate,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String alertType,
                required String title,
                required String message,
                Value<String?> relatedEntityType = const Value.absent(),
                Value<int?> relatedEntityId = const Value.absent(),
                required String dueDate,
                Value<String> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => AppAlertsCompanion.insert(
                id: id,
                alertType: alertType,
                title: title,
                message: message,
                relatedEntityType: relatedEntityType,
                relatedEntityId: relatedEntityId,
                dueDate: dueDate,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppAlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppAlertsTable,
      AppAlert,
      $$AppAlertsTableFilterComposer,
      $$AppAlertsTableOrderingComposer,
      $$AppAlertsTableAnnotationComposer,
      $$AppAlertsTableCreateCompanionBuilder,
      $$AppAlertsTableUpdateCompanionBuilder,
      (AppAlert, BaseReferences<_$AppDatabase, $AppAlertsTable, AppAlert>),
      AppAlert,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FdMasterTableTableManager get fdMaster =>
      $$FdMasterTableTableManager(_db, _db.fdMaster);
  $$RdMasterTableTableManager get rdMaster =>
      $$RdMasterTableTableManager(_db, _db.rdMaster);
  $$LoanMasterTableTableManager get loanMaster =>
      $$LoanMasterTableTableManager(_db, _db.loanMaster);
  $$FdLoanLinkTableTableManager get fdLoanLink =>
      $$FdLoanLinkTableTableManager(_db, _db.fdLoanLink);
  $$BondMasterTableTableManager get bondMaster =>
      $$BondMasterTableTableManager(_db, _db.bondMaster);
  $$IncentiveTrackerTableTableManager get incentiveTracker =>
      $$IncentiveTrackerTableTableManager(_db, _db.incentiveTracker);
  $$InsuranceTrackerTableTableManager get insuranceTracker =>
      $$InsuranceTrackerTableTableManager(_db, _db.insuranceTracker);
  $$PhysicalAssetsTableTableManager get physicalAssets =>
      $$PhysicalAssetsTableTableManager(_db, _db.physicalAssets);
  $$EpfAccountTableTableManager get epfAccount =>
      $$EpfAccountTableTableManager(_db, _db.epfAccount);
  $$PpfAccountTableTableManager get ppfAccount =>
      $$PpfAccountTableTableManager(_db, _db.ppfAccount);
  $$EquityHoldingTableTableManager get equityHolding =>
      $$EquityHoldingTableTableManager(_db, _db.equityHolding);
  $$FamilyMembersTableTableManager get familyMembers =>
      $$FamilyMembersTableTableManager(_db, _db.familyMembers);
  $$AppAlertsTableTableManager get appAlerts =>
      $$AppAlertsTableTableManager(_db, _db.appAlerts);
}
