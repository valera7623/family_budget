// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_contribution_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetGoalContributionRecordCollection on Isar {
  IsarCollection<GoalContributionRecord> get goalContributionRecords =>
      this.collection();
}

const GoalContributionRecordSchema = CollectionSchema(
  name: r'GoalContributionRecord',
  id: 4742258785035727945,
  properties: {
    r'amountKopecks': PropertySchema(
      id: 0,
      name: r'amountKopecks',
      type: IsarType.long,
    ),
    r'comment': PropertySchema(id: 1, name: r'comment', type: IsarType.string),
    r'createdAt': PropertySchema(
      id: 2,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'dateKey': PropertySchema(id: 3, name: r'dateKey', type: IsarType.long),
    r'goalId': PropertySchema(id: 4, name: r'goalId', type: IsarType.long),
  },

  estimateSize: _goalContributionRecordEstimateSize,
  serialize: _goalContributionRecordSerialize,
  deserialize: _goalContributionRecordDeserialize,
  deserializeProp: _goalContributionRecordDeserializeProp,
  idName: r'id',
  indexes: {
    r'goalId': IndexSchema(
      id: 2738626632585230611,
      name: r'goalId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'goalId',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
    r'dateKey': IndexSchema(
      id: 7975223786082927131,
      name: r'dateKey',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'dateKey',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _goalContributionRecordGetId,
  getLinks: _goalContributionRecordGetLinks,
  attach: _goalContributionRecordAttach,
  version: '3.4.1',
);

int _goalContributionRecordEstimateSize(
  GoalContributionRecord object,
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

void _goalContributionRecordSerialize(
  GoalContributionRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amountKopecks);
  writer.writeString(offsets[1], object.comment);
  writer.writeDateTime(offsets[2], object.createdAt);
  writer.writeLong(offsets[3], object.dateKey);
  writer.writeLong(offsets[4], object.goalId);
}

GoalContributionRecord _goalContributionRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GoalContributionRecord();
  object.amountKopecks = reader.readLong(offsets[0]);
  object.comment = reader.readStringOrNull(offsets[1]);
  object.createdAt = reader.readDateTime(offsets[2]);
  object.dateKey = reader.readLong(offsets[3]);
  object.goalId = reader.readLong(offsets[4]);
  object.id = id;
  return object;
}

P _goalContributionRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _goalContributionRecordGetId(GoalContributionRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _goalContributionRecordGetLinks(
  GoalContributionRecord object,
) {
  return [];
}

void _goalContributionRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  GoalContributionRecord object,
) {
  object.id = id;
}

extension GoalContributionRecordQueryWhereSort
    on QueryBuilder<GoalContributionRecord, GoalContributionRecord, QWhere> {
  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterWhere>
  anyGoalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'goalId'),
      );
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterWhere>
  anyDateKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'dateKey'),
      );
    });
  }
}

extension GoalContributionRecordQueryWhere
    on
        QueryBuilder<
          GoalContributionRecord,
          GoalContributionRecord,
          QWhereClause
        > {
  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  goalIdEqualTo(int goalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'goalId', value: [goalId]),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  goalIdNotEqualTo(int goalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'goalId',
                lower: [],
                upper: [goalId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'goalId',
                lower: [goalId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'goalId',
                lower: [goalId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'goalId',
                lower: [],
                upper: [goalId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  goalIdGreaterThan(int goalId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'goalId',
          lower: [goalId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  goalIdLessThan(int goalId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'goalId',
          lower: [],
          upper: [goalId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  goalIdBetween(
    int lowerGoalId,
    int upperGoalId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'goalId',
          lower: [lowerGoalId],
          includeLower: includeLower,
          upper: [upperGoalId],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  dateKeyEqualTo(int dateKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'dateKey', value: [dateKey]),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  dateKeyNotEqualTo(int dateKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'dateKey',
                lower: [],
                upper: [dateKey],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'dateKey',
                lower: [dateKey],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'dateKey',
                lower: [dateKey],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'dateKey',
                lower: [],
                upper: [dateKey],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  dateKeyGreaterThan(int dateKey, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'dateKey',
          lower: [dateKey],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  dateKeyLessThan(int dateKey, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'dateKey',
          lower: [],
          upper: [dateKey],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterWhereClause
  >
  dateKeyBetween(
    int lowerDateKey,
    int upperDateKey, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'dateKey',
          lower: [lowerDateKey],
          includeLower: includeLower,
          upper: [upperDateKey],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension GoalContributionRecordQueryFilter
    on
        QueryBuilder<
          GoalContributionRecord,
          GoalContributionRecord,
          QFilterCondition
        > {
  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  amountKopecksEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amountKopecks', value: value),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  commentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'comment'),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  commentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'comment'),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  commentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'comment', value: ''),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  commentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'comment', value: ''),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  dateKeyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'dateKey', value: value),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  dateKeyGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dateKey',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  dateKeyLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dateKey',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  dateKeyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dateKey',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  goalIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'goalId', value: value),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  goalIdGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'goalId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  goalIdLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'goalId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  goalIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'goalId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    GoalContributionRecord,
    GoalContributionRecord,
    QAfterFilterCondition
  >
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
}

extension GoalContributionRecordQueryObject
    on
        QueryBuilder<
          GoalContributionRecord,
          GoalContributionRecord,
          QFilterCondition
        > {}

extension GoalContributionRecordQueryLinks
    on
        QueryBuilder<
          GoalContributionRecord,
          GoalContributionRecord,
          QFilterCondition
        > {}

extension GoalContributionRecordQuerySortBy
    on QueryBuilder<GoalContributionRecord, GoalContributionRecord, QSortBy> {
  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByAmountKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByAmountKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByComment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByCommentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByDateKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateKey', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByDateKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateKey', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByGoalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalId', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  sortByGoalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalId', Sort.desc);
    });
  }
}

extension GoalContributionRecordQuerySortThenBy
    on
        QueryBuilder<
          GoalContributionRecord,
          GoalContributionRecord,
          QSortThenBy
        > {
  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByAmountKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByAmountKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amountKopecks', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByComment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByCommentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comment', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByDateKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateKey', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByDateKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateKey', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByGoalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalId', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByGoalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalId', Sort.desc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }
}

extension GoalContributionRecordQueryWhereDistinct
    on QueryBuilder<GoalContributionRecord, GoalContributionRecord, QDistinct> {
  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QDistinct>
  distinctByAmountKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amountKopecks');
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QDistinct>
  distinctByComment({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'comment', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QDistinct>
  distinctByDateKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dateKey');
    });
  }

  QueryBuilder<GoalContributionRecord, GoalContributionRecord, QDistinct>
  distinctByGoalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'goalId');
    });
  }
}

extension GoalContributionRecordQueryProperty
    on
        QueryBuilder<
          GoalContributionRecord,
          GoalContributionRecord,
          QQueryProperty
        > {
  QueryBuilder<GoalContributionRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GoalContributionRecord, int, QQueryOperations>
  amountKopecksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amountKopecks');
    });
  }

  QueryBuilder<GoalContributionRecord, String?, QQueryOperations>
  commentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'comment');
    });
  }

  QueryBuilder<GoalContributionRecord, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<GoalContributionRecord, int, QQueryOperations>
  dateKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dateKey');
    });
  }

  QueryBuilder<GoalContributionRecord, int, QQueryOperations> goalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'goalId');
    });
  }
}
