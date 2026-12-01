// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetBudgetLimitRecordCollection on Isar {
  IsarCollection<BudgetLimitRecord> get budgetLimitRecords => this.collection();
}

const BudgetLimitRecordSchema = CollectionSchema(
  name: r'BudgetLimitRecord',
  id: 6512644976817865736,
  properties: {
    r'categoryId': PropertySchema(
      id: 0,
      name: r'categoryId',
      type: IsarType.long,
    ),
    r'limitKopecks': PropertySchema(
      id: 1,
      name: r'limitKopecks',
      type: IsarType.long,
    ),
    r'month': PropertySchema(id: 2, name: r'month', type: IsarType.long),
    r'year': PropertySchema(id: 3, name: r'year', type: IsarType.long),
  },

  estimateSize: _budgetLimitRecordEstimateSize,
  serialize: _budgetLimitRecordSerialize,
  deserialize: _budgetLimitRecordDeserialize,
  deserializeProp: _budgetLimitRecordDeserializeProp,
  idName: r'id',
  indexes: {
    r'categoryId_year_month': IndexSchema(
      id: -201684179758485696,
      name: r'categoryId_year_month',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'categoryId',
          type: IndexType.value,
          caseSensitive: false,
        ),
        IndexPropertySchema(
          name: r'year',
          type: IndexType.value,
          caseSensitive: false,
        ),
        IndexPropertySchema(
          name: r'month',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _budgetLimitRecordGetId,
  getLinks: _budgetLimitRecordGetLinks,
  attach: _budgetLimitRecordAttach,
  version: '3.4.1',
);

int _budgetLimitRecordEstimateSize(
  BudgetLimitRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _budgetLimitRecordSerialize(
  BudgetLimitRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.categoryId);
  writer.writeLong(offsets[1], object.limitKopecks);
  writer.writeLong(offsets[2], object.month);
  writer.writeLong(offsets[3], object.year);
}

BudgetLimitRecord _budgetLimitRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BudgetLimitRecord();
  object.categoryId = reader.readLong(offsets[0]);
  object.id = id;
  object.limitKopecks = reader.readLong(offsets[1]);
  object.month = reader.readLong(offsets[2]);
  object.year = reader.readLong(offsets[3]);
  return object;
}

P _budgetLimitRecordDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _budgetLimitRecordGetId(BudgetLimitRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _budgetLimitRecordGetLinks(
  BudgetLimitRecord object,
) {
  return [];
}

void _budgetLimitRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  BudgetLimitRecord object,
) {
  object.id = id;
}

extension BudgetLimitRecordByIndex on IsarCollection<BudgetLimitRecord> {
  Future<BudgetLimitRecord?> getByCategoryIdYearMonth(
    int categoryId,
    int year,
    int month,
  ) {
    return getByIndex(r'categoryId_year_month', [categoryId, year, month]);
  }

  BudgetLimitRecord? getByCategoryIdYearMonthSync(
    int categoryId,
    int year,
    int month,
  ) {
    return getByIndexSync(r'categoryId_year_month', [categoryId, year, month]);
  }

  Future<bool> deleteByCategoryIdYearMonth(
    int categoryId,
    int year,
    int month,
  ) {
    return deleteByIndex(r'categoryId_year_month', [categoryId, year, month]);
  }

  bool deleteByCategoryIdYearMonthSync(int categoryId, int year, int month) {
    return deleteByIndexSync(r'categoryId_year_month', [
      categoryId,
      year,
      month,
    ]);
  }

  Future<List<BudgetLimitRecord?>> getAllByCategoryIdYearMonth(
    List<int> categoryIdValues,
    List<int> yearValues,
    List<int> monthValues,
  ) {
    final len = categoryIdValues.length;
    assert(
      yearValues.length == len && monthValues.length == len,
      'All index values must have the same length',
    );
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([categoryIdValues[i], yearValues[i], monthValues[i]]);
    }

    return getAllByIndex(r'categoryId_year_month', values);
  }

  List<BudgetLimitRecord?> getAllByCategoryIdYearMonthSync(
    List<int> categoryIdValues,
    List<int> yearValues,
    List<int> monthValues,
  ) {
    final len = categoryIdValues.length;
    assert(
      yearValues.length == len && monthValues.length == len,
      'All index values must have the same length',
    );
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([categoryIdValues[i], yearValues[i], monthValues[i]]);
    }

    return getAllByIndexSync(r'categoryId_year_month', values);
  }

  Future<int> deleteAllByCategoryIdYearMonth(
    List<int> categoryIdValues,
    List<int> yearValues,
    List<int> monthValues,
  ) {
    final len = categoryIdValues.length;
    assert(
      yearValues.length == len && monthValues.length == len,
      'All index values must have the same length',
    );
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([categoryIdValues[i], yearValues[i], monthValues[i]]);
    }

    return deleteAllByIndex(r'categoryId_year_month', values);
  }

  int deleteAllByCategoryIdYearMonthSync(
    List<int> categoryIdValues,
    List<int> yearValues,
    List<int> monthValues,
  ) {
    final len = categoryIdValues.length;
    assert(
      yearValues.length == len && monthValues.length == len,
      'All index values must have the same length',
    );
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([categoryIdValues[i], yearValues[i], monthValues[i]]);
    }

    return deleteAllByIndexSync(r'categoryId_year_month', values);
  }

  Future<Id> putByCategoryIdYearMonth(BudgetLimitRecord object) {
    return putByIndex(r'categoryId_year_month', object);
  }

  Id putByCategoryIdYearMonthSync(
    BudgetLimitRecord object, {
    bool saveLinks = true,
  }) {
    return putByIndexSync(
      r'categoryId_year_month',
      object,
      saveLinks: saveLinks,
    );
  }

  Future<List<Id>> putAllByCategoryIdYearMonth(
    List<BudgetLimitRecord> objects,
  ) {
    return putAllByIndex(r'categoryId_year_month', objects);
  }

  List<Id> putAllByCategoryIdYearMonthSync(
    List<BudgetLimitRecord> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(
      r'categoryId_year_month',
      objects,
      saveLinks: saveLinks,
    );
  }
}

extension BudgetLimitRecordQueryWhereSort
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QWhere> {
  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhere>
  anyCategoryIdYearMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'categoryId_year_month'),
      );
    });
  }
}

extension BudgetLimitRecordQueryWhere
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QWhereClause> {
  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdEqualToAnyYearMonth(int categoryId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'categoryId_year_month',
          value: [categoryId],
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdNotEqualToAnyYearMonth(int categoryId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [],
                upper: [categoryId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [],
                upper: [categoryId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdGreaterThanAnyYearMonth(int categoryId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdLessThanAnyYearMonth(int categoryId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [],
          upper: [categoryId],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdBetweenAnyYearMonth(
    int lowerCategoryId,
    int upperCategoryId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [lowerCategoryId],
          includeLower: includeLower,
          upper: [upperCategoryId],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdYearEqualToAnyMonth(int categoryId, int year) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'categoryId_year_month',
          value: [categoryId, year],
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdEqualToYearNotEqualToAnyMonth(int categoryId, int year) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId],
                upper: [categoryId, year],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId, year],
                includeLower: false,
                upper: [categoryId],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId, year],
                includeLower: false,
                upper: [categoryId],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId],
                upper: [categoryId, year],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdEqualToYearGreaterThanAnyMonth(
    int categoryId,
    int year, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId, year],
          includeLower: include,
          upper: [categoryId],
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdEqualToYearLessThanAnyMonth(
    int categoryId,
    int year, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId],
          upper: [categoryId, year],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdEqualToYearBetweenAnyMonth(
    int categoryId,
    int lowerYear,
    int upperYear, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId, lowerYear],
          includeLower: includeLower,
          upper: [categoryId, upperYear],
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdYearMonthEqualTo(int categoryId, int year, int month) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'categoryId_year_month',
          value: [categoryId, year, month],
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdYearEqualToMonthNotEqualTo(int categoryId, int year, int month) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId, year],
                upper: [categoryId, year, month],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId, year, month],
                includeLower: false,
                upper: [categoryId, year],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId, year, month],
                includeLower: false,
                upper: [categoryId, year],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'categoryId_year_month',
                lower: [categoryId, year],
                upper: [categoryId, year, month],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdYearEqualToMonthGreaterThan(
    int categoryId,
    int year,
    int month, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId, year, month],
          includeLower: include,
          upper: [categoryId, year],
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdYearEqualToMonthLessThan(
    int categoryId,
    int year,
    int month, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId, year],
          upper: [categoryId, year, month],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterWhereClause>
  categoryIdYearEqualToMonthBetween(
    int categoryId,
    int year,
    int lowerMonth,
    int upperMonth, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'categoryId_year_month',
          lower: [categoryId, year, lowerMonth],
          includeLower: includeLower,
          upper: [categoryId, year, upperMonth],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension BudgetLimitRecordQueryFilter
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QFilterCondition> {
  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  categoryIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'categoryId', value: value),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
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

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  limitKopecksEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'limitKopecks', value: value),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  limitKopecksGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'limitKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  limitKopecksLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'limitKopecks',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  limitKopecksBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'limitKopecks',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  monthEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'month', value: value),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  monthGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'month',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  monthLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'month',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  monthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'month',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  yearEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'year', value: value),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  yearGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'year',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  yearLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'year',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterFilterCondition>
  yearBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'year',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension BudgetLimitRecordQueryObject
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QFilterCondition> {}

extension BudgetLimitRecordQueryLinks
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QFilterCondition> {}

extension BudgetLimitRecordQuerySortBy
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QSortBy> {
  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByLimitKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'limitKopecks', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByLimitKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'limitKopecks', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'year', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  sortByYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'year', Sort.desc);
    });
  }
}

extension BudgetLimitRecordQuerySortThenBy
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QSortThenBy> {
  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByLimitKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'limitKopecks', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByLimitKopecksDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'limitKopecks', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByMonthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'month', Sort.desc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'year', Sort.asc);
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QAfterSortBy>
  thenByYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'year', Sort.desc);
    });
  }
}

extension BudgetLimitRecordQueryWhereDistinct
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QDistinct> {
  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QDistinct>
  distinctByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'categoryId');
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QDistinct>
  distinctByLimitKopecks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'limitKopecks');
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QDistinct>
  distinctByMonth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'month');
    });
  }

  QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QDistinct>
  distinctByYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'year');
    });
  }
}

extension BudgetLimitRecordQueryProperty
    on QueryBuilder<BudgetLimitRecord, BudgetLimitRecord, QQueryProperty> {
  QueryBuilder<BudgetLimitRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<BudgetLimitRecord, int, QQueryOperations> categoryIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categoryId');
    });
  }

  QueryBuilder<BudgetLimitRecord, int, QQueryOperations>
  limitKopecksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'limitKopecks');
    });
  }

  QueryBuilder<BudgetLimitRecord, int, QQueryOperations> monthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'month');
    });
  }

  QueryBuilder<BudgetLimitRecord, int, QQueryOperations> yearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'year');
    });
  }
}
