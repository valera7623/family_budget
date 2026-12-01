// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_rule_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetRecurringRuleRecordCollection on Isar {
  IsarCollection<RecurringRuleRecord> get recurringRuleRecords =>
      this.collection();
}

const RecurringRuleRecordSchema = CollectionSchema(
  name: r'RecurringRuleRecord',
  id: -2676076220019400984,
  properties: {
    r'amountKopecks': PropertySchema(
      id: 0,
      name: r'amountKopecks',
      type: IsarType.long,
    ),
    r'categoryId': PropertySchema(
      id: 1,
      name: r'categoryId',
      type: IsarType.long,
    ),
    r'comment': PropertySchema(id: 2, name: r'comment', type: IsarType.string),
    r'confirmMode': PropertySchema(
      id: 3,
      name: r'confirmMode',
      type: IsarType.byte,
      enumMap: _RecurringRuleRecordconfirmModeEnumValueMap,
    ),
    r'createdAt': PropertySchema(
      id: 4,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'dayOfMonth': PropertySchema(
      id: 5,
      name: r'dayOfMonth',
      type: IsarType.long,
    ),
    r'isActive': PropertySchema(id: 6, name: r'isActive', type: IsarType.bool),
    r'lastAppliedMonth': PropertySchema(
      id: 7,
      name: r'lastAppliedMonth',
      type: IsarType.long,
    ),
    r'lastAppliedYear': PropertySchema(
      id: 8,
      name: r'lastAppliedYear',
      type: IsarType.long,
    ),
    r'type': PropertySchema(
      id: 9,
      name: r'type',
      type: IsarType.byte,
      enumMap: _RecurringRuleRecordtypeEnumValueMap,
    ),
  },

  estimateSize: _recurringRuleRecordEstimateSize,
  serialize: _recurringRuleRecordSerialize,
  deserialize: _recurringRuleRecordDeserialize,
  deserializeProp: _recurringRuleRecordDeserializeProp,
  idName: r'id',
  indexes: {
    r'isActive': IndexSchema(
      id: 8092228061260947457,
      name: r'isActive',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'isActive',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _recurringRuleRecordGetId,
  getLinks: _recurringRuleRecordGetLinks,
  attach: _recurringRuleRecordAttach,
  version: '3.4.1',
);

int _recurringRuleRecordEstimateSize(
  RecurringRuleRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.comment;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _recurringRuleRecordSerialize(
  RecurringRuleRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amountKopecks);
  writer.writeLong(offsets[1], object.categoryId);
  writer.writeString(offsets[2], object.comment);
  writer.writeByte(offsets[3], object.confirmMode.index);
  writer.writeDateTime(offsets[4], object.createdAt);
  writer.writeLong(offsets[5], object.dayOfMonth);
  writer.writeBool(offsets[6], object.isActive);
  writer.writeLong(offsets[7], object.lastAppliedMonth);
  writer.writeLong(offsets[8], object.lastAppliedYear);
  writer.writeByte(offsets[9], object.type.index);
}

RecurringRuleRecord _recurringRuleRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RecurringRuleRecord();
  object.amountKopecks = reader.readLong(offsets[0]);
  object.categoryId = reader.readLong(offsets[1]);
  object.comment = reader.readStringOrNull(offsets[2]);
  object.confirmMode =
      _RecurringRuleRecordconfirmModeValueEnumMap[reader.readByteOrNull(
        offsets[3],
      )] ??
      RecurringConfirmMode.automatic;
  object.createdAt = reader.readDateTime(offsets[4]);
  object.dayOfMonth = reader.readLong(offsets[5]);
  object.id = id;
  object.isActive = reader.readBool(offsets[6]);
  object.lastAppliedMonth = reader.readLongOrNull(offsets[7]);
  object.lastAppliedYear = reader.readLongOrNull(offsets[8]);
  object.type =
      _RecurringRuleRecordtypeValueEnumMap[reader.readByteOrNull(offsets[9])] ??
      CashFlowType.expense;
  return object;
}

P _recurringRuleRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (_RecurringRuleRecordconfirmModeValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              RecurringConfirmMode.automatic)
          as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readLongOrNull(offset)) as P;
    case 8:
      return (reader.readLongOrNull(offset)) as P;
    case 9:
      return (_RecurringRuleRecordtypeValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              CashFlowType.expense)
          as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _RecurringRuleRecordconfirmModeEnumValueMap = {
  'automatic': 0,
  'manual': 1,
};
const _RecurringRuleRecordconfirmModeValueEnumMap = {
  0: RecurringConfirmMode.automatic,
  1: RecurringConfirmMode.manual,
};
const _RecurringRuleRecordtypeEnumValueMap = {'expense': 0, 'income': 1};
const _RecurringRuleRecordtypeValueEnumMap = {
  0: CashFlowType.expense,
  1: CashFlowType.income,
};

Id _recurringRuleRecordGetId(RecurringRuleRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _recurringRuleRecordGetLinks(
  RecurringRuleRecord object,
) {
  return [];
}

void _recurringRuleRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  RecurringRuleRecord object,
) {
  object.id = id;
}

extension RecurringRuleRecordQueryWhereSort
    on QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QWhere> {
  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhere>
  anyIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'isActive'),
      );
    });
  }
}

extension RecurringRuleRecordQueryWhere
    on QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QWhereClause> {
  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  isActiveEqualTo(bool isActive) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'isActive', value: [isActive]),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterWhereClause>
  isActiveNotEqualTo(bool isActive) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isActive',
                lower: [],
                upper: [isActive],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isActive',
                lower: [isActive],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isActive',
                lower: [isActive],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isActive',
                lower: [],
                upper: [isActive],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension RecurringRuleRecordQueryFilter
    on
        QueryBuilder<
          RecurringRuleRecord,
          RecurringRuleRecord,
          QFilterCondition
        > {
  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  amountKopecksEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amountKopecks', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  amountKopecksGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amountKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  amountKopecksLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amountKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  amountKopecksBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amountKopecks',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  categoryIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'categoryId', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  categoryIdGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'categoryId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  categoryIdLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'categoryId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  categoryIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'categoryId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'comment'),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'comment'),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'comment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'comment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'comment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'comment',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'comment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'comment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'comment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'comment',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'comment', value: ''),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  commentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'comment', value: ''),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  confirmModeEqualTo(RecurringConfirmMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'confirmMode', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  confirmModeGreaterThan(RecurringConfirmMode value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'confirmMode',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  confirmModeLessThan(RecurringConfirmMode value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'confirmMode',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  confirmModeBetween(
    RecurringConfirmMode lower,
    RecurringConfirmMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'confirmMode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  dayOfMonthEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'dayOfMonth', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  dayOfMonthGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dayOfMonth',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  dayOfMonthLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dayOfMonth',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  dayOfMonthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dayOfMonth',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedMonthIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastAppliedMonth'),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedMonthIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastAppliedMonth'),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedMonthEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastAppliedMonth', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedMonthGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastAppliedMonth',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedMonthLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastAppliedMonth',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedMonthBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastAppliedMonth',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedYearIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastAppliedYear'),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedYearIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastAppliedYear'),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedYearEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastAppliedYear', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedYearGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastAppliedYear',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedYearLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastAppliedYear',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  lastAppliedYearBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastAppliedYear',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  typeEqualTo(CashFlowType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'type', value: value),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  typeGreaterThan(CashFlowType value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'type',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  typeLessThan(CashFlowType value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'type',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterFilterCondition>
  typeBetween(
    CashFlowType lower,
    CashFlowType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'type',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension RecurringRuleRecordQueryObject
    on
        QueryBuilder<
          RecurringRuleRecord,
          RecurringRuleRecord,
          QFilterCondition
        > {}

extension RecurringRuleRecordQueryLinks
    on
        QueryBuilder<
          RecurringRuleRecord,
          RecurringRuleRecord,
          QFilterCondition
        > {}

extension RecurringRuleRecordQuerySortBy
    on QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QSortBy> {
  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByAmountKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByAmountKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByComment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByCommentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByConfirmMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confirmMode', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByConfirmModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confirmMode', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByDayOfMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayOfMonth', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByDayOfMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayOfMonth', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByLastAppliedMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedMonth', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByLastAppliedMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedMonth', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByLastAppliedYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedYear', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByLastAppliedYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedYear', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }
}

extension RecurringRuleRecordQuerySortThenBy
    on QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QSortThenBy> {
  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByAmountKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByAmountKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByComment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByCommentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByConfirmMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confirmMode', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByConfirmModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confirmMode', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByDayOfMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayOfMonth', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByDayOfMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayOfMonth', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByLastAppliedMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedMonth', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByLastAppliedMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedMonth', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByLastAppliedYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedYear', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByLastAppliedYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAppliedYear', Sort.desc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QAfterSortBy>
  thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }
}

extension RecurringRuleRecordQueryWhereDistinct
    on QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct> {
  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByAmountKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amountKopecks');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'categoryId');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByComment({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'comment', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByConfirmMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'confirmMode');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByDayOfMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dayOfMonth');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByLastAppliedMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastAppliedMonth');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByLastAppliedYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastAppliedYear');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QDistinct>
  distinctByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type');
    });
  }
}

extension RecurringRuleRecordQueryProperty
    on QueryBuilder<RecurringRuleRecord, RecurringRuleRecord, QQueryProperty> {
  QueryBuilder<RecurringRuleRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RecurringRuleRecord, int, QQueryOperations>
  amountKopecksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amountKopecks');
    });
  }

  QueryBuilder<RecurringRuleRecord, int, QQueryOperations>
  categoryIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categoryId');
    });
  }

  QueryBuilder<RecurringRuleRecord, String?, QQueryOperations>
  commentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'comment');
    });
  }

  QueryBuilder<RecurringRuleRecord, RecurringConfirmMode, QQueryOperations>
  confirmModeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'confirmMode');
    });
  }

  QueryBuilder<RecurringRuleRecord, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<RecurringRuleRecord, int, QQueryOperations>
  dayOfMonthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dayOfMonth');
    });
  }

  QueryBuilder<RecurringRuleRecord, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<RecurringRuleRecord, int?, QQueryOperations>
  lastAppliedMonthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastAppliedMonth');
    });
  }

  QueryBuilder<RecurringRuleRecord, int?, QQueryOperations>
  lastAppliedYearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastAppliedYear');
    });
  }

  QueryBuilder<RecurringRuleRecord, CashFlowType, QQueryOperations>
  typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }
}
