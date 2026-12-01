// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetGoalRecordCollection on Isar {
  IsarCollection<GoalRecord> get goalRecords => this.collection();
}

const GoalRecordSchema = CollectionSchema(
  name: r'GoalRecord',
  id: -248084374006311530,
  properties: {
    r'createdAt': PropertySchema(
      id: 0,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'deadline': PropertySchema(
      id: 1,
      name: r'deadline',
      type: IsarType.dateTime,
    ),
    r'name': PropertySchema(id: 2, name: r'name', type: IsarType.string),
    r'savedKopecks': PropertySchema(
      id: 3,
      name: r'savedKopecks',
      type: IsarType.long,
    ),
    r'targetKopecks': PropertySchema(
      id: 4,
      name: r'targetKopecks',
      type: IsarType.long,
    ),
  },

  estimateSize: _goalRecordEstimateSize,
  serialize: _goalRecordSerialize,
  deserialize: _goalRecordDeserialize,
  deserializeProp: _goalRecordDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _goalRecordGetId,
  getLinks: _goalRecordGetLinks,
  attach: _goalRecordAttach,
  version: '3.4.1',
);

int _goalRecordEstimateSize(
  GoalRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _goalRecordSerialize(
  GoalRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.createdAt);
  writer.writeDateTime(offsets[1], object.deadline);
  writer.writeString(offsets[2], object.name);
  writer.writeLong(offsets[3], object.savedKopecks);
  writer.writeLong(offsets[4], object.targetKopecks);
}

GoalRecord _goalRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GoalRecord();
  object.createdAt = reader.readDateTime(offsets[0]);
  object.deadline = reader.readDateTimeOrNull(offsets[1]);
  object.id = id;
  object.name = reader.readString(offsets[2]);
  object.savedKopecks = reader.readLong(offsets[3]);
  object.targetKopecks = reader.readLong(offsets[4]);
  return object;
}

P _goalRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _goalRecordGetId(GoalRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _goalRecordGetLinks(GoalRecord object) {
  return [];
}

void _goalRecordAttach(IsarCollection<dynamic> col, Id id, GoalRecord object) {
  object.id = id;
}

extension GoalRecordQueryWhereSort
    on QueryBuilder<GoalRecord, GoalRecord, QWhere> {
  QueryBuilder<GoalRecord, GoalRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GoalRecordQueryWhere
    on QueryBuilder<GoalRecord, GoalRecord, QWhereClause> {
  QueryBuilder<GoalRecord, GoalRecord, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterWhereClause> idBetween(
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
}

extension GoalRecordQueryFilter
    on QueryBuilder<GoalRecord, GoalRecord, QFilterCondition> {
  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> createdAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> createdAtBetween(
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> deadlineIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'deadline'),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  deadlineIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'deadline'),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> deadlineEqualTo(
    DateTime? value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deadline', value: value),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  deadlineGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deadline',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> deadlineLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deadline',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> deadlineBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deadline',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> idBetween(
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

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'name',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  savedKopecksEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'savedKopecks', value: value),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  savedKopecksGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'savedKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  savedKopecksLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'savedKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  savedKopecksBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'savedKopecks',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  targetKopecksEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetKopecks', value: value),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  targetKopecksGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'targetKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  targetKopecksLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'targetKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterFilterCondition>
  targetKopecksBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'targetKopecks',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension GoalRecordQueryObject
    on QueryBuilder<GoalRecord, GoalRecord, QFilterCondition> {}

extension GoalRecordQueryLinks
    on QueryBuilder<GoalRecord, GoalRecord, QFilterCondition> {}

extension GoalRecordQuerySortBy
    on QueryBuilder<GoalRecord, GoalRecord, QSortBy> {
  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByDeadline() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deadline', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByDeadlineDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deadline', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortBySavedKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'savedKopecks', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortBySavedKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'savedKopecks', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByTargetKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetKopecks', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> sortByTargetKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetKopecks', Sort.desc);
    });
  }
}

extension GoalRecordQuerySortThenBy
    on QueryBuilder<GoalRecord, GoalRecord, QSortThenBy> {
  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByDeadline() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deadline', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByDeadlineDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deadline', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenBySavedKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'savedKopecks', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenBySavedKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'savedKopecks', Sort.desc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByTargetKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetKopecks', Sort.asc);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QAfterSortBy> thenByTargetKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetKopecks', Sort.desc);
    });
  }
}

extension GoalRecordQueryWhereDistinct
    on QueryBuilder<GoalRecord, GoalRecord, QDistinct> {
  QueryBuilder<GoalRecord, GoalRecord, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QDistinct> distinctByDeadline() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deadline');
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QDistinct> distinctBySavedKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'savedKopecks');
    });
  }

  QueryBuilder<GoalRecord, GoalRecord, QDistinct> distinctByTargetKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetKopecks');
    });
  }
}

extension GoalRecordQueryProperty
    on QueryBuilder<GoalRecord, GoalRecord, QQueryProperty> {
  QueryBuilder<GoalRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GoalRecord, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<GoalRecord, DateTime?, QQueryOperations> deadlineProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deadline');
    });
  }

  QueryBuilder<GoalRecord, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<GoalRecord, int, QQueryOperations> savedKopecksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'savedKopecks');
    });
  }

  QueryBuilder<GoalRecord, int, QQueryOperations> targetKopecksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetKopecks');
    });
  }
}
