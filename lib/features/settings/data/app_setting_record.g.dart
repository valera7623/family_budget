// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_setting_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetAppSettingRecordCollection on Isar {
  IsarCollection<AppSettingRecord> get appSettingRecords => this.collection();
}

const AppSettingRecordSchema = CollectionSchema(
  name: r'AppSettingRecord',
  id: -6897423751675572856,
  properties: {
    r'remindersEnabled': PropertySchema(
      id: 0,
      name: r'remindersEnabled',
      type: IsarType.bool,
    ),
    r'themePreference': PropertySchema(
      id: 1,
      name: r'themePreference',
      type: IsarType.byte,
      enumMap: _AppSettingRecordthemePreferenceEnumValueMap,
    ),
  },

  estimateSize: _appSettingRecordEstimateSize,
  serialize: _appSettingRecordSerialize,
  deserialize: _appSettingRecordDeserialize,
  deserializeProp: _appSettingRecordDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _appSettingRecordGetId,
  getLinks: _appSettingRecordGetLinks,
  attach: _appSettingRecordAttach,
  version: '3.4.1',
);

int _appSettingRecordEstimateSize(
  AppSettingRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _appSettingRecordSerialize(
  AppSettingRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.remindersEnabled);
  writer.writeByte(offsets[1], object.themePreference.index);
}

AppSettingRecord _appSettingRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AppSettingRecord();
  object.id = id;
  object.remindersEnabled = reader.readBool(offsets[0]);
  object.themePreference =
      _AppSettingRecordthemePreferenceValueEnumMap[reader.readByteOrNull(
        offsets[1],
      )] ??
      AppThemePreference.system;
  return object;
}

P _appSettingRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (_AppSettingRecordthemePreferenceValueEnumMap[reader
                  .readByteOrNull(offset)] ??
              AppThemePreference.system)
          as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _AppSettingRecordthemePreferenceEnumValueMap = {
  'system': 0,
  'light': 1,
  'dark': 2,
};
const _AppSettingRecordthemePreferenceValueEnumMap = {
  0: AppThemePreference.system,
  1: AppThemePreference.light,
  2: AppThemePreference.dark,
};

Id _appSettingRecordGetId(AppSettingRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _appSettingRecordGetLinks(AppSettingRecord object) {
  return [];
}

void _appSettingRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  AppSettingRecord object,
) {
  object.id = id;
}

extension AppSettingRecordQueryWhereSort
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QWhere> {
  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AppSettingRecordQueryWhere
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QWhereClause> {
  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterWhereClause>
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

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterWhereClause> idBetween(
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

extension AppSettingRecordQueryFilter
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QFilterCondition> {
  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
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

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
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

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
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

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
  remindersEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'remindersEnabled', value: value),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
  themePreferenceEqualTo(AppThemePreference value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'themePreference', value: value),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
  themePreferenceGreaterThan(AppThemePreference value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'themePreference',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
  themePreferenceLessThan(AppThemePreference value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'themePreference',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterFilterCondition>
  themePreferenceBetween(
    AppThemePreference lower,
    AppThemePreference upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'themePreference',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension AppSettingRecordQueryObject
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QFilterCondition> {}

extension AppSettingRecordQueryLinks
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QFilterCondition> {}

extension AppSettingRecordQuerySortBy
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QSortBy> {
  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  sortByRemindersEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remindersEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  sortByRemindersEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remindersEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  sortByThemePreference() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'themePreference', Sort.asc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  sortByThemePreferenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'themePreference', Sort.desc);
    });
  }
}

extension AppSettingRecordQuerySortThenBy
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QSortThenBy> {
  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  thenByRemindersEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remindersEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  thenByRemindersEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remindersEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  thenByThemePreference() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'themePreference', Sort.asc);
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QAfterSortBy>
  thenByThemePreferenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'themePreference', Sort.desc);
    });
  }
}

extension AppSettingRecordQueryWhereDistinct
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QDistinct> {
  QueryBuilder<AppSettingRecord, AppSettingRecord, QDistinct>
  distinctByRemindersEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remindersEnabled');
    });
  }

  QueryBuilder<AppSettingRecord, AppSettingRecord, QDistinct>
  distinctByThemePreference() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'themePreference');
    });
  }
}

extension AppSettingRecordQueryProperty
    on QueryBuilder<AppSettingRecord, AppSettingRecord, QQueryProperty> {
  QueryBuilder<AppSettingRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AppSettingRecord, bool, QQueryOperations>
  remindersEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remindersEnabled');
    });
  }

  QueryBuilder<AppSettingRecord, AppThemePreference, QQueryOperations>
  themePreferenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'themePreference');
    });
  }
}
